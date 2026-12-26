open! Core 
open! Hardcaml
open Silverfox

module Sim =
  Cyclesim.With_interface 
  (Host_controller.I) 
  (Host_controller.O)

let create_sim () =
  let scope = Scope.create ~flatten_design:true () in
  Sim.create (Host_controller.create scope)
;;

let get_int signal =
  Bits.to_unsigned_int !signal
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

(* Action and the HOLD value during its pulse cycle. *)
type event = action * int
[@@deriving compare, sexp]

type bench =
  { inputs : Bits.t ref Host_controller.I.t
  ; outputs : Bits.t ref Host_controller.O.t 
  ; step : unit -> unit
  ; events : event list ref
  }


(* --- Testbench setup --- *)

let create_bench () =
  let sim = create_sim () in
  let inputs = Cyclesim.inputs sim in
  let outputs = Cyclesim.outputs sim in

  let events = ref [] in

  (* Advance one core clock and record every action pulse. *)
  let step () =
    Cyclesim.cycle sim;

    let hold = get_int outputs.hold in

    let record_if signal action =
      if get_int signal = 1
      then  events := (action, hold) :: !events
    in

    record_if outputs.prog_we
      (`Prog_we (get_int outputs.prog_addr, get_int outputs.prog_data));

    record_if outputs.state_we
      (`State_we (get_int outputs.state_sel, get_int outputs.state_data));

    record_if outputs.cpu_reset `Cpu_reset;
    record_if outputs.resume `Resume
  in

  (* Fake SPI slave inputs. *)
  inputs.byte_valid := Bits.gnd;
  inputs.byte_index := Bits.zero 3;
  inputs.byte_in := Bits.zero 8;
  inputs.byte_count := Bits.zero 3;

  (* Fake CPU status. *)
  set_int inputs.pc ~width:Isa.Arch.pc_width 0x2A;
  set_int inputs.halt_status ~width:2 0b01;

  (* Fake architectural state. *)
  set_int inputs.x ~width:8 0x11;
  set_int inputs.y ~width:8 0x22;
  set_int inputs.c ~width:8 0x33;

  set_int inputs.pins_out ~width:8 0x44;
  set_int inputs.pins_oe ~width:8 0x55;
  set_int inputs.uo_out ~width:8 0x66;

  (* Fake program-memory read port. *)
  set_int inputs.prog_read_data ~width:16 0xBEEF;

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

let expect_frame bench bytes ~result ~response ~events ~hold =
  [%test_result: int * int * event list]
    (send_frame bench bytes)
    ~expect:(result, response, events);

  [%test_result: int]
    (get_int bench.outputs.hold)
    ~expect:hold
;;

(* --- Reset and STATUS tests --- *)

let%test_unit "host controller resets with HOLD asserted" =
  let bench = create_bench () in

  [%test_result: int] (get_int bench.outputs.hold) ~expect:1;

  [%test_result: event list] (recorded_events bench) ~expect:[];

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

  [%test_result: int] (get_int bench.outputs.prog_addr) ~expect:17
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
  let hold_before = get_int bench.outputs.hold in

  expect_frame bench bytes 
    ~result
    ~response:0
    ~events:[]
    ~hold:hold_before
;;

let%test_unit "unknown commands return result 0x01" =
  let bench = create_bench () in

  List.iter [ 0x04; 0x12; 0xFF ] ~f:(fun command ->
    expect_rejected bench
      [ command; 0; 0; 0 ]
      0x01)
;;

let%test_unit "invalid addresses return result 0x02" =
  let bench = create_bench () in

  List.iter 
    [ [ 0x10; 64; 0x12; 0x34 ]  (* WRITE_INSTR *)
    ; [ 0x11; 64; 0; 0 ]        (* READ_INSTR *)
    ; [ 0x20; 6; 0; 0 ]         (* READ_STATE *)
    ; [ 0x21; 6; 0; 0xA5 ]      (* WRITE_STATE *)

    (* Addresses that would become valid if truncated too early. *)
    ; [ 0x10; 0x80; 0; 0 ]
    ; [ 0x20; 0x08; 0; 0 ]
    ]
    ~f:(fun bytes ->
      expect_rejected bench bytes 0x02)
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
    [ 0x20; 9; 0; 1 ]
    0x02
;;

let%test_unit "invalid reserved fields take precedence over HOLD" =
  let bench = create_bench () in

  expect_frame bench 
    [ 0x03; 0; 0; 0 ]
    ~result:0x00
    ~response:0
    ~events:[ (`Resume, 1) ]
    ~hold:0;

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
    [ 0x10; 64; 0x12; 0x34 ]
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
  [%test_result: int] (get_int bench.outputs.hold) ~expect:0;

  [%test_result: event list] (recorded_events bench) ~expect:[];

  (* Byte 3 completes RESTART. *)
  drive_byte bench ~index:3 0;

  (* The registered reset pulse and HOLD must now be high *)
  [%test_result: int] (get_int bench.outputs.cpu_reset) ~expect:1;

  [%test_result: event list] (recorded_events bench) ~expect:[ (`Cpu_reset, 1) ];

  (* On the next edge, the CPU would reset and HOLD is released. *)
  bench.step ();

  [%test_result: int] (get_int bench.outputs.cpu_reset) ~expect:0;

  [%test_result: int] (get_int bench.outputs.hold) ~expect:0;
  
  step_n bench 8;

  [%test_result: int * int] (read_response bench) ~expect:(0x00, 0);

  (* Exactly one reset pulse. *)
  [%test_result: event list] (recorded_events bench) ~expect:[ (`Cpu_reset, 1) ]
;;

let%test_unit "RESUME releases HOLD after the resume pulse" =
  let bench = create_bench () in

  start_frame bench;

  send_byte bench ~index:0 0x03;
  send_byte bench ~index:1 0;
  send_byte bench ~index:2 0;

  [%test_result: int] (get_int bench.outputs.hold) ~expect:1;

  [%test_result: event list] (recorded_events bench) ~expect:[];

  (* Complete the RESUME request. *)
  drive_byte bench ~index:3 0;

  [%test_result: int] (get_int bench.outputs.resume) ~expect:1;

  [%test_result: event list] (recorded_events bench) ~expect:[ (`Resume, 1) ];

  (* Consume RESUME and release HOLD. *)
  bench.step ();

  [%test_result: int] (get_int bench.outputs.hold) ~expect:0;

  step_n bench 8;

  [%test_result: int * int] (read_response bench) ~expect:(0x00, 0);

  [%test_result: event list] (recorded_events bench) ~expect:[ (`Resume, 1) ]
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

  [%test_result: int] (get_int bench.outputs.hold) ~expect:1;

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

  (* Change the fake CPU state after command execution. *)
  set_int bench.inputs.pc ~width:Isa.Arch.pc_width 0x3F;
  set_int bench.inputs.halt_status ~width:2 0b10;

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
  set_int bench.inputs.x ~width:8 0xFF;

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
