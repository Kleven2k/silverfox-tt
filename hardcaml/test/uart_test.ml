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