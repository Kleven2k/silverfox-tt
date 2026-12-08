open! Core
open! Hardcaml
open Silverfox
open Cpu_sim
open Instructions

(* --- Test fixtures --- *)

let load_set_x_b2_halt sim inputs =
  load_instruction sim inputs ~addr:0 (set_reg Isa.Register.X 0xB2);
  load_instruction sim inputs ~addr:1 halt
;;

(* --- Reset / program-memory tests --- *)

let%test_unit "cpu_reset preserves program memory" =
  let sim = create_sim () in
  let inputs = Cyclesim.inputs sim in
  let outputs = Cyclesim.outputs sim in

  inputs.ui_in := Bits.zero Isa.Arch.data_width;
  inputs.uio_in := Bits.zero Isa.Arch.data_width;

  reset_dut sim inputs;
  load_set_x_b2_halt sim inputs;

  (* SET X, 0xB2 *)
  run_cycles sim inputs 1;

  [%test_result: int] (get_int outputs.x) ~expect:0xB2;

  [%test_result: int] (get_int outputs.pc) ~expect:1;

  (* HALT *)
  run_cycles sim inputs 1;

  [%test_result: int] (get_int outputs.halt_status) ~expect:Cpu.Halt_status.halt_instruction;
  [%test_result: int] (get_int outputs.pc) ~expect:1;

  (* Restart CPU only. *)
  cpu_restart sim inputs;

  [%test_result: int] (get_int outputs.x) ~expect:0;

  [%test_result: int] (get_int outputs.pc) ~expect:0;

  [%test_result: int] (get_int outputs.halt_status) ~expect:Cpu.Halt_status.running;

  (* Program must still exist. *)
  run_cycles sim inputs 1;

  [%test_result: int] (get_int outputs.x) ~expect:0xB2;

  [%test_result: int] (get_int outputs.pc) ~expect:1;

  run_cycles sim inputs 1;

  [%test_result: int] (get_int outputs.halt_status) ~expect:Cpu.Halt_status.halt_instruction
;;

let%test_unit "global reset clears program memory to HALT" =
  let sim = create_sim () in
  let inputs = Cyclesim.inputs sim in
  let outputs = Cyclesim.outputs sim in

  inputs.ui_in := Bits.zero Isa.Arch.data_width;
  inputs.uio_in := Bits.zero Isa.Arch.data_width;

  reset_dut sim inputs;
  load_set_x_b2_halt sim inputs;

  (* Prove loaded program works first. *)
  run_cycles sim inputs 1;

  [%test_result: int] (get_int outputs.x) ~expect:0xB2;

  run_cycles sim inputs 1;

  [%test_result: int] (get_int outputs.halt_status) ~expect:Cpu.Halt_status.halt_instruction;

  (* Global reset clears CPU + memory. *)
  reset_dut sim inputs;

  [%test_result: int] (get_int outputs.x) ~expect:0;

  [%test_result: int] (get_int outputs.pc) ~expect:0;

  [%test_result: int] (get_int outputs.halt_status) ~expect:Cpu.Halt_status.running;

  (* Address 0 must now contain reset HALT, not SET X, 0xB2. *)
  run_cycles sim inputs 1;

  [%test_result: int] (get_int outputs.x) ~expect:0;

  [%test_result: int] (get_int outputs.pc) ~expect:0;

  [%test_result: int] (get_int outputs.halt_status) ~expect:Cpu.Halt_status.halt_instruction
;;

(* --- prog_we tests --- *)

let%test_unit "prog_we pauses CPU execution" =
  let sim = create_sim () in
  let inputs = Cyclesim.inputs sim in
  let outputs = Cyclesim.outputs sim in

  inputs.ui_in := Bits.zero Isa.Arch.data_width;
  inputs.uio_in := Bits.zero Isa.Arch.data_width;

  reset_dut sim inputs;
  load_set_x_b2_halt sim inputs;

  (* CPU must not execute SET while programming mode is active. *)
  hold_prog_we sim inputs 3;

  [%test_result: int] (get_int outputs.pc) ~expect:0;
  [%test_result: int] (get_int outputs.x) ~expect:0;
  [%test_result: int] 
    (get_int outputs.halt_status) 
    ~expect:Cpu.Halt_status.running;

  (* Release programming mode and execute SET X, 0xB2. *)
  run_cycles sim inputs 1;

  [%test_result: int] (get_int outputs.x) ~expect:0xB2;
  [%test_result: int] (get_int outputs.pc) ~expect:1
;;

let%test_unit "prog_we and hold freeze DELAY countdown" =
  List.iter [ hold_prog_we; hold_cpu ] ~f:(fun pause ->
    let sim = create_sim () in
    let inputs = Cyclesim.inputs sim in
    let outputs = Cyclesim.outputs sim in

    inputs.ui_in := Bits.zero Isa.Arch.data_width;
    inputs.uio_in := Bits.zero Isa.Arch.data_width;

    reset_dut sim inputs;

    load_instruction sim inputs ~addr:0 (delay 5);
    load_instruction sim inputs ~addr:1
      (set_reg Isa.Register.X 0xB2);
    load_instruction sim inputs ~addr:2
      halt;

    cpu_restart sim inputs;

    (* Start DELAY and execute one countdown cycle. *)
    run_cycles sim inputs 2;

    [%test_result: int] (get_int outputs.pc) ~expect:0;
    [%test_result: int] (get_int outputs.delay_remaining) ~expect:3;

    (* While held, the decoder sees the word at prog_addr, not at PC.
       Point it at the DELAY so the paused cycles decode the same word. *)
    set_int inputs.prog_addr ~width:Isa.Arch.pc_width 0;

    (* Both programming and host hold must freeze the countdown. *)
    pause sim inputs 3;

    [%test_result: int] (get_int outputs.pc) ~expect:0;
    [%test_result: int] (get_int outputs.delay_remaining) ~expect:3;

    (* Finish the remaining three countdown cycles. *)
    run_cycles sim inputs 3;

    [%test_result: int] (get_int outputs.pc) ~expect:1;
    [%test_result: int] (get_int outputs.delay_remaining) ~expect:0;
    [%test_result: int] (get_int outputs.x) ~expect:0;

    (* SET executes only now. *)
    run_cycles sim inputs 1;

    [%test_result: int] (get_int outputs.x) ~expect:0xB2)
;;

let%test_unit "prog_we and hold freeze C during C_nz_dec" =
  List.iter [ hold_prog_we; hold_cpu ] ~f:(fun pause ->
    let sim = create_sim () in
    let inputs = Cyclesim.inputs sim in
    let outputs = Cyclesim.outputs sim in

    inputs.ui_in := Bits.zero Isa.Arch.data_width;
    inputs.uio_in := Bits.zero Isa.Arch.data_width;
    
    reset_dut sim inputs;

    load_instruction sim inputs ~addr:0
      (set_reg Isa.Register.C 3);
    load_instruction sim inputs ~addr:1
      (jmp_c_nz_dec 1);
    load_instruction sim inputs ~addr:2
      halt;

    cpu_restart sim inputs;

    (* SET C, 3 *)
    run_cycles sim inputs 1;

    [%test_result: int] (get_int outputs.c) ~expect:3;
    [%test_result: int] (get_int outputs.pc) ~expect:1;

    (* While held, the decoder sees the word at prog_addr, not at PC.
       Point it at the C_nz_dec so the paused cycles decode the same word. *)
    set_int inputs.prog_addr ~width:Isa.Arch.pc_width 1;
    
    pause sim inputs 3;

    [%test_result: int] (get_int outputs.c) ~expect:3;
    [%test_result: int] (get_int outputs.pc) ~expect:1;

    (* 3 -> 2, jump
      2 -> 1, jump
      1 -> 0, fall through *)
    run_cycles sim inputs 3;

    [%test_result: int] (get_int outputs.c) ~expect:0;
    [%test_result: int] (get_int outputs.pc) ~expect:2)
;;

let%test_unit "prog_we and hold suppress illegal-instruction trap" =
  List.iter [ hold_prog_we; hold_cpu ] ~f:(fun pause ->
    let sim = create_sim () in
    let inputs = Cyclesim.inputs sim in
    let outputs = Cyclesim.outputs sim in

    inputs.ui_in := Bits.zero Isa.Arch.data_width;
    inputs.uio_in := Bits.zero Isa.Arch.data_width;

    reset_dut sim inputs;

    (* SET with destination 110: a reserved code, so the decoder marks it
       illegal. *)
    let illegal_word =
      0
      |> Isa.Field.put Isa.Field.opcode (Isa.Opcode.to_bits Isa.Opcode.Set)
      |> Isa.Field.put Isa.Field.arg1 0b110
    in

    load_word sim inputs ~addr:0 ~data:illegal_word;

    cpu_restart sim inputs;

    [%test_result: int] (get_int outputs.pc) ~expect:0;
    [%test_result: int] (get_int outputs.halt_status)
      ~expect:Cpu.Halt_status.running;

    (* While held, the decoder sees the word at prog_addr, not at PC.
       Point it at the illegal word: otherwise the paused cycles would decode
       a legal word, and a trap that ignored the pause could go unnoticed. *)
    set_int inputs.prog_addr ~width:Isa.Arch.pc_width 0;

    pause sim inputs 3;

    [%test_result: int] (get_int outputs.pc) ~expect:0;
    [%test_result: int] (get_int outputs.halt_status)
      ~expect:Cpu.Halt_status.running;

    (* Release the pause: the illegal instruction now traps. *)
    run_cycles sim inputs 1;

    [%test_result: int] (get_int outputs.pc) ~expect:0;
    [%test_result: int] (get_int outputs.halt_status)
      ~expect:Cpu.Halt_status.illegal_instruction)
;;

let%test_unit "hold does not write program memory" =
  let sim = create_sim () in
  let inputs = Cyclesim.inputs sim in
  let outputs = Cyclesim.outputs sim in

  inputs.ui_in := Bits.zero Isa.Arch.data_width; 
  inputs.uio_in := Bits.zero Isa.Arch.data_width;

  reset_dut sim inputs;
  load_set_x_b2_halt sim inputs;
  cpu_restart sim inputs;

  (* Present a different instruction on the write port,
     but leave prog_we low. *)
  set_int inputs.prog_addr ~width:Isa.Arch.pc_width 0;

  set_int 
    inputs.prog_data ~width:Isa.Arch.instruction_width
      (Isa.Instruction.encode
        (set_reg Isa.Register.X 0x11));
  
  hold_cpu sim inputs 3;

  (* HOLD must not execute the instruction either. *)
  [%test_result: int] (get_int outputs.pc) ~expect:0;
  [%test_result: int] (get_int outputs.x) ~expect:0;

  run_cycles sim inputs 1;

  (* The original instruction must still be in program memory. *)
  [%test_result: int] (get_int outputs.x) ~expect:0xB2;
  [%test_result: int] (get_int outputs.pc) ~expect:1
;;

let%test_unit "hold reads program memory through the fetch port" =
  let sim = create_sim () in
  let inputs = Cyclesim.inputs sim in
  let outputs = Cyclesim.outputs sim in

  inputs.ui_in := Bits.zero Isa.Arch.data_width;
  inputs.uio_in := Bits.zero Isa.Arch.data_width;

  reset_dut sim inputs;

  let y_marker = set_reg Isa.Register.Y 0xA5 in

  let words = 
    [ 0, nop
    ; 1, set_reg Isa.Register.X 0x5A
    ; Isa.Arch.program_words - 1, y_marker
    ]
  in

  (* Load three distinct instructions. *)
  List.iter words ~f:(fun (addr, instruction) ->
    load_instruction sim inputs ~addr instruction);

  cpu_restart sim inputs;

  (* Host takes ownership of the shared memory read port. *)
  inputs.hold := Bits.vdd;

  List.iter words ~f:(fun (addr, instruction) -> 
    set_int inputs.prog_addr ~width:Isa.Arch.pc_width addr;
    
    Cyclesim.cycle sim;
    
    [%test_result: int]
      (get_int outputs.prog_read_data)
      ~expect:(Isa.Instruction.encode instruction);
    
    (* Reading memory must not advance the CPU. *)
    [%test_result: int] (get_int outputs.pc) ~expect:0;
    
    [%test_result: int] (get_int outputs.x) ~expect:0;
    [%test_result: int] (get_int outputs.y) ~expect:0);

  (* Release HOLD. The NOP at PC=0 executes. *)
  run_cycles sim inputs 1;

  [%test_result: int] (get_int outputs.pc) ~expect:1;

  (* The read port must now follow PC, not prog_addr (still 63). *)
  [%test_result: int] 
    (get_int outputs.prog_read_data)
    ~expect:(Isa.Instruction.encode
              (set_reg Isa.Register.X 0x5A));
  
  (* Prove the CPU also fetches the correct instruction. *)
  run_cycles sim inputs 1;

  [%test_result: int] (get_int outputs.x) ~expect:0x5A;
  [%test_result: int] (get_int outputs.y) ~expect:0;
  [%test_result: int] (get_int outputs.pc) ~expect:2
;;

(* --- RESUME tests --- *)

let%test_unit "resume after HALT continues at PC + 1 and keeps state" =
  let sim = create_sim () in
  let inputs = Cyclesim.inputs sim in
  let outputs = Cyclesim.outputs sim in

  inputs.ui_in := Bits.zero Isa.Arch.data_width;
  inputs.uio_in := Bits.zero Isa.Arch.data_width;

  reset_dut sim inputs;

  let program =
    [ set_reg Isa.Register.X 0x5A
    ; halt
    ; set_reg Isa.Register.Y 0x11
    ; halt
    ]
  in

  List.iteri program ~f:(fun addr instruction ->
    load_instruction sim inputs ~addr instruction);

  cpu_restart sim inputs;

  (* SET X, followed by HALT. *)
  run_cycles sim inputs 2;

  [%test_result: int] (get_int outputs.pc) ~expect:1;
  [%test_result: int] (get_int outputs.x) ~expect:0x5A;

  [%test_result: int] 
    (get_int outputs.halt_status)
    ~expect:Cpu.Halt_status.halt_instruction;

  (* RESUME advances past HALT without clearing state. *)
  resume_cpu sim inputs;

  [%test_result: int] (get_int outputs.pc) ~expect:2;
  [%test_result: int] (get_int outputs.x) ~expect:0x5A;
  [%test_result: int] (get_int outputs.y) ~expect:0;

  [%test_result: int]
    (get_int outputs.halt_status)
    ~expect:Cpu.Halt_status.running;

  (* Release HOLD and execute SET Y. *)
  run_cycles sim inputs 1;

  [%test_result: int] (get_int outputs.pc) ~expect:3;
  [%test_result: int] (get_int outputs.y) ~expect:0x11;
  [%test_result: int] (get_int outputs.x) ~expect:0x5A;

  (* The following HALT must still work. *)
  run_cycles sim inputs 1;

  [%test_result: int] (get_int outputs.pc) ~expect:3;

  [%test_result: int] 
    (get_int outputs.halt_status)
    ~expect:Cpu.Halt_status.halt_instruction
;;

let%test_unit "resume does not clear an illegal-instruction trap" =
  let sim = create_sim () in
  let inputs = Cyclesim.inputs sim in
  let outputs = Cyclesim.outputs sim in

  inputs.ui_in := Bits.zero Isa.Arch.data_width;
  inputs.uio_in := Bits.zero Isa.Arch.data_width;

  reset_dut sim inputs;

  (* SET with reserved destination 110. *)
  let illegal_word =
    0
    |> Isa.Field.put Isa.Field.opcode (Isa.Opcode.to_bits Isa.Opcode.Set)
    |> Isa.Field.put Isa.Field.arg1 0b110
  in

  load_word sim inputs ~addr:0 ~data:illegal_word;

  cpu_restart sim inputs;

  (* Execute the illegal instruction. *)
  run_cycles sim inputs 1;

  [%test_result: int] (get_int outputs.pc) ~expect:0;

  [%test_result: int]
    (get_int outputs.halt_status)
    ~expect:Cpu.Halt_status.illegal_instruction;

  (* RESUME must not clear an illegal trap. *)
  resume_cpu sim inputs;

  [%test_result: int] (get_int outputs.pc) ~expect:0;

  [%test_result: int]
    (get_int outputs.halt_status)
    ~expect:Cpu.Halt_status.illegal_instruction;

  (* Releasing HOLD must not resume execution. *)
  run_cycles sim inputs 2;

  [%test_result: int] (get_int outputs.pc) ~expect:0;

  [%test_result: int] 
    (get_int outputs.halt_status)
    ~expect:Cpu.Halt_status.illegal_instruction
;;

let%test_unit "resume while running does nothing by itself" =
  let sim = create_sim () in
  let inputs = Cyclesim.inputs sim in
  let outputs = Cyclesim.outputs sim in

  inputs.ui_in := Bits.zero Isa.Arch.data_width;
  inputs.uio_in := Bits.zero Isa.Arch.data_width;

  reset_dut sim inputs;

  let program =
    [ nop
    ; nop
    ; halt
    ]
  in

  List.iteri program ~f:(fun addr instruction ->
    load_instruction sim inputs ~addr instruction);

  cpu_restart sim inputs;

  (* Execute the first NOP. *)
  run_cycles sim inputs 1;

  [%test_result: int] (get_int outputs.pc) ~expect:1;

  [%test_result: int]
    (get_int outputs.halt_status)
    ~expect:Cpu.Halt_status.running;

  (* Point the shared read port at the current instruction. *)
  set_int inputs.prog_addr ~width:Isa.Arch.pc_width 1;

  (* RESUME while running must not advance PC. *)
  resume_cpu sim inputs;

  [%test_result: int] (get_int outputs.pc) ~expect:1;

  [%test_result: int]
    (get_int outputs.halt_status)
    ~expect:Cpu.Halt_status.running;

  (* Release HOLD and execute the second NOP. *)
  run_cycles sim inputs 1;

  [%test_result: int] (get_int outputs.pc) ~expect:2;

  [%test_result: int]
    (get_int outputs.halt_status)
    ~expect:Cpu.Halt_status.running
;;

(* --- WRITE_STATE tests --- *)

let%test_unit "WRITE_STATE writes exactly the selected register" =
  let sim = create_sim () in
  let inputs = Cyclesim.inputs sim in
  let outputs = Cyclesim.outputs sim in

  inputs.ui_in := Bits.zero Isa.Arch.data_width;
  inputs.uio_in := Bits.zero Isa.Arch.data_width;

  reset_dut sim inputs;
  cpu_restart sim inputs;

  let read_state () =
    [ get_int outputs.x
    ; get_int outputs.y
    ; get_int outputs.c
    ; get_int outputs.pins_out
    ; get_int outputs.pins_oe
    ; get_int outputs.uo_out
    ]
  in

  (* All writable registers start at zero. *)
  [%test_result: int list]
    (read_state ())
    ~expect:[ 0; 0; 0; 0; 0; 0 ];

  let values =
    [ 0x11
    ; 0x22
    ; 0x33
    ; 0x44
    ; 0x55
    ; 0x66
    ]
  in

  List.iteri values ~f:(fun sel data ->
    write_state sim inputs ~sel ~data;

    (* Previously written registers retain their values.
       Registers not yet written must still be zero. *)
    let expected =
      List.mapi values ~f:(fun index value ->
        if index <= sel
        then value
        else 0)
    in

    [%test_result: int list]
      (read_state ())
      ~expect:expected;

    (* Host writes must not execute instructions. *)
    [%test_result: int] (get_int outputs.pc) ~expect:0;

    [%test_result: int]
      (get_int outputs.halt_status)
      ~expect:Cpu.Halt_status.running);

  (* Changing state_data without state_we must do nothing. *)
  set_int inputs.state_data ~width:Isa.Arch.data_width 0xFF;

  cycle_n sim 3;

  [%test_result: int list]
    (read_state ())
    ~expect:values;

  [%test_result: int] (get_int outputs.pc) ~expect:0
;;

(* --- Host data-path tests --- *)

let%test_unit "host data path: write X, resume, the program uses it" =
  let sim = create_sim () in
  let inputs = Cyclesim.inputs sim in
  let outputs = Cyclesim.outputs sim in

  inputs.ui_in := Bits.zero Isa.Arch.data_width;
  inputs.uio_in := Bits.zero Isa.Arch.data_width;

  reset_dut sim inputs;

  let program =
    [ halt
    ; Isa.Instruction.Mov
        { destination = Isa.Mov.Destination.Uo_out
        ; source = Isa.Mov.Source.X
        }
    ; halt
    ]
  in

  List.iteri program ~f:(fun addr instruction ->
    load_instruction sim inputs ~addr instruction);

  cpu_restart sim inputs;

  (* The program yields control to the host. *)
  run_cycles sim inputs 1;

  [%test_result: int] (get_int outputs.pc) ~expect:0;

  [%test_result: int]
    (get_int outputs.halt_status)
    ~expect:Cpu.Halt_status.halt_instruction;

  (* The host supplies data through X. *)
  write_state sim inputs ~sel:0 ~data:0xA5;

  [%test_result: int] (get_int outputs.x) ~expect:0xA5;
  [%test_result: int] (get_int outputs.uo_out) ~expect:0;
  [%test_result: int] (get_int outputs.pc) ~expect:0;

  [%test_result: int]
    (get_int outputs.halt_status)
    ~expect:Cpu.Halt_status.halt_instruction;

  (* Resume without clearing the host-supplied data. *)
  resume_cpu sim inputs;

  [%test_result: int] (get_int outputs.pc) ~expect:1;
  [%test_result: int] (get_int outputs.x) ~expect:0xA5;
  [%test_result: int] (get_int outputs.uo_out) ~expect:0;

  [%test_result: int]
    (get_int outputs.halt_status)
    ~expect:Cpu.Halt_status.running;

  (* Release HOLD and execute MOV UO_OUT, X. *)
  run_cycles sim inputs 1;

  [%test_result: int] (get_int outputs.uo_out) ~expect:0xA5;
  [%test_result: int] (get_int outputs.pc) ~expect:2;

  (* Yield to the host again. *)
  run_cycles sim inputs 1;

  [%test_result: int] (get_int outputs.pc) ~expect:2;

  [%test_result: int]
    (get_int outputs.halt_status)
    ~expect:Cpu.Halt_status.halt_instruction
;;
