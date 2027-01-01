open! Core 
open Silverfox

(* ========================================================= *)
(* Test configuration                                        *)
(* ========================================================= *)

let default_pins : Spi_master.pins =
  { cs = 3
  ; sclk = 0
  ; mosi = 2
  ; miso = 0
  }
;;

let alternate_pins : Spi_master.pins =
  { cs = 7
  ; sclk = 4
  ; mosi = 5
  ; miso = 7
  }
;;

(* ========================================================= *)
(* Prepare a single SPI transfer                             *)
(* ========================================================= *)

let make_transfer_program
    ~half
    ~(pins : Spi_master.pins)
    ~byte 
  =
  let cs_mask = 1 lsl pins.cs in
  let sclk_mask = 1 lsl pins.sclk in
  let mosi_mask = 1 lsl pins.mosi in

  let spi_mask =
    cs_mask lor sclk_mask lor mosi_mask
  in

  (* Establish:
     - CS high
     - SCLK low
     - MOSI low
     - Non-trivial values on unrelated GPIO pins. *)

  let idle_gpio =
    (0xA6 land lnot spi_mask) lor cs_mask
  in

  let open Asm in

  let program =
    assemble_exn
      ([ set_gpio
           Isa.Gpio_register.Uo_out
           Isa.Gpio_operation.Write 
           idle_gpio
       ; set_reg Isa.Register.X byte
       ]
       
       @ Spi_master.transfer ~half ~pins
       
       @ [ halt ])
  in

  program, idle_gpio
;;

(* ========================================================= *)
(* Cycle-accurate waveform verification                      *)
(* ========================================================= *)

let check_waveform_exn
    ~half
    ~(pins : Spi_master.pins)
    ~byte
  =
  let program, idle_gpio =
    make_transfer_program ~half ~pins ~byte
  in

  let cs_mask = 1 lsl pins.cs in
  let sclk_mask = 1 lsl pins.sclk in
  let mosi_mask = 1 lsl pins.mosi in

  let spi_mask =
    cs_mask lor sclk_mask lor mosi_mask
  in

  let other_gpio =
    idle_gpio land lnot spi_mask
  in

  (* Two initialization instructions execute before
     the instruction that asserts CS.

     State 3 is the first state with CS low. *)

  let start_cycle = 3 in

  let transfer_cycles = 16 * half in
  let final_fall = start_cycle + transfer_cycles in
  let cycles = final_fall + 4 in

  (* --- Run the behavioral reference model --- *)

  let trace =
    Model.run
      Model.State.reset
      ~program
      ~cycles
      ~inputs:(fun _ -> Model.Inputs.zero)
    |> Array.of_list
  in

  (* --- Check the complete physical clock schedule --- *)

  Array.iteri trace ~f:(fun cycle (state : Model.State.t) ->

    let expected_gpio =

      if cycle = 0
      then
        (* Architectural reset state. *)
        0

      else if cycle < start_cycle
      then
        (* CS is high and SCLK is low before transfer. *)
        other_gpio lor cs_mask

      else
        let offset =
          cycle - start_cycle
        in

        let clock_high =
          offset < transfer_cycles
          && ((offset / half) mod 2 = 1)
        in

        if clock_high
        then other_gpio lor sclk_mask
        else other_gpio
    in

    (* Ignore MOSI here because its timing and data
       are checked separately. *)

    let actual_gpio =
      state.uo_out land lnot mosi_mask
    in

    if actual_gpio <> expected_gpio
    then
      raise_s
        [%message
          "SPI clock or chip-select waveform mismatch"
          (half : int)
          (cycle : int)
          (expected_gpio : Int.Hex.t)
          (actual_gpio : Int.Hex.t)]);

  (* --- MOSI must remain stable while SCLK is high --- *)

  for cycle = 1 to Array.length trace - 1 do

    let previous : Model.State.t =
      trace.(cycle - 1)
    in

    let current : Model.State.t =
      trace.(cycle)
    in

    let clock_high =
      (current.uo_out land sclk_mask) <> 0
    in

    if clock_high
    then
      [%test_result: int]
        (current.uo_out land mosi_mask)
        ~expect:(previous.uo_out land mosi_mask)

  done;

  (* --- Verify final architectural state --- *)

  let final : Model.State.t =
    trace.(cycles)
  in

  [%test_result: int] final.x ~expect:0;
  [%test_result: int] final.y ~expect:0;
  [%test_result: int] final.c ~expect:0;

  [%test_result: int]
    (final.uo_out land cs_mask)
    ~expect:0;

  [%test_result: int]
    (final.uo_out land sclk_mask)
    ~expect:0;

  (match final.halt_reason with
   | Some Model.Halt_reason.Halt_instruction ->
     ()

   | _ ->
     raise_s
       [%message
         "SPI transfer did not halt correctly"
         (final : Model.State.t)]);

  (* --- Verify RTL against the reference model --- *)

  Lockstep.run_exn ~cycles program
;;

let%test_unit "SPI master: cycle-accurate mode-0 waveform" =
  List.iter [ 4; 5; 20 ] ~f:(fun half ->

    List.iter
      [ default_pins
      ; alternate_pins
      ]
      ~f:(fun pins ->
        check_waveform_exn
          ~half
          ~pins
          ~byte:0xB2))
;;

let check_full_duplex_exn ~half ~(pins : Spi_master.pins) ~tx_byte ~rx_byte =
  let program, _idle_gpio =
    make_transfer_program ~half ~pins ~byte:tx_byte
  in

  let cycles = 3 + (16 * half) + 4 in

  let run inputs =
    Model.run
      Model.State.reset
      ~program
      ~cycles
      ~inputs
    |> Array.of_list
  in

  let pin_level (state : Model.State.t) pin =
    (state.uo_out lsr pin) land 1
  in

  (* --- First pass: discover the SPI clock transitions --- *)

  let reference =
    run (fun _ -> Model.Inputs.zero)
  in

  let falling_edges =
    List.range 1 (Array.length reference)
    |> List.filter ~f:(fun cycle ->
      pin_level reference.(cycle) pins.cs = 0
      && pin_level reference.(cycle - 1) pins.sclk = 1
      && pin_level reference.(cycle) pins.sclk = 0)
  in

  [%test_result: int]
    (List.length falling_edges)
    ~expect:8;

  (* --- Simulate an SPI peripheral --- *)

  (* Mode 0, MSB first:
     - the first MISO bit is available when CS goes low;
     - subsequent bits change on falling SCLK edges;
     - the final bit is replaced after the last falling
       edge, making late sampling detectable. *)

  let input_trace =
    Array.init cycles ~f:(fun cycle ->

      let selected =
        pin_level reference.(cycle) pins.cs = 0
      in

      let bit_index =
        List.count falling_edges ~f:(fun edge ->
          edge <= cycle)
      in

      let miso =
        if not selected
        then 0

        else if bit_index < 8
        then
          (rx_byte lsr (7 - bit_index)) land 1

        else
          1 - (rx_byte land 1)
      in

      { Model.Inputs.ui_in = miso lsl pins.miso
      ; uio_in = 0
      })
  in

  let inputs cycle =
    input_trace.(cycle)
  in

  (* --- Second pass: transfer real data in both directions --- *)

  let trace =
    run inputs
  in

  (* Receiving data must not change the output waveform. *)

  Array.iteri trace ~f:(fun cycle (state : Model.State.t) ->

    let expected_gpio =
      reference.(cycle).uo_out
    in

    if state.uo_out <> expected_gpio
    then
      raise_s
        [%message
          "MISO input disturbed SPI output waveform"
          (cycle : int)
          (expected_gpio : Int.Hex.t)
          (state.uo_out : Int.Hex.t)]);

  (* --- Decode MOSI at each rising SCLK edge --- *)

  let rising_edges =
    List.range 1 (Array.length trace)
    |> List.filter ~f:(fun cycle ->
      pin_level trace.(cycle) pins.cs = 0
      && pin_level trace.(cycle - 1) pins.sclk = 0
      && pin_level trace.(cycle) pins.sclk = 1)
  in

  [%test_result: int]
    (List.length rising_edges)
    ~expect:8;

  let transmitted_byte =
    List.fold rising_edges ~init:0 ~f:(fun byte cycle ->
      let mosi =
        pin_level trace.(cycle) pins.mosi
      in

      (byte lsl 1) lor mosi)
  in

  [%test_result: int]
    transmitted_byte
    ~expect:tx_byte;

  (* --- Verify the received byte and final CPU state --- *)

  let final : Model.State.t =
    trace.(cycles)
  in

  [%test_result: int] final.y ~expect:rx_byte;
  [%test_result: int] final.x ~expect:0;
  [%test_result: int] final.c ~expect:0;

  [%test_result: int]
    (pin_level final pins.cs)
    ~expect:0;

  [%test_result: int]
    (pin_level final pins.sclk)
    ~expect:0;

  (match final.halt_reason with
   | Some Model.Halt_reason.Halt_instruction ->
     ()

   | _ ->
     raise_s
       [%message
         "SPI full-duplex transfer did not halt"
         (final : Model.State.t)]);

  (* --- Verify hardware against the reference model --- *)

  Lockstep.run_exn ~inputs ~cycles program
;;

let%test_unit "SPI master: full-duplex MSB-first transfers" =
  List.iter [ 4; 5; 20 ] ~f:(fun half ->

    List.iter
      [ default_pins
      ; alternate_pins
      ]
      ~f:(fun pins ->

        List.iter
          [ (0x55, 0xB2)
          ; (0xB2, 0x01)
          ; (0x00, 0xFF)
          ; (0xFF, 0x80)
          ]
          ~f:(fun (tx_byte, rx_byte) ->

            check_full_duplex_exn
              ~half
              ~pins
              ~tx_byte
              ~rx_byte)))
;;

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

let%test_unit "SPI master: half-period calculation" =
  List.iter
    [ (40_000_000, 5_000_000, 4)
    ; (40_000_000, 4_000_000, 5)
    ; (40_000_000, 3_000_000, 7)
    ; (40_000_000, 1_000_000, 20)
    ; (40_000_000, 100_000, 200)

      (* Rounding boundaries. *)

    ; (40_000_000, 6_000_000, 4)
    ; (8, 1, 4)
    ; (9, 1, 5)
    ; (10, 1, 5)
    ; (11, 1, 6)
    ]
    ~f:(fun (clock_hz, sclk_hz, expected) ->
      [%test_result: int]
        (Spi_master.half_period ~clock_hz ~sclk_hz)
        ~expect:expected)
;;

let%test_unit "SPI master: supported half-period boundaries" =
  [%test_result: int]
    (Spi_master.half_period ~clock_hz:8 ~sclk_hz:1)
    ~expect:4;

  [%test_result: int]
    (Spi_master.half_period ~clock_hz:16388 ~sclk_hz:1)
    ~expect:8194;

  (* Both boundary configurations must assemble. *)

  List.iter [ 4; 8194 ] ~f:(fun half ->

    let instructions =
      Spi_master.master
        ~clock_hz:(2 * half)
        ~sclk_hz:1
        ~pins:default_pins
      |> Asm.assemble
      |> Or_error.ok_exn
    in

    [%test_result: int]
      (List.length instructions)
      ~expect:12)
;;

let%test_unit "SPI master: unsupported half-periods are rejected" =
  List.iter [ 0; 1; 2; 3; 8195 ] ~f:(fun half ->

    expect_invalid_argument
      ~contains:"outside supported range"
      (fun () ->
        Spi_master.transfer
          ~half
          ~pins:default_pins));

  List.iter [ 3; 8195 ] ~f:(fun half ->

    expect_invalid_argument
      ~contains:"outside supported range"
      (fun () ->
        Spi_master.half_period
          ~clock_hz:(2 * half)
          ~sclk_hz:1))
;;

let%test_unit "SPI master: invalid clock frequencies are rejected" =
  List.iter [ 0; -1 ] ~f:(fun clock_hz ->

    expect_invalid_argument
      ~contains:"clock_hz must be positive"
      (fun () ->
        Spi_master.half_period
          ~clock_hz
          ~sclk_hz:1_000_000));

  List.iter [ 0; -1 ] ~f:(fun sclk_hz ->

    expect_invalid_argument
      ~contains:"sclk_hz must be positive"
      (fun () ->
        Spi_master.half_period
          ~clock_hz:40_000_000
          ~sclk_hz))
;;

let%test_unit "SPI master: invalid pin numbers are rejected" =
  List.iter [ -1; 8; 9 ] ~f:(fun pin ->

    List.iter
      [ { default_pins with cs = pin }
      ; { default_pins with sclk = pin }
      ; { default_pins with mosi = pin }
      ; { default_pins with miso = pin }
      ]
      ~f:(fun pins ->

        expect_invalid_argument
          ~contains:"invalid"
          (fun () ->
            Spi_master.transfer ~half:4 ~pins)))
;;

let%test_unit "SPI master: host-reserved pins are rejected" =
  List.iter
    [ { default_pins with cs = 1 }
    ; { default_pins with sclk = 1 }
    ; { default_pins with mosi = 1 }
    ]
    ~f:(fun pins ->

      expect_invalid_argument
        ~contains:"reserved for host MISO"
        (fun () ->
          Spi_master.transfer ~half:4 ~pins));

  List.iter [ 4; 5; 6 ] ~f:(fun pin ->

    let pins =
      { default_pins with miso = pin }
    in

    expect_invalid_argument
      ~contains:"reserved for the host interface"
      (fun () ->
        Spi_master.transfer ~half:4 ~pins))
;;

let%test_unit "SPI master: output pins must be distinct" =
  List.iter
    [ { default_pins with cs = default_pins.sclk }
    ; { default_pins with cs = default_pins.mosi }
    ; { default_pins with sclk = default_pins.mosi }
    ]
    ~f:(fun pins ->

      expect_invalid_argument
        ~contains:"output pins must be distinct"
        (fun () ->
          Spi_master.transfer ~half:4 ~pins))
;;

let%test_unit "SPI master: every legal pin configuration assembles" =
  let outputs = [ 0; 2; 3; 4; 5; 6; 7 ] in
  let inputs = [ 0; 1; 2; 3; 7 ] in

  List.iter outputs ~f:(fun cs ->
    List.iter outputs ~f:(fun sclk ->
      List.iter outputs ~f:(fun mosi ->

        if cs <> sclk && cs <> mosi && sclk <> mosi
        then
          List.iter inputs ~f:(fun miso ->

            let pins : Spi_master.pins =
              { cs; sclk; mosi; miso }
            in

            let instructions =
              Spi_master.master
                ~clock_hz:40_000_000
                ~sclk_hz:5_000_000
                ~pins
              |> Asm.assemble
              |> Or_error.ok_exn
            in

            [%test_result: int]
              (List.length instructions)
              ~expect:12))))
;;