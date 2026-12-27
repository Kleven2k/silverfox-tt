open! Core
open! Hardcaml
open Signal

module I = struct
  type 'a t =
    { clock : 'a 
    ; reset : 'a 
    
    (* From SPI slave. *)
    ; byte_valid : 'a 
    ; byte_index : 'a [@bits 3]
    ; byte_in : 'a [@bits 8]
    ; byte_count : 'a [@bits 3]

    (* From CPU. *)
    ; pc : 'a [@bits Isa.Arch.pc_width]
    ; halt_status : 'a [@bits 2]

    ; x : 'a [@bits Isa.Arch.data_width]
    ; y : 'a [@bits Isa.Arch.data_width]
    ; c : 'a [@bits Isa.Arch.data_width]

    ; pins_out : 'a [@bits Isa.Arch.data_width]
    ; pins_oe : 'a [@bits Isa.Arch.data_width]
    ; uo_out : 'a [@bits Isa.Arch.data_width]

    ; prog_read_data : 'a [@bits Isa.Arch.instruction_width]
    }
  [@@deriving hardcaml]
end

module O = struct 
  type 'a t =
    { tx_byte : 'a [@bits 8]
    
    (* CPU execution control. *)
    ; hold : 'a 
    ; cpu_reset : 'a 
    ; resume : 'a 

    (* Program-memory access. *)
    ; prog_we : 'a 
    ; prog_addr : 'a [@bits Isa.Arch.pc_width]
    ; prog_data : 'a [@bits Isa.Arch.instruction_width]

    (* Architectural-state access. *)
    ; state_we : 'a 
    ; state_sel : 'a [@bits 3]
    ; state_data : 'a [@bits Isa.Arch.data_width]
    }
  [@@deriving hardcaml]
end

(* --- Host protocol constants --- *)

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
  let success = 0x00
  let unknown_command = 0x01
  let invalid_address = 0x02
  let not_held = 0x03
  let invalid_reserved_field = 0x04
end

(* --- Host controller --- *)

let create _scope (i : _ I.t) =
  (* --- Register specification --- *)

  let spec =
    Reg_spec.create ~clock:i.clock ~clear:i.reset ()
  in

  let byte value = of_int_trunc ~width:8 value in

  (* --- Request byte collection --- *)

  let received index = 
    i.byte_valid &: (i.byte_index ==:. index)
  in

  let command = 
    reg spec 
      ~enable:(received 0) 
      ~clear_to:(zero 8)
      i.byte_in 
    -- "host_command"
  in

  let address =
    reg spec 
      ~enable:(received 1)
      ~clear_to:(zero 8)
      i.byte_in
    -- "host_address"
  in
    
  let data_high =
    reg spec 
      ~enable:(received 2)
      ~clear_to:(zero 8)
      i.byte_in
    -- "host_data_high"
  in

  (* Byte 3 completes the request. *)

  let execute =
    received 3
    -- "host_execute"
  in

  (* Current request data, used for validation. *)

  let data =
    data_high @: i.byte_in
  in

  (* Retain the low byte for the registered write actions. *)

  let data_low =
    reg spec
      ~enable:execute 
      ~clear_to:(zero 8)
      i.byte_in
    -- "host_data_low"
  in

  (* --- HOLD register --- *)

  let hold_next = wire 1 in

  let hold =
    reg spec ~clear_to:vdd hold_next
    -- "host_hold"
  in

  (* --- Command decode --- *)

  let command_is opcode =
    command ==:. opcode
  in

  let is_status = command_is Command.status in
  let is_stop = command_is Command.stop in
  let is_restart = command_is Command.restart in
  let is_resume = command_is Command.resume in
  
  let is_write_instr = command_is Command.write_instr in
  let is_read_instr = command_is Command.read_instr in

  let is_read_state = command_is Command.read_state in
  let is_write_state = command_is Command.write_state in

  let known =
    is_status
    |: is_stop
    |: is_restart
    |: is_resume
    |: is_write_instr
    |: is_read_instr
    |: is_read_state
    |: is_write_state
  in

  (* --- Command groups --- *)

  let is_instr_access =
    is_write_instr |: is_read_instr
  in

  let is_state_access =
    is_read_state |: is_write_state 
  in

  let is_control =
    is_status |: is_stop |: is_restart |: is_resume
  in

  let is_read =
    is_read_instr |: is_read_state 
  in

  (* --- Validation --- *)

  (* Check 1: command must be recognized. *)

  let bad_command =
    (~:known)
    -- "host_bad_command"
  in

  (* Check 2: validate the full 8-bit address before truncating.
  
     Instruction addresses: 0..63
     State selectors:       0..5
  *)

  let bad_address =
    ((is_instr_access &: (address >:. 63))
      |: (is_state_access &: (address >:. 5)))
    -- "host_bad_address"
  in

  (* Check 3: reserved fields must be zero. *)

  let address_nonzero = address <>:. 0 in
  let data_nonzero = data <>:. 0 in
  let data_high_nonzero = data_high <>:. 0 in

  let bad_reserved =
    ((is_control &: (address_nonzero |: data_nonzero))
      |: (is_read &: data_nonzero)
      |: (is_write_state &: data_high_nonzero))
    -- "host_bad_reserved"
  in

  (* Check 4: commands that require HOLD. *)

  let requires_hold =
    is_write_instr
    |: is_read_instr
    |: is_write_state
    |: is_resume
  in

  let bad_hold =
    (requires_hold &: ~:hold)
    -- "host_bad_hold"
  in

  (* First failing check determines the result code.
  
     Priority:
      unknown command
      invalid address
      invalid reserved field
      CPU not held
  *)

  let result =
    mux2 bad_command
      (byte Result_code.unknown_command)
      (mux2 bad_address
        (byte Result_code.invalid_address)
        (mux2 bad_reserved
          (byte Result_code.invalid_reserved_field)
          (mux2 bad_hold
            (byte Result_code.not_held)
            (byte Result_code.success))))
    -- "host_result"
  in

  let ok = result ==:. Result_code.success in

  (* --- Accepted command execution --- *)

  let accepted = (execute &: ok) -- "host_accepted" in

  let accept_stop = accepted &: is_stop in
  let accept_restart = accepted &: is_restart in
  let accept_resume = accepted &: is_resume in

  let accept_write_instr = accepted &: is_write_instr in
  let accept_write_state = accepted &: is_write_state in

  (* --- Registered action pulses --- *)

  (* Register the action signals to avoid a long combinational
     path from command validation into the CPU and program memory.
     
     Each action is asserted for one core clock cycle.
  *)

  let do_stop = reg spec ~clear_to:gnd accept_stop -- "host_do_stop" in

  let do_restart = reg spec ~clear_to:gnd accept_restart -- "host_do_restart" in

  let do_resume = reg spec ~clear_to:gnd accept_resume -- "host_do_resume" in

  let do_write_instr = reg spec ~clear_to:gnd accept_write_instr -- "host_do_write_instr" in

  let do_write_state = reg spec ~clear_to:gnd accept_write_state -- "host_do_write_state" in

  (* --- HOLD next-state logic --- *)

  (* RESTART may be accepted while the CPU is running.
  
     Assert HOLD when RESTART is accepted, so HOLD is high
     throughout the registered cpu_reset pulse.
     
     On the following edge, apply the CPU reset and release HOLD.
     RESUME follows the same release sequence, but without reset.
  *)

  let hold_next_value =
    mux2 (do_restart |: do_resume) gnd
      (mux2 (do_stop |: accept_restart) vdd
        hold)
  in

  hold_next <-- hold_next_value;

  (* --- Response generation --- *)

  (* STATUS word:
      [15:14] reserved
      [13:8]  PC
      [7:3]   reserved
      [2]     HELD
      [1:0]   halt status
  *)

  let status_word = zero 2 @: i.pc @: zero 5 @: hold @: i.halt_status in

  (* State selectors:
      0 X
      1 Y
      2 C
      3 PINS_OUT
      4 PINS_OE
      5 UO_OUT
      6, 7 reserved
  *)

  let state_sel = drop_top address ~width:5 in

  let state_value =
    mux state_sel
      [ i.x
      ; i.y
      ; i.c
      ; i.pins_out
      ; i.pins_oe
      ; i.uo_out
      ; zero 8
      ; zero 8
      ]
  in

  let read_state_word = zero 8 @: state_value in

  (* Only read commands produce nonzero response data.
     Rejected commands always return zero. *)
  
  let response_value =
    mux2 ok
      (mux2 is_status status_word
        (mux2 is_read_instr i.prog_read_data
          (mux2 is_read_state read_state_word
            (zero 16))))
      (zero 16)
  in

  (* --- Capture result and response --- *)

  (* Capture both at the execution edge.
     They remain stable throughout response bytes 4..6,
     even if the CPU continues running. *)
  
  let result_reg =
    reg spec
      ~enable:execute
      ~clear_to:(zero 8)
      result
    -- "host_result_reg"
  in

  let response =
    reg spec 
      ~enable:execute 
      ~clear_to:(zero 16)
      response_value 
    -- "host_response"
  in

  let response_high = drop_bottom response ~width:8 in

  let response_low = drop_top response ~width:8 in

  (* --- SPI transmit byte selection --- *)

  (* byte_count is the number of complete bytes received.
     It selects the next byte to transmit.
     
     Slots 0..3: zero
     Slot 4:     result code
     Slot 5:     response high
     Slot 6:     response low
     Slot 7:     zero
  *)

  let tx_byte =
    mux i.byte_count
      [ zero 8
      ; zero 8
      ; zero 8
      ; zero 8
      ; result_reg
      ; response_high
      ; response_low
      ; zero 8
      ]
    -- "host_tx_byte"
  in

  (* --- Outputs --- *)

  { O.tx_byte
  
  ; hold
  ; cpu_reset = do_restart
  ; resume = do_resume

  ; prog_we = do_write_instr
  ; prog_addr = drop_top address ~width:2
  ; prog_data = data_high @: data_low

  ; state_we = do_write_state
  ; state_sel
  ; state_data = data_low
  }
;;
