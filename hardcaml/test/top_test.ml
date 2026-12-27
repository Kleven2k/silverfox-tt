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

let reset_dut bench ~cs_n =
  bench.inputs.rst_n := Bits.gnd;

  drive_pins bench ~cs_n ~sclk:0 ~mosi:0;

  cycle_n bench 8;

  bench.inputs.rst_n := Bits.vdd;

  (* Allow the synchronizers to settle. *)
  cycle_n bench 8
;;

let create_bench ?(half_period = 8) () =
  let scope = Scope.create ~flatten_design:true () in

  let sim = Sim.create (Top.create scope) in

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
end

module Result_code = struct
  let ok = 0x00
  let unknown_command = 0x01
end

module State_selector = struct
  let x = 0
  let uo_out = 5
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

(* --- Execution control --- *)

let stop bench =
  command_ok bench 
    ~cmd:Command.stop
    ~addr:0
    ~data:0
;;

let restart bench =
  command_ok bench
    ~cmd:Command.restart
    ~addr:0
    ~data:0
;;

let resume bench =
  command_ok bench
    ~cmd:Command.resume
    ~addr:0
    ~data:0
;;

(* --- Program memory access --- *)

let write_instruction bench ~addr instruction =
  command_ok bench
    ~cmd:Command.write_instr
    ~addr
    ~data:(Isa.Instruction.encode instruction)
;;

let read_instruction bench ~addr =
  let result, word =
    command bench
      ~cmd:Command.read_instr
      ~addr
      ~data:0
  in

  [%test_result: int] result ~expect:Result_code.ok;

  word 
;;

let load_program bench instructions =
  List.iteri instructions ~f:(fun addr instruction ->
    write_instruction bench ~addr instruction)
;;

let verify_program bench instructions =
  List.iteri instructions ~f:(fun addr instruction ->
    [%test_result: int] 
      (read_instruction bench ~addr)
      ~expect:(Isa.Instruction.encode instruction))
;;

(* --- Architectural state access --- *)

let write_state bench ~sel ~data =
  command_ok bench 
    ~cmd:Command.write_state 
    ~addr:sel
    ~data
;;

let read_state bench ~sel =
  let result, response =
    command bench
      ~cmd:Command.read_state
      ~addr:sel
      ~data:0
  in

  [%test_result: int] result ~expect:Result_code.ok;

  response
;;

(* --- Status ---- *)

let read_status bench =
  let result, response =
    command bench 
      ~cmd:Command.status 
      ~addr:0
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

let poll_halted ?(max_polls = 16) bench =
  let rec poll remaining =
    if remaining = 0
    then failwith "CPU did not halt";

    let status = read_status bench in

    match status_halt status with
    | 0b01 -> status
    | 0b00 -> poll (remaining - 1)
    | 0b10 -> raise_s [%message "CPU trapped on illegal instruction" (status : Int.Hex.t)]
    | _ -> raise_s [%message "Reserved CPU halt status" (status : Int.Hex.t)]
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