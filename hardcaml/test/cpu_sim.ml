open! Core 
open! Hardcaml
open Silverfox 

module Sim =
  Cyclesim.With_interface
    (Cpu.I)
    (Cpu.O)

let create_sim () =
  let scope =
    Scope.create ~flatten_design:true ()
  in
  Sim.create (Cpu.create scope)
;;

let set_int signal ~width value =
  signal := Bits.of_unsigned_int ~width value 
;;

let get_int signal =
  Bits.to_unsigned_int !signal 
;;

let cycle_n sim n = 
  for _ = 1 to n do 
    Cyclesim.cycle sim
  done
;;

(* --- Host-control initialization --- *)

let clear_host_actions (inputs : _ Cpu.I.t) =
  inputs.resume := Bits.gnd;
  inputs.state_we := Bits.gnd;
  
  inputs.state_sel := Bits.zero 3;
  inputs.state_data := Bits.zero Isa.Arch.data_width
;;

(* --- Reset helpers --- *)

let reset_dut sim (inputs : _ Cpu.I.t) =
  inputs.reset := Bits.vdd;
  inputs.cpu_reset := Bits.gnd;
  inputs.hold := Bits.gnd;
  inputs.prog_we := Bits.gnd;

  clear_host_actions inputs;

  Cyclesim.cycle sim;

  inputs.reset := Bits.gnd
;;

let cpu_restart sim (inputs : _ Cpu.I.t) =
  inputs.reset := Bits.gnd;
  inputs.cpu_reset := Bits.vdd;
  inputs.hold := Bits.gnd;
  inputs.prog_we := Bits.gnd;

  clear_host_actions inputs;

  Cyclesim.cycle sim;

  inputs.cpu_reset := Bits.gnd
;;

(* --- Program-memory helpers --- *)

let load_word sim (inputs : _ Cpu.I.t) ~addr ~data =
  inputs.prog_we := Bits.vdd;

  set_int
    inputs.prog_addr
    ~width:Isa.Arch.pc_width
    addr;

  set_int
    inputs.prog_data
    ~width:Isa.Arch.instruction_width
    data;

  Cyclesim.cycle sim;

  inputs.prog_we := Bits.gnd
;;

let load_instruction sim inputs ~addr instruction =
  load_word
    sim
    inputs
    ~addr
    ~data:(Isa.Instruction.encode instruction)
;;

(* Hold programming mode active without changing the program under test.
   Address 63 is repeatedly written with HALT, its reset value.
   
   Use this only on tests where the last program word is intentionally unused. *)
let hold_prog_we sim (inputs : _ Cpu.I.t) n =
  inputs.prog_we := Bits.vdd;

  set_int
    inputs.prog_addr
    ~width:Isa.Arch.pc_width
    (Isa.Arch.program_words - 1);

  set_int 
    inputs.prog_data
    ~width:Isa.Arch.instruction_width
    (Isa.Instruction.encode
      (Isa.Instruction.Sys Isa.Sys.Halt));

  cycle_n sim n;

  inputs.prog_we := Bits.gnd
;;

(* --- Host execution-control helpers --- *)

let hold_cpu sim (inputs : _ Cpu.I.t) n =
  inputs.hold := Bits.vdd;
  cycle_n sim n;
  inputs.hold := Bits.gnd
;;

(* Pulse RESUME while held.
   Leave HOLD asserted so the caller can inspect the result. *)
let resume_cpu sim (inputs : _ Cpu.I.t) =
  inputs.hold := Bits.vdd;
  inputs.prog_we := Bits.gnd;
  inputs.state_we := Bits.gnd;
  inputs.resume := Bits.vdd;

  Cyclesim.cycle sim;

  inputs.resume := Bits.gnd
;;

(* Write one architectural register while held.
   LeaveHOLD asserted after the write. *)
let write_state sim (inputs : _ Cpu.I.t) ~sel ~data =
  inputs.hold := Bits.vdd;
  inputs.prog_we := Bits.gnd;
  inputs.resume := Bits.gnd;

  set_int inputs.state_sel ~width:3 sel;

  set_int inputs.state_data ~width:Isa.Arch.data_width data;

  inputs.state_we := Bits.vdd;

  Cyclesim.cycle sim;

  inputs.state_we := Bits.gnd
;;

(* --- Execution helpers --- *)

let run_cycles sim (inputs : _ Cpu.I.t) n =
  inputs.hold := Bits.gnd;
  inputs.prog_we := Bits.gnd;
  inputs.resume := Bits.gnd;
  inputs.state_we := Bits.gnd;
  cycle_n sim n
;;
