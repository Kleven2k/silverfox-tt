open! Core 
open Silverfox

(* ======================================== *)
(* Helpers                                  *)
(* ======================================== *)

let encode_all instructions =
  List.map instructions ~f:Isa.Instruction.encode 
;;

let assemble_words_exn items =
  Asm.assemble items
  |> Or_error.ok_exn
  |> encode_all
;;

let nop_word =
  Isa.Instruction.encode
  (Isa.Instruction.Sys Isa.Sys.Nop)
;;

let halt_word =
  Isa.Instruction.encode
    (Isa.Instruction.Sys Isa.Sys.Halt)
;;

let jump_word address =
  Isa.Instruction.encode
    (Isa.Instruction.Jmp
      (Isa.Jmp.Always
        { target = Isa.Target.of_int_exn address }))
;;

let expect_error items ~substring =
  match Asm.assemble items with
  | Ok _ ->
    raise_s
      [%message
        "Assembler unexpectedly accepted an invalid program"
          (substring : string)]

  | Error error ->

    let message =
      Error.to_string_hum error
    in

    if not (String.is_substring message ~substring)
    then
      raise_s
        [%message
          "Unexpected assembler error"
            (substring : string)
            (message : string)]
;;

(* ======================================== *)
(* Label resolution                         *)
(* ======================================== *)

let%test_unit "asm: forward and backward jumps" =
  let items =
    Asm.
      [ label "top"
      ; nop 
      ; jmp "end"
      ; nop 
      ; label "end"
      ; jmp "top"
      ]
  in

  (* Expected program:
  
       0: NOP
       1: JMP 3
       2: NOP
       3: JMP 0
  *)

  [%test_result: int list]
    (assemble_words_exn items)
    ~expect:
      [ nop_word
      ; jump_word 3
      ; nop_word
      ; jump_word 0
      ]
;;

let%test_unit "asm: consecutive labels share an address" =
  let items =
    Asm.
      [ jmp "first"
      ; jmp "second"
      ; label "first"
      ; label "second"
      ; halt 
      ]
  in

  (* Both labels resolve to address 2. *)

  [%test_result: int list]
    (assemble_words_exn items)
    ~expect:
      [ jump_word 2
      ; jump_word 2
      ; halt_word
      ]
;;

let%test_unit "asm: jump to own label" =
  let items =
    Asm.
      [ label "forever"
      ; jmp "forever"
      ]
  in

  [%test_result: int list]
    (assemble_words_exn items)
    ~expect:[ jump_word 0 ]
;;

(* ======================================== *)
(* Assembly errors                          *)
(* ======================================== *)

let%test_unit "asm: duplicate label is rejected" =
  let items =
    Asm.
      [ label "loop"
      ; nop 
      ; label "loop"
      ; halt
      ]
  in

  expect_error items
    ~substring:"duplicate label"
;;

let%test_unit "asm: unknown label is rejected" =
  let items =
    Asm.
      [ nop 
      ; jmp "missing"
      ; halt 
      ]
  in

  expect_error items
    ~substring:"unknown label"
;;

let%test_unit "asm: oversized program is rejected" =
  let items =
    List.init
      (Isa.Arch.program_words + 1)
      ~f:(fun _ -> Asm.nop)
  in

  expect_error items
    ~substring:"program too long"
;;

let%test_unit "asm: label beyond program memory is rejected" =
  let items =
    [ Asm.jmp "past_end" ]
    @ List.init
        (Isa.Arch.program_words - 1)
        ~f:(fun _ -> Asm.nop)
    @ [ Asm.label "past_end" ]
  in

  (* The program occupies exactly 64 words.
     
     The label would resolve to address 64, which
     cannot be represented by the 6-bit target.
  *)

  expect_error items
    ~substring:"label points past the end"
;;

(* ======================================== *)
(* Program-memory boundaries                *)
(* ======================================== *)

let%test_unit "asm: maximum valid program size" =
  let items =
    [ Asm.jmp "last" ]
    @ List.init
        (Isa.Arch.program_words - 2)
        ~f:(fun _ -> Asm.nop)
    @ [ Asm.label "last"
      ; Asm.halt
      ]
  in

  let words =
    assemble_words_exn items 
  in

  (* Exactly full, with the jump at address 0 pointing to the last
     address (63) and HALT there. *)
  [%test_result: int]
    (List.length words)
    ~expect:Isa.Arch.program_words;

  [%test_result: int]
    (List.hd_exn words)
    ~expect:(jump_word (Isa.Arch.program_words - 1));

  [%test_result: int]
    (List.last_exn words)
    ~expect:halt_word
;;

let%test_unit "asm: unused memory is padded with HALT" =
  let program =
    Asm.assemble_exn
      [ Asm.nop
      ; Asm.nop
      ]
  in

  [%test_result: int]
    (Array.length program)
    ~expect:Isa.Arch.program_words;

  Array.iteri program ~f:(fun address word ->
    let expected =
      if address < 2
      then nop_word
      else halt_word
    in
    
    [%test_result: int]
      word
      ~expect:expected)
;;

let%test_unit "asm: empty program is filled with HALT" =
  let program =
    Asm.assemble_exn []
  in

  [%test_result: int]
    (Array.length program)
    ~expect:Isa.Arch.program_words;

  Array.iter program ~f:(fun word ->
    [%test_result: int]
      word
      ~expect:halt_word)
;;

let%test_unit "asm: trailing label may point to HALT padding" =
  let program =
    Asm.assemble_exn
      Asm.
        [ jmp "end"
        ; label "end"
        ]
  in

  [%test_result: int]
    program.(0)
    ~expect:(jump_word 1);

  [%test_result: int]
    program.(1)
    ~expect:halt_word
;;

(* ======================================== *)
(* Execution and lockstep verification      *)
(* ======================================== *)

let%test_unit "asm: labelled loop executes correctly" =
  let program =
    Asm.assemble_exn
      Asm.
        [ set_reg Isa.Register.C 3
        ; label "loop"
        ; nop 
        ; jmp_c_nz_dec "loop"
        ; halt 
        ]
  in

  (* Expected program:

       0: SET C, 3
       1: NOP
       2: JMP C_NZ_DEC, 1
       3: HALT

     Cycle count:

       
       SET  = 1
       NOP  = 3
       JMP  = 3
       HALT = 1

       Total = 8 cycles.
  *)

  let states =
    Model.run 
      Model.State.reset
      ~program
      ~cycles:8
      ~inputs:(fun _ -> Model.Inputs.zero)
  in

  let final_state =
    List.last_exn states 
  in

  [%test_result: int]
    final_state.c 
    ~expect:0;

  [%test_result: int]
    final_state.pc 
    ~expect:3;

  (match final_state.halt_reason with
   | Some Model.Halt_reason.Halt_instruction ->
     ()
      
   | _ ->
     failwith "Assembled loop did not halt correctly");

  (* Compare the assembled program against real RTL. *)

  Lockstep.run_exn
    ~cycles:10
    program
;;