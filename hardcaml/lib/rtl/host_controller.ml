open! Core
open! Hardcaml
open Signal

let max_cores = 4

(* --- Core-to-host interface --- *)

module Core_in = struct 
  type 'a t =
    { pc : 'a [@bits Isa.Arch.pc_width]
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

(* --- Host-to-core interface --- *)

module Core_out = struct
  type 'a t =
    { hold : 'a 
    ; cpu_reset : 'a
    ; resume : 'a

    ; prog_we : 'a
    ; prog_addr : 'a [@bits Isa.Arch.pc_width]
    ; prog_data : 'a [@bits Isa.Arch.instruction_width]

    ; state_we : 'a
    ; state_sel : 'a [@bits 3]
    ; state_data : 'a [@bits Isa.Arch.data_width]
    }
  [@@deriving hardcaml]
end

(* --- Multicore host-controller inputs --- *)

module I = struct 
  type 'a t =
    { clock : 'a
    ; reset : 'a 

    (* SPI slave interface. *)

    ; byte_valid : 'a 
    ; byte_index : 'a [@bits 3]
    ; byte_in : 'a [@bits 8]
    ; byte_count : 'a [@bits 3]

    (* Architectural state from each core. *)

    ; cores : 'a Core_in.t list [@length max_cores]
    }
  [@@deriving hardcaml]
end

(* --- Multicore host-controller outputs --- *)

module O = struct
  type 'a t =
    { tx_byte : 'a [@bits 8]
    
    (* Independent control interface for each core. *)

    ; cores : 'a Core_out.t list [@length max_cores]

    (* Two ownership bits per physical pin. *)

    ; uo_owners : 'a [@bits 16]
    ; uio_owners : 'a [@bits 16]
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

  let write_owners = 0x30
  let read_owners = 0x31
end

module Result_code = struct
  let success = 0x00
  let unknown_command = 0x01
  let invalid_address = 0x02
  let not_held = 0x03
  let invalid_reserved_field = 0x04
end

let invalid_owner_fields ~num_cores data =
  if num_cores = max_cores
  then gnd
  else
    List.init 8 ~f:(fun pin ->
      select data
        ~high:((2 * pin) + 1)
        ~low:(2 * pin))
    |> List.map ~f:(fun owner ->
      owner >=:. num_cores)
    |> List.fold ~init:gnd ~f:(|:)
;;

(* --- Host controller --- *)

let create ?(num_cores = max_cores) _scope (i : _ I.t) =
  (* --- Configuration validation --- *)

  if num_cores < 1 || num_cores > max_cores
  then
  invalid_arg "Host_controller: num_cores must be between 1 and 4";

  (* --- Register specification --- *)

  let spec =
    Reg_spec.create 
      ~clock:i.clock 
      ~clear:i.reset 
      ()
  in

  let byte value = 
    of_int_trunc ~width:8 value 
  in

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

  (* Retain the low byte for registered actions. *)

  let data_low =
    reg spec
      ~enable:execute 
      ~clear_to:(zero 8)
      i.byte_in
    -- "host_data_low"
  in

  let registered_data =
    data_high @: data_low
  in

  (* --- Address decoding --- *)

  (* Instruction access:
       [7:6] core
       [5:0] program-memory address

     State access:
       [7:6] core
       [5:3] reserved
       [2:0] state selector

     Ownership access:
       address = 0: UO
       address = 1: UIO
  *)

  let core =
    drop_bottom address ~width:6 
    -- "host_core"
  in

  let word_addr =
    drop_top address ~width:2 
    -- "host_word_addr"
  in

  let state_sel =
    drop_top address ~width:5 
    -- "host_state_sel"
  in

  let state_upper =
    drop_top
      (drop_bottom address ~width:3) 
      ~width:2 
    -- "host_state_upper"
  in

  (* All possible 2-bit core numbers are valid when
     four cores are instantiated. *)

  (* Named only when it is real logic: naming the shared constant vdd
     would put the name on every vdd in the netlist. *)
  let core_exists =
    if num_cores = max_cores
    then vdd
    else (core <:. num_cores) -- "host_core_exists"
  in

  (* --- Per-core HOLD registers --- *)

  (* Every core has independent execution control.
  
     All cores start held after global reset.
  *)

  let hold_next = 
    List.init max_cores ~f:(fun _ ->
      wire 1)
  in

  let holds =
    List.mapi hold_next ~f:(fun k next ->
      reg spec
        ~clear_to:vdd
        next
      -- (sprintf "host_hold_%d" k))
  in

  (* Only the addressed core participates in HOLD validation. *)

  let selected_hold =
    mux core holds
    -- "host_selected_hold"
  in

  (* --- Command decoding --- *)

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

  let is_write_owners = command_is Command.write_owners in

  let is_read_owners = command_is Command.read_owners in

  (* --- Command groups --- *)

  let is_instr_access =
    is_write_instr |: is_read_instr
  in

  let is_state_access =
    is_read_state |: is_write_state
  in

  let is_control =
    is_status
    |: is_stop
    |: is_restart
    |: is_resume
  in

  let is_owner_cmd =
    is_write_owners |: is_read_owners
  in

  let is_core_cmd =
    is_control
    |: is_instr_access
    |: is_state_access
  in

  let known =
    is_core_cmd |: is_owner_cmd
  in

  (* ==================================================== *)
  (* Command Validation                                   *)
  (* ==================================================== *)

  (* Check 1: command must be recognized. *)

  let bad_command =
    (~:known)
    -- "host_bad_command"
  in

  (* Check 2: address validity
  
     Core commands:
       The addressed core must exist.

     Instruction access:
       All six-bit word addresses are valid.

     State access:
       Selectors 0..5 are valid.

     Ownership access:
       Bank 0 = UO
       Bank 1 = UIO
  *)

  let bad_address =
    ((is_core_cmd &: ~:core_exists)
     |: (is_state_access &: (state_sel >:. 5))
     |: (is_owner_cmd &: (address >:. 1)))
    -- "host_bad_address"
  in

  (* Check 3: reserved fields must be zero. *)

  let word_addr_nonzero = 
    word_addr <>:. 0 
  in

  let state_upper_nonzero =
    state_upper <>:. 0
  in

  let data_nonzero = 
    data <>:. 0 
  in
  
  let data_high_nonzero = 
    data_high <>:. 0 
  in

  (* Not named: with four cores this is the constant gnd. *)
  let bad_owner =
    invalid_owner_fields ~num_cores data
  in

  let bad_reserved =
    ((is_control 
      &: (word_addr_nonzero |: data_nonzero))
      
      |: (is_read_instr &: data_nonzero)
      
      |: (is_read_state
          &: (state_upper_nonzero |: data_nonzero))
      
      |: (is_write_state 
          &: (state_upper_nonzero |: data_high_nonzero))

      |: (is_read_owners &: data_nonzero)

      |: (is_write_owners &: bad_owner))
    -- "host_bad_reserved"
  in

  (* Check 4: commands requiring the addressed core
     to be held. 
  
     Ownership commands do not require HOLD.
  *)

  let requires_hold =
    is_write_instr
    |: is_read_instr
    |: is_write_state
    |: is_resume
  in

  let bad_hold =
    (requires_hold &: ~:selected_hold)
    -- "host_bad_hold"
  in

  (* First failing check determines the result code.
  
     Priority:
      1. Unknown command
      2. Invalid address
      3. Invalid reserved field
      4. Core not held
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

  let ok = 
    result ==:. Result_code.success 
  in

  (* --- Accepted command execution --- *)

  let accepted = 
    (execute &: ok) 
    -- "host_accepted" 
  in

  let accept_stop = 
    accepted &: is_stop 
  in
  
  let accept_restart = 
    accepted &: is_restart 
  in
  
  let accept_resume = 
    accepted &: is_resume 
  in

  let accept_write_instr = 
    accepted &: is_write_instr 
  in
  
  let accept_write_state = 
    accepted &: is_write_state 
  in

  let accept_write_owners =
    accepted &: is_write_owners
  in

  (* ==================================================== *)
  (* Registered actions                                   *)
  (* ==================================================== *)

  (* Capture the destination together with the action.

     The registered action must never depend on the core
     address of a subsequent request.
  *)

  let action_core =
    reg spec 
      ~enable:execute
      ~clear_to:(zero 2)
      core
    -- "host_action_core"
  in

  let action_bank =
    reg spec
      ~enable:execute
      ~clear_to:gnd
      (lsb address)
    -- "host_action_bank"
  in

  (* Generate one-cycle action pulses. *)

  let do_stop = 
    reg spec ~clear_to:gnd accept_stop 
    -- "host_do_stop" 
  in

  let do_restart = 
    reg spec ~clear_to:gnd accept_restart 
    -- "host_do_restart" 
  in

  let do_resume = 
    reg spec ~clear_to:gnd accept_resume 
    -- "host_do_resume" 
  in

  let do_write_instr = 
    reg spec ~clear_to:gnd accept_write_instr 
    -- "host_do_write_instr" 
  in

  let do_write_state = 
    reg spec ~clear_to:gnd accept_write_state 
    -- "host_do_write_state" 
  in

  let do_write_owners =
    reg spec ~clear_to:gnd accept_write_owners
    -- "host_do_write_owners"
  in

  (* ==================================================== *)
  (* Per-core HOLD next-state logic                       *)
  (* ==================================================== *)

  (* RESTART can be accepted while a core is running.

     Assert HOLD on the acceptance edge, before the
     registered reset pulse is applied.

     The following edge resets the addressed CPU and
     releases its HOLD.
  *)

  List.iteri hold_next ~f:(fun k next ->
    
    let hold_k =
      List.nth_exn holds k
    in
    
    (* Destination of the registered action. *)
    
    let for_k =
      action_core ==:. k
    in
    
    (* Destination of the currently accepted request. *)
    
    let current_for_k =
      core ==:. k
    in
    
    let release_hold =
      (do_restart |: do_resume) &: for_k
    in
    
    let assert_hold =
      (do_stop &: for_k)
      |: (accept_restart &: current_for_k)
    in
    
    let next_value =
      mux2 release_hold gnd
        (mux2 assert_hold vdd hold_k)
    in
    
    next <-- next_value);

  (* ==================================================== *)
  (* Ownership registers                                  *)
  (* ==================================================== *)

  (* Two bits per physical pin.
  
     Reset value zero assigns every pin to core 0.

     Only a validated WRITE_OWNERS command can modify
     either ownership register.
  *)

  let uo_owners =
    reg spec
      ~enable:(do_write_owners &: ~:action_bank)
      ~clear_to:(zero 16)
      registered_data
    -- "host_uo_owners"
  in

  let uio_owners =
    reg spec
      ~enable:(do_write_owners &: action_bank)
      ~clear_to:(zero 16)
      registered_data
    -- "host_uio_owners"
  in

  (* ==================================================== *)
  (* Selected-core architectural state                    *)
  (* ==================================================== *)

  (* Multiplex the state of the addressed core.
  
     Invalid core numbers are rejected by validation
     before any selected value is returned.
  *)

  let select_core f =
    mux core (List.map i.cores ~f)
  in

  let selected : Signal.t Core_in.t =
    { pc = select_core (fun c -> c.pc)
    ; halt_status =
        select_core (fun c -> c.halt_status)

    ; x = select_core (fun c -> c.x)
    ; y = select_core (fun c -> c.y)
    ; c = select_core (fun c -> c.c)

    ; pins_out =
        select_core (fun c -> c.pins_out)

    ; pins_oe =
        select_core (fun c -> c.pins_oe)
    
    ; uo_out =
        select_core (fun c -> c.uo_out)

    ; prog_read_data =
        select_core (fun c -> c.prog_read_data)
    }
  in

  (* ==================================================== *)
  (* Response generation                                  *)
  (* ==================================================== *)

  (* STATUS word:
      [15:14] reserved
      [13:8]  PC
      [7:3]   reserved
      [2]     HELD
      [1:0]   halt status
  *)

  let status_word = 
    zero 2 
    @: selected.pc 
    @: zero 5 
    @: selected_hold 
    @: selected.halt_status 
  in

  (* READ_STATE selectors:
      0: X
      1: Y
      2: C
      3: PINS_OUT
      4: PINS_OE
      5: UO_OUT
      6..7: reserved
  *)

  let state_value =
    mux state_sel
      [ selected.x
      ; selected.y
      ; selected.c
      ; selected.pins_out
      ; selected.pins_oe
      ; selected.uo_out
      ; zero 8
      ; zero 8
      ]
  in

  let read_state_word = 
    zero 8 @: state_value 
  in

  (* READ_OWNERS bank selection. *)

  let read_owners_word =
    mux2 (lsb address)
      uio_owners
      uo_owners
  in

  (* Select response data for successful read requests.

     Write and execution-control commands return zero.
  *)

  let read_response =
    mux2 is_status
      status_word

      (mux2 is_read_instr
        selected.prog_read_data
        
        (mux2 is_read_state
          read_state_word
          
          (mux2 is_read_owners
            read_owners_word
            
            (zero 16))))
  in

  (* Only read commands produce nonzero response data.
     Rejected commands always return zero. *)
  
  let response_value =
    mux2 ok
      read_response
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

  let response_high = 
    drop_bottom response ~width:8 
  in

  let response_low = 
    drop_top response ~width:8 
  in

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

  (* ==================================================== *)
  (* Per-core output routing                              *)
  (* ==================================================== *)

  (* Address and data are broadcast to every core.
  
     Only the addressed core receives the corresponding
     write-enable, reset or resume pulse.

     The request address and data registers remain stable
     during the registered action, under the SPI framing
     contract.
  *)

  let cores =
    List.init max_cores ~f:(fun k ->
      
      let for_k =
        action_core ==:. k
      in
      
      { Core_out.hold =
          List.nth_exn holds k
      
      ; cpu_reset =
          do_restart &: for_k

      ; resume =
          do_resume &: for_k

      ; prog_we =
          do_write_instr &: for_k

      ; prog_addr =
          word_addr

      ; prog_data =
          registered_data

      ; state_we =
          do_write_state &: for_k

      ; state_sel

      ; state_data =
          data_low
      })
  in

  (* --- Controller outputs --- *)

  { O.tx_byte
  ; cores
  ; uo_owners
  ; uio_owners
  }
;;
