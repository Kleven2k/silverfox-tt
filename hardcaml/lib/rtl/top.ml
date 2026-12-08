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

  (* Two flip-flops per input bit. They clear to 0, so ui[4] (CS) starts
     low; the real SPI wrapper's CS synchronizer must clear to 1 instead,
     as host-interface.md requires. *)

  let synchronize input =
    let stage1 = reg spec input in
    reg spec stage1
  in

  let ui_sync = synchronize i.ui_in in
  let uio_sync = synchronize i.uio_in in

  (* --- Host pin extraction --- *)

  let ui_bits = bits_lsb ui_sync in

  let loader_cs = List.nth_exn ui_bits 4 in
  let loader_sclk = List.nth_exn ui_bits 5 in
  let loader_mosi = List.nth_exn ui_bits 6 in

  (* --- Mask host-reserved inputs --- *)

  let cpu_ui_in =
    ui_sync &: of_int_trunc ~width:8 0x8F
  in

  (* --- Detect rising edge of loader CS --- *)

  let previous_cs =
    reg spec ~clear_to:gnd loader_cs 
  in

  let commit =
    loader_cs &: ~:previous_cs 
  in

  (* --- Temporary serial input loader --- *)

  (* Frame:
     [23]    hold
     [22]    write enable
     [21:16] program address
     [15:0]  instruction data
     
     MSB-first transmission.
  *)

  let loader_next = wire 24 in

  let loader =
    reg spec ~clear_to:(zero 24) loader_next
  in

  let shift_enable =
    loader_sclk &: ~:commit
  in

  let loader_shifted =
    drop_top loader ~width:1 @: loader_mosi
  in

  loader_next <--
    mux2 shift_enable loader_shifted loader;

  (* --- Decode loader contents --- *)

  let loader_bits = bits_lsb loader in

  let requested_hold =
    List.nth_exn loader_bits 23
  in

  let requested_write =
    List.nth_exn loader_bits 22
  in

  let prog_addr =
    drop_top (drop_bottom loader ~width:16) ~width:2
  in

  let prog_data =
    drop_top loader ~width:8
  in

  (* --- Host HOLD register --- *)

  (* The CPU starts held after global reset.
     Only a committed loader frame changes HOLD. *)

  let hold_next = wire 1 in
  
  let hold =
    reg spec ~clear_to:vdd hold_next
  in

  hold_next <--
    mux2 commit requested_hold hold;

  (* --- Program-memory write pulse --- *)

  let prog_we =
    reg spec ~clear_to:gnd
      (commit &: requested_write)
  in

  (* --- CPU restart pulse --- *)

  (* A committed frame with hold = 0 and write = 0 means RESTART: clear the
     CPU state (program memory is kept) and release hold. The pulse comes in
     the commit cycle, while hold is still high, and hold drops on the same
     clock edge that clears the CPU, so no instruction runs in between. *)
  let cpu_reset =
    commit &: ~:requested_hold &: ~:requested_write
  in

  (* --- Silverfox CPU --- *)

  let cpu =
    Cpu.create
      scope
      { Cpu.I.clock = i.clk
      ; reset 
      ; cpu_reset
      ; hold
      ; ui_in = cpu_ui_in
      ; uio_in = uio_sync
      ; prog_we
      ; prog_addr
      ; prog_data
      ; resume = gnd
      ; state_we = gnd
      ; state_sel = zero 3
      ; state_data = zero Isa.Arch.data_width
      }
  in

  (* --- Temporary serial readback --- *)

  (* The word is captured on commit, in the same cycle as hold changes, so
     it is read through the port as it was BEFORE this frame: at prog_addr
     only if the CPU was already held. Send one frame that sets hold first,
     then the read frames. *)

  let readback_next =
    wire Isa.Arch.instruction_width
  in

  let readback =
    reg spec
      ~clear_to:(zero Isa.Arch.instruction_width)
      readback_next
  in

  let readback_shifted =
    drop_top readback ~width:1 @: gnd
  in

  readback_next <--
    mux2 commit cpu.prog_read_data
      (mux2 shift_enable readback_shifted readback);

  let loader_miso =
    msb readback
  in

  (* --- Physical output ownership --- *)

  (* UO[1] belongs to the host interface.
     All other UO bits belong to the CPU. *)

  let uo_out =
    List.mapi (bits_lsb cpu.uo_out)
      ~f:(fun pin value ->
        if pin = 1
        then loader_miso
        else value)
    |> concat_lsb
  in

  (* --- Tiny Tapeout outputs --- *)

  { O.uo_out = uo_out
  ; uio_out = cpu.pins_out
  ; uio_oe = cpu.pins_oe
  }
;;
