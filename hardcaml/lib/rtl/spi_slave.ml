open! Core 
open! Hardcaml
open Signal 

module I = struct
  type 'a t =
    { clock : 'a
    ; reset : 'a

    (* Already synchronized by the top-level wrapper. *)
    ; cs_n : 'a 
    ; sclk : 'a 
    ; mosi : 'a 

    (* Byte supplied by the host controller for the next byte slot. *)
    ; tx_byte : 'a [@bits 8]
    }
  [@@deriving hardcaml]
end

module O = struct 
  type 'a t =
    { byte_valid : 'a 
    ; byte_index : 'a [@bits 3]
    ; byte_in : 'a [@bits 8]
    ; byte_count : 'a [@bits 3]
    ; miso : 'a 
    }
  [@@deriving hardcaml]
end

let create _scope (i : _ I.t) =
  (* --- Register specification --- *)

  let spec = Reg_spec.create ~clock:i.clock ~clear:i.reset () in

  (* --- Next-state wires --- *)

  let bit_count_next = wire 3 in
  let byte_count_next = wire 3 in

  let rx_shift_next = wire 8 in
  let tx_shift_next = wire 8 in

  let byte_index_next = wire 3 in
  let byte_valid_next = wire 1 in

  (* --- State registers --- *)

  let sclk_prev =
    reg spec ~clear_to:gnd i.sclk 
    -- "spi_sclk_prev"
  in

  let bit_count =
    reg spec ~clear_to:(zero 3) bit_count_next
    -- "spi_bit_count"
  in

  let byte_count =
    reg spec ~clear_to:(zero 3) byte_count_next
    -- "spi_byte_count"
  in

  let rx_shift =
    reg spec ~clear_to:(zero 8) rx_shift_next
    -- "spi_rx_shift"
  in

  let tx_shift =
    reg spec ~clear_to:(zero 8) tx_shift_next
    -- "spi_tx_shift"
  in

  let byte_index =
    reg spec ~clear_to:(zero 3) byte_index_next
    -- "spi_byte_index"
  in

  let byte_valid =
    reg spec ~clear_to:gnd byte_valid_next
    -- "spi_byte_valid"
  in

  (* --- SPI edge detection --- *)

  let selected =
    ~:(i.cs_n)
    -- "spi_selected"
  in

  let rise = 
    (selected &: i.sclk &: ~:sclk_prev) 
    -- "spi_rise" 
  in
  
  let fall = 
    (selected &: ~:(i.sclk) &: sclk_prev) 
    -- "spi_fall" 
  in

  (* A frame contains exactly seven bytes.
     Ignore additional incoming bits until CS is deasserted. *)

  let frame_full =
    (byte_count ==:. 7)
    -- "spi_frame_full"
  in

  let sample =
    (rise &: ~:frame_full)
    -- "spi_sample"
  in

  (* The eighth sampled bit completes a byte. *)

  let byte_complete =
    (sample &: (bit_count ==:. 7))
    -- "spi_byte_completed"
  in

  (* --- RX shift register --- *)

  (* MSB-first reception:
     rx_shift <- { rx_shift[6:0], MOSI } *)

  let rx_shifted =
    drop_top rx_shift ~width:1 @: i.mosi
  in

  let rx_shift_next_value =
    mux2 i.cs_n (zero 8)
      (mux2 sample rx_shifted rx_shift)
  in

  (* --- Bit counter --- *)

  (* Three bits are sufficient: 7 + 1 wraps to 0. *)

  let bit_count_next_value =
    mux2 i.cs_n (zero 3)
      (mux2 sample (bit_count +:. 1) bit_count)
  in

  (* --- Byte counter --- *)

  (* Counts completed bytes, saturating at seven because
     frame_full prevents further sampling. *)

  let byte_count_next_value =
    mux2 i.cs_n (zero 3)
      (mux2 byte_complete (byte_count +:. 1) byte_count)
  in

  (* --- Received byte notification --- *)

  (* A one-clock pulse coinciding with the completed RX byte. *)

  let byte_valid_next_value =
    byte_complete
  in

  (* Capture the byte index before byte_count increments. *)

  let byte_index_next_value =
    mux2 byte_complete byte_count byte_index 
  in

  (* --- TX shift register --- *)

  (* MSB-first transmission:
     tx_shift <- { tx_shift[6:0], 0 } *)

  let tx_shifted =
    drop_top tx_shift ~width:1 @: gnd
  in

  (* After the eighth rising edge, bit_count has wrapped to
     zero. The following falling edge begins the next byte. *)

  let tx_byte_boundary = 
    (bit_count ==:. 0)
    -- "spi_tx_byte_boundary"
  in

  let tx_after_fall =
    mux2 tx_byte_boundary i.tx_byte tx_shifted
  in

  (* Mode 0:
     - While deselected, preload the first response byte.
     - While selected, update MISO on falling edges.
     - Once the frame is complete, ignore extra clocks. *)

  let tx_shift_next_value =
    mux2 i.cs_n i.tx_byte
      (mux2 (fall &: ~:frame_full) tx_after_fall tx_shift)
  in

  (* --- Connect next-state logic --- *)

  bit_count_next <-- bit_count_next_value;
  byte_count_next <-- byte_count_next_value;

  rx_shift_next <-- rx_shift_next_value;
  tx_shift_next <-- tx_shift_next_value;

  byte_valid_next <-- byte_valid_next_value;
  byte_index_next <-- byte_index_next_value;

  (* --- Outputs --- *)

  { O.byte_valid = byte_valid
  ; byte_index
  ; byte_in = rx_shift
  ; byte_count
  ; miso = msb tx_shift
  }
;;
