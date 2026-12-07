open! Core 
open! Hardcaml
open Silverfox 

module Sim =
  Cyclesim.With_interface (Spi_slave.I) (Spi_slave.O)

let create_sim () =
  let scope = Scope.create ~flatten_design:true () in
  Sim.create (Spi_slave.create scope)
;;

let get_int signal =
  Bits.to_unsigned_int !signal
;;

let set_bit signal bit =
  signal := if bit = 0 then Bits.gnd else Bits.vdd 
;;

let set_byte signal value =
  signal := Bits.of_unsigned_int ~width:8 value 
;;

(* Mimics the future host controller's TX byte selection. *)
let response_byte byte_count =
  0xA0 + byte_count 
;;

type master =
  { inputs : Bits.t ref Spi_slave.I.t 
  ; outputs : Bits.t ref Spi_slave.O.t 
  ; step : unit -> unit 
  ; pulses : (int * int) list ref 
  }

let create_master () =
  let sim = create_sim () in
  let inputs = Cyclesim.inputs sim in
  let outputs = Cyclesim.outputs sim in

  let pulses = ref [] in

  (* Advance one core clock and monitor the slave. *)
  let step () =
    let byte_count = get_int outputs.byte_count in

    set_byte inputs.tx_byte (response_byte byte_count);

    Cyclesim.cycle sim;

    if get_int outputs.byte_valid = 1
    then
      pulses :=
      ( get_int outputs.byte_index
      , get_int outputs.byte_in 
      )
      :: !pulses
  in

  (* Mode-0 idle state. *)
  inputs.cs_n := Bits.vdd;
  inputs.sclk := Bits.gnd;
  inputs.mosi := Bits.gnd;

  set_byte inputs.tx_byte (response_byte 0);

  (* Reset the SPI slave. *)
  inputs.reset := Bits.vdd;
  Cyclesim.cycle sim;
  inputs.reset := Bits.gnd;
  
  (* Allow counters to settle and TX byte 0 to preload.
     Matches the spec's minimum CS-high interval. *)
  for _ = 1 to 8 do 
    step ()
  done;

  { inputs
  ; outputs
  ; step
  ; pulses
  }
;;

let step_n master n =
  for _ = 1 to n do 
    master.step ()
  done
;;

let received_bytes master =
  List.rev !(master.pulses)
;;

let begin_frame master ~half_period =
  master.inputs.sclk := Bits.gnd;
  master.inputs.cs_n := Bits.gnd;

  step_n master half_period
;;

let end_frame master ~half_period =
  master.inputs.sclk := Bits.gnd;
  master.inputs.cs_n := Bits.vdd;

  step_n master half_period
;;

let transfer_bit master ~half_period bit =
  (* Falling edge / low half-period:
     the master prepares MOSI, and the slave prepares MISO. *)
  master.inputs.sclk := Bits.gnd;
  set_bit master.inputs.mosi bit;

  step_n master half_period;

  (* MISO must already be valid before the rising edge. *)
  let miso = get_int master.outputs.miso in

  (* Rising edge;
     the slave samples MOSI and the master samples MISO. *)
  master.inputs.sclk := Bits.vdd;

  step_n master half_period;

  miso
;;

let transfer_byte master ~half_period byte =
  let received = ref 0 in

  for bit_index = 7 downto 0 do 
    let mosi =
      (byte lsr bit_index) land 1
    in

    let miso =
      transfer_bit master ~half_period mosi
    in

    received :=
      (!received lsl 1) lor miso 
  done;

  !received 
;;

let spi_transfer master ~half_period bytes =
  master.pulses := [];

  begin_frame master ~half_period;

  let received =
    List.map bytes ~f:(fun byte ->
      transfer_byte master ~half_period byte)
  in

  end_frame master ~half_period;

  received, received_bytes master
;;

let test_frame =
  [ 0xB2
  ; 0x4D
  ; 0x01
  ; 0x80
  ; 0xFF
  ; 0x00
  ; 0x96
  ]
;;

let expected_pulses bytes =
  List.mapi bytes ~f:(fun index byte ->
  index, byte)
;;

let expected_response =
  List.init 7 ~f:response_byte
;;

let%test_unit "SPI receives seven bytes in MSB-first order" =
  let master = create_master () in

  let _, pulses =
    spi_transfer 
    master 
    ~half_period:8
    test_frame 
  in

  [%test_result: (int * int) list] pulses ~expect:(expected_pulses test_frame)
;;

let%test_unit "SPI transmits the controller's response bytes" =
  let master = create_master () in

  let received, _ =
    spi_transfer 
    master 
    ~half_period:8
    test_frame 
  in

  [%test_result: int list] received ~expect:expected_response
;;

let%test_unit "SPI discards a partial byte when CS goes high" =
  let master = create_master () in
  let half_period = 8 in

  begin_frame master ~half_period;

  (* Send only three bits of an incomplete byte. *)
  List.iter [ 1; 0; 1 ] ~f:(fun bit ->
    ignore
      (transfer_bit master ~half_period bit : int));

  (* No complete byte has arrived. *)
  [%test_result: (int * int) list] (received_bytes master) ~expect:[];
  
  [%test_result: int] (get_int master.outputs.byte_count) ~expect:0;

  (* Abort the frame. *)
  end_frame master ~half_period;

  [%test_result: (int * int) list] (received_bytes master) ~expect:[];

  (* Send a new complete frame without resetting the slave. *)
  let received, pulses =
    spi_transfer master ~half_period test_frame 
  in

  [%test_result: (int * int) list] pulses ~expect:(expected_pulses test_frame);

  [%test_result: int list] received ~expect:expected_response
;;

let%test_unit "SPI ignores extra clocks after seven bytes" =
  let master = create_master () in
  let half_period = 8 in

  begin_frame master ~half_period;

  (* Complete the seven-byte frame. *)
  List.iter test_frame ~f:(fun byte ->
    ignore
      (transfer_byte master ~half_period byte : int));

  [%test_result: int] (get_int master.outputs.byte_count) ~expect:7;

  [%test_result: (int * int) list]
    (received_bytes master)
    ~expect:(expected_pulses test_frame);

  (* Keep CS low and send another sixteen bits. MISO must stay low: the
     last response byte has been shifted out, and no eighth byte may be
     loaded once the frame is full. *)
  let extra =
    List.map [ 0xAB; 0xCD ] ~f:(fun byte ->
      transfer_byte master ~half_period byte)
  in

  [%test_result: int list] extra ~expect:[ 0; 0 ];

  (* The counter must saturate rather than wrap to zero. *)
  [%test_result: int] (get_int master.outputs.byte_count) ~expect:7;

  (* No eighth or ninth byte may be reported. *)
  [%test_result: (int * int) list] 
    (received_bytes master)
    ~expect:(expected_pulses test_frame);

  end_frame master ~half_period;

  (* CS high resets the frame counter. *)
  [%test_result: int] 
    (get_int master.outputs.byte_count) ~expect:0
;;

let%test_unit "SPI ignores SCLK while CS is high" =
  let master = create_master () in
  let half_period = 8 in

  master.inputs.cs_n := Bits.vdd;

  (* Send sixteen clocks while the slave is deselected. *)
  List.iter [ 0xFF; 0xB2 ] ~f:(fun byte ->
    ignore
      (transfer_byte master ~half_period byte : int));

  [%test_result: (int * int) list] 
    (received_bytes master)
    ~expect:[];

  [%test_result: int]
    (get_int master.outputs.byte_in)
    ~expect:0;

  (* Return SCLK to its mode-0 idle level. *)
  end_frame master ~half_period;

  (* The deselected activity must not corrupt the next frame. *)
  let received, pulses =
    spi_transfer master ~half_period test_frame 
  in

  [%test_result: (int * int) list]
    pulses 
    ~expect:(expected_pulses test_frame);

  [%test_result: int list]
    received
    ~expect:expected_response
;;

let%test_unit "SPI operates at different clock ratios" =
  List.iter [ 8; 9; 13; 20 ] ~f:(fun half_period ->
    let master = create_master () in
    
    let received, pulses =
      spi_transfer master ~half_period test_frame
    in
    
    [%test_result: (int * int) list]
      pulses
      ~expect:(expected_pulses test_frame);
      
    [%test_result: int list]
      received
      ~expect:expected_response)
;;
