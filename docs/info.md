<!---

This file is used to generate your project datasheet. Please fill in the information below and delete any unused
sections.

You can also include images in this folder and reference them in the markdown. Each image must be less than
512 kb in size, and the combined size of all images must be less than 1 MB.
-->

## How it works

Silverfox is a programmable protocol emulator. Instead of fixed UART, SPI or I2C blocks, it has two small processor cores made for reading, driving and timing pins. A protocol is a short program that a host loads over SPI, so the same chip can speak a different protocol a moment later.

- **Two independent cores.** Each has its own 64-word program memory and registers. They can run two protocols at once, and one core can be stopped, reprogrammed and restarted without changing the other core's timing.
- **Exact timing.** Every instruction takes one clock cycle, except `DELAY`, which takes exactly the number of cycles it is given (1 to 8192), `WAIT`, which lasts until a pin reaches the chosen level or edge, and `HALT`, which stops the core until the host continues it. At 40 MHz, one cycle is 25 ns.
- **Eight instructions.**

| Instruction | What it does |
|---|---|
| `SET` | Load a register, or write, set, clear or toggle output pins |
| `WAIT` | Wait for a pin to be low, high, rising or falling |
| `IN` | Shift one input pin into a register |
| `OUT` | Shift one bit from a register to a pin (push-pull or open-drain) |
| `JMP` | Jump always, if a register is zero, if a pin is low or high, or as a counted loop |
| `MOV` | Copy a register or a bank of pins |
| `DELAY` | Wait an exact number of cycles |
| `SYS` | `HALT` or `NOP` |

Each core has two 8-bit data registers (`X` and `Y`), an 8-bit loop counter (`C`), and output registers for the `uo` and `uio` pins. Both cores see all protocol inputs. Each output pin is driven by one core, its *owner*, which the host can change. After reset, core 0 owns every pin.

The host controls the chip through a 4-wire SPI port. It can load and read back programs, start and stop each core, read its status, and read or write its registers. Reading and writing registers is also how data bytes move between the host and a running protocol.

The design is written in [Hardcaml](https://github.com/janestreet/hardcaml) (OCaml), which generates `src/project.v`. The full details are in the [instruction set](isa.md) and [host interface](host-interface.md) specifications.

### Limits

- A program has at most 64 instructions, and there is no arithmetic beyond counting down.
- There is no FIFO. A program can hold one received byte while it receives the next, so the host must read each byte before the next one arrives. At 115200 baud that is about 87 us.
- `ui[4]` to `ui[6]` and `uo[1]` belong to the host port. Programs read those inputs as 0 and cannot drive `uo[1]`.
- The host interface specification allows up to four cores. This chip has two, so commands for core 2 or 3 return an error.

## How to test

This test loads a UART transmitter into core 0 and sends bytes on `uo[0]` at 115200 baud, 8 data bits, no parity, 1 stop bit.

### 1. Connect

Run the project clock at **40 MHz**. The UART timing below depends on it.

| Pin | Signal | Connect to |
|---|---|---|
| `ui[4]` | CS_N | Host SPI chip select, active low |
| `ui[5]` | SCLK | Host SPI clock, at most **2.5 MHz** |
| `ui[6]` | MOSI | Host SPI data out |
| `uo[1]` | MISO | Host SPI data in |
| `uo[0]` | UART TX | Serial receiver or logic analyzer |

Use SPI mode 0, most significant bit first. Before releasing reset, set CS_N high and SCLK low. Keep CS_N high for at least 0.2 us between commands, and leave at least 0.2 us between each CS_N edge and the nearest SCLK edge.

### 2. Send commands

Every command is one 7-byte transfer with CS_N low:

| Byte | 0 | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---|---|---|---|---|---|---|
| Host sends | command | address | data high | data low | 0 | 0 | 0 |
| Chip sends | 0 | 0 | 0 | 0 | result | response high | response low |

Result `0x00` means success. In Python, where `spi_transfer` stands for your own full-duplex SPI function that holds CS_N low for all seven bytes:

```python
def command(cmd, addr=0, data=0):
    rx = spi_transfer(bytes([cmd, addr, data >> 8, data & 0xFF, 0, 0, 0]))
    assert rx[4] == 0, f"command {cmd:#x} failed with result {rx[4]:#x}"
    return (rx[5] << 8) | rx[6]
```

### 3. Load the program and send text

```python
STATUS, STOP, RESTART, RESUME = 0x00, 0x01, 0x02, 0x03
WRITE_INSTR, READ_INSTR, WRITE_STATE = 0x10, 0x11, 0x21

UART_TX = [
    0x1501,  #  0        SET   uo[0]        line idle (high)
    0xE000,  #  1 next:  HALT               wait for the host
    0x1601,  #  2        CLEAR uo[0]        start bit
    0x0808,  #  3        SET   C, 8
    0xC158,  #  4        DELAY 345
    0x6004,  #  5 bit:   OUT   uo[0], X     data bit, lowest first
    0xC158,  #  6        DELAY 345
    0x9005,  #  7        JMP   C_NZ_DEC, bit
    0x1501,  #  8        SET   uo[0]        stop bit
    0xC159,  #  9        DELAY 346
    0x8001,  # 10        JMP   next
]

command(STOP)
for addr, word in enumerate(UART_TX):
    command(WRITE_INSTR, addr, word)
for addr, word in enumerate(UART_TX):
    assert command(READ_INSTR, addr) == word
command(RESTART)

for byte in b"Silverfox\r\n":
    while command(STATUS) & 0b11 != 0b01:  # wait until the program halts
        pass
    command(STOP)
    command(WRITE_STATE, 0, byte)          # address 0 is register X
    command(RESUME)
```

Always wait for the halt before sending `STOP`. Stopping in the middle of a byte freezes the line and breaks that byte.

### 4. What you should see

- The receiver shows `Silverfox`.
- `uo[0]` is low after reset and goes high when the program starts. A receiver that is already listening may report one bad character at that point.
- Each bit lasts exactly 347 clock cycles (8.675 us), about 0.06 % shorter than an ideal 115200 baud bit.
- Between bytes, `STATUS` returns `0x0101`: halted by the program, at address 1.

If every response is zero, `READ_INSTR` will not match. Check the SPI mode, the clock speed, and that CS_N was high after reset.

To run the same program on core 1, add `0x40` to every address and give that core the pin with `WRITE_OWNERS`: `command(0x30, 0, 0x0001)` gives `uo[0]` to core 1.

### Automated tests

The Hardcaml tests in `hardcaml/test` compare the hardware with a reference model clock by clock, and check this UART program both on its own and through the SPI pins. The cocotb tests in `test/test.py` drive the real pins, on the generated Verilog and on the final gate-level netlist.

## External hardware

- An SPI host with 3.3 V signals. A microcontroller such as the one on the Tiny Tapeout demo board can do this.
- For the UART test: a 3.3 V USB serial adapter or a logic analyzer.
- For open-drain protocols such as I2C: pull-up resistors on the `uio` pins used.
