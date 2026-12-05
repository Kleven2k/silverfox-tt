# SPDX-FileCopyrightText: © 2026 Fredrik
# SPDX-License-Identifier: Apache-2.0

# Temporary tests for the interim top level (hardcaml/lib/rtl/top.ml): the
# Silverfox CPU behind a simple serial loader on ui[4..6]. They check that
# the design comes out of reset quietly and that a program loaded through
# the pins actually runs, in RTL and in the gate-level netlist. They will be
# replaced by SPI tests when the real host interface (docs/host-interface.md)
# replaces the temporary loader.

import cocotb
from cocotb.clock import Clock
from cocotb.triggers import ClockCycles

# Temporary loader pins (ui_in bits), the same pins the SPI interface uses.
COMMIT = 4  # rising edge commits the frame        (later: CS_N)
SHIFT = 5   # while high, one bit shifts per clock (later: SCLK)
DATA = 6    # the bit to shift in                  (later: MOSI)

# uo[1] is the loader's serial output, not a CPU pin: mask it out when
# checking what the CPU drives.
CPU_UO_MASK = 0xFF & ~(1 << 1)

# SET UO_OUT, WRITE, 0xA5: opcode 000, arg1 101 (UO_OUT), operation 00, value.
SET_UO_OUT_A5 = (0b101 << 10) | 0xA5  # 0x14A5


def frame(*, hold, write, address=0, data=0):
    """24-bit loader frame: [23] hold, [22] write, [21:16] address, [15:0] data."""
    return (hold << 23) | (write << 22) | ((address & 0x3F) << 16) | (data & 0xFFFF)


async def start_clock(dut):
    cocotb.start_soon(Clock(dut.clk, 40, unit="ns").start())  # 25 MHz


async def reset(dut):
    dut.ena.value = 1
    dut.ui_in.value = 0
    dut.uio_in.value = 0
    dut.rst_n.value = 0
    await ClockCycles(dut.clk, 10)
    dut.rst_n.value = 1
    await ClockCycles(dut.clk, 5)


async def send_frame(dut, value):
    """Shift a frame in MSB first (one bit per clock), then commit it."""
    for i in range(23, -1, -1):
        bit = (value >> i) & 1
        dut.ui_in.value = (1 << SHIFT) | (bit << DATA)
        await ClockCycles(dut.clk, 1)
    dut.ui_in.value = 0
    await ClockCycles(dut.clk, 4)
    dut.ui_in.value = 1 << COMMIT
    await ClockCycles(dut.clk, 1)
    dut.ui_in.value = 0
    # Inputs pass a 2-flop synchronizer and prog_we is registered: let it land.
    await ClockCycles(dut.clk, 6)


@cocotb.test()
async def test_reset_drives_nothing(dut):
    """After reset the CPU is held: no outputs set, no bidirectional pin driven."""
    await start_clock(dut)
    await reset(dut)
    await ClockCycles(dut.clk, 20)

    assert int(dut.uo_out.value) == 0, f"uo_out should be 0 after reset, got {int(dut.uo_out.value):#04x}"
    assert int(dut.uio_oe.value) == 0, f"uio_oe should be 0 after reset, got {int(dut.uio_oe.value):#04x}"


@cocotb.test()
async def test_loaded_program_runs(dut):
    """Load SET UO_OUT, 0xA5 at address 0 (address 1 is HALT from reset),
    restart, and check that the CPU drives 0xA5 on uo_out."""
    await start_clock(dut)
    await reset(dut)

    # Held after reset, so the write lands without the CPU running.
    await send_frame(dut, frame(hold=1, write=1, address=0, data=SET_UO_OUT_A5))
    await ClockCycles(dut.clk, 10)
    assert int(dut.uo_out.value) & CPU_UO_MASK == 0, "the CPU must not run while held"

    # hold = 0, write = 0: restart the CPU and release hold.
    await send_frame(dut, frame(hold=0, write=0))
    await ClockCycles(dut.clk, 10)

    uo = int(dut.uo_out.value) & CPU_UO_MASK
    assert uo == 0xA5 & CPU_UO_MASK, f"expected CPU uo_out 0xA5 (bit 1 masked), got {uo:#04x}"
    assert int(dut.uio_oe.value) == 0, "the program does not drive uio"
