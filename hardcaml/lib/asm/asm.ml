open! Core 

(* ================================= *)
(* Assembly items                    *)
(* ================================= *)

type item =
  | Label of string 
  | Instr of Isa.Instruction.t 
  | Jump of 
      { make : Isa.Target.t -> Isa.Jmp.t 
      ; target : string
      }
  | Budget of
      { name : string
      ; from : string
      ; to_ : string
      ; cycles : int
      }

(* ================================= *)
(* Basic helpers                     *)
(* ================================= *)

let label name =
  Label name
;;

let instr instruction =
  Instr instruction
;;

let budget ~name ~from ~to_ ~cycles =
  Budget { name; from; to_; cycles }
;;

(* ================================= *)
(* SET                               *)
(* ================================= *)

let set_reg register value =
  Instr
    (Isa.Instruction.Set 
      (Isa.Set.Reg 
        { register
        ; value = Isa.Byte.of_int_exn value
        }))
;;

let set_gpio register operation mask =
  Instr
    (Isa.Instruction.Set
      (Isa.Set.Gpio 
        { register
        ; operation
        ; mask = Isa.Byte.of_int_exn mask
        }))
;;

(* ================================= *)
(* WAIT                              *)
(* ================================= *)

let wait_for condition bank pin =
  Instr
    (Isa.Instruction.Wait
      { condition
      ; bank
      ; pin = Isa.Pin.of_int_exn pin
      })
;;

(* ================================= *)
(* IN                                *)
(* ================================= *)

let in_bit pin bank destination order =
  Instr
    (Isa.Instruction.In 
      { pin = Isa.Pin.of_int_exn pin
      ; bank
      ; destination
      ; order
      })
;;

(* ================================= *)
(* OUT                               *)
(* ================================= *)

let out_bit target source order =
  Instr
    (Isa.Instruction.Out 
      { target 
      ; source 
      ; order
      })
;;

let uo_pin pin =
  Isa.Out.Uo 
    { pin = Isa.Pin.of_int_exn pin }
;;

let uio_pin pin mode =
  Isa.Out.Uio 
    { pin = Isa.Pin.of_int_exn pin
    ; mode
    }
;;

(* ========================================================= *)
(* JMP                                                       *)
(* ========================================================= *)

(* Unlike the other instruction helpers, these return a 
   symbolic jump.
   
   The actual target address will be supplied by the 
   assembler after all labels have been collected.
*)

let jmp target =
  Jump
    { make = (fun target -> Isa.Jmp.Always { target })
    ; target
    }
;;

let jmp_c_nz_dec target =
  Jump
    { make = (fun target -> Isa.Jmp.C_nz_dec { target })
    ; target
    }
;;

let jmp_if_zero register target =
  Jump
    { make =
        (fun target ->
          Isa.Jmp.If_zero 
            { register
            ; target
            })
    ; target        
    }
;;

let jmp_if_pin level bank pin target =
  let pin = Isa.Pin.of_int_exn pin in

  Jump
    { make =
        (fun target ->
          Isa.Jmp.If_pin 
            { level
            ; bank
            ; pin
            ; target
            })
    ; target
    }
;;

(* ================================= *)
(* MOV                               *)
(* ================================= *)

let mov destination source =
  Instr 
    (Isa.Instruction.Mov 
      { destination
      ; source
      })
;;

(* ================================= *)
(* DELAY                             *)
(* ================================= *)

let delay cycles =
  Instr
    (Isa.Instruction.Delay 
      { cycles = Isa.Delay_cycles.of_int_exn cycles })
;;

(* ================================= *)
(* SYS                               *)
(* ================================= *)

let nop =
  Instr (Isa.Instruction.Sys Isa.Sys.Nop)
;;

let halt =
  Instr (Isa.Instruction.Sys Isa.Sys.Halt)
;;

(* ========================================================= *)
(* First pass: collect labels                                *)
(* ========================================================= *)

(* Every instruction occupies one program-memory word.

   Labels and budgets occupy no memory.

   A label's address is the address of the next instruction.

   Returns the label table and total number of words. 
*)

let collect_labels items =
  let rec loop address labels = function
    | [] ->
      Ok (labels, address)

    | Label name :: rest ->
      if Map.mem labels name
      then 
        Or_error.errorf "duplicate label: %s" name
      else
        let labels =
          Map.set labels 
           ~key:name 
           ~data:address
        in 

        loop address labels rest 

    | Budget _ :: rest ->
      loop address labels rest

    | Instr _ :: rest 
    | Jump _ :: rest ->
        loop (address + 1) labels rest
  in

  loop 0 String.Map.empty items
;;

(* ========================================================= *)
(* Validate program layout                                   *)
(* ========================================================= *)

let validate_layout labels words =
  if words > Isa.Arch.program_words
  then 
    Or_error.errorf
      "program too long (%d words, maximum %d)"
      words
      Isa.Arch.program_words
  else
    let invalid_label =
      Map.to_alist labels 
      |> List.find ~f:(fun (_, address) ->
        address >= Isa.Arch.program_words)
    in

    match invalid_label with
    | None ->
      Ok ()

    | Some (name, address) ->
      Or_error.errorf
        "label points past the end of program memory: %s (%d)"
        name
        address
;;

(* ========================================================= *)
(* Second pass: resolve symbolic jumps                       *)
(* ========================================================= *)

(* Labels and budgets are discarded.

   Ordinary instructions pass through unchanged.

   Symbolic jumps are converted into concrete ISA
   instructions using the label table from pass one.
*)

let resolve_instructions labels items =
  let rec loop instructions = function
    | [] ->
      Ok (List.rev instructions)

    | Label _ :: rest
    | Budget _ :: rest ->
      loop instructions rest 

    | Instr instruction :: rest ->
      loop (instruction :: instructions) rest

    | Jump { make; target } :: rest ->

      (match Map.find labels target with
       | None ->
          Or_error.errorf "unknown label: %s" target 
       
       | Some address ->
        
         (* The address has already been validated by
            [validate_layout]. *)
        
         let target =
          Isa.Target.of_int_exn address
         in
         
         let instruction =
          Isa.Instruction.Jmp (make target)
         in
         
         loop (instruction :: instructions) rest)
    in

    loop [] items
;;

(* ========================================================= *)
(* Validate cycle budgets                                    *)
(* ========================================================= *)

(* A budget describes a deterministic instruction range
   [from_addr, to_addr].
   
   Every instruction must have a known cycle cost.
   
   A jump is permitted only as the final instruction,
   allowing the budget to describe one iteration of a loop.
   
   Budgets consume no program-memory words. *)

let check_budgets labels items instructions =
  let program = Array.of_list instructions in

  let check_budget ~name ~from ~to_ ~cycles =
    match Map.find labels from, Map.find labels to_ with 
    | None, _ ->
      Or_error.errorf
        "budget '%s': unknown label '%s'"
        name
        from

    | _, None ->
      Or_error.errorf
        "budget '%s': unknown label '%s'"
        name
        to_

    | Some from_addr, Some to_addr ->

      if from_addr >= to_addr
      then
        Or_error.errorf
          "budget '%s': empty or reversed range (%d to %d)"
          name
          from_addr
          to_addr
      else

        (* Walk the resolved instructions in address order. *)

        let rec sum address total =

          if address = to_addr
          then (

            (* The upper boundary is exclusive. *)

            if total = cycles
            then Ok ()
            else
              Or_error.errorf
                "budget '%s': %d cycles, expected %d"
                name
                total
                cycles

          )
            else (

              let instruction = program.(address) in

              match Isa.Instruction.cycles instruction with 
              | None ->

                let instruction_name =
                  match instruction with 
                  | Isa.Instruction.Wait _ -> "WAIT"
                  | Isa.Instruction.Sys Isa.Sys.Halt -> "HALT"
                  | _ -> "instruction"
                in

                Or_error.errorf
                  "budget '%s': unbounded %s at address %d"
                  name 
                  instruction_name
                  address

              | Some cost ->

                (match instruction with 
                 | Isa.Instruction.Jmp _ 
                   when address <> to_addr - 1 ->
                   
                   Or_error.errorf
                    "budget '%s': jump inside range at address %d"
                    name 
                    address
                    
                 | _ ->
                   sum (address + 1) (total + cost))
            )
          in

          sum from_addr 0
  in

  (* Check every budget in the original assembly items.
     Stop at the first validation error. *)

  let rec loop = function
    | [] ->
      Ok ()

    | Budget { name; from; to_; cycles } :: rest ->

      (match check_budget ~name ~from ~to_ ~cycles with 
       | Error error ->
         Error error
         
       | Ok () ->
         loop rest)
    
    | Label _ :: rest 
    | Instr _ :: rest 
    | Jump _ :: rest ->
      loop rest
  in

  loop items
;;

(* ========================================================= *)
(* Public assembly interface                                 *)
(* ========================================================= *)

let assemble items =
  match collect_labels items with
  | Error error ->
    Error error

  | Ok (labels, words) ->

    (match validate_layout labels words with
     | Error error ->
       Error error
       
     | Ok () ->
       
       (match resolve_instructions labels items with 
        | Error error ->
          Error error
          
        | Ok instructions ->
          
          (match check_budgets labels items instructions with 
           | Error error ->
             Error error
             
           | Ok () ->
             Ok instructions)))
;;

(* Assemble and encode a complete program-memory image.

   Model.Program.of_instructions_exn pads unused words
   with SYS.HALT.
*)

let assemble_exn items =
  assemble items
  |> Or_error.ok_exn
  |> Model.Program.of_instructions_exn
;;