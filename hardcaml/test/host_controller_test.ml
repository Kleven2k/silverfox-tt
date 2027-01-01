open! Core 
open! Hardcaml
open Silverfox

module Sim =
  Cyclesim.With_interface 
  (Host_controller.I) 
  (Host_controller.O)

let create_sim ?(num_cores = Host_controller.max_cores) () =
  
  let scope = Scope.create ~flatten_design:true () in
  
  Sim.create (Host_controller.create ~num_cores scope)
;;

let get_int signal =
  Bits.to_unsigned_int !signal
;;

(* --- Per-core access helpers --- *)

let core_input (inputs : _ Host_controller.I.t) k =
  List.nth_exn inputs.cores k
;;

let core_output (outputs : _ Host_controller.O.t) k =
  List.nth_exn outputs.cores k
;;

let get_holds (outputs : _ Host_controller.O.t) =
  List.map outputs.cores ~f:(fun core ->
    get_int core.hold)
;;

let set_int signal ~width value =
  signal := Bits.of_unsigned_int ~width value 
;;

(* --- CPU action events --- *)

type action =
  [ `Prog_we of int * int
  | `State_we of int * int
  | `Cpu_reset
  | `Resume 
  ]
[@@deriving compare, sexp]

(* Core number, action, and HOLD during the pulse cycle. *)
type event = int * action * int
[@@deriving compare, sexp]

type bench =
  { inputs : Bits.t ref Host_controller.I.t
  ; outputs : Bits.t ref Host_controller.O.t 
  ; step : unit -> unit
  ; events : event list ref
  }


(* --- Testbench setup --- *)

let create_bench ?(num_cores = Host_controller.max_cores) () =
  let sim = create_sim ~num_cores () in
  let inputs = Cyclesim.inputs sim in
  let outputs = Cyclesim.outputs sim in

  let events = ref [] in

  (* Advance one core clock and record every action pulse. *)
  let step () =
    Cyclesim.cycle sim;

    List.iteri outputs.cores ~f:(fun k core ->
      let hold = get_int core.hold in
      
      let record_if signal action =
        if get_int signal = 1
        then events := (k, action, hold) :: !events
      in

      record_if core.prog_we
        (`Prog_we 
          (get_int core.prog_addr, 
           get_int core.prog_data));

      record_if core.state_we
        (`State_we 
          (get_int core.state_sel, 
           get_int core.state_data));

      record_if core.cpu_reset `Cpu_reset;

      record_if core.resume `Resume)
  in

  (* Fake SPI slave inputs. *)
  inputs.byte_valid := Bits.gnd;
  inputs.byte_index := Bits.zero 3;
  inputs.byte_in := Bits.zero 8;
  inputs.byte_count := Bits.zero 3;

  (* Fake CPU inputs for core 0. *)
  let core0_in = core_input inputs 0 in

  (* Fake CPU status. *)

  set_int core0_in.pc ~width:Isa.Arch.pc_width 0x2A;
  set_int core0_in.halt_status ~width:2 0b01;

  (* Fake architectural state. *)
  
  set_int core0_in.y ~width:8 0x22;
  set_int core0_in.x ~width:8 0x11;
  set_int core0_in.c ~width:8 0x33;

  set_int core0_in.pins_out ~width:8 0x44;
  set_int core0_in.pins_oe ~width:8 0x55;
  set_int core0_in.uo_out ~width:8 0x66;

  (* Fake program-memory read port. *)
  set_int core0_in.prog_read_data ~width:16 0xBEEF;

  (* Fake architectural state for cores 1..3.
  
     Distinct values allow us to detect incorrect
     core selection in read responses.
  *)

  let fake_words =
    [| 0xBEEF; 0x1234; 0x5678; 0x9ABC |]
  in

  for k = 1 to Host_controller.max_cores - 1 do 
    let core = core_input inputs k in

    let base = 0x70 + ((k - 1) * 0x10) in

    set_int core.pc
      ~width:Isa.Arch.pc_width
      (0x10 + k - 1);

    set_int core.halt_status 
      ~width:2
      (match k with
       | 1 -> 0b00
       | 2 -> 0b10
       | _ -> 0b01);

    set_int core.x ~width:8 (base + 1);
    set_int core.y ~width:8 (base + 2);
    set_int core.c ~width:8 (base + 3);

    set_int core.pins_out ~width:8 (base + 4);
    set_int core.pins_oe ~width:8 (base + 5);
    set_int core.uo_out ~width:8 (base + 6);

    set_int core.prog_read_data
      ~width:16
      fake_words.(k)
  done;

  (* Reset the host controller. *)
  inputs.reset := Bits.vdd;
  Cyclesim.cycle sim;
  inputs.reset := Bits.gnd;

  step ();

  { inputs
  ; outputs
  ; step
  ; events
  }
;;

(* --- Simulation helpers --- *)

let step_n bench n =
  for _ = 1 to n do
    bench.step ()
  done
;;

let recorded_events bench =
  List.rev !(bench.events)
;;

let start_frame bench =
  bench.events := [];

  bench.inputs.byte_valid := Bits.gnd;
  set_int bench.inputs.byte_count ~width:3 0;

  bench.step ()
;;

(* Present one byte_valid pulse and advance one clock. *)
let drive_byte bench ~index byte =
  set_int bench.inputs.byte_index ~width:3 index;
  set_int bench.inputs.byte_in ~width:8 byte;

  (* The SPI slave increments byte_count when a byte arrives. *)
  set_int bench.inputs.byte_count ~width:3 (index + 1);

  bench.inputs.byte_valid := Bits.vdd;

  bench.step ();

  bench.inputs.byte_valid := Bits.gnd
;;

(* Present a byte and allow the registered actions to settle. *)
let send_byte bench ~index byte =
  drive_byte bench ~index byte;

  step_n bench 8
;;

let read_slot bench slot =
  set_int bench.inputs.byte_count ~width:3 slot;

  bench.step ();

  get_int bench.outputs.tx_byte
;;

let read_response bench =
  let result = read_slot bench 4 in
  let response_high = read_slot bench 5 in
  let response_low = read_slot bench 6 in

  let response =
    (response_high lsl 8) lor response_low
  in

  result, response
;;

let send_frame bench bytes =
  if List.length bytes <> 4
    then invalid_arg "send_frame: expected four request bytes";

  start_frame bench;

  List.iteri bytes ~f:(fun index byte ->
    send_byte bench ~index byte);

  let result, response = read_response bench in

  result, response, recorded_events bench
;;

(* Attach a core number to the expected action events.

   Defaults to core 0 for the existing single-core tests.
*)

let on_core ?(core = 0) events =
  List.map events ~f:(fun (action, hold) ->
    core, action, hold)
;;

let expect_frame 
  ?(core = 0)
  bench 
  bytes 
  ~result 
  ~response 
  ~events 
  ~hold 
  =
  [%test_result: int * int * event list]
    (send_frame bench bytes)
    ~expect:(result, response, on_core ~core events);

  [%test_result: int]
    (get_int (core_output bench.outputs core).hold)
    ~expect:hold
;;

let expect_holds bench expected =
  [%test_result: int list]
    (get_holds bench.outputs)
    ~expect:expected
;;

(* --- Reset and STATUS tests --- *)

let%test_unit "host controller resets with HOLD asserted" =
  let bench = create_bench () in

  [%test_result: int] 
    (get_int (core_output bench.outputs 0).hold) 
    ~expect:1;

  [%test_result: event list] 
    (recorded_events bench) 
    ~expect:[];

  expect_frame bench 
    [0x00; 0; 0; 0 ]
    ~result:0x00
    ~response:0x2A05
    ~events:[]
    ~hold:1
;;

(* --- Successful command tests --- *)

let%test_unit "STOP asserts HOLD" =
  let bench = create_bench () in

  (* Rlease HOLD first. *)
  expect_frame bench 
    [0x03; 0; 0; 0 ]
    ~result:0x00
    ~response:0
    ~events:[ (`Resume, 1) ]
    ~hold:0;

  (* STOP must assert HOLD without resetting the CPU. *)
  expect_frame bench 
    [ 0x01; 0; 0;0 ]
    ~result:0x00
    ~response:0
    ~events:[]
    ~hold:1
;;

let%test_unit "RESTART pulses cpu_reset and releases HOLD" =
  let bench = create_bench () in

  expect_frame bench
    [ 0x02; 0; 0; 0 ]
    ~result:0x00
    ~response:0
    ~events:[ (`Cpu_reset, 1) ]
    ~hold:0
;;

let%test_unit "RESUME pulses resume and releases HOLD" =
  let bench = create_bench () in

  expect_frame bench 
    [ 0x03; 0; 0; 0 ]
    ~result:0x00
    ~response:0
    ~events:[ (`Resume, 1) ]
    ~hold:0
;;

let%test_unit "WRITE_INSTR pulses prog_We with address and data" =
  let bench = create_bench () in

  expect_frame bench 
    [ 0x10; 5; 0x12; 0x34 ]
    ~result:0x00
    ~response:0
    ~events:[ (`Prog_we (5, 0x1234), 1) ]
    ~hold:1
;;

let%test_unit "WRITE_INSTR accepts the highest program address" =
  let bench = create_bench () in

  expect_frame bench
    [ 0x10; 63; 0xAB; 0xCD ]
    ~result:0x00
    ~response:0
    ~events:[ (`Prog_we (63, 0xABCD), 1) ]
    ~hold:1
;;

let%test_unit "READ_INSTR returns the CPU program-memory word" =
  let bench = create_bench () in

  expect_frame bench
    [ 0x11; 17; 0; 0 ]
    ~result:0x00
    ~response:0xBEEF
    ~events:[]
    ~hold:1;

  [%test_result: int] (get_int (core_output bench.outputs 0).prog_addr) ~expect:17
;;

let%test_unit "READ_STATE returns every architectural register" =
  let bench = create_bench () in

  let values =
    [ 0x11
    ; 0x22
    ; 0x33
    ; 0x44
    ; 0x55
    ; 0x66
    ]
  in

  List.iteri values ~f:(fun selector value ->
    expect_frame bench
      [ 0x20; selector; 0; 0 ]
      ~result:0x00
      ~response:value
      ~events:[]
      ~hold:1)
;;

let%test_unit "WRITE_STATE pulses state_we with selector and data" =
  let bench = create_bench () in

  List.iter (List.init 6 ~f:Fn.id) ~f:(fun selector ->
    let value = 0xA0 + selector in
    
    expect_frame bench
      [ 0x21; selector; 0; value ]
      ~result:0x00
      ~response:0
      ~events:[ (`State_we (selector, value), 1) ]
      ~hold:1)
;;

let%test_unit "STATUS and READ_STATE are allowed while running" =
  let bench = create_bench () in

  expect_frame bench
    [ 0x03; 0; 0; 0 ]
    ~result:0x00
    ~response:0
    ~events:[ (`Resume, 1) ]
    ~hold:0;

  expect_frame bench
    [ 0x00; 0; 0; 0 ]
    ~result:0x00
    ~response:0x2A01
    ~events:[]
    ~hold:0;

  expect_frame bench
    [ 0x20; 2; 0; 0 ]
    ~result:0x00
    ~response:0x0033
    ~events:[]
    ~hold:0
;;

(* --- Rejected command tests --- *)

let expect_rejected bench bytes result =
  let holds_before =
    get_holds bench.outputs
  in

  let owners_before =
    ( get_int bench.outputs.uo_owners
    , get_int bench.outputs.uio_owners
    )
  in

  (* Check result, response and absence of action pulses. *)

  [%test_result: int * int * event list]
    (send_frame bench bytes)
    ~expect:(result, 0, []);

  (* All HOLD registers must remain unchanged. *)

  [%test_result: int list]
    (get_holds bench.outputs)
    ~expect:holds_before;

  (* Ownership registers must remain unchanged. *)

  [%test_result: int * int]
    ( get_int bench.outputs.uo_owners
    , get_int bench.outputs.uio_owners
    )
    ~expect:owners_before
;;

let%test_unit "unknown commands return result 0x01" =
  let bench = create_bench () in

  List.iter [ 0x04; 0x12; 0xFF ] ~f:(fun command ->
    expect_rejected bench
      [ command; 0; 0; 0 ]
      0x01)
;;

let%test_unit "invalid addresses return result 0x02" =
  let bench = create_bench ~num_cores:2 () in

  (* Cores 2 and 3 do not exist in this configuration.
  
     Exercise every core-addressed command.
  *)

  List.iter [ 2; 3 ] ~f:(fun core ->
    let address = core lsl 6 in
    
    List.iter
      [ 0x00  (* STATUS *)
      ; 0x01  (* STOP *)
      ; 0x02  (* RESTART *)
      ; 0x03  (* RESUME *)
      ; 0x10  (* WRITE_INSTR *)
      ; 0x11  (* READ_INSTR *)
      ; 0x20  (* READ_STATE *)
      ; 0x21  (* WRITE_STATE *)
      ]
      ~f:(fun command ->
        expect_rejected bench
          [ command; address; 0; 0 ]
          0x02));

  (* State selectors 6 and 7 remain invalid. *)

  List.iter [ 6; 7 ] ~f:(fun selector ->
    
    expect_rejected bench
      [ 0x20; selector; 0; 0 ]
      0x02;
      
    expect_rejected bench
      [ 0x21; selector; 0; 0xA5 ]
      0x02)
;;

let%test_unit "nonzero reserved fields return result 0x04" =
  let bench = create_bench () in

  List.iter
    [ [ 0x00; 0; 0; 1 ]     (* STATUS: data *)
    ; [ 0x01; 1; 0; 0 ]     (* STOP: address *)
    ; [ 0x02; 0; 1; 0 ]     (* RESTART: data *)
    ; [ 0x03; 1; 0; 0 ]     (* RESUME: address *)

    ; [ 0x11; 5; 0; 1 ]     (* READ_INSTR: data *)
    ; [ 0x20; 2; 0; 1 ]     (* READ_STATE: data *)

    ; [ 0x21; 0; 1; 0xA5 ]  (* WRITE_STATE: data high *)

    (* State access: reserved address bits [5:3]. *)
    ; [ 0x20; 0x08; 0; 0 ]     (* READ_STATE *)
    ; [ 0x21; 0x08; 0; 0xA5 ]  (* WRITE_STATE *)

    (* Control command: core 2, nonzero lower address bits. *)
    ; [ 0x00; 0x81; 0; 0 ]
    ]
    ~f:(fun bytes ->
      expect_rejected bench bytes 0x04)
;;

let%test_unit "commands requiring HOLD return result 0x03 while running" =
  let bench = create_bench () in

  (* Releaase HOLD. *)
  expect_frame bench
    [ 0x03; 0; 0; 0 ]
    ~result:0x00
    ~response:0
    ~events:[ (`Resume, 1) ]
    ~hold:0;

  List.iter
    [ [ 0x10; 5; 0x12; 0x34 ] (* WRITE_INSTR *)
    ; [ 0x11; 5; 0; 0 ]       (* READ_INSTR *)
    ; [ 0x21; 0; 0; 0xA5 ]    (* WRITE_STATE *)
    ; [ 0x03; 0; 0; 0 ]       (* RESUME *)
    ]
    ~f:(fun bytes ->
      expect_rejected bench bytes 0x03)
;;

let%test_unit "rejected STOP does not assert HOLD" =
  let bench = create_bench () in

  expect_frame bench 
    [ 0x03; 0; 0; 0 ]
    ~result:0x00
    ~response:0
    ~events:[ (`Resume, 1) ]
    ~hold:0;

  expect_rejected bench
    [ 0x01; 1; 0; 0 ]
    0x04
;;

(* --- Validation priority tests --- *)

let%test_unit "unknown command takes precedence over invalid fields" =
  let bench = create_bench () in

  expect_rejected bench
    [ 0xFF; 200; 0xFF; 0xFF ]
    0x01
;;

let%test_unit "invalid address takes precedence over reserved fields" =
  let bench = create_bench () in

  expect_rejected bench
    [ 0x20; 0x0E; 0; 1 ]
    0x02
;;

let%test_unit "invalid reserved fields take precedence over HOLD" =
  let bench = create_bench () in

  (* Release HOLD on core 0. *)

  expect_frame bench 
    [ 0x03; 0; 0; 0 ]
    ~result:0x00
    ~response:0
    ~events:[ (`Resume, 1) ]
    ~hold:0;

  (* WRITE_STATE has an invalid selector and
     the addressed core is not held.
     
     Invalid address must take precedence.
  *)

  expect_rejected bench
    [ 0x21; 0; 1; 0xA5 ]
    0x04
;;

let%test_unit "invalid address takes precedence over HOLD" =
  let bench = create_bench () in

  expect_frame bench 
    [ 0x03; 0; 0; 0 ]
    ~result:0x00
    ~response:0
    ~events:[ (`Resume, 1) ]
    ~hold:0;

  expect_rejected bench
    [ 0x21; 6; 0; 0xA5 ]
    0x02
;;

(* --- Execution-control timing tests --- *)

let%test_unit "RESTART while running holds CPU during reset pulse" =
  let bench = create_bench () in

  (* Start with HOLD released. *)
  expect_frame bench 
    [ 0x03; 0; 0; 0 ]
    ~result:0x00
    ~response:0
    ~events:[ (`Resume, 1) ]
    ~hold:0;

  start_frame bench;

  send_byte bench ~index:0 0x02;
  send_byte bench ~index:1 0;
  send_byte bench ~index:2 0;

  (* Nothing has executed yet. *)
  [%test_result: int] (get_int (core_output bench.outputs 0).hold) ~expect:0;

  [%test_result: event list] (recorded_events bench) ~expect:[];

  (* Byte 3 completes RESTART. *)
  drive_byte bench ~index:3 0;

  (* The registered reset pulse and HOLD must now be high *)
  [%test_result: int] 
    (get_int 
      (core_output bench.outputs 0).cpu_reset) 
      ~expect:1;

  [%test_result: event list] 
    (recorded_events bench) 
    ~expect:[ (0, `Cpu_reset, 1) ];

  (* On the next edge, the CPU would reset and HOLD is released. *)
  bench.step ();

  [%test_result: int] 
    (get_int 
      (core_output bench.outputs 0).cpu_reset) 
      ~expect:0;

  [%test_result: int] 
    (get_int 
      (core_output bench.outputs 0).hold) 
      ~expect:0;
  
  step_n bench 8;

  [%test_result: int * int] 
    (read_response bench) 
    ~expect:(0x00, 0);

  (* Exactly one reset pulse. *)
  [%test_result: event list] 
    (recorded_events bench) 
    ~expect:[ (0, `Cpu_reset, 1) ]
;;

let%test_unit "RESUME releases HOLD after the resume pulse" =
  let bench = create_bench () in

  start_frame bench;

  send_byte bench ~index:0 0x03;
  send_byte bench ~index:1 0;
  send_byte bench ~index:2 0;

  [%test_result: int] 
    (get_int 
      (core_output bench.outputs 0).hold) 
      ~expect:1;

  [%test_result: event list] 
    (recorded_events bench) 
    ~expect:[];

  (* Complete the RESUME request. *)
  drive_byte bench ~index:3 0;

  [%test_result: int] 
    (get_int 
      (core_output bench.outputs 0).resume) 
      ~expect:1;

  [%test_result: event list] 
    (recorded_events bench) 
    ~expect:[ (0, `Resume, 1) ];

  (* Consume RESUME and release HOLD. *)
  bench.step ();

  [%test_result: int] 
    (get_int 
      (core_output bench.outputs 0).hold) 
      ~expect:0;

  step_n bench 8;

  [%test_result: int * int] 
    (read_response bench) 
    ~expect:(0x00, 0);

  [%test_result: event list] 
    (recorded_events bench) 
    ~expect:[ (0, `Resume, 1) ]
;;

(* --- Partial request tests --- *)

let%test_unit "partial request does not execute and next frame works" =
  let bench = create_bench () in

  start_frame bench;

  (* Begin WRITE_INSTR but omit byte 3. *)
  send_byte bench ~index:0 0x10;
  send_byte bench ~index:1 5;
  send_byte bench ~index:2 0xAB;

  step_n bench 20;

  (* The incomplete request must have no side effects. *)
  [%test_result: event list] (recorded_events bench) ~expect:[];

  [%test_result: int] (get_int (core_output bench.outputs 0).hold) ~expect:1;

  (* Start a different, complete request.
     The partial request's address and data must be overwritten. *)
  expect_frame bench
    [ 0x10; 17; 0x12; 0x34 ]
    ~result:0x00
    ~response:0
    ~events:[ (`Prog_we (17, 0x1234), 1) ]
    ~hold:1
;;

(* --- Response snapshot tests --- *)

let%test_unit "STATUS response remains stable after execution" =
  let bench = create_bench () in

  start_frame bench;

  List.iteri [ 0x00; 0; 0; 0 ] ~f:(fun index byte ->
    send_byte bench ~index byte);

  let core0_in = core_input bench.inputs 0 in

  (* Change the fake CPU state after command execution. *)
  set_int core0_in.pc ~width:Isa.Arch.pc_width 0x3F;
  set_int core0_in.halt_status ~width:2 0b10;

  step_n bench 8;

  (* Return the old snapshot, not the current CPU state. *)
  [%test_result: int * int] (read_response bench) ~expect:(0x00, 0x2A05);

  [%test_result: event list] (recorded_events bench) ~expect:[];

  (* A new STATUS request must capture the new values. *)
  expect_frame bench
    [ 0x00; 0; 0; 0 ]
    ~result:0x00
    ~response:0x3F06
    ~events:[]
    ~hold:1
;;

let%test_unit "READ_STATE response remains stable after execution" =
  let bench = create_bench () in

  start_frame bench;

  List.iteri [ 0x20; 0; 0; 0 ] ~f:(fun index byte ->
    send_byte bench ~index byte);

  (* X was 0x11 when the command executed. *)
  set_int (core_input bench.inputs 0).x ~width:8 0xFF;

  step_n bench 8;

  [%test_result: int * int] (read_response bench) ~expect:(0x00, 0x0011);

  (* A subsequent request sees the updated X. *)
  expect_frame bench
    [ 0x20; 0; 0; 0 ]
    ~result:0x00
    ~response:0x00FF
    ~events:[]
    ~hold:1
;;

let%test_unit "unused SPI transmit slots return zero" =
  let bench = create_bench () in

  (* Capture a nonzero response first. *)
  expect_frame bench
    [ 0x00; 0; 0; 0 ]
    ~result:0x00
    ~response:0x2A05
    ~events:[]
    ~hold:1;

  List.iter [ 0; 1; 2; 3; 7 ] ~f:(fun slot ->
    [%test_result: int] (read_slot bench slot) ~expect:0)
;;

(* ==================================================== *)
(* Multicore tests                                      *)
(* ==================================================== *)

let%test_unit "multicore: reset holds all cores and clears ownership" =
  let bench = create_bench () in

  expect_holds bench [ 1; 1; 1; 1 ];

  [%test_result: int]
    (get_int bench.outputs.uo_owners)
    ~expect:0;

  [%test_result: int]
    (get_int bench.outputs.uio_owners)
     ~expect:0;

  [%test_result: event list]
    (recorded_events bench)
    ~expect:[]
;;

let%test_unit "multicore: independent execution and programming" =
  let bench = create_bench () in

  expect_holds bench [ 1; 1; 1; 1 ];

  (* Start core 0. *)

  expect_frame ~core:0 bench
    [ 0x02; 0x00; 0; 0 ]
    ~result:0x00
    ~response:0
    ~events:[ (`Cpu_reset, 1) ]
    ~hold:0;

  expect_holds bench [ 0; 1; 1; 1 ];

  (* Program core 2 while core 0 is running.
     
     Address 0x85 = core 2, instruction address 5.
  *)

  expect_frame ~core:2 bench
    [ 0x10; 0x85; 0xBE; 0xEF ]
    ~result:0x00
    ~response:0
    ~events:[ (`Prog_we (5, 0xBEEF), 1) ]
    ~hold:1;

  expect_holds bench [ 0; 1; 1; 1 ];

  (* Start core 2 without disturbing core 0. *)

  expect_frame ~core:2 bench
    [ 0x02; 0x80; 0; 0 ]
    ~result:0x00
    ~response:0
    ~events:[ (`Cpu_reset, 1) ]
    ~hold:0;

  expect_holds bench [ 0; 1; 0; 1 ];

  (* Stop only core 2. *)

  expect_frame ~core:2 bench
    [ 0x01; 0x80; 0; 0 ]
    ~result:0x00
    ~response:0
    ~events:[]
    ~hold:1;

  expect_holds bench [ 0; 1; 1; 1 ];

  (* Write X on core 2. *)

  expect_frame ~core:2 bench
    [ 0x21; 0x80; 0; 0xA5 ]
    ~result:0x00
    ~response:0
    ~events:[ (`State_we (0, 0xA5), 1) ]
    ~hold:1;

  expect_holds bench [ 0; 1; 1; 1 ];

  (* Resume core 2. *)

  expect_frame ~core:2 bench
    [ 0x03; 0x80; 0; 0 ]
    ~result:0x00
    ~response:0
    ~events:[ (`Resume, 1) ]
    ~hold:0;

  expect_holds bench [ 0; 1; 0; 1 ];

  (* Stop core 0 while core 2 continues running. *)

  expect_frame ~core:0 bench
    [ 0x01; 0x00; 0; 0 ]
    ~result:0x00
    ~response:0
    ~events:[]
    ~hold:1;

  expect_holds bench [ 1; 1; 0; 1 ];

  (* Core 0 is held, but core 2 is running.
  
     Validation must examine the addressed core's HOLD,
     not core 0's HOLD.
  *)

  List.iter
    [ [ 0x10; 0x85; 0x12; 0x34 ]
    ; [ 0x11; 0x85; 0; 0 ]
    ; [ 0x21; 0x80; 0; 0xA5 ]
    ; [ 0x03; 0x80; 0; 0 ]
    ]
    ~f:(fun bytes ->
      expect_rejected bench bytes 0x03)
;;

let%test_unit "multicore: STATUS returns addressed core status" =
  let bench = create_bench () in

  (* Initially, every core is held. *)

  let expected =
    [ 0x2A05
    ; 0x1004
    ; 0x1106
    ; 0x1205
    ]
  in

  List.iteri expected ~f:(fun core response ->
    expect_frame ~core bench
      [ 0x00; core lsl 6; 0; 0 ]
      ~result:0x00
      ~response
      ~events:[]
      ~hold:1);

  (* Release HOLD on cores 1 and 3. *)

  expect_frame ~core:1 bench
    [ 0x02; 0x40; 0; 0 ]
    ~result:0x00
    ~response:0
    ~events:[ (`Cpu_reset, 1) ]
    ~hold:0;

  expect_frame ~core:3 bench
    [ 0x03; 0xC0; 0; 0 ]
    ~result:0x00
    ~response:0
    ~events:[ (`Resume, 1) ]
    ~hold:0;

  expect_holds bench [ 1; 0; 1; 0 ];

  (* STATUS must now report the individual HOLD values. *)

  let expected =
    [ (0x2A05, 1)
    ; (0x1000, 0)
    ; (0x1106, 1)
    ; (0x1201, 0)
    ]
  in

  List.iteri expected ~f:(fun core (response, hold) ->
    expect_frame ~core bench
      [ 0x00; core lsl 6; 0; 0 ]
      ~result:0x00
      ~response
      ~events:[]
      ~hold);

  expect_holds bench [ 1; 0; 1; 0 ]
;;

let%test_unit "multicore: READ_STATE selects correct core and register" =
  let bench = create_bench () in

  (* READ_STATE is also legal while a core is running. *)

  expect_frame ~core:2 bench
    [ 0x02; 0x80; 0; 0 ]
    ~result:0x00
    ~response:0
    ~events:[ (`Cpu_reset, 1) ]
    ~hold:0;

  let expected =
    [ [ 0x11; 0x22; 0x33; 0x44; 0x55; 0x66 ]
    ; [ 0x71; 0x72; 0x73; 0x74; 0x75; 0x76 ]
    ; [ 0x81; 0x82; 0x83; 0x84; 0x85; 0x86 ]
    ; [ 0x91; 0x92; 0x93; 0x94; 0x95; 0x96 ]
    ]
  in

  List.iteri expected ~f:(fun core values ->
    
    let hold =
      if core = 2 then 0 else 1
    in
    
    List.iteri values ~f:(fun selector response ->
      
      let address =
        (core lsl 6) lor selector
      in
      
      expect_frame ~core bench
        [ 0x20; address; 0; 0 ]
        ~result:0x00
        ~response
        ~events:[]
        ~hold));

  expect_holds bench [ 1; 1; 0; 1 ]
;;

let%test_unit "multicore: READ_INSTR selects correct core" =
  let bench = create_bench () in

  let expected =
    [ 0xBEEF
    ; 0x1234
    ; 0x5678
    ; 0x9ABC
    ]
  in

  List.iteri expected ~f:(fun core response ->
    
    (* Exercise lower, intermediate and upper addresses. *)
    
    List.iter [ 0; 17; 63 ] ~f:(fun word_addr ->
      
      let address =
        (core lsl 6) lor word_addr
      in
      
      expect_frame ~core bench
        [ 0x11; address; 0; 0 ]
        ~result:0x00
        ~response
        ~events:[]
        ~hold:1;
        
        (* The lower siz address bits are broadcast
           to every core. *)
           
        [%test_result: int list]
          (List.map bench.outputs.cores ~f:(fun out ->
            get_int out.prog_addr))
          ~expect:
            [ word_addr
            ; word_addr
            ; word_addr
            ; word_addr
            ]));
  expect_holds bench [ 1; 1; 1; 1 ]
;;

(* --- Ownership test helpers --- *)

let expect_owners bench ~uo ~uio =
  [%test_result: int * int]
    ( get_int bench.outputs.uo_owners
    , get_int bench.outputs.uio_owners
    )
    ~expect:(uo, uio)
;;

let write_owners_ok bench ~bank word =
  let holds_before = get_holds bench.outputs in

  [%test_result: int * int * event list]
    (send_frame bench
      [ 0x30
      ; bank
      ; (word lsr 8) land 0xFF
      ; word land 0xFF
      ])
    ~expect:(0x00, 0, []);
  
  expect_holds bench holds_before
;;

let expect_read_owners bench ~bank ~word =
  let holds_before = get_holds bench.outputs in

  let owners_before =
    ( get_int bench.outputs.uo_owners
    , get_int bench.outputs.uio_owners
    )
  in

  [%test_result: int * int * event list]
    (send_frame bench [ 0x31; bank; 0; 0 ])
    ~expect:(0x00, word, []);

  expect_holds bench holds_before;

  [%test_result: int * int]
    ( get_int bench.outputs.uo_owners
    , get_int bench.outputs.uio_owners
    )
    ~expect:owners_before
;;

(* ==================================================== *)
(* Ownership tests                                      *)
(* ==================================================== *)

let%test_unit "ownership: independent bank writes while cores run" =
  let bench = create_bench () in

  expect_owners bench ~uo:0 ~uio:0;

  (* Start all four cores. *)

  List.iter [ 0; 1; 2; 3 ] ~f:(fun core ->
    expect_frame ~core bench
      [ 0x02; core lsl 6; 0; 0 ]
      ~result:0x00
      ~response:0
      ~events:[ (`Cpu_reset, 1) ]
      ~hold:0);

  expect_holds bench [ 0; 0; 0; 0 ];

  (* Update UO ownership without modifying UIO. *)

  write_owners_ok bench ~bank:0 0xE4B1;

  expect_owners bench
    ~uo:0xE4B1
    ~uio:0;

  (* Update UIO ownership without modifying UO. *)

  write_owners_ok bench ~bank:1 0x1B72;

  expect_owners bench
    ~uo:0xE4B1
    ~uio:0x1B72;

  (* Read both ownership registers through the host. *)

  expect_read_owners bench ~bank:0 ~word:0xE4B1;
  expect_read_owners bench ~bank:1 ~word:0x1B72;

  (* Assign every UO pin to the highest valid core. *)

  write_owners_ok bench ~bank:0 0xFFFF;

  expect_owners bench
    ~uo:0xFFFF
    ~uio:0x1B72;

  expect_read_owners bench ~bank:0 ~word:0xFFFF;
  expect_read_owners bench ~bank:1 ~word:0x1B72;

  (* Ownership commands must not stop any core. *)

  expect_holds bench [ 0; 0; 0; 0 ]
;;

let%test_unit "ownership: invalid banks and reserved fields are rejected" =
  let bench = create_bench () in

  (* Establish nonzero ownership values so that accidental
     register modifications are visible. *)

  write_owners_ok bench ~bank:0 0xE4B1;
  write_owners_ok bench ~bank:1 0x1B72;

  (* Only bank addresses 0 and 1 are valid. *)

  List.iter [ 2; 3; 0x40; 0x80; 0xFF ] ~f:(fun bank ->

    expect_rejected bench
      [ 0x30; bank; 0x12; 0x34 ]
      0x02;

    expect_rejected bench
      [ 0x31; bank; 0; 0 ]
      0x02);

  (* READ_OWNERS requires a zero data word. *)

  List.iter [ 0; 1 ] ~f:(fun bank ->

    expect_rejected bench
      [ 0x31; bank; 0; 1 ]
      0x04;

    expect_rejected bench
      [ 0x31; bank; 1; 0 ]
      0x04);

  (* Invalid address takes precedence over reserved data. *)

  expect_rejected bench
    [ 0x31; 2; 0; 1 ]
    0x02;

  expect_owners bench
    ~uo:0xE4B1
    ~uio:0x1B72
;;

let%test_unit "ownership: nonexistent core assignments are rejected" =
  List.iter [ 1; 2; 3 ] ~f:(fun num_cores ->

    let bench =
      create_bench ~num_cores ()
    in

    (* Assign every pin to the highest existing core. *)

    let highest_valid_owner =
      num_cores - 1
    in

    let valid_word =
      highest_valid_owner * 0x5555
    in

    write_owners_ok bench ~bank:0 valid_word;
    write_owners_ok bench ~bank:1 valid_word;

    expect_read_owners bench
      ~bank:0
      ~word:valid_word;

    expect_read_owners bench
      ~bank:1
      ~word:valid_word;

    (* Every nonexistent owner must be rejected,
       regardless of its position in the word. *)

    for owner = num_cores to 3 do
      for pin = 0 to 7 do

        let word =
          owner lsl (2 * pin)
        in

        let data_high =
          (word lsr 8) land 0xFF
        in

        let data_low =
          word land 0xFF
        in

        List.iter [ 0; 1 ] ~f:(fun bank ->

          expect_rejected bench
            [ 0x30
            ; bank
            ; data_high
            ; data_low
            ]
            0x04)

      done
    done;

    expect_owners bench
      ~uo:valid_word
      ~uio:valid_word)
;;

let%test_unit "ownership: partial request does not modify ownership" =
  let bench = create_bench () in

  write_owners_ok bench ~bank:0 0xE4B1;
  write_owners_ok bench ~bank:1 0x1B72;

  start_frame bench;

  (* Begin WRITE_OWNERS, but omit the final request byte. *)

  send_byte bench ~index:0 0x30;
  send_byte bench ~index:1 0;
  send_byte bench ~index:2 0xFF;

  step_n bench 20;

  (* No command has been committed. *)

  expect_owners bench
    ~uo:0xE4B1
    ~uio:0x1B72;

  expect_holds bench [ 1; 1; 1; 1 ];

  [%test_result: event list]
    (recorded_events bench)
    ~expect:[];

  (* The following complete request must work normally. *)

  write_owners_ok bench ~bank:1 0xABCD;

  expect_owners bench
    ~uo:0xE4B1
    ~uio:0xABCD
;;

let%test_unit "ownership: global reset restores default ownership" =
  let bench = create_bench () in

  (* Modify both ownership registers. *)

  write_owners_ok bench ~bank:0 0xE4B1;
  write_owners_ok bench ~bank:1 0x1B72;

  (* Release HOLD on a core. *)

  expect_frame ~core:2 bench
    [ 0x02; 0x80; 0; 0 ]
    ~result:0x00
    ~response:0
    ~events:[ (`Cpu_reset, 1) ]
    ~hold:0;

  expect_holds bench [ 1; 1; 0; 1 ];

  (* Apply global reset. *)

  start_frame bench;

  bench.inputs.reset := Bits.vdd;
  bench.step ();

  bench.inputs.reset := Bits.gnd;
  bench.step ();

  (* Reset must restore all controller state. *)

  expect_holds bench [ 1; 1; 1; 1 ];

  expect_owners bench
    ~uo:0
    ~uio:0;

  [%test_result: event list]
    (recorded_events bench)
    ~expect:[];

  (* Verify the reset values through SPI responses too. *)

  expect_read_owners bench ~bank:0 ~word:0;
  expect_read_owners bench ~bank:1 ~word:0
;;