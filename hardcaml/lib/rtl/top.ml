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

let create scope (i : _ I.t) =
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

  let cpu_pc = wire Isa.Arch.pc_width in
  let cpu_halt_status = wire 2 in

  let cpu_x = wire Isa.Arch.data_width in
  let cpu_y = wire Isa.Arch.data_width in
  let cpu_c = wire Isa.Arch.data_width in

  let cpu_pins_out = wire Isa.Arch.data_width in
  let cpu_pins_oe = wire Isa.Arch.data_width in
  let cpu_uo_out = wire Isa.Arch.data_width in

  let cpu_prog_read_data = wire Isa.Arch.instruction_width in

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

  (* --- Host controller --- *)

  (* Responsible for command decoding, validation,
     responses and CPU control.
  *)

  let ctrl =
    Host_controller.create
      scope
      { Host_controller.I.clock = i.clk
      ; reset

      (* Received SPI bytes. *)
      ; byte_valid = spi.byte_valid
      ; byte_index = spi.byte_index
      ; byte_in = spi.byte_in
      ; byte_count = spi.byte_count

      (* Architectural CPU state. *)
      ; pc = cpu_pc
      ; halt_status = cpu_halt_status
      
      ; x = cpu_x
      ; y = cpu_y
      ; c = cpu_c

      ; pins_out = cpu_pins_out 
      ; pins_oe = cpu_pins_oe
      ; uo_out = cpu_uo_out

      (* Shared program-memory read port. *)
      ; prog_read_data = cpu_prog_read_data
      }
  in

  (* Controller response feeds the SPI transmitter. *)

  tx_byte <-- ctrl.tx_byte;

  (* --- Silverfox CPU --- *)

  let cpu =
    Cpu.create
      scope
      { Cpu.I.clock = i.clk
      ; reset 

      (* Host execution control. *)
      ; cpu_reset = ctrl.cpu_reset
      ; hold = ctrl.hold
      ; resume = ctrl.resume

      (* Synchronized protocol inputs. *)
      ; ui_in = cpu_ui_in
      ; uio_in = uio_sync

      (* Host program-memory access. *)
      ; prog_we = ctrl.prog_we
      ; prog_addr = ctrl.prog_addr
      ; prog_data = ctrl.prog_data

      (* Host architectural-state write port. *)
      ; state_we = ctrl.state_we
      ; state_sel = ctrl.state_sel
      ; state_data = ctrl.state_data
      }
  in

  (* --- Connect CPU outputs to host controller --- *)

  cpu_pc <-- cpu.pc;
  cpu_halt_status <-- cpu.halt_status;

  cpu_x <-- cpu.x;
  cpu_y <-- cpu.y;
  cpu_c <-- cpu.c;

  cpu_pins_out <-- cpu.pins_out;
  cpu_pins_oe <-- cpu.pins_oe;
  cpu_uo_out <-- cpu.uo_out;

  cpu_prog_read_data <-- cpu.prog_read_data;

  (* --- Physical MISO outputs --- *)

  (* MISO is low while deselected. It follows the synchronized CS, so it
     drops about three clocks after CS_N rises; the spec's eight-clock
     CS-high minimum covers that. Gating with the raw pin would create a
     combinational input-to-output path for STA. spi_cs_n is also high
     during reset, because host_ready is cleared. *)

  let host_miso = (spi.miso &: ~:spi_cs_n) -- "host_miso" in

  (* --- Physical output ownership --- *)

  (* UO_OUT[1] belongs exclusively to the SPI host.
  
     The CPU may still modify its architectural UO_OUT
     register, but cannot drive physical output pin 1.
  *)

  let uo_out =
    List.mapi (bits_lsb cpu.uo_out)
      ~f:(fun pin value ->
        if pin = 1
        then host_miso
        else value)
    |> concat_lsb
  in

  (* --- Tiny Tapeout outputs --- *)

  { O.uo_out = uo_out
  ; uio_out = cpu.pins_out
  ; uio_oe = cpu.pins_oe
  }
;;
