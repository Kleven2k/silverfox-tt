open! Core 

(* ========================================================= *)
(* Silverfox UART                                            *)
(* ========================================================= *)

(* Software-generated UART programs for the Silverfox ISA.

   TX configuration:
   - 8 data bits
   - No parity
   - 1 stop bit
   - LSB-first transmission
   - Idle-high output
   
   The host supplies each byte through register X.
   
   Cycle budgets enforce the timing of the start bit,
   each data bit and the stop bit at assembly time. *)

(* ========================================================= *)
(* Configuration                                             *)
(* ========================================================= *)

(* Minimum:
     OUT + DELAY + JMP = 3 cycles.
     
   Maximum:
     SET + DELAY 8192 = 8193 cycles. *)

let min_bit_cycles = 3
let max_bit_cycles = 8193

let validate_pin pin =
  if pin < 0 || pin >= Isa.Arch.data_width
  then
    invalid_arg
      (sprintf "UART: invalid output pin %d" pin);

  if pin = 1
  then
    invalid_arg "UART: UO[1] is reserved for host MISO"
;;

let validate_bit_cycles bit =
  if bit < min_bit_cycles || bit > max_bit_cycles
  then
    invalid_arg
      (sprintf
        "UART: bit period %d outside supported range [%d, %d]"
        bit
        min_bit_cycles
        max_bit_cycles)
;;

(* Calculate the nearest integer number of clock cycles
   per UART bit.
   
   Quotient and remainder are used to avoid overflow
   from adding half the baud rate to clock_hz. *)

let bit_cycles ~clock_hz ~baud =
  if clock_hz <= 0
  then invalid_arg "UART: clock_hz must be positive";

  if baud <= 0
  then invalid_arg "UART: baud must be positive";

  let quotient = clock_hz / baud in
  let remainder = clock_hz mod baud in

  let round_up =
    remainder >= (baud / 2) + (baud mod 2)
  in

  let bit =
    quotient + (if round_up then 1 else 0)
  in

  validate_bit_cycles bit;

  bit 
;;

(* ========================================================= *)
(* UART TX frame                                             *)
(* ========================================================= *)

(* Transmit a single byte from register X.

   Preconditions:
   - X contains the byte to transmit.
   - TX is already idle-high.
   
   Postconditions:
   - X = 0
   - C = 0
   - TX is high
   
   This function generates only the frame itself.
   Execution control is provided by [tx] below. *)

let tx_frame ~bit ~pin =
  validate_pin pin;
  validate_bit_cycles bit;

  let mask = 1 lsl pin in

  let open Asm in

  [ (* --- Start bit --- *)
  
    label "start"

  ; set_gpio
      Isa.Gpio_register.Uo_out
      Isa.Gpio_operation.Clear_bits
      mask

  ; set_reg Isa.Register.C 8
  ; delay (bit - 2)

    (* --- Data bits --- *)

  ; label "bit"

  ; out_bit 
      (uo_pin pin)
      Isa.Shift_register.X
      Isa.Shift_order.Lsb_first

  ; delay (bit - 2)

  ; jmp_c_nz_dec "bit"

    (* --- Stop bit --- *)

  ; label "stop"

  ; set_gpio
      Isa.Gpio_register.Uo_out
      Isa.Gpio_operation.Set_bits
      mask

  ; delay (bit - 1)

  ; label "stop_end"

    (* --- Static timing contracts --- *)

  ; budget
      ~name:"UART start bit"
      ~from:"start"
      ~to_:"bit"
      ~cycles:bit

  ; budget
      ~name:"UART data bit"
      ~from:"bit"
      ~to_:"stop"
      ~cycles:bit

  ; budget
      ~name:"UART stop bit"
      ~from:"stop"
      ~to_:"stop_end"
      ~cycles:bit
  ]
;;

(* ========================================================= *)
(* Host-controlled UART transmitter                          *)
(* ========================================================= *)

(* The program first establishes the idle-high state,
   then halts while waiting for host-provided data.
   
   For every byte, the host must:
   
   1. Wait until the CPU is halted.
   2. Assert HOLD using STOP.
   3. Write the byte to X using WRITE_STATE.
   4. Release HOLD and continue using RESUME.
   
   After transmitting the frame, execution returns to HALT.
   
   Program memory does not need to be reloaded between bytes. *)

let tx ~clock_hz ~baud ~pin =
  let bit = bit_cycles ~clock_hz ~baud in

  let frame = tx_frame ~bit ~pin in

  let mask = 1 lsl pin in

  let open Asm in

  [ (* Establish the UART idle level. *)
  
    set_gpio
      Isa.Gpio_register.Uo_out
      Isa.Gpio_operation.Set_bits
      mask

    (* Yield execution to the host. *)

  ; label "next"
  ; halt
  ]

  @ frame 

  @ [ (* Wait for the next byte. *)
  
      jmp "next"
    ]
;;
