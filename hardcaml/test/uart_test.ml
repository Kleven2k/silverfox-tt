open! Core
open Silverfox

(* ========================================================= *)
(* Configuration tests                                       *)
(* ========================================================= *)

let expect_invalid_argument ~contains f =
  match f () with
  | exception Invalid_argument message ->
    if not (String.is_substring message ~substring:contains)
    then
      raise_s
        [%message
          "Unexpected argument error"
          (contains : string)
          (message : string)]

  | _ ->
    failwith "Expected Invalid_argument"
;;

let%test_unit "uart: bit period calculation" =
  List.iter
    [ (40_000_000, 115_200, 347)
    ; (40_000_000, 9_600, 4167)
    ; (40_000_000, 1_000_000, 40)

      (* Exact rounding boundaries. *)

    ; (7, 2, 4)
    ; (10, 3, 3)
    ; (11, 3, 4)
    ]
    ~f:(fun (clock_hz, baud, expected) ->
      [%test_result: int]
        (Uart.bit_cycles ~clock_hz ~baud)
        ~expect:expected)
;;

let%test_unit "uart: supported bit period boundaries" =
  [%test_result: int]
    (Uart.bit_cycles ~clock_hz:3 ~baud:1)
    ~expect:3;

  [%test_result: int]
    (Uart.bit_cycles ~clock_hz:8193 ~baud:1)
    ~expect:8193;

  (* Both boundary configurations must assemble successfully. *)

  List.iter [ 3; 8193 ] ~f:(fun bit ->
    let instructions =
      Uart.tx
        ~clock_hz:bit
        ~baud:1
        ~pin:0
      |> Asm.assemble
      |> Or_error.ok_exn
    in

    [%test_result: int]
      (List.length instructions)
      ~expect:11)
;;

let%test_unit "uart: unsupported bit periods are rejected" =
  List.iter [ 0; 1; 2; 8194 ] ~f:(fun bit ->

    expect_invalid_argument
      ~contains:"outside supported range"
      (fun () ->
        Uart.tx_frame ~bit ~pin:0));

  List.iter [ 2; 8194 ] ~f:(fun clock_hz ->

    expect_invalid_argument
      ~contains:"outside supported range"
      (fun () ->
        Uart.bit_cycles ~clock_hz ~baud:1))
;;

let%test_unit "uart: invalid clock and baud rate are rejected" =
  List.iter [ 0; -1 ] ~f:(fun clock_hz ->
    expect_invalid_argument
      ~contains:"clock_hz must be positive"
      (fun () ->
        Uart.bit_cycles ~clock_hz ~baud:115_200));

  List.iter [ 0; -1 ] ~f:(fun baud ->
    expect_invalid_argument
      ~contains:"baud must be positive"
      (fun () ->
        Uart.bit_cycles ~clock_hz:40_000_000 ~baud))
;;

let%test_unit "uart: invalid output pins are rejected" =
  List.iter [ -1; 8; 9 ] ~f:(fun pin ->
    expect_invalid_argument
      ~contains:"invalid output pin"
      (fun () ->
        Uart.tx_frame ~bit:347 ~pin));

  expect_invalid_argument
    ~contains:"reserved for host MISO"
    (fun () ->
      Uart.tx
        ~clock_hz:40_000_000
        ~baud:115_200
        ~pin:1)
;;

let%test_unit "uart: every available output pin is supported" =
  List.iter [ 0; 2; 3; 4; 5; 6; 7 ] ~f:(fun pin ->

    let instructions =
      Uart.tx
        ~clock_hz:40_000_000
        ~baud:115_200
        ~pin
      |> Asm.assemble
      |> Or_error.ok_exn
    in

    [%test_result: int]
      (List.length instructions)
      ~expect:11)
;;

(* ========================================================= *)
(* Waveform verification                                     *)
(* ========================================================= *)

let make_frame_program ~bit ~pin ~byte =
  let mask = 1 lsl pin in

  (* Use a non-trivial initial GPIO value.

     The UART frame must only modify the selected TX pin,
     leaving every other output bit unchanged. *)

  let idle_gpio = 0xA6 lor mask in

  let open Asm in

  let program =
    assemble_exn
      ([ set_gpio
           Isa.Gpio_register.Uo_out
           Isa.Gpio_operation.Write
           idle_gpio

       ; set_reg Isa.Register.X byte
       ]

       @ Uart.tx_frame ~bit ~pin

       @ [ halt ])
  in

  program, idle_gpio
;;

let expected_frame_bits byte =
  Array.init 10 ~f:(function
    | 0 -> 0
    | 9 -> 1
    | index ->
      (byte lsr (index - 1)) land 1)
;;

let check_frame_exn ~bit ~pin ~byte =
  let program, idle_gpio =
    make_frame_program ~bit ~pin ~byte
  in

  let mask = 1 lsl pin in

  (* Two setup instructions execute before the start bit.

     State 3 is the first state with TX driven low. *)

  let start_cycle = 3 in
  let frame_cycles = 10 * bit in
  let frame_end = start_cycle + frame_cycles in
  let cycles = frame_end + 4 in

  (* --- Run the reference model --- *)

  let trace =
    Model.run
      Model.State.reset
      ~program
      ~cycles
      ~inputs:(fun _ -> Model.Inputs.zero)
    |> Array.of_list
  in

  let expected_bits =
    expected_frame_bits byte
  in

  (* --- Check every cycle of the complete trace --- *)

  Array.iteri trace ~f:(fun cycle (state : Model.State.t) ->

    let expected_gpio =

      if cycle = 0
      then
        (* Architectural reset state. *)
        0

      else if cycle < start_cycle || cycle >= frame_end
      then
        (* Idle before and after the UART frame. *)
        idle_gpio

      else
        let bit_index =
          (cycle - start_cycle) / bit
        in

        let expected_bit =
          expected_bits.(bit_index)
        in

        if expected_bit = 1
        then idle_gpio lor mask
        else idle_gpio land lnot mask
    in

    let actual_gpio = state.uo_out in

    if actual_gpio <> expected_gpio
    then
      raise_s
        [%message
          "UART waveform mismatch"
          (bit : int)
          (pin : int)
          (byte : Int.Hex.t)
          (cycle : int)
          (expected_gpio : Int.Hex.t)
          (actual_gpio : Int.Hex.t)]);

  (* --- Verify exact completion timing --- *)

  let before_halt : Model.State.t =
    trace.(frame_end - 1)
  in

  [%test_result: bool]
    (Option.is_none before_halt.halt_reason)
    ~expect:true;

  let halted : Model.State.t =
    trace.(frame_end)
  in

  (match halted.halt_reason with
   | Some Model.Halt_reason.Halt_instruction ->
     ()

   | _ ->
     raise_s
       [%message
         "UART did not halt at the expected cycle"
         (frame_end : int)
         (halted : Model.State.t)]);

  (* --- Verify final architectural state --- *)

  let final : Model.State.t =
    trace.(cycles)
  in

  [%test_result: int] final.x ~expect:0;
  [%test_result: int] final.c ~expect:0;
  [%test_result: int] final.pc ~expect:10;

  [%test_result: int]
    final.uo_out
    ~expect:idle_gpio;

  (* --- Compare hardware against the verified model --- *)

  Lockstep.run_exn ~cycles program
;;

let%test_unit "uart: cycle-accurate 8N1 frames" =
  List.iter [ 3; 347 ] ~f:(fun bit ->

    List.iter [ 0; 7 ] ~f:(fun pin ->

      List.iter
        [ 0x55
        ; 0xB2
        ; 0x00
        ; 0xFF
        ]
        ~f:(fun byte ->
          check_frame_exn ~bit ~pin ~byte)))
;;

(* ========================================================= *)
(* UART RX verification                                      *)
(* ========================================================= *)

(* Generate consecutive UART frames without additional
   idle cycles between the stop bit and next start bit.

   Inputs are already synchronized, matching both the
   reference model and the architectural CPU interface. *)

let make_rx_stream ~sender_bit ~pin bytes =
  let frames =
    List.map bytes ~f:expected_frame_bits
    |> Array.of_list
  in

  let idle_cycles = 2 * sender_bit in
  let frame_cycles = 10 * sender_bit in

  let stream_cycles =
    Array.length frames * frame_cycles
  in

  let cycles =
    idle_cycles + stream_cycles + idle_cycles
  in

  let inputs cycle =

    let level =

      if cycle < idle_cycles
         || cycle >= idle_cycles + stream_cycles
      then
        1

      else
        let offset =
          cycle - idle_cycles
        in

        let frame_index =
          offset / frame_cycles
        in

        let bit_index =
          (offset mod frame_cycles) / sender_bit
        in

        frames.(frame_index).(bit_index)
    in

    { Model.Inputs.ui_in = level lsl pin
    ; uio_in = 0
    }
  in

  cycles, inputs
;;

let check_rx_exn ~bit ~pin ~cycles ~inputs ~expected =
  let program =
    Uart.rx_frame ~bit ~pin
    |> Asm.assemble_exn
  in

  (* --- Run the reference model --- *)

  let trace =
    Model.run
      Model.State.reset
      ~program
      ~cycles
      ~inputs
    |> Array.of_list
  in

  let received = ref [] in

  (* A toggle of UO_OUT[1] means Y contains a newly
     published byte. *)

  for cycle = 1 to Array.length trace - 1 do

    let previous : Model.State.t =
      trace.(cycle - 1)
    in

    let current : Model.State.t =
      trace.(cycle)
    in

    (* RX must never halt. *)

    if Option.is_some current.halt_reason
    then
      raise_s
        [%message
          "UART receiver halted unexpectedly"
          (cycle : int)
          (current : Model.State.t)];

    (* No other UO_OUT bits may be modified. *)

    [%test_result: int]
      (current.uo_out land 0xFD)
      ~expect:0;

    let previous_flag =
      previous.uo_out land 0x02
    in

    let current_flag =
      current.uo_out land 0x02
    in

    if previous_flag <> current_flag
    then
      received := current.y :: !received

  done;

  (* Publication must contain the correct bytes in order,
     with no missing or unexpected notifications. *)

  [%test_result: int list]
    (List.rev !received)
    ~expect:expected;

  (* --- Verify RTL against the reference model --- *)

  (* Y must retain the last successfully published byte. *)

  let final : Model.State.t =
    trace.(Array.length trace - 1)
  in

  let expected_y =
    List.last expected
    |> Option.value ~default:0
  in

  [%test_result: int]
    final.y
    ~expect:expected_y;

  Lockstep.run_exn
    ~cycles
    ~inputs
    program
;;

let%test_unit "uart RX: consecutive frames without gaps" =
  let bytes =
    [ 0x55
    ; 0xB2
    ; 0x00
    ; 0xFF
    ; 0x80
    ; 0x01
    ]
  in

  List.iter [ 16; 17; 347 ] ~f:(fun bit ->

    List.iter [ 0; 7 ] ~f:(fun pin ->

      let cycles, inputs =
        make_rx_stream
          ~sender_bit:bit
          ~pin
          bytes
      in

      check_rx_exn
        ~bit
        ~pin
        ~cycles
        ~inputs
        ~expected:bytes))
;;

let%test_unit "uart RX: tolerates baud-rate mismatch" =
  let bit = 347 in
  let pin = 0 in

  let bytes =
    [ 0x55
    ; 0xB2
    ; 0x00
    ; 0xFF
    ; 0x80
    ; 0x01
    ]
  in

  List.iter [ 337; 357 ] ~f:(fun sender_bit ->

    let cycles, inputs =
      make_rx_stream ~sender_bit ~pin bytes
    in

    check_rx_exn
      ~bit
      ~pin
      ~cycles
      ~inputs
      ~expected:bytes)
;;

(* Construct a UART frame as a list of
   (signal level, duration in cycles) segments.

   The stop bit can deliberately be made invalid. *)

let rx_frame_segments ?(stop_level = 1) ~bit byte =
  expected_frame_bits byte
  |> Array.to_list
  |> List.mapi ~f:(fun index level ->
    let level =
      if index = 9
      then stop_level
      else level
    in

    level, bit)
;;

(* Convert arbitrary signal segments into a cycle-indexed
   architectural input trace. *)

let make_rx_segment_inputs ~pin segments =
  let trace =
    List.concat_map segments ~f:(fun (level, duration) ->
      List.init duration ~f:(fun _ -> level))
    |> Array.of_list
  in

  let cycles =
    Array.length trace
  in

  let inputs cycle =
    { Model.Inputs.ui_in = trace.(cycle) lsl pin
    ; uio_in = 0
    }
  in

  cycles, inputs
;;

let check_rx_segments_exn ~bit ~pin ~segments ~expected =
  let cycles, inputs =
    make_rx_segment_inputs ~pin segments
  in

  check_rx_exn
    ~bit
    ~pin
    ~cycles
    ~inputs
    ~expected
;;

let%test_unit "uart RX: rejects false start bits" =
  let bit = 347 in
  let pin = 0 in

  let segments =
    [ (1, 2 * bit)

      (* Shorter than half a bit period. *)

    ; (0, 50)

      (* Allow enough idle time to expose a receiver
         that incorrectly accepted the glitch. *)

    ; (1, 12 * bit)
    ]

    @ rx_frame_segments ~bit 0xB2

    @ [ (1, 2 * bit) ]
  in

  check_rx_segments_exn
    ~bit
    ~pin
    ~segments
    ~expected:[ 0xB2 ]
;;

let%test_unit "uart RX: rejects bad stop bit and recovers" =
  let bit = 347 in
  let pin = 0 in

  let segments =
    [ (1, 2 * bit) ]

    (* Valid frame. *)

    @ rx_frame_segments ~bit 0x55

    (* Invalid frame: stop bit is low. *)

    @ rx_frame_segments
        ~stop_level:0
        ~bit
        0xB2

    (* Restore idle-high before the next frame. *)

    @ [ (1, 2 * bit) ]

    (* Another valid frame. *)

    @ rx_frame_segments ~bit 0x01

    @ [ (1, 2 * bit) ]
  in

  check_rx_segments_exn
    ~bit
    ~pin
    ~segments
    ~expected:[ 0x55; 0x01 ]
;;

let%test_unit "uart RX: recovers from line break" =
  let bit = 347 in
  let pin = 0 in

  let segments =
    [ (1, 2 * bit)

      (* Hold the line low for longer than one frame. *)

    ; (0, 12 * bit)

      (* Return to idle-high.

         The extended idle interval also exposes a
         receiver that incorrectly re-arms on LOW
         instead of waiting for a falling edge. *)

    ; (1, 12 * bit)
    ]

    @ rx_frame_segments ~bit 0x80

    @ [ (1, 2 * bit) ]
  in

  check_rx_segments_exn
    ~bit
    ~pin
    ~segments
    ~expected:[ 0x80 ]
;;

let%test_unit "uart RX: invalid frame preserves last valid byte" =
  let bit = 347 in
  let pin = 0 in

  let segments =
    [ (1, 2 * bit) ]

    @ rx_frame_segments ~bit 0x55

    @ rx_frame_segments
        ~stop_level:0
        ~bit
        0xB2

    @ [ (1, 2 * bit) ]
  in

  check_rx_segments_exn
    ~bit
    ~pin
    ~segments
    ~expected:[ 0x55 ]
;;

(* ========================================================= *)
(* UART RX configuration tests                               *)
(* ========================================================= *)

let%test_unit "uart RX: invalid input pins are rejected" =
  List.iter [ -1; 8; 9 ] ~f:(fun pin ->

    expect_invalid_argument
      ~contains:"invalid input pin"
      (fun () ->
        Uart.rx_frame ~bit:347 ~pin));

  List.iter [ 4; 5; 6 ] ~f:(fun pin ->

    expect_invalid_argument
      ~contains:"reserved for the host interface"
      (fun () ->
        Uart.rx_frame ~bit:347 ~pin))
;;

let%test_unit "uart RX: unsupported bit periods are rejected" =
  expect_invalid_argument
    ~contains:"below minimum"
    (fun () ->
      Uart.rx_frame ~bit:15 ~pin:0);

  expect_invalid_argument
    ~contains:"below minimum"
    (fun () ->
      Uart.rx ~clock_hz:15 ~baud:1 ~pin:0);

  expect_invalid_argument
    ~contains:"outside supported range"
    (fun () ->
      Uart.rx_frame ~bit:8194 ~pin:0)
;;

let%test_unit "uart RX: every available input pin is supported" =
  List.iter [ 0; 1; 2; 3; 7 ] ~f:(fun pin ->

    let instructions =
      Uart.rx
        ~clock_hz:40_000_000
        ~baud:115_200
        ~pin
      |> Asm.assemble
      |> Or_error.ok_exn
    in

    [%test_result: int]
      (List.length instructions)
      ~expect:12)
;;

let%test_unit "uart RX: supported bit period boundaries" =
  List.iter [ 16; 8193 ] ~f:(fun bit ->

    let instructions =
      Uart.rx_frame ~bit ~pin:0
      |> Asm.assemble
      |> Or_error.ok_exn
    in

    [%test_result: int]
      (List.length instructions)
      ~expect:12)
;;