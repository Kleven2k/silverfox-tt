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

(* ========================================================= *)
(* UART RX configuration                                     *)
(* ========================================================= *)

(* RX must leave enough time after sampling the stop bit
   to publish the received byte and return to WAIT FALLING
   before the next frame begins. *)

let min_rx_bit_cycles = 16

(* RX uses the UI input bank.

   UI[4:6] are reserved for the SPI host interface. *)

let validate_rx_pin pin =
  if pin < 0 || pin >= Isa.Arch.data_width
  then 
    invalid_arg
      (sprintf "UART RX: invalid input pin %d" pin);

  if pin >= 4 && pin <= 6
  then 
    invalid_arg
      "UART RX: UI[4:6] are reserved for the host interface"
;;

let validate_rx_bit_cycles bit =
  validate_bit_cycles bit;

  if bit < min_rx_bit_cycles
  then
    invalid_arg
      (sprintf
        "UART RX: bit period %d below minimum %d"
        bit
        min_rx_bit_cycles)
;;

(* ========================================================= *)
(* Continuous UART receiver                                  *)
(* ========================================================= *)

(* Receive 8N1 UART frames continuously.

   X accumulates incoming data bits.
   C counts the eight data bits.
   Y holds the most recently received valid byte.
   
   UO_OUT[1] toggles whenever a valid byte is published.
   The corresponding physical output belongs to host MISO,
   so the architectural bit can serve as a notification flag.
   
   Publication order:
     1. Copy X to Y.
     2. Toggle the notification flag.
     
   Invalid start and stop bits are discarded.
   
   This is a single-byte mailbox, not a FIFO. The host
   must read received data before it is overwritten. *)

let rx_frame ~bit ~pin =
  validate_rx_pin pin;
  validate_rx_bit_cycles bit;

  let half = bit / 2 in
  let bank = Isa.Input_bank.Ui in

  let open Asm in

  [ (* --- Wait for a new start bit --- *)
  
    label "idle"

  ; wait_for
      Isa.Wait.Condition.Falling
      bank
      pin

    (* --- Validate the start bit --- *)

  ; label "start"

  ; delay (half - 1)

    (* A high input here means the start bit was invalid. *)

  ; jmp_if_pin High bank pin "idle"

    (* --- Initialize the data-bit counter --- *)

  ; label "confirmed"

  ; set_reg Isa.Register.C 8
  ; delay (bit - 2)

    (* --- Sample eight data bits --- *)

  ; label "bit"

  ; in_bit
      pin
      bank
      Isa.Shift_register.X
      Isa.Shift_order.Lsb_first

  ; delay (bit - 2)
  ; jmp_c_nz_dec "bit"

    (* --- Validate the stop bit --- *)

  ; label "stop"

    (* A low stop bit indicates a framing error.
       Discard the byte and wait for another start bit. *)

  ; jmp_if_pin Low bank pin "idle"

    (* --- Publish the received byte --- *)

  ; label "publish"

  ; mov
      Isa.Mov.Destination.Y
      Isa.Mov.Source.X

  ; set_gpio
      Isa.Gpio_register.Uo_out
      Isa.Gpio_operation.Toggle_bits
      0x02

  ; jmp "idle"

  ; label "publish_end"

    (* --- Static timing contracts --- *)

  ; budget
      ~name:"UART RX start validation"
      ~from:"start"
      ~to_:"confirmed"
      ~cycles:half

  ; budget
      ~name:"UART RX first sample"
      ~from:"confirmed"
      ~to_:"bit"
      ~cycles:(bit - 1)

  ; budget
      ~name:"UART RX data bit"
      ~from:"bit"
      ~to_:"stop"
      ~cycles:bit

  ; budget
      ~name:"UART RX publication"
      ~from:"publish"
      ~to_:"publish_end"
      ~cycles:3
  ]
;;

(* ========================================================= *)
(* Host-configured UART receiver                             *)
(* ========================================================= *)

let rx ~clock_hz ~baud ~pin =
  let bit = bit_cycles ~clock_hz ~baud in

  rx_frame ~bit ~pin
;;