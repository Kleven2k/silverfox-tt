open! Core 

(* ========================================================= *)
(* Silverfox SPI master                                      *)
(* ========================================================= *)

(* Software-generated SPI master for the Silverfox ISA.

   Configuration:
   - SPI mode 0 (CPOL = 0, CPHA = 0)
   - MSB first
   - 8-bit full-duplex transfers
   - Active-low chip select
   
   Register usage:
   - X: transmit byte
   - Y: received byte
   - C: remaining bit count
   
   Chip select remains asserted between byte transfers.
   The host explicitly deasserts CS to end a transaction. *)

(* ========================================================= *)
(* Configuration                                             *)
(* ========================================================= *)

type pins =
  { cs : int
  ; sclk : int
  ; mosi : int
  ; miso : int
  }

(* Minimum half-period:

     The low-phase delay is [half - 3].
     DELAY must be at least one cycle.
     
  Maximum half-period:
  
     The high-phase delay is [half - 2].
     DELAY supports at most 8192 cycles. *)

let min_half_period = 4
let max_half_period = 8194

let validate_half_period half =
  if half < min_half_period || half > max_half_period
  then
    invalid_arg
      (sprintf
        "SPI master: half-period %d outside supported range [%d, %d]"
        half
        min_half_period
        max_half_period)
;;

let validate_output_pin name pin =
  if pin < 0 || pin >= Isa.Arch.data_width
  then
    invalid_arg
      (sprintf
        "SPI master: invalid %s output pin %d"
        name
        pin);

  if pin = 1
  then 
    invalid_arg
      (sprintf
        "SPI master: %s cannot use UO[1], reserved for host MISO"
        name)
;;

let validate_input_pin pin =
  if pin < 0 || pin >= Isa.Arch.data_width
  then
    invalid_arg
      (sprintf
        "SPI master: invalid MISO input pin %d"
        pin);
    
  if pin >= 4 && pin <= 6
  then
    invalid_arg
      "SPI master: UI[4:6] are reserved for the host interface"
;;

let validate_pins (pins : pins) =
  validate_output_pin "CS" pins.cs;
  validate_output_pin "SCLK" pins.sclk;
  validate_output_pin "MOSI" pins.mosi;
  validate_input_pin pins.miso;

  (* The three output signals must occupy distinct pins.
  
     MISO is in a different bank, so its numeric pin
     index may match one of the output indices. *)

  if pins.cs = pins.sclk
    || pins.cs = pins.mosi
    || pins.sclk = pins.mosi
  then
    invalid_arg "SPI master: output pins must be distinct"
;;

(* Calculate:

     ceil(clock_hz / (2 * sclk_hz))
     
   Round upwards so the generated SPI frequency never
   exceeds the requested maximum.
   
   Divide in two stages to avoid integer overflow. *)

let half_period ~clock_hz ~sclk_hz =
  if clock_hz <= 0
  then
    invalid_arg "SPI master: clock_hz must be positive";

  if sclk_hz <= 0
  then
    invalid_arg "SPI master: sclk_hz must be positive";

  let quotient = clock_hz / sclk_hz in
  let remainder = clock_hz mod sclk_hz in

  let period =
    quotient + (if remainder <> 0  then 1 else 0)
  in

  let half =
    (period / 2) + (period mod 2)
  in

  validate_half_period half;

  half
;;

(* ========================================================= *)
(* Single-byte SPI transfer                                  *)
(* ========================================================= *)

(* Preconditions:
   - SCLK is low.
   - X contains the transmit byte.
   
   Postconditions:
   - X = 0
   - Y contains the received byte.
   - C = 0
   - SCLK is low.
   - CS remains asserted. 
   
   MISO is sampled as late as possible during the high
   phase, allowing for the input synchronizer latency. *)

let transfer ~half ~(pins : pins) =
  validate_half_period half;
  validate_pins pins;

  let cs_mask = 1 lsl pins.cs in
  let sclk_mask = 1 lsl pins.sclk in

  let open Asm in

  [ (* --- Begin byte transfer --- *)
  
    label "start"

  ; set_gpio
      Isa.Gpio_register.Uo_out
      Isa.Gpio_operation.Clear_bits
      cs_mask

  ; set_reg Isa.Register.C 8

    (* --- Low phase: update MOSI --- *)

  ; label "bit"

  ; out_bit 
      (uo_pin pins.mosi)
      Isa.Shift_register.X
      Isa.Shift_order.Msb_first

  ; delay (half - 3)

    (* --- High phase --- *)

  ; label "rise"

  ; set_gpio
      Isa.Gpio_register.Uo_out
      Isa.Gpio_operation.Set_bits
      sclk_mask

  ; delay (half - 2)

    (* Sample MISO just before the falling edge. *)

  ; in_bit 
      pins.miso
      Isa.Input_bank.Ui 
      Isa.Shift_register.Y
      Isa.Shift_order.Msb_first

    (* --- Falling edge --- *)

  ; label "fall"

  ; set_gpio
      Isa.Gpio_register.Uo_out
      Isa.Gpio_operation.Clear_bits
      sclk_mask

  ; jmp_c_nz_dec "bit"

  ; label "done"

    (* --- Static timing contracts --- *)

  ; budget
      ~name:"SPI first clock rise"
      ~from:"start"
      ~to_:"rise"
      ~cycles:half

  ; budget
      ~name:"SPI clock high phase"
      ~from:"rise"
      ~to_:"fall"
      ~cycles:half

  ; budget
      ~name:"SPI bit period"
      ~from:"bit"
      ~to_:"done"
      ~cycles:(2 * half)
  ]
;;

(* ========================================================= *)
(* Host-controlled SPI master                                *)
(* ========================================================= *)

(* The host loads the program and issues RESTART.

   CPU reset initializes SCLK low. The first instruction
   establishes CS high, then the CPU halts.
   
   To transfer each byte:
   
   1. STOP the halted core.
   2. WRITE_STATE X with the transmit byte.
   3. RESUME execution.
   4. Wait for HALT.
   5. READ_STATE Y for the received byte.
   
   CS remains low between transfers.
   
   To end the transaction, assert HOLD and use WRITE_STATE
   to set the CS bit in UO_OUT, preserving the other bits. *)

let master ~clock_hz ~sclk_hz ~(pins : pins) =
  let half = half_period ~clock_hz ~sclk_hz in

  let frame = transfer ~half ~pins in

  let cs_mask = 1 lsl pins.cs in

  let open Asm in

  [ (* Establish idle-high chip select. *)
  
    set_gpio
      Isa.Gpio_register.Uo_out
      Isa.Gpio_operation.Set_bits
      cs_mask

  ; label "next"
  ; halt
  ]

  @ frame 

  @ [ jmp "next" ]
;;
