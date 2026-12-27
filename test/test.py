# SPDX-FileCopyrightText: © 2026 Fredrik
# SPDX-License-Identifier: Apache-2.0

# Cocotb tests for tt_um_silverfox_kleven2k: the Silverfox CPU behind the SPI
# host interface (docs/host-interface.md). Everything goes through the real
# Tiny Tapeout pins, so the same tests run against the RTL and against the
# gate-level netlist in CI. They are a Python port of
# hardcaml/test/top_test.ml.

import cocotb
from cocotb.clock import Clock
from cocotb.triggers import ClockCycles

# --- Pins (host-interface.md, section 2) ---

CS_N = 4  # ui_in[4]
SCLK = 5  # ui_in[5]
MOSI = 6  # ui_in[6]
MISO = 1  # uo_out[1]
HOST_PINS = (1 << CS_N) | (1 << SCLK) | (1 << MOSI)

# At least 8 core clocks per SCLK half-period (section 2.2).
HALF_PERIOD = 8

# --- Commands and result codes (sections 4 and 12) ---

STATUS = 0x00
STOP = 0x01
RESTART = 0x02
RESUME = 0x03
WRITE_INSTR = 0x10
READ_INSTR = 0x11
READ_STATE = 0x20
WRITE_STATE = 0x21

OK = 0x00
UNKNOWN_COMMAND = 0x01

# READ_STATE / WRITE_STATE selectors (section 8).
SEL_X = 0
SEL_UO_OUT = 5

# --- Instruction words (docs/isa.md) ---

SET_UO_OUT_FF = 0x14FF  # SET UO_OUT, WRITE, 0xFF
MOV_UO_OUT_X = 0xBC00   # MOV UO_OUT, X
WAIT_HIGH_UI0 = 0x2005  # WAIT HIGH, UI[0]
MOV_X_UI_IN = 0xA003    # MOV X, UI_IN
HALT = 0xE000


def status_pc(status):
    return (status >> 8) & 0x3F


def status_held(status):
    return (status >> 2) & 1


def status_halt(status):
    return status & 0b11


class Host:
    """A bit-banged SPI mode-0 master on the Tiny Tapeout pins.

    protocol_ui holds the levels of the non-host ui_in pins, so driving the
    host pins never disturbs them."""

    def __init__(self, dut):
        self.dut = dut
        self.protocol_ui = 0

    def drive(self, cs_n, sclk, mosi):
        ui = (self.protocol_ui & ~HOST_PINS & 0xFF) | (cs_n << CS_N) | (sclk << SCLK) | (mosi << MOSI)
        self.dut.ui_in.value = ui

    def miso(self):
        return (int(self.dut.uo_out.value) >> MISO) & 1

    def uo_out(self):
        return int(self.dut.uo_out.value)

    async def cycles(self, n):
        await ClockCycles(self.dut.clk, n)

    async def deselect(self):
        self.drive(1, 0, 0)
        await self.cycles(HALF_PERIOD)

    async def shift_byte(self, byte):
        """MOSI changes while SCLK is low; MISO is sampled just before the
        rising edge."""
        received = 0
        for bit in range(7, -1, -1):
            mosi = (byte >> bit) & 1
            self.drive(0, 0, mosi)
            await self.cycles(HALF_PERIOD)
            received = (received << 1) | self.miso()
            self.drive(0, 1, mosi)
            await self.cycles(HALF_PERIOD)
        return received

    async def shift_selected(self, data):
        """Shift bytes with CS_N already low, then finish the last falling
        edge. Separate from transfer() so a test can clock a frame that
        started during reset."""
        received = [await self.shift_byte(b) for b in data]
        self.drive(0, 0, 0)
        await self.cycles(HALF_PERIOD)
        return received

    async def transfer(self, data):
        await self.deselect()
        self.drive(0, 0, 0)
        await self.cycles(HALF_PERIOD)
        received = await self.shift_selected(data)
        await self.deselect()
        return received

    async def command(self, cmd, addr=0, data=0):
        """One 7-byte frame. Returns (result code, 16-bit response)."""
        received = await self.transfer([cmd, addr, (data >> 8) & 0xFF, data & 0xFF, 0, 0, 0])
        assert received[:4] == [0, 0, 0, 0], f"MISO must be zero during the request: {received}"
        return received[4], (received[5] << 8) | received[6]

    async def command_ok(self, cmd, addr=0, data=0):
        result, response = await self.command(cmd, addr, data)
        assert result == OK, f"command {cmd:#04x}: expected result 0x00, got {result:#04x}"
        return response

    async def status(self):
        return await self.command_ok(STATUS)

    async def load_program(self, words):
        for addr, word in enumerate(words):
            await self.command_ok(WRITE_INSTR, addr, word)

    async def verify_program(self, words):
        for addr, word in enumerate(words):
            got = await self.command_ok(READ_INSTR, addr)
            assert got == word, f"address {addr}: expected {word:#06x}, got {got:#06x}"

    async def read_state(self, sel):
        return await self.command_ok(READ_STATE, sel)

    async def poll_halted(self, max_polls=16):
        """Poll STATUS until the CPU halts on a HALT instruction."""
        for _ in range(max_polls):
            status = await self.status()
            halt = status_halt(status)
            if halt == 0b01:
                return status
            assert halt == 0b00, f"CPU trapped or reserved halt status: {status:#06x}"
        raise AssertionError("CPU did not halt")


async def start(dut, cs_n=1):
    """Start the 40 MHz clock and reset the chip with CS_N at the given level."""
    cocotb.start_soon(Clock(dut.clk, 25, unit="ns").start())
    host = Host(dut)
    await reset(dut, host, cs_n)
    return host


async def reset(dut, host, cs_n):
    dut.ena.value = 1
    dut.uio_in.value = 0
    host.drive(cs_n, 0, 0)
    dut.rst_n.value = 0
    await ClockCycles(dut.clk, 10)
    dut.rst_n.value = 1
    await ClockCycles(dut.clk, 10)


@cocotb.test()
async def test_reset_state(dut):
    """After reset the CPU is held at PC 0 and nothing is driven."""
    host = await start(dut)
    assert await host.status() == 0x0004  # PC 0, HELD, running
    assert host.uo_out() == 0
    assert int(dut.uio_oe.value) == 0


@cocotb.test()
async def test_load_run_and_host_data_path(dut):
    """Load a program over SPI, run it, then pass a byte in with WRITE_STATE
    and RESUME (host-interface.md, sections 5.4 and 8.2)."""
    host = await start(dut)
    program = [SET_UO_OUT_FF, HALT, MOV_UO_OUT_X, HALT]

    await host.load_program(program)
    await host.verify_program(program)
    assert await host.status() == 0x0004, "loading must leave the CPU held at PC 0"
    assert host.uo_out() == 0

    await host.command_ok(RESTART)
    status = await host.poll_halted()
    assert status_pc(status) == 1 and status_held(status) == 0

    # The program wrote 0xFF, but uo_out[1] is MISO, which is low between frames.
    assert host.uo_out() == 0xFD
    assert await host.read_state(SEL_UO_OUT) == 0x00FF

    await host.command_ok(STOP)
    assert await host.status() == 0x0105  # PC 1, HELD, halted on HALT

    await host.command_ok(WRITE_STATE, SEL_X, 0xA4)
    assert host.uo_out() == 0xFD, "writing X must not change the pins"

    await host.command_ok(RESUME)  # continues at PC 2, after the HALT
    status = await host.poll_halted()
    assert status_pc(status) == 3 and status_held(status) == 0
    assert host.uo_out() == 0xA4
    assert await host.read_state(SEL_X) == 0x00A4


@cocotb.test()
async def test_host_pins_masked(dut):
    """The CPU reads ui_in[6:4] as zero (host-interface.md, section 9.1)."""
    host = await start(dut)
    await host.load_program([WAIT_HIGH_UI0, MOV_X_UI_IN, HALT])
    await host.command_ok(RESTART)

    status = await host.status()
    assert status_pc(status) == 0 and status_halt(status) == 0, "WAIT must hold the CPU at PC 0"

    # Every protocol pin high (this releases the WAIT), and the host pins
    # high too: physical ui_in = 0xFF. CS_N stays high, so no frame starts.
    host.protocol_ui = 0xFF
    host.drive(1, 1, 1)
    await host.cycles(16)

    status = await host.poll_halted()
    assert status_pc(status) == 2
    assert await host.read_state(SEL_X) == 0x008F  # 0xFF with bits 6:4 masked


@cocotb.test()
async def test_unknown_command(dut):
    """An unknown command is rejected with result 0x01 and no data."""
    host = await start(dut)
    assert await host.command(0xFF) == (UNKNOWN_COMMAND, 0)


@cocotb.test()
async def test_reset_with_cs_low(dut):
    """A frame that is in progress when reset is released must be ignored;
    the interface only accepts frames after CS_N has been seen high
    (host-interface.md, section 11)."""
    cocotb.start_soon(Clock(dut.clk, 25, unit="ns").start())
    host = Host(dut)
    await reset(dut, host, cs_n=0)

    # A complete RESTART frame, without ever releasing CS_N.
    received = await host.shift_selected([RESTART, 0, 0, 0, 0, 0, 0])
    assert received == [0] * 7
    await host.deselect()

    # RESTART must not have executed: the CPU is still held.
    assert await host.status() == 0x0004

    # A genuine frame now works: the CPU runs into the reset HALT at address 0.
    await host.command_ok(RESTART)
    assert await host.poll_halted() == 0x0001
