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

let expect_budget_error items ~message =
  match Asm.assemble items with 
  | Ok instructions ->
    raise_s
      [%message
        "Expected assembly to fail"
        (message : string)
        (List.length instructions : int)]

  | Error error ->
    let actual = Error.to_string_hum error in

    if not (String.is_substring actual ~substring:message)
    then
      raise_s
        [%message
          "Unexpected assembly error"
          (message : string)
          (actual : string)]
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

(* ========================================================= *)
(* Cycle budget tests                                        *)
(* ========================================================= *)

let%test_unit "budget: matching budget consumes no words" =
  let open Asm in

  let make_program directives =
    [ jmp "start" ]
    @ directives
    @ [ label "start"
      ; nop
      ; delay 7
      ; label "end"
      ; halt
      ]
  in

  let without_budget =
    assemble (make_program [])
    |> Or_error.ok_exn
  in

  let with_budget =
    assemble
      (make_program
        [ budget
            ~name:"fixed delay"
            ~from:"start"
            ~to_:"end"
            ~cycles:8
        ])
    |> Or_error.ok_exn
  in

  [%test_result: int]
    (List.length with_budget)
    ~expect:4;

  (* Budget directives must not change any encoded words,
     including resolved jump targets. *)

  [%test_result: int list]
    (List.map with_budget ~f:Isa.Instruction.encode)
    ~expect:
      (List.map without_budget ~f:Isa.Instruction.encode)
;;

let%test_unit "budget: incorrect cycle count is rejected" =
  let open Asm in

  expect_budget_error
    [ label "start"
    ; nop
    ; delay 7
    ; label "end"

    ; budget
        ~name:"fixed delay"
        ~from:"start"
        ~to_:"end"
        ~cycles:7

    ; halt
    ]
    ~message:"budget 'fixed delay': 8 cycles, expected 7"
;;

let%test_unit "budget: WAIT inside range is rejected" =
  let open Asm in

  expect_budget_error
    [ label "start"
    ; wait_for
        Isa.Wait.Condition.High
        Isa.Input_bank.Ui
        0
    ; label "end"

    ; budget
        ~name:"wait"
        ~from:"start"
        ~to_:"end"
        ~cycles:1

    ; halt
    ]
    ~message:"budget 'wait': unbounded WAIT at address 0"
;;

let%test_unit "budget: HALT inside range is rejected" =
  let open Asm in

  expect_budget_error
    [ label "start"
    ; halt
    ; label "end"

    ; budget
        ~name:"halt"
        ~from:"start"
        ~to_:"end"
        ~cycles:1

    ; nop
    ]
    ~message:"budget 'halt': unbounded HALT at address 0"
;;

let%test_unit "budget: final jump is permitted" =
  let open Asm in

  List.iter
    [ jmp "start"
    ; jmp_c_nz_dec "start"
    ]
    ~f:(fun jump ->

      let instructions =
        assemble
          [ label "start"
          ; delay 4
          ; jump
          ; label "end"

          ; budget
              ~name:"loop iteration"
              ~from:"start"
              ~to_:"end"
              ~cycles:5

          ; halt
          ]
        |> Or_error.ok_exn
      in

      [%test_result: int]
        (List.length instructions)
        ~expect:3)
;;

let%test_unit "budget: intermediate jump is rejected" =
  let open Asm in

  expect_budget_error
    [ label "start"
    ; jmp "end"
    ; delay 4
    ; label "end"

    ; budget
        ~name:"invalid path"
        ~from:"start"
        ~to_:"end"
        ~cycles:5

    ; halt
    ]
    ~message:"budget 'invalid path': jump inside range at address 0"
;;

let%test_unit "budget: intermediate concrete jump is rejected" =
  let open Asm in

  let concrete_jump =
    instr
      (Isa.Instruction.Jmp
        (Isa.Jmp.Always
          { target = Isa.Target.of_int_exn 2 }))
  in

  expect_budget_error
    [ label "start"
    ; concrete_jump
    ; delay 4
    ; label "end"

    ; budget
        ~name:"concrete jump"
        ~from:"start"
        ~to_:"end"
        ~cycles:5

    ; halt
    ]
    ~message:"budget 'concrete jump': jump inside range at address 0"
;;

let%test_unit "budget: unknown labels are rejected" =
  let open Asm in

  List.iter
    [ ("missing", "end")
    ; ("start", "missing")
    ]
    ~f:(fun (from, to_) ->

      expect_budget_error
        [ label "start"
        ; nop
        ; label "end"

        ; budget
            ~name:"unknown"
            ~from
            ~to_
            ~cycles:1

        ; halt
        ]
        ~message:"budget 'unknown': unknown label 'missing'")
;;

let%test_unit "budget: empty range is rejected" =
  let open Asm in

  expect_budget_error
    [ label "start"
    ; label "end"

    ; budget
        ~name:"empty"
        ~from:"start"
        ~to_:"end"
        ~cycles:0

    ; halt
    ]
    ~message:"budget 'empty': empty or reversed range (0 to 0)"
;;

let%test_unit "budget: reversed range is rejected" =
  let open Asm in

  expect_budget_error
    [ label "start"
    ; nop
    ; label "end"

    ; budget
        ~name:"reversed"
        ~from:"end"
        ~to_:"start"
        ~cycles:1

    ; halt
    ]
    ~message:"budget 'reversed': empty or reversed range (1 to 0)"
;;

let%test_unit "budget: all declared budgets are checked" =
  let open Asm in

  expect_budget_error
    [ label "start"
    ; nop
    ; label "middle"
    ; delay 4
    ; label "end"

    (* First budget is valid. *)

    ; budget
        ~name:"first"
        ~from:"start"
        ~to_:"middle"
        ~cycles:1

    (* Second budget is invalid. *)

    ; budget
        ~name:"second"
        ~from:"middle"
        ~to_:"end"
        ~cycles:5

    ; halt
    ]
    ~message:"budget 'second': 4 cycles, expected 5"
;;