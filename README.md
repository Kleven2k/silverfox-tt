![](../../workflows/gds/badge.svg) ![](../../workflows/docs/badge.svg) ![](../../workflows/test/badge.svg) ![](../../workflows/fpga/badge.svg)

<div align="center">
<img src="assets/silverfox.png" width="250" height="250">

# Silverfox

### Open Source General-Purpose Protocol Emulator ASIC

![OCaml](https://img.shields.io/badge/OCaml-EC6813?logo=ocaml&logoColor=white)
![Hardcaml](https://img.shields.io/badge/Hardcaml-RTL_generation-black)
![Verilog](https://img.shields.io/badge/Verilog-RTL-red)
![Python](https://img.shields.io/badge/python-3.11+-blue)
![cocotb](https://img.shields.io/badge/cocotb-2.0.1-orange)

![Tiny Tapeout](https://img.shields.io/badge/Tiny%20Tapeout-CMOS5L-blue)
![ASIC](https://img.shields.io/badge/ASIC-CMOS5L-lightgrey)

</div>

## What is Silverfox?

Silverfox is a programmable protocol emulator. Instead of fixed UART, SPI
or I2C blocks, it has two small processor cores made for reading, driving
and timing pins. A protocol is a short program that a host loads over SPI.

- **Two independent cores** can run two protocols at once. One can be
  reprogrammed without changing the other's timing.
- **Exact timing:** one instruction per clock cycle at 40 MHz (25 ns), and
  exact delays of 1 to 8192 cycles.
- **Eight instructions**, 16 bits wide, with 64 per program.
- **Checked timing:** the assembler can reject a program when a section does
  not take exactly the number of cycles you declared.

Built with [Hardcaml](https://github.com/janestreet/hardcaml) (OCaml) for
the [Jane Street protocol emulator ASIC competition](https://blog.janestreet.com/protocol-emulator-asic-competition/),
targeting Tiny Tapeout's CMOS5L shuttle.

## Status

| Part | Status |
|---|---|
| Two-core chip on 8x4 tiles | Passes GDS, precheck and the gate-level tests at 40 MHz |
| UART, 8N1 | Done in both directions. In simulation the receiver takes a 115200 baud stream with no gaps between bytes |
| SPI master, mode 0 | Done up to 5 MHz. In simulation it reads the ID of a flash chip |
| I2C | Planned |
| Four cores | Work in simulation, but the chip cannot be routed with four ([why](docs/decisions.md)) |

## Documentation

- [Datasheet](docs/info.md): what the chip does, and how to test it
- [Instruction set](docs/isa.md)
- [Host interface](docs/host-interface.md): the SPI commands
- [Decisions log](docs/decisions.md): design choices, mistakes and why

## Repository

| Folder | Contents |
|---|---|
| `hardcaml/lib/isa` | Instruction encoding and decoding |
| `hardcaml/lib/model` | Reference model of the processor |
| `hardcaml/lib/rtl` | The hardware: cores, SPI port, host controller, top level |
| `hardcaml/lib/asm` | Assembler with labels and cycle budgets |
| `hardcaml/lib/programs` | Protocol programs |
| `hardcaml/test` | Hardcaml tests |
| `test` | cocotb tests on the generated Verilog and the final netlist |
| `src/project.v` | Generated Verilog. Do not edit it by hand |

## Development

You need OCaml 5.2 with the Jane Street extensions (opam switch
`5.2.0+ox`), Hardcaml and dune. For the cocotb tests you also need Icarus
Verilog and the Python packages in `test/requirements.txt`.

```bash
# Hardcaml tests, including the comparison with the reference model
cd hardcaml && dune runtest

# Generate src/project.v
cd hardcaml && dune exec bin/generate.exe -- top > ../src/project.v

# cocotb tests on the generated Verilog
cd test && make
```

Run each command from the root of the repository.

## What is Tiny Tapeout?

Tiny Tapeout is an educational project that aims to make it easier and
cheaper than ever to get your digital and analog designs manufactured on
a real chip. Learn more at https://tinytapeout.com.

## Resources

- [FAQ](https://tinytapeout.com/faq/)
- [Digital design lessons](https://tinytapeout.com/digital_design/)
- [Join the community](https://tinytapeout.com/discord)
