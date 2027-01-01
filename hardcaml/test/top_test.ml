open! Core 
open! Hardcaml
open Silverfox

module Sim = 
  Cyclesim.With_interface 
    (Top.I)
    (Top.O)

(* --- Simulation helpers --- *)

let set_int signal ~width value = 
  signal := Bits.of_unsigned_int ~width value
;;

let get_int signal =
  Bits.to_unsigned_int !signal
;;

type bench =
  { inputs : Bits.t ref Top.I.t
  ; outputs : Bits.t ref Top.O.t
  ; step : unit -> unit
  ; half_period : int
  ; mutable protocol_ui : int 
  }

let cycle_n bench n =
  for _ = 1 to n do 
    bench.step ()
  done 
;;

(* --- Physical pin interface --- *)

(* Tiny Tapeout pin mapping:

    ui_in[4] = CS_N
    ui_in[5] = SCLK
    ui_in[6] = MOSI
    
    uo_out[1] = MISO
  
  The remaining UI pins belong to the protocol emulator.
*)

let drive_pins bench ~cs_n ~sclk ~mosi =
  let ui_in =
    (bench.protocol_ui land 0x8F)
    lor (cs_n lsl 4)
    lor (sclk lsl 5)
    lor (mosi lsl 6)
  in

  set_int bench.inputs.ui_in ~width:8 ui_in
;;

let read_miso bench =
  (get_int bench.outputs.uo_out lsr 1) land 1
;;

let read_uo_out bench =
  get_int bench.outputs.uo_out
;;

let read_uio_out bench =
  get_int bench.outputs.uio_out
;;

let read_uio_oe bench =
  get_int bench.outputs.uio_oe
;;

let read_uo_pin bench pin =
  (read_uo_out bench lsr pin) land 1
;;

(* Drive protocol input UI[0] before every core clock edge.

   Preserve all other UI bits, including the SPI host pins.
   
   This continues driving the protocol input during SPI
   transactions, because every simulated cycle passes
   through bench.step. *)

let with_ui0 bench level =
  { bench with 
    step =
      (fun () ->
        let ui =
          get_int bench.inputs.ui_in
        in
        
        let ui =
          (ui land 0xFE) lor (level ())
        in
        
        set_int bench.inputs.ui_in ~width:8 ui;
        
        bench.step ())
  }
;;

let reset_dut bench ~cs_n =
  bench.inputs.rst_n := Bits.gnd;

  drive_pins bench ~cs_n ~sclk:0 ~mosi:0;

  cycle_n bench 8;

  bench.inputs.rst_n := Bits.vdd;

  (* Allow the synchronizers to settle. *)
  cycle_n bench 8
;;

let create_bench ?(half_period = 8) ?(num_cores = Host_controller.max_cores) () =
  let scope = Scope.create ~flatten_design:true () in

  let sim = Sim.create (Top.create ~num_cores scope) in

  let inputs = Cyclesim.inputs sim in
  let outputs = Cyclesim.outputs sim in

  inputs.ena := Bits.vdd;
  inputs.uio_in := Bits.zero 8;
  
  let bench =
    { inputs
    ; outputs
    ; step = (fun () -> Cyclesim.cycle sim)
    ; half_period
    ; protocol_ui = 0
    }
  in

  reset_dut bench ~cs_n:1;

  bench
;;

(* --- SPI mode-0 master --- *)

(* Return the SPI bus to its idle state. *)

let deselect bench =
  drive_pins bench ~cs_n:1 ~sclk:0 ~mosi:0;
  cycle_n bench bench.half_period
;;

(* Begin a new SPI frame. *)

let select_chip bench =
  deselect bench;

  drive_pins bench ~cs_n:0 ~sclk:0 ~mosi:0;

  cycle_n bench bench.half_period
;;

(* Transfer one byte, MSB first.

   MOSI changes while SCLK is low.
   MISO is sampled immediately before the rising edge.
   
   CS_N must already be low.
*)

let shift_byte bench byte =
  let received = ref 0 in

  for bit_index = 7 downto 0 do 
    let mosi = (byte lsr bit_index) land 1 in

    (* Falling edge / low phase. *)

    drive_pins bench ~cs_n:0 ~sclk:0 ~mosi;

    cycle_n bench bench.half_period;

    (* MISO must be stable before the rising edge. *)

    received := (!received lsl 1) lor read_miso bench;

    (* Rising edge / high phase. *)

    drive_pins bench ~cs_n:0 ~sclk:1 ~mosi;

    cycle_n bench bench.half_period
  done;

  !received
;;

(* Transfer bytes while CS_N remains low. 
   
   Keeping this seperate from [spi_transfer] allow us
   to generate clocks during a frame that started
   while the chip was in reset.
*)

let shift_selected bench bytes =
  let received = List.map bytes ~f:(shift_byte bench) in

  (* Complete the final falling edge before rleasing CS. *)

  drive_pins bench ~cs_n:0 ~sclk:0 ~mosi:0;

  cycle_n bench bench.half_period;

  received
;;

(* Complete SPI transaction. *)

let spi_transfer bench bytes = 
  select_chip bench;

  let received =
    shift_selected bench bytes 
  in

  deselect bench;

  received
;;

(* --- Host protocol --- *)

(* These encodings intentionally come from the external
   host-interface specification rather than the RTL.
   
   This keeps the testbench independent of the 
   Host_controller implementation.
*)

module Command = struct
  let status = 0x00
  let stop = 0x01
  let restart = 0x02
  let resume = 0x03
  
  let write_instr = 0x10
  let read_instr = 0x11

  let read_state = 0x20
  let write_state = 0x21

  let write_owners = 0x30
  let read_owners = 0x31
end

module Result_code = struct
  let ok = 0x00
  let unknown_command = 0x01
end

module State_selector = struct
  let x = 0
  let y = 1
  let c = 2

  let pins_out = 3
  let pins_oe = 4
  let uo_out = 5
end

module Owner_bank = struct
  let uo = 0
  let uio = 1
end

(* SPI frame:

   MOSI:
   CMD ADDR DATA_HI DATA_LO 0 0 0

   MISO
    0   0    0       0       RESULT RESP_HI RESP_LO
*)

let command bench ~cmd ~addr ~data =
  let data_hi = (data lsr 8) land 0xFF in

  let data_lo = data land 0xFF in

  let received =
    spi_transfer bench
      [ cmd
      ; addr
      ; data_hi
      ; data_lo
      ; 0
      ; 0
      ; 0
      ]
  in

  match received with
  | [ b0; b1; b2; b3; result; response_hi; response_lo ] ->

    (* Request-phase MISO bytes must be zero. *)

    [%test_result: int list] [ b0; b1; b2; b3 ] ~expect:[0; 0; 0; 0 ];

    let response = (response_hi lsl 8) lor response_lo in

    result, response

  | _ ->
    raise_s
     [%message "Invalid SPI response length" (received : int list)]
;;

let expect_response bench ~cmd ~addr ~data ~expect =
  let actual = command bench ~cmd ~addr ~data in

  if not ([%equal: int * int] actual expect)
  then
    raise_s
      [%message "Unexpected host response"
        (cmd : Int.Hex.t)
        (addr : Int.Hex.t)
        (data : Int.Hex.t)
        (actual : int * int)
        (expect : int * int)]
;;

let command_ok bench ~cmd ~addr ~data =
  expect_response
    bench 
    ~cmd
    ~addr
    ~data
    ~expect:(Result_code.ok, 0)
;;

(* --- Multicore address encoding --- *)

(* Core-specific commands encode the core number in
   address[7:6] and the local address in address[5:0]. *)
let core_address ~core ~offset =
  if core < 0 || core >= 4
  then invalid_arg "Invalid core number";

  if offset < 0 || offset >= 64
  then invalid_arg "Invalid core address offset";

  (core lsl 6) lor offset
;;

(* --- Execution control --- *)

let stop ?(core = 0) bench =
  command_ok bench 
    ~cmd:Command.stop
    ~addr:(core_address ~core ~offset:0)
    ~data:0
;;

let restart ?(core = 0) bench =
  command_ok bench
    ~cmd:Command.restart
    ~addr:(core_address ~core ~offset:0)
    ~data:0
;;

let resume ?(core = 0) bench =
  command_ok bench
    ~cmd:Command.resume
    ~addr:(core_address ~core ~offset:0)
    ~data:0
;;

(* --- Program memory access --- *)

let write_instruction ?(core = 0) bench ~addr instruction =
  command_ok bench
    ~cmd:Command.write_instr
    ~addr:(core_address ~core ~offset:addr)
    ~data:(Isa.Instruction.encode instruction)
;;

let read_instruction ?(core = 0) bench ~addr =
  let result, word =
    command bench
      ~cmd:Command.read_instr
      ~addr:(core_address ~core ~offset:addr)
      ~data:0
  in

  [%test_result: int] result ~expect:Result_code.ok;

  word 
;;

let load_program ?(core = 0) bench instructions =
  List.iteri instructions ~f:(fun addr instruction ->
    write_instruction ~core bench ~addr instruction)
;;

let verify_program ?(core = 0) bench instructions =
  List.iteri instructions ~f:(fun addr instruction ->
    [%test_result: int] 
      (read_instruction ~core bench ~addr)
      ~expect:(Isa.Instruction.encode instruction))
;;

(* --- Architectural state access --- *)

let write_state ?(core = 0) bench ~sel ~data =
  command_ok bench 
    ~cmd:Command.write_state 
    ~addr:(core_address ~core ~offset:sel)
    ~data
;;

let read_state ?(core = 0) bench ~sel =
  let result, response =
    command bench
      ~cmd:Command.read_state
      ~addr:(core_address ~core ~offset:sel)
      ~data:0
  in

  [%test_result: int] result ~expect:Result_code.ok;

  response
;;

(* The UART receiver publishes bytes through Y and
   toggles architectural UO_OUT[1] for notification. *)

let read_uart_rx_flag ~core bench =
  (read_state ~core bench ~sel:State_selector.uo_out)
  land 0x02
;;

(* --- GPIO ownership access --- *)

let write_owners bench ~bank ~owners =
  command_ok bench
    ~cmd:Command.write_owners
    ~addr:bank
    ~data:owners
;;

let read_owners bench ~bank =
  let result, response =
    command bench
      ~cmd:Command.read_owners
      ~addr:bank
      ~data:0
  in

  [%test_result: int] result ~expect:Result_code.ok;

  response
;;

(* Encode eight pin owners into a 16-bit ownership word.
   List index corresponds to the physical pin number. *)
let encode_owners owners =
  List.foldi owners ~init:0 ~f:(fun pin word owner ->
    word lor (owner lsl (2 * pin)))
;;

(* Independent software model of physical GPIO ownership. *)
let expected_owned_bank ~owners ~values =
  List.foldi owners ~init:0 ~f:(fun pin result owner ->
    let value = List.nth_exn values owner in
    let bit = (value lsr pin) land 1 in
    
    result lor (bit lsl pin))
;;

(* --- Status ---- *)

let read_status ?(core = 0) bench =
  let result, response =
    command bench 
      ~cmd:Command.status 
      ~addr:(core_address ~core ~offset:0)
      ~data:0
  in

  [%test_result: int] result ~expect:Result_code.ok;

  response
;;

let status_pc status =
  (status lsr 8) land 0x3F
;;

let status_held status =
  (status lsr 2) land 1
;;

let status_halt status =
  status land 0b11
;;

(* Poll STATUS until SYS.HALT is observed.
   
   The bounded poll count prevents an RTL bug from
   causing an infinite testbench loop.
*)

let poll_halted ?(core = 0) ?(max_polls = 16) bench =
  let rec poll remaining =
    if remaining = 0
    then 
      raise_s [%message
        "CPU did not halt"
        (core : int)];

    let status = read_status ~core bench in

    match status_halt status with
    | 0b01 -> status
    | 0b00 -> poll (remaining - 1)
    | 0b10 -> 
      raise_s [%message 
        "CPU trapped on illegal instruction" 
        (core : int)
        (status : Int.Hex.t)]
    | _ -> 
      raise_s [%message 
        "Reserved CPU halt status" 
        (core : int)
        (status : Int.Hex.t)]
  in
  
  poll max_polls
;;

(* --- Instruction helpers --- *)

let halt =
  Isa.Instruction.Sys Isa.Sys.Halt 
;;

let set_gpio register operation mask =
  Isa.Instruction.Set 
    (Isa.Set.Gpio
      { register
      ; operation
      ; mask = Isa.Byte.of_int_exn mask
      })
;;

let mov destination source =
  Isa.Instruction.Mov 
    { destination
    ; source 
    }
;;

let wait_for condition bank pin =
  Isa.Instruction.Wait 
    { condition
    ; bank
    ; pin = Isa.Pin.of_int_exn pin
    }
;;

let delay cycles =
  Isa.Instruction.Delay
    { cycles = Isa.Delay_cycles.of_int_exn cycles }
;;

let jmp target =
  Isa.Instruction.Jmp
    (Isa.Jmp.Always
      { target = Isa.Target.of_int_exn target })
;;

(* Generate a continuous periodic waveform on a UO pin. *)
let toggle_program ~pin ~delay_cycles =
  let mask = 1 lsl pin in

  [ set_gpio
      Isa.Gpio_register.Uo_out
      Isa.Gpio_operation.Set_bits
      mask

  ; delay delay_cycles

  ; set_gpio
      Isa.Gpio_register.Uo_out
      Isa.Gpio_operation.Clear_bits
      mask

  ; delay delay_cycles

  ; jmp 0
  ]
;;

(* --- Waveform verification --- *)

let capture_uo_trace bench ~cycles =
  Array.init cycles ~f:(fun _ ->
    bench.step ();
    read_uo_out bench)
;;

let check_periodic_pin_exn
    ~pin
    ~high_cycles
    ~low_cycles
    trace 
  =
  let period = high_cycles + low_cycles in

  let sample cycle =
    (trace.(cycle) lsr pin) land 1
  in

  (* Find a rising edge to establish the waveform phase.
  
     The CPUs are restarted through separate SPI frames,
     so their initial phases are not necessarily aligned. *)
  let first_rise =
    match
      List.find
        (List.range 1 (Array.length trace))
        ~f:(fun cycle ->
          sample (cycle - 1) = 0
          && sample cycle = 1)
    with
    | Some cycle -> cycle
    | None ->
      raise_s
        [%message
          "No rising edge found"
          (pin : int)]
  in

  (* Ensure that we have enough samples for several periods. *)
  if Array.length trace - first_rise < 3 * period
  then
    failwith "Waveform trace is to short";

  (* Check every captured sample against the expected waveform. *)
  Array.iteri trace ~f:(fun cycle _ ->
    let phase =
      (((cycle - first_rise) mod period) + period)
      mod period
    in
    
    let expected =
      if phase < high_cycles then 1 else 0
    in
    
    let actual = sample cycle in
    
    if actual <> expected
    then
      raise_s
        [%message
          "Incorrect waveform timing"
          (pin : int)
          (cycle : int)
          (phase : int)
          (expected : int)
          (actual : int)])
;;

(* Check a complete UART frame captured through a physical pin.

   The trace may include an arbitrary idle-high interval
   before and after the frame. *)

let check_uart_frame_exn ~bit ~byte trace =
  let first_fall =
    match
      List.find
        (List.range 1 (Array.length trace))
        ~f:(fun cycle ->
          trace.(cycle - 1) = 1
          && trace.(cycle) = 0)
    with
    | Some cycle ->
      cycle

    | None ->
      failwith "UART start bit not found"
  in

  let frame_end =
    first_fall + (10 * bit)
  in

  if Array.length trace <= frame_end
  then
    failwith "Incomplete UART frame capture";

  (* Check the entire recording, including idle intervals. *)

  Array.iteri trace ~f:(fun cycle actual ->

    let expected =

      if cycle < first_fall || cycle >= frame_end
      then 1

      else
        let bit_index =
          (cycle - first_fall) / bit
        in

        match bit_index with
        | 0 -> 0
        | 9 -> 1
        | index ->
          (byte lsr (index - 1)) land 1
    in

    if actual <> expected
    then
      raise_s
        [%message
          "Physical UART frame mismatch"
          (byte : Int.Hex.t)
          (cycle : int)
          (expected : int)
          (actual : int)])
;;

(* --- Integration tests --- *)

(* --- Test 1: Complete host-to-CPU execution path --- *)

let%test_unit "top: program loading, execution and host data path" =
  let bench = create_bench () in

  (* After global reset:
      PC          = 0
      HELD        = 1
      HALT_STATUS = running    
  *)

  let status = read_status bench in

  [%test_result: int] status ~expect:0x0004;

  (* Program:

      0: SET UO_OUT, WRITE, 0xFF
      1: HALT
      2: MOV UO_OUT, X
      3: HALT
  *)

  let program =
    [ set_gpio
        Isa.Gpio_register.Uo_out 
        Isa.Gpio_operation.Write 
        0xFF
    ; halt
    
    ; mov
        Isa.Mov.Destination.Uo_out 
        Isa.Mov.Source.X 

    ; halt
    ]
  in

  (* Load the program through real SPI pins. *)

  load_program bench program;

  (* Verify program-memory contents through SPI. *)

  verify_program bench program;

  (* Loading must leave the CPU held at PC 0. *)

  [%test_result: int] 
    (read_status bench)
    ~expect:0x0004;

  [%test_result: int]
    (read_uo_out bench)
    ~expect:0x00;

  (* Start executing the program. *)

  restart bench;

  let status = poll_halted bench in

  [%test_result: int]
    (status_pc status)
    ~expect:1;

  [%test_result: int]
    (status_held status)
    ~expect:0;

  (* Architectural UO:OUT is 0xFF, but physical UO[1]
     belongs to MISO and must be zero outside a frame. *)

  [%test_result: int]
    (read_uo_out bench)
    ~expect:0xFD;

  (* The architectural register itself still contains FF. *)

  [%test_result: int]
    (read_state bench ~sel:State_selector.uo_out)
    ~expect:0x00FF;

  (* Stop the CPU before modifying architectural state. *)

  stop bench;

  [%test_result: int]
    (read_status bench)
    ~expect:0x0105;

  (* Host supplies data to the program through X. *)

  write_state bench
    ~sel:State_selector.x
    ~data:0xA4;

  (* Writing X must not change the output pins yet. *)

  [%test_result: int]
    (read_uo_out bench)
    ~expect:0xFD;

  (* Resume continues at PC 2, not PC 0 or PC 1. *)

  resume bench;

  let status = poll_halted bench in

  [%test_result: int]
    (status_pc status)
    ~expect:3;

  [%test_result: int]
    (status_held status)
    ~expect:0;

  (* MOV UO_OUT, X has now executed. *)

  [%test_result: int]
    (read_uo_out bench)
    ~expect:0xA4;

  (* The host can read the same architectural value. *)

  [%test_result: int]
    (read_state bench ~sel:State_selector.x)
    ~expect:0x00A4
;;

(* --- Test 2: Host-reserved input masking --- *)

let%test_unit "top: host pins are masked from protocol inputs" =
  let bench = create_bench () in

  (* Program:

      0: WAIT HIGH, UI[0]
      1: MOV X, UI_IN
      2: HALT

    WAIT prevents MOV from executing until we have
    deliberately driven all physical UI pins high.
  *)

  let program =
    [ wait_for
        Isa.Wait.Condition.High 
        Isa.Input_bank.Ui 
        0

    ; mov
        Isa.Mov.Destination.X 
        Isa.Mov.Source.Ui_in 

    ; halt
    ]
  in

  load_program bench program;

  restart bench;

  (* UI[0] is low, so the CPU remains blocked at WAIT. *)

  let status = read_status bench in

  [%test_result: int]
    (status_pc status)
    ~expect:0;

  [%test_result: int]
    (status_halt status)
    ~expect:0;

  (* Drive every protocol UI pin high (this releases the WAIT on UI[0]),
     and all three host pins high as well.

     Physical UI_IN = 0xFF

     CS_N remains high, so SCLK toggles cannot begin
     and SPI transaction.
  *)

  bench.protocol_ui <- 0xFF;

  drive_pins bench
    ~cs_n:1
    ~sclk:1
    ~mosi:1;

  (* Allow input synchronization, WAIT release,
     MOV execution and HALT.  
  *)

  cycle_n bench 16;

  deselect bench;

  let status = poll_halted bench in

  [%test_result: int]
    (status_pc status)
    ~expect:2;

  (* The CPU must see:
      
       physical UI_IN = 1111_1111
       input mask     = 1000_1111
       X              = 1000_1111 
  *)

  [%test_result: int]
    (read_state bench ~sel:State_selector.x)
    ~expect:0x008F
;;

(* --- Test 3: Invalid command through physical SPI --- *)

let%test_unit "top: unknown command returns error over MISO" =
  let bench = create_bench () in

  expect_response bench
    ~cmd:0xFF
    ~addr:0
    ~data:0
    ~expect:(Result_code.unknown_command, 0);

  (* Rejected commands must not change CPU state. *)

  [%test_result: int]
    (read_status bench)
    ~expect:0x0004
;;

(* --- Test 4: Reset while CS_N is low --- *)

let%test_unit "top: reset with CS low ignores incomplete transaction" =
  let bench = create_bench () in

  (* The SPI interface is initially armed because
     CS_N has already been observed high.
  
     Reset again, this time while CS_N is held low.
  *)

  reset_dut bench ~cs_n:0;

  (* Attempt to issue a complete RESTART command
     without first releasing CS_N.

     The host interface must ignore the entire frame.
  *)

  let received =
    shift_selected bench
      [ Command.restart
      ; 0
      ; 0
      ; 0
      ; 0
      ; 0
      ; 0
      ]
  in

  [%test_result: int list]
    received
    ~expect:[ 0; 0; 0; 0; 0; 0; 0 ];

  (* CS_N finally goes high, allowing the host
     interface to become armed again. *)

  deselect bench;

  (* RESTART must not have executed.
  
     Otherwise HOLD would have been released and
     the CPU would have executed the reset HALT
    instruction at address zero.
  *)

  [%test_result: int]
    (read_status bench)
    ~expect:0x0004;

  (* A genuine frame after deselection must work. *)

  restart bench;

  let status = poll_halted bench in

  (* Program memory contains reset HALT at address 0.
  
       PC          = 0
       HELD        = 0
       HALT_STATUS = HALT
  *)

  [%test_result: int]
    status 
    ~expect:0x0001
;;

(* --- Test 5: Independent concurrent execution --- *)

let%test_unit "top: two cores execute concurrently" =
  let bench = create_bench () in

  (* Core 0 generates a waveform on UO[0].
     Core 1 generates a different waveform on UO[2]. *)

  let program0 =
    toggle_program ~pin:0 ~delay_cycles:8
  in

  let program1 =
    toggle_program ~pin:2 ~delay_cycles:16
  in

  (* Load independent program memories through SPI. *)

  load_program ~core:0 bench program0;
  load_program ~core:1 bench program1;

  (* Read back both programs AFTER loading both cores.

     This catches accidental sharing or overwriting
     of program memory between cores. *)

  verify_program ~core:0 bench program0;
  verify_program ~core:1 bench program1;

  (* Both cores must remain held during programming. *)

  [%test_result: int]
    (read_status ~core:0 bench)
    ~expect:0x0004;

  [%test_result: int]
    (read_status ~core:1 bench)
    ~expect:0x0004;

  (* UO[0] belongs to core 0.
     UO[2] belongs to core 1.
     All remaining programmable pins belong to core 0. *)

  let owners = 1 lsl (2 * 2) in

  write_owners bench
    ~bank:Owner_bank.uo
    ~owners;

  [%test_result: int]
    (read_owners bench ~bank:Owner_bank.uo)
    ~expect:0x0010;

  (* Loading and ownership configuration must not
     cause either program to execute. *)

  [%test_result: int]
    (read_uo_out bench)
    ~expect:0;

  (* Start both cores independently. *)

  restart ~core:0 bench;
  restart ~core:1 bench;

  (* Capture both physical outputs during the same
     256 consecutive system clock cycles. *)

  let trace =
    capture_uo_trace bench ~cycles:256
  in

  (* Core 0: SET + DELAY 8 + CLEAR + DELAY 8 + JMP.
     Period = 19 cycles. *)

  check_periodic_pin_exn
    ~pin:0
    ~high_cycles:9
    ~low_cycles:10
    trace;

  (* Core 1: SET + DELAY 16 + CLEAR + DELAY 16 + JMP.
     Period = 35 cycles. *)

  check_periodic_pin_exn
    ~pin:2
    ~high_cycles:17
    ~low_cycles:18
    trace;

  (* Both cores must still be running. *)

  List.iter [ 0; 1 ] ~f:(fun core ->
    let status = read_status ~core bench in

    [%test_result: int]
      (status_held status)
      ~expect:0;

    [%test_result: int]
      (status_halt status)
      ~expect:0);

  (* The remaining cores must not have been started. *)

  List.iter [ 2; 3 ] ~f:(fun core ->
    [%test_result: int]
      (read_status ~core bench)
      ~expect:0x0004)
;;

(* --- Test 6: Physical GPIO ownership --- *)

let%test_unit "top: programmable GPIO ownership across four cores" =
  let bench = create_bench () in

  let default_owners =
    List.init 8 ~f:(fun _ -> 0)
  in

  (* Perform two rounds so every core has a unique
     two-bit signature on each programmable output pin. *)

  for phase = 0 to 1 do

    (* Return one GPIO pattern per core.

       The selected bit of the core number determines
       whether the pattern is inverted. *)
    let values pattern =
      List.init 4 ~f:(fun core ->
        if (core land (1 lsl phase)) = 0
        then pattern
        else pattern lxor 0xFF)
    in

    let uo_values =
      List.map (values 0x96) ~f:(fun value ->
        value lor 0x02)
    in

    let uio_values = values 0xA5 in
    let oe_values = values 0x33 in

    (* Every core remains held throughout this test.
       Configure architectural GPIO registers through SPI. *)

    for core = 0 to 3 do

      write_state ~core bench
        ~sel:State_selector.uo_out
        ~data:(List.nth_exn uo_values core);

      write_state ~core bench
        ~sel:State_selector.pins_out
        ~data:(List.nth_exn uio_values core);

      write_state ~core bench
        ~sel:State_selector.pins_oe
        ~data:(List.nth_exn oe_values core)

    done;

    (* Restore default ownership before testing
       the programmable routing. *)

    write_owners bench
      ~bank:Owner_bank.uo
      ~owners:0;

    write_owners bench
      ~bank:Owner_bank.uio
      ~owners:0;

    let current_uo = ref default_owners in
    let current_uio = ref default_owners in

    (* Check the actual physical pins, rather than
       only reading the architectural registers. *)

    let check_outputs () =
      let expected_uo =
        expected_owned_bank
          ~owners:!current_uo
          ~values:uo_values
        land 0xFD
      in

      let expected_uio =
        expected_owned_bank
          ~owners:!current_uio
          ~values:uio_values
      in

      let expected_oe =
        expected_owned_bank
          ~owners:!current_uio
          ~values:oe_values
      in

      [%test_result: int]
        (read_uo_out bench)
        ~expect:expected_uo;

      [%test_result: int]
        (read_uio_out bench)
        ~expect:expected_uio;

      [%test_result: int]
        (read_uio_oe bench)
        ~expect:expected_oe
    in

    (* Initially, every programmable pin belongs to core 0. *)

    check_outputs ();

    (* Rotate ownership so every pin is assigned
       to every possible core. *)

    for rotation = 0 to 3 do

      let uo_owners =
        List.init 8 ~f:(fun pin ->
          (pin + rotation) land 3)
      in

      let uio_owners =
        List.init 8 ~f:(fun pin ->
          (3 - (pin land 3) + rotation) land 3)
      in

      (* Change UO ownership independently. *)

      write_owners bench
        ~bank:Owner_bank.uo
        ~owners:(encode_owners uo_owners);

      current_uo := uo_owners;

      (* Neither UIO_OUT nor UIO_OE should change. *)

      check_outputs ();

      (* Change UIO ownership independently. *)

      write_owners bench
        ~bank:Owner_bank.uio
        ~owners:(encode_owners uio_owners);

      current_uio := uio_owners;

      (* UIO_OUT and UIO_OE must follow the same owner. *)

      check_outputs ();

      (* Verify that ownership registers also
         read back correctly through SPI. *)

      [%test_result: int]
        (read_owners bench ~bank:Owner_bank.uo)
        ~expect:(encode_owners uo_owners);

      [%test_result: int]
        (read_owners bench ~bank:Owner_bank.uio)
        ~expect:(encode_owners uio_owners)

    done

  done;

  (* Ownership configuration must not start any CPU. *)

  for core = 0 to 3 do
    [%test_result: int]
      (read_status ~core bench)
      ~expect:0x0004
  done
;;

(* --- Test 7: Live program replacement --- *)

let%test_unit "top: hot-swap preserves another core's cycle timing" =
  let program0 =
    toggle_program ~pin:0 ~delay_cycles:8
  in

  let original_program1 =
    toggle_program ~pin:2 ~delay_cycles:16
  in

  let replacement_program1 =
    toggle_program ~pin:2 ~delay_cycles:5
  in

  (* Both simulations must start from exactly the
     same configuration and execution phase. *)

  let prepare_bench () =
    let bench = create_bench () in

    load_program ~core:0 bench program0;
    load_program ~core:1 bench original_program1;

    verify_program ~core:0 bench program0;
    verify_program ~core:1 bench original_program1;

    (* UO[0] belongs to core 0.
       UO[2] belongs to core 1. *)

    write_owners bench
      ~bank:Owner_bank.uo
      ~owners:0x0010;

    (* Start core 1 first.

       The completion of core 0's RESTART frame
       establishes the common recording origin. *)

    restart ~core:1 bench;
    restart ~core:0 bench;

    bench
  in

  (* --- Prepare two identical systems --- *)

  let reference = prepare_bench () in
  let bench = prepare_bench () in

  (* --- Record every cycle of the hot-swap run --- *)

  let recorded = ref [] in

  (* While core 1 is held, optionally check that
     its physical output remains unchanged. *)

  let held_pin = ref None in

  let monitored_bench =
    { bench with
      step =
        (fun () ->
          bench.step ();

          recorded :=
            read_uo_out bench :: !recorded;

          Option.iter !held_pin ~f:(fun expected ->
            [%test_result: int]
              (read_uo_pin bench 2)
              ~expect:expected))
    }
  in

  (* --- Confirm the original program is running --- *)

  let before_swap =
    capture_uo_trace monitored_bench ~cycles:256
  in

  check_periodic_pin_exn
    ~pin:2
    ~high_cycles:17
    ~low_cycles:18
    before_swap;

  (* --- Stop only core 1 --- *)

  stop ~core:1 monitored_bench;

  let status =
    read_status ~core:1 monitored_bench
  in

  [%test_result: int]
    (status_held status)
    ~expect:1;

  (* Core 1 must retain its last pin value
     throughout the programming operation. *)

  held_pin :=
    Some (read_uo_pin monitored_bench 2);

  (* --- Replace core 1's program through SPI --- *)

  load_program
    ~core:1
    monitored_bench
    replacement_program1;

  verify_program
    ~core:1
    monitored_bench
    replacement_program1;

  (* Programming must not release HOLD. *)

  let status =
    read_status ~core:1 monitored_bench
  in

  [%test_result: int]
    (status_held status)
    ~expect:1;

  (* --- Restart core 1 with its replacement program --- *)

  held_pin := None;

  restart ~core:1 monitored_bench;

  (* --- Confirm the replacement program executes --- *)

  let after_swap =
    capture_uo_trace monitored_bench ~cycles:256
  in

  (* DELAY 5 gives:
       high phase = 6 cycles
       low phase  = 7 cycles
       period     = 13 cycles *)

  check_periodic_pin_exn
    ~pin:2
    ~high_cycles:6
    ~low_cycles:7
    after_swap;

  (* Both cores must still be running. *)

  List.iter [ 0; 1 ] ~f:(fun core ->
    let status =
      read_status ~core monitored_bench
    in

    [%test_result: int]
      (status_held status)
      ~expect:0;

    [%test_result: int]
      (status_halt status)
      ~expect:0);

  (* --- Construct the complete hot-swap trace --- *)

  let actual_trace =
    !recorded
    |> List.rev
    |> Array.of_list
  in

  (* Advance the reference system by exactly the same
     number of cycles, without performing the hot-swap. *)

  let reference_trace =
    capture_uo_trace reference
      ~cycles:(Array.length actual_trace)
  in

  (* Independently verify the reference waveform.

     This prevents a broken but identical waveform
     in both simulations from passing the test. *)

  check_periodic_pin_exn
    ~pin:0
    ~high_cycles:9
    ~low_cycles:10
    reference_trace;

  (* --- Compare every cycle of core 0's physical output --- *)

  Array.iteri actual_trace ~f:(fun cycle actual ->
    let actual =
      actual land 1
    in

    let expected =
      reference_trace.(cycle) land 1
    in

    if actual <> expected
    then
      raise_s
        [%message
          "Hot-swap disturbed core 0"
          (cycle : int)
          (expected : int)
          (actual : int)])
;;

(* ========================================================= *)
(* UART through the physical host interface                  *)
(* ========================================================= *)

let%test_unit "top: UART transmits multiple host-supplied bytes" =
  let bench = create_bench () in

  let core = 1 in
  let pin = 2 in

  let clock_hz = 40_000_000 in
  let baud = 2_000_000 in
  let bit = 20 in

  (* Generate the production UART program. *)

  let program =
    Uart.tx ~clock_hz ~baud ~pin
    |> Asm.assemble
    |> Or_error.ok_exn
  in

  [%test_result: int]
    (List.length program)
    ~expect:11;

  (* --- Load program memory once --- *)

  load_program ~core bench program;
  verify_program ~core bench program;

  (* Assign physical UO[2] to core 1. *)

  let owners =
    core lsl (2 * pin)
  in

  write_owners bench
    ~bank:Owner_bank.uo
    ~owners;

  [%test_result: int]
    (read_owners bench ~bank:Owner_bank.uo)
    ~expect:0x0010;

  (* RESTART establishes idle-high and reaches HALT. *)

  restart ~core bench;

  [%test_result: int]
    (poll_halted ~core bench)
    ~expect:0x0101;

  [%test_result: int]
    (read_uo_pin bench pin)
    ~expect:1;

  (* --- Send one byte without reloading program memory --- *)

  let send_byte byte =

    (* Assert HOLD before writing architectural state. *)

    stop ~core bench;

    write_state ~core bench
      ~sel:State_selector.x
      ~data:byte;

    [%test_result: int]
      (read_state ~core bench ~sel:State_selector.x)
      ~expect:byte;

    [%test_result: int]
      (read_uo_pin bench pin)
      ~expect:1;

    (* Record all cycles, including the cycles consumed
       by the SPI RESUME command. *)

    let recorded = ref [] in

    let monitored_bench =
      { bench with
        step =
          (fun () ->
            bench.step ();

            recorded :=
              read_uo_pin bench pin :: !recorded)
      }
    in

    resume ~core monitored_bench;

    (* The program must return to the same HALT instruction. *)

    [%test_result: int]
      (poll_halted ~core monitored_bench)
      ~expect:0x0101;

    let trace =
      !recorded
      |> List.rev
      |> Array.of_list
    in

    (* Verify the physical UART waveform independently. *)

    check_uart_frame_exn ~bit ~byte trace;

    (* The transmitted byte was consumed by OUT. *)

    [%test_result: int]
      (read_state ~core bench ~sel:State_selector.x)
      ~expect:0;

    [%test_result: int]
      (read_state ~core bench ~sel:State_selector.c)
      ~expect:0;

    (* TX must return to idle-high. *)

    [%test_result: int]
      (read_uo_pin bench pin)
      ~expect:1
  in

  (* Send two different bytes using the same program. *)

  send_byte 0x55;
  send_byte 0xB2;

  (* --- Verify program memory was not modified --- *)

  stop ~core bench;

  verify_program ~core bench program;

  (* Core 0 must have remained untouched. *)

  [%test_result: int]
    (read_status ~core:0 bench)
    ~expect:0x0004
;;

(* ========================================================= *)
(* UART TX/RX loopback                                       *)
(* ========================================================= *)

let%test_unit "top: UART loopback between two cores" =
  let base_bench = create_bench ~num_cores:2 () in

  (* Connect physical UO[0] back to physical UI[0]. *)

  let bench =
    with_ui0 base_bench
      (fun () -> read_uo_pin base_bench 0)
  in

  let tx_core = 0 in
  let rx_core = 1 in

  let clock_hz = 40_000_000 in
  let baud = 2_000_000 in

  (* --- Independently assemble both UART programs --- *)

  let tx_program =
    Uart.tx
      ~clock_hz
      ~baud
      ~pin:0
    |> Asm.assemble
    |> Or_error.ok_exn
  in

  let rx_program =
    Uart.rx
      ~clock_hz
      ~baud
      ~pin:0
    |> Asm.assemble
    |> Or_error.ok_exn
  in

  [%test_result: int]
    (List.length tx_program)
    ~expect:11;

  [%test_result: int]
    (List.length rx_program)
    ~expect:12;

  (* --- Load and verify both program memories --- *)

  load_program ~core:tx_core bench tx_program;
  load_program ~core:rx_core bench rx_program;

  verify_program ~core:tx_core bench tx_program;
  verify_program ~core:rx_core bench rx_program;

  (* Physical UO[0] belongs to core 0. *)

  write_owners bench
    ~bank:Owner_bank.uo
    ~owners:0;

  (* --- Initialize the transmitter first --- *)

  restart ~core:tx_core bench;

  [%test_result: int]
    (poll_halted ~core:tx_core bench)
    ~expect:0x0101;

  [%test_result: int]
    (read_uo_pin bench 0)
    ~expect:1;

  (* The receiver starts after the TX line is idle-high. *)

  restart ~core:rx_core bench;

  [%test_result: int]
    (read_status ~core:rx_core bench)
    ~expect:0x0000;

  let last_flag =
    ref (read_uart_rx_flag ~core:rx_core bench)
  in

  [%test_result: int]
    !last_flag
    ~expect:0;

  (* --- Transmit and receive one byte --- *)

  let send_byte byte =

    (* TX is halted while waiting for host data. *)

    stop ~core:tx_core bench;

    write_state ~core:tx_core bench
      ~sel:State_selector.x
      ~data:byte;

    resume ~core:tx_core bench;

    (* The transmitter must complete its frame and
       return to HALT. *)

    [%test_result: int]
      (poll_halted ~core:tx_core bench)
      ~expect:0x0101;

    (* The receiver should have published a new byte. *)

    let flag =
      read_uart_rx_flag ~core:rx_core bench
    in

    [%test_result: int]
      flag
      ~expect:(!last_flag lxor 0x02);

    let received =
      read_state ~core:rx_core bench
        ~sel:State_selector.y
    in

    if received <> byte
    then
      raise_s
        [%message
          "UART loopback byte mismatch"
          (byte : Int.Hex.t)
          (received : Int.Hex.t)];

    last_flag := flag;

    (* RX must remain running, waiting for the next frame. *)

    [%test_result: int]
      (read_status ~core:rx_core bench)
      ~expect:0x0000;

    [%test_result: int]
      (read_uo_pin bench 0)
      ~expect:1;

    (* The architectural notification flag must not
       interfere with physical host MISO. *)

    [%test_result: int]
      (read_miso bench)
      ~expect:0
  in

  (* Include a repeated byte to ensure the notification
     represents a new reception, not a change of value. *)

  List.iter
    [ 0x55
    ; 0xB2
    ; 0xB2
    ; 0x00
    ; 0xFF
    ]
    ~f:send_byte;

  (* Neither program was reloaded between transmissions. *)

  stop ~core:tx_core bench;
  stop ~core:rx_core bench;

  verify_program ~core:tx_core bench tx_program;
  verify_program ~core:rx_core bench rx_program
;;

(* ========================================================= *)
(* Continuous UART reception through host polling            *)
(* ========================================================= *)

let%test_unit "top: UART RX receives gap-free stream during SPI polling" =
  let base_bench = create_bench ~num_cores:2 () in

  let core = 1 in
  let clock_hz = 40_000_000 in
  let baud = 115_200 in
  let bit = 347 in

  let bytes =
    [ 0x55
    ; 0xB2
    ; 0x00
    ; 0xFF
    ; 0x80
    ; 0x01
    ]
  in

  (* --- Load the receiver while holding RX idle-high --- *)

  let idle_bench =
    with_ui0 base_bench (fun () -> 1)
  in

  let program =
    Uart.rx
      ~clock_hz
      ~baud
      ~pin:0
    |> Asm.assemble
    |> Or_error.ok_exn
  in

  load_program ~core idle_bench program;
  verify_program ~core idle_bench program;

  restart ~core idle_bench;

  [%test_result: int]
    (read_status ~core idle_bench)
    ~expect:0x0000;

  let last_flag =
    ref (read_uart_rx_flag ~core idle_bench)
  in

  [%test_result: int]
    !last_flag
    ~expect:0;

  (* --- Generate an independent UART input waveform --- *)

  let frames =
    Array.of_list bytes
  in

  let idle_cycles = 2 * bit in
  let frame_cycles = 10 * bit in

  let stream_cycles =
    Array.length frames * frame_cycles
  in

  let cycle = ref 0 in

  (* Called exactly once per simulated core clock.

     No additional gap is inserted between consecutive
     UART frames. *)

  let level () =
    let current_cycle = !cycle in

    Int.incr cycle;

    if current_cycle < idle_cycles
       || current_cycle >= idle_cycles + stream_cycles
    then
      1

    else
      let offset =
        current_cycle - idle_cycles
      in

      let frame_index =
        offset / frame_cycles
      in

      let bit_index =
        (offset mod frame_cycles) / bit
      in

      match bit_index with
      | 0 ->
        (* Start bit. *)
        0

      | 9 ->
        (* Stop bit. *)
        1

      | index ->
        (* Eight data bits, LSB first. *)
        (frames.(frame_index) lsr (index - 1)) land 1
  in

  (* Use the original bench here, not idle_bench.

     Nesting the wrappers would cause the inner
     idle-high driver to override the stream. *)

  let stream_bench =
    with_ui0 base_bench level
  in

  let received = ref [] in

  (* --- Poll while the UART stream runs --- *)

  let poll_until =
    idle_cycles + stream_cycles + frame_cycles
  in

  while !cycle < poll_until do

    let flag =
      read_uart_rx_flag ~core stream_bench
    in

    if flag <> !last_flag
    then (

      (* New byte notification observed through SPI. *)

      let byte =
        read_state ~core stream_bench
          ~sel:State_selector.y
      in

      received :=
        byte :: !received;

      last_flag := flag

    )

  done;

  (* --- Verify no bytes were lost or reordered --- *)

  [%test_result: int list]
    (List.rev !received)
    ~expect:bytes;

  (* RX remains running, waiting for the next start bit. *)

  [%test_result: int]
    (read_status ~core stream_bench)
    ~expect:0x0000;

  (* Physical MISO must be low when SPI is deselected. *)

  [%test_result: int]
    (read_miso stream_bench)
    ~expect:0;

  (* Core 0 was never started. *)

  [%test_result: int]
    (read_status ~core:0 stream_bench)
    ~expect:0x0004
;;

(* ========================================================= *)
(* SPI master reading a simulated flash chip                 *)
(* ========================================================= *)

(* A minimal SPI flash, mode 0, MSB first. It answers command
   0x9F (read ID) with EF 40 18.

   Returns the MISO level for [with_ui0]. MISO changes
   [answer_clocks] system clocks after SCLK falls. *)

let simulated_flash bench ~(pins : Spi_master.pins) ~answer_clocks =
  let id = 0xEF4018 in

  let previous_sclk = ref 0 in

  let bits = ref 0 in
  let shift = ref 0 in
  let command = ref 0 in
  let miso = ref 0 in

  let pipeline =
    Array.create ~len:(answer_clocks + 1) 0
  in

  fun () ->

    let sclk = read_uo_pin bench pins.sclk in

    if read_uo_pin bench pins.cs = 1
    then (

      (* Deselected: forget the transaction. *)

      bits := 0;
      shift := 0;
      command := 0;
      miso := 0

    ) else if !previous_sclk = 0 && sclk = 1
    then (

      (* Rising edge: sample MOSI. *)

      shift :=
        (!shift lsl 1) lor read_uo_pin bench pins.mosi;

      Int.incr bits;

      if !bits = 8
      then command := !shift

    ) else if !previous_sclk = 1 && sclk = 0
    then

      (* Falling edge: present the next ID bit. *)

      miso :=
        if !command = 0x9F && !bits < 32
        then (id lsr (31 - !bits)) land 1
        else 0;

    previous_sclk := sclk;

    (* Simulate the external peripheral's response delay. *)

    for index = answer_clocks downto 1 do
      pipeline.(index) <- pipeline.(index - 1)
    done;

    pipeline.(0) <- !miso;

    pipeline.(answer_clocks)
;;

(* ========================================================= *)
(* SPI flash integration test helper                         *)
(* ========================================================= *)

let check_spi_flash_exn ~answer_clocks =
  let pins : Spi_master.pins =
    { cs = 3
    ; sclk = 0
    ; mosi = 2
    ; miso = 0
    }
  in

  let base_bench =
    create_bench ~num_cores:2 ()
  in

  (* Connect the simulated flash peripheral to UI[0].

     The peripheral advances on every system clock,
     including clocks consumed by SPI host commands. *)

  let bench =
    with_ui0 base_bench
      (simulated_flash base_bench ~pins ~answer_clocks)
  in

  (* --- Generate the production SPI master program --- *)

  let program =
    Spi_master.master
      ~clock_hz:40_000_000
      ~sclk_hz:5_000_000
      ~pins
    |> Asm.assemble
    |> Or_error.ok_exn
  in

  (* --- Load and verify program memory --- *)

  load_program bench program;
  verify_program bench program;

  restart bench;

  (* --- Exchange a single SPI byte --- *)

  let exchange byte =

    (* Wait until the previous transfer has completed. *)

    ignore (poll_halted bench : int);

    (* Supply the next byte through register X. *)

    stop bench;

    write_state bench
      ~sel:State_selector.x
      ~data:byte;

    resume bench;

    (* Wait until all eight bits have been exchanged. *)

    ignore (poll_halted bench : int);

    (* CS stays low between bytes. *)

    [%test_result: int]
      (read_uo_pin bench pins.cs)
      ~expect:0;

    (* Register Y contains the received byte. *)

    read_state bench
      ~sel:State_selector.y
  in

  (* --- End the SPI transaction --- *)

  (* The host ends the transaction by raising CS.
     Preserve the remaining GPIO output bits. *)

  let deselect_flash () =
    stop bench;

    let gpio =
      read_state bench ~sel:State_selector.uo_out
    in

    write_state bench
      ~sel:State_selector.uo_out
      ~data:(gpio lor (1 lsl pins.cs));

    [%test_result: int]
      (read_uo_pin bench pins.cs)
      ~expect:1
  in

  (* --- Read the flash JEDEC identification --- *)

  let read_id () =

    (* Send the READ JEDEC ID command. *)

    let command_reply =
      exchange 0x9F
    in

    (* Send three dummy bytes to receive the ID. *)

    let id =
      List.init 3 ~f:(fun _ -> 0)
      |> List.map ~f:exchange
    in

    [%test_result: int]
      command_reply
      ~expect:0;

    [%test_result: int list]
      id
      ~expect:[ 0xEF; 0x40; 0x18 ];

    deselect_flash ()
  in

  (* The second transaction only works if CS really
     ended the first one.

     The program must not require reloading between
     transactions. *)

  read_id ();
  read_id ()
;;

(* ========================================================= *)
(* Physical SPI master integration tests                     *)
(* ========================================================= *)

(* Basic functionality without an external response delay. *)

let%test_unit "top: SPI master reads a flash chip ID" =
  check_spi_flash_exn ~answer_clocks:0
;;

(* At 40 MHz, three clocks correspond to 75 ns.

   This exercises the peripheral response latency and
   the physical input synchronizers. *)

let%test_unit "top: SPI master tolerates delayed MISO" =
  check_spi_flash_exn ~answer_clocks:3
;;

(* At 40 MHz, four clocks correspond to 100 ns.

   With SCLK = 5 MHz, this is an entire half-period.

   This deliberately stresses late MISO sampling beyond
   normal mode-0 setup-time expectations. *)

let%test_unit "top: SPI master late MISO sampling stress test" =
  check_spi_flash_exn ~answer_clocks:4
;;
