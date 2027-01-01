open! Core
open! Hardcaml
open Signal 

module I = struct
  type 'a t =
    { clk : 'a 
    ; rst_n : 'a 
    ; ena : 'a 
    ; ui_in : 'a [@bits 8]
    ; uio_in : 'a [@bits 8]
    }
  [@@deriving hardcaml]
end

module O = struct 
  type 'a t =
    { uo_out : 'a [@bits 8]
    ; uio_out : 'a [@bits 8]
    ; uio_oe : 'a [@bits 8]
    }
  [@@deriving hardcaml]
end

let create 
  (* The number of cores built into project.v. Four cores fit the cell area
     (55 %) but cannot be routed: they need 123 % of the Metal3 wiring on
     the whole 8x4 tile. The generated chip uses two for now; the Hardcaml
     tests build all four. Must match NUM_CORES in test/test.py. *)
  ?(num_cores = 2)
  scope 
  (i : _ I.t) 
  =
  if num_cores < 1 || num_cores > Host_controller.max_cores
  then 
  invalid_arg "Top: num_cores must be between 1 and 4";
  
  (* --- Reset and register specification --- *)

  let reset = ~:(i.rst_n) in

  let spec = Reg_spec.create ~clock:i.clk ~clear:reset () in

  (* --- Input synchronizers --- *)

  (* Two-flop synchronizer. Each input chooses its own reset value. *)

  let synchronize ~clear_to input =
    let stage1 = reg spec ~clear_to input in
    reg spec ~clear_to stage1
  in

  (* --- Physical host pin extraction --- *)

  let ui_bits = bits_lsb i.ui_in in

  let raw_cs_n = List.nth_exn ui_bits 4 in
  let raw_sclk = List.nth_exn ui_bits 5 in
  let raw_mosi = List.nth_exn ui_bits 6 in

  (* --- Host input synchronizers --- *)

  (* SPI mode 0:
      CS_N resets high (deselected).
      SCLK and MOSI reset low.
  *)

  let host_cs_n = synchronize ~clear_to:vdd raw_cs_n -- "host_cs_n" in
  let host_sclk = synchronize ~clear_to:gnd raw_sclk -- "host_sclk" in
  let host_mosi = synchronize ~clear_to:gnd raw_mosi -- "host_mosi" in

  (* --- Reset qualification --- *)

  (* Wait until the synchronizer contains actual external
     samples rather than its reset values. *)

  let sync_valid = synchronize ~clear_to:gnd vdd in

  (* The host interface must observe a genuine deselected
     state before accepting its first frame after reset. *)
  
  let host_ready_next = wire 1 in

  let host_ready = reg spec ~clear_to:gnd host_ready_next -- "host_ready" in

  host_ready_next <-- (host_ready |: (sync_valid &: host_cs_n));

  (* Until armed, the SPI slave remains deselected. *)

  let spi_cs_n = (host_cs_n |: ~:host_ready) -- "spi_cs_n" in

  (* --- Protocol input synchronizers --- *)

  let ui_sync = synchronize ~clear_to:(zero Isa.Arch.data_width) i.ui_in in
  let uio_sync = synchronize ~clear_to:(zero Isa.Arch.data_width) i.uio_in in

  (* --- Mask host-reserved inputs --- *)

  (* UI_IN[6:4] belong exclusively to the host interface.
      1000_1111 = 0x8F
      
     The CPU always reads these three bits as zero.
  *)

  let cpu_ui_in =
    ui_sync &: of_int_trunc ~width:Isa.Arch.data_width 0x8F
  in

  (* --- Inter-module connection wires --- *)

  (* The controller needs CPU outputs, while the CPU
     needs controller outputs.
     
     These wires allow the module to be instantiated
     before all their connections are available.
  *)

  let tx_byte = wire 8 in

  (* Create one feedback interface for each possible core.
     
     Physically instantiated cores receive wires.
     Uninstantiated cores are tied to zero.
  *)

  let core_feedback =
    List.init Host_controller.max_cores ~f:(fun k ->
      
      let make width =
        if k < num_cores
        then wire width
        else zero width
      in
      
      { Host_controller.Core_in.pc =
          make Isa.Arch.pc_width
      
      ; halt_status = make 2

      ; x = make Isa.Arch.data_width
      ; y = make Isa.Arch.data_width
      ; c = make Isa.Arch.data_width

      ; pins_out = make Isa.Arch.data_width
      ; pins_oe = make Isa.Arch.data_width
      ; uo_out = make Isa.Arch.data_width

      ; prog_read_data =
          make Isa.Arch.instruction_width
      })
  in

  (* --- SPI slave --- *)

  (* Responsible only for SPI serialization,
     deserialization and byte framing.
  *)

  let spi = 
    Spi_slave.create
      scope
      { Spi_slave.I.clock = i.clk
      ; reset
      ; cs_n = spi_cs_n
      ; sclk = host_sclk
      ; mosi = host_mosi
      ; tx_byte
      } 
  in

  (* --- Multicore host controller --- *)

  (* Responsible for command decoding, validation,
     responses and CPU control.
  *)

  let ctrl =
    Host_controller.create
      ~num_cores
      scope
      { Host_controller.I.clock = i.clk
      ; reset

      (* Received SPI bytes. *)
      ; byte_valid = spi.byte_valid
      ; byte_index = spi.byte_index
      ; byte_in = spi.byte_in
      ; byte_count = spi.byte_count

      ; cores = core_feedback
      }
  in

  (* Controller response feeds the SPI transmitter. *)

  tx_byte <-- ctrl.tx_byte;

  (* --- Silverfox CPU cores --- *)

  (* Instantiate each enabled core with its own
     execution-control and programming interface.
     
     All cores receive the same synchronized
     protocol input banks.
  *)

  List.iteri ctrl.cores ~f:(fun k control ->
    
    if k < num_cores
    then (

      let cpu =
        Cpu.create
          scope
          { Cpu.I.clock = i.clk
          ; reset 

          (* Independent execution control. *)

          ; cpu_reset = control.cpu_reset
          ; hold = control.hold
          ; resume = control.resume

          (* Shared synchronized physical inputs. *)

          ; ui_in = cpu_ui_in
          ; uio_in = uio_sync

          (* Independent program-memory access. *)

          ; prog_we = control.prog_we
          ; prog_addr = control.prog_addr
          ; prog_data = control.prog_data

          (* Independent architectural-state access. *)

          ; state_we = control.state_we
          ; state_sel = control.state_sel
          ; state_data = control.state_data
          }
      in

      (* Connect this CPU to its corresponding
         controller feedback interface. *)

      let feedback =
        List.nth_exn core_feedback k
      in

      feedback.pc <-- cpu.pc;
      feedback.halt_status <-- cpu.halt_status;

      feedback.x <-- cpu.x;
      feedback.y <-- cpu.y;
      feedback.c <-- cpu.c;

      feedback.pins_out <-- cpu.pins_out;
      feedback.pins_oe <-- cpu.pins_oe;
      feedback.uo_out <-- cpu.uo_out;

      feedback.prog_read_data <-- cpu.prog_read_data
    ));

  (* ==================================================== *)
  (* Programmable GPIO ownership                          *)
  (* ==================================================== *)

  (* Every physical output pin has an associated
     two-bit owner field.
  
     00 = core 0
     01 = core 1
     10 = core 2
     11 = core 3
  *)

  let owner_of_pin owners pin =
    select owners
      ~high:((2 * pin) + 1)
      ~low:(2 * pin)
  in

  (* Select one output bit from the owning core. *)

  let select_pin owners pin get_bank =
    let owner =
      owner_of_pin owners pin
    in

    let core_bits =
      List.map core_feedback ~f:(fun core ->
        let bank =
          get_bank core
        in
        
        List.nth_exn (bits_lsb bank) pin)
    in

    mux owner core_bits
  in

  (* Select all eight output bits independently. *)

  let select_bank owners get_bank =
    List.init 8 ~f:(fun pin ->
      select_pin owners pin get_bank)
    |> concat_lsb
  in

  (* --- Physical UO outputs --- *)

  let protocol_uo =
    select_bank
      ctrl.uo_owners
      (fun core -> core.uo_out)
  in

  (* --- Physical UIO outputs --- *)

  let uio_out =
    select_bank
      ctrl.uio_owners
      (fun core -> core.pins_out)
  in

  let uio_oe =
    select_bank
      ctrl.uio_owners
      (fun core -> core.pins_oe)
  in

  (* ==================================================== *)
  (* Physical host-interface ownership                    *)
  (* ==================================================== *)

  (* MISO is low while deselected. It follows the synchronized CS (about
     three clocks after CS_N rises), which the eight-clock CS-high minimum
     covers; spi_cs_n is also high during reset, because host_ready is
     cleared. Gating with the raw pin would add a combinational
     input-to-output path for STA. *)

  let host_miso =
    (spi.miso &: ~:spi_cs_n) -- "host_miso"
  in

  (* UO[1] belongs permanently to the host interface.
  
     No programmable owner assignment may override MISO.
  *)

  let uo_out =
    List.mapi (bits_lsb protocol_uo)
      ~f:(fun pin value ->
        if pin = 1
        then host_miso
        else value)
    |> concat_lsb
  in

  (* --- Tiny Tapeout outputs --- *)

  { O.uo_out = uo_out
  ; uio_out
  ; uio_oe
  }
;;
