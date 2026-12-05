(* Emits the Verilog for the Tiny Tapeout top level.

   Usage, from hardcaml/:
     dune exec bin/generate.exe -- top > ../src/project.v *)

open! Core
open! Hardcaml
open! Silverfox

(* Tiny Tapeout requires the top module to be called tt_um_<something>,
   matching top_module in info.yaml. *)
let top_module_name = "tt_um_silverfox_kleven2k"

let generate_top () =
  let module C = Circuit.With_interface (Top.I) (Top.O) in
  let scope = Scope.create ~auto_label_hierarchical_ports:true () in
  let circuit = C.create_exn ~name:top_module_name (Top.create scope) in
  let rtl = Rtl.create ~database:(Scope.circuit_database scope) Verilog [ circuit ] in
  print_endline (Rtl.full_hierarchy rtl |> Rope.to_string)
;;

let top_command =
  Command.basic
    ~summary:"Verilog for the Tiny Tapeout top level (Top + Cpu)"
    [%map_open.Command
      let () = return () in
      fun () -> generate_top ()]
;;

let () =
  Command_unix.run
    (Command.group ~summary:"Generate Verilog from the Hardcaml sources" [ "top", top_command ])
;;
