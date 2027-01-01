## 18-09-2026 - Try to use Hardcaml instead of hand-written SystemVerilog
Gives me an opportunity to try OCaml's type system for the ISA decode logic 
instead of raw always-blocks. Tradeoff: smaller community/fewer examples than 
plain Verilog, and Hardcaml codegen output is verbose/hard to read directly.

## 18-09-2026 - 16-bit instructions, opcode[15:13]/arg1[12:10]/arg2[9:0]
32-entry program memory (5-bit PC) chosen as a starting point; revisit once
real UART/SPI/I2C programs show whether 32 instructions is enough.

## 18-09-2026 - One-cycle register latency between instruction execute and
## visible output
Confirmed via hardcaml_test_harness: TX pin changes are visible one cycle
after the SET executes, not the same cycle. This is standard synchronous
register behavior. but matters for UART bit-timing calculations later -
need to account for this offset when computing baud-rate cycle counts.

## 19-09-2026 - Tile size 6x4 
Confirmed for now, from other competitors' public repos, shared email 
correspondence with the organizers.

## 20-09-2026 - Never use List.init for side-effecting simulation steps
Core's List.init does not guarantee left-to-right evaluation order of ~f
when it has side effects -- only that the returned list is in index order.
Using it to drive `cycle ()` + sample outputs silently scrambled the
simulation order in isa_test.ml, producing plausible-looking but wrong
traces that took several rounds of waveform/debug-signal digging to catch.
Fix: use an explicit `for i = 1 to n do ... done` loop with a mutable
accumulator for any test that advances simulation and samples state per
cycle. Applies to all future hardcaml_test_harness tests, not just this one.

## 20-09-2926 - Verified IN and WAIT with real assertions (debug-output pattern)
Followed the same debug-print-first-then-assert workflow established for
OUT last session. IN correctly reconstructs a byte from RX bits shifted in
MSB-first over 8 cycles (matches hand-calculated shift sequence exactly).
WAIT correctly holds PC in place while the RX condition is false and falls
through the cycle it becomes true. Both verified via Isa.create_debug
before locking in [%test_eq] assertions -- no bugs found this round,
unlike OUT's earlier List.init incident.

## 21-09-2026 - UART TX: fixed busy-wait loop targeting wrong instruction
First working draft of Uart.tx_program had each bit's JMP X_NOT_ZERO
targeting the SET X instruction (base+1) instead of its own address
(base+2). This reset X to n every iteration instead of decrementing it,
so the loop never exited -- the program got stuck forever on the first
instruction (start bit held low). Caught via pc_trace showing PC pinned
at address 1; fixed by pointing the JMP at itself. Once fixed, pc_trace
showed a clean, uniform 7-cycle-per-block cadence across all 10 bit
periods with zero deviation, confirming both the fix and the framing
logic (start/8 data bits LSB-first/stop) are correct.

Also note: manually eyeballing merged same-value runs in a raw per-cycle
tx_trace is unreliable for verifying bit timing, because the one-cycle
register latency between PC and TX (documented in isa.md) can make
adjacent same-value bits look like they span the wrong number of cycles
even when the underlying timing is exactly correct. Prefer sampling one
value per known bit-block at a fixed offset (as the final UART TX test
does) over inferring boundaries from the raw trace by hand.

## 21-09-2026 - Added a second scratch register (Y) to the ISA
Designing UART RX surfaced a real architectural gap: IN accumulates the
received byte into X across multiple bit periods, but the delay loop
between each bit's IN also needs a register to count down -- and X can't
serve both roles at once without one overwriting the other. Padding each
bit period with hundreds of individual instructions instead of a counted
loop isn't viable either (program memory only holds 32 instructions;
~217 cycles per bit at 25MHz/115200 baud would need far more).

Fix: added Y as a second scratch register, mirroring X exactly (SET
Reg_id.reg_y, JMP Cond.y_not_zero with the same decrement-on-taken-jump
semantics as X_NOT_ZERO). Y is dedicated to delay-loop countdowns; X
stays dedicated to IN/OUT byte accumulation. This mirrors the RP2040
PIO's own X/Y register pair, for the same underlying reason -- a useful
confirmation that the two-register design isn't arbitrary.

All existing tests (SET/JMP/HALT, OUT, IN, WAIT, UART TX) pass unchanged
after the addition, confirming Y is purely additive and doesn't disturb
prior opcode behavior. isa.md's opcode/register tables need updating to
reflect Y once RX is far enough along to document properly.

## 21-09-2026 - Found and fixed a systematic delay-loop timing bug (affected TX too)
Implementing UART RX surfaced a real bug in the delay-loop cycle math used
by both tx_program and rx_program: a "SET reg = n; JMP reg_not_zero ->
self" loop takes n + 2 cycles total (1 for SET, n+1 for JMP's hold), but
both programs were computing n as cycles_per_bit - 1, which only accounts
for part of that overhead and ignores any instruction preceding the
SET/JMP pair (e.g. tx_program's SET TX, rx_program's IN). The result: TX
was actually running ~2 cycles slower per bit than its real target baud
rate the entire time, undetected, because tx_program's own Hardcaml and
cocotb tests only checked internal self-consistency (is the waveform
periodic, with one high bit per period?) -- never checked against an
independently-clocked reference. RX, by design, drives its own timing
from IN/WAIT tracking a transmitter clocked at the *true* cycles_per_bit,
so the accumulated per-bit drift became visible as objectively wrong
received data by bit 5 of the test byte -- a genuine second implementation
catching a bug the first implementation's own tests couldn't see.

Fix: added a general delay_loop_n helper (target cycles, minus 2 for the
SET/JMP pair itself, minus however many instructions precede it) used by
both tx_program and rx_program, replacing the old ad hoc "cycles_per_bit
- 1" everywhere. Verified via pc_trace/x_reg_trace/y_reg_trace debug
output before locking in assertions, same disciplined approach as the
earlier OUT bug. tx_program's existing loop-target-address bug (JMP
pointing at SET instead of itself) had already been fixed in an earlier
session and remained correct through this fix.

Also updated uart_test.ml's TX test, which had hardcoded its own
(also-wrong) cycles_per_block formula rather than importing the real one
from Uart -- now computes it directly as clock_hz / baud_rate, matching
tx_program's corrected timing exactly rather than duplicating the
assumption.

Lesson: a test that only checks a design against its own internal
assumptions (self-consistency) cannot catch a bug in those assumptions
themselves. Only a genuinely independent second calculation, or a real
external timing reference, can. Worth keeping in mind for SPI/I2C and any
other future timing-sensitive protocol work.

Also spent significant time this session chasing what looked like a dune
build-cache bug, before discovering it was simply an incomplete manual
edit (isa.mli's Debug_o block still had 3 fields, and separately had
accidentally been pasted with .ml struct syntax instead of .mli sig
syntax) -- the "stale cache" theory was wrong; always re-verify the
actual file content on disk before assuming a tooling bug, especially
after several manual multi-file edits in a row.

## 21-09-2026 - Considered, prototyped, and deferred a per-instruction delay field
Discussed whether the ISA reads as too close to a "smaller RP2040 PIO"
given the competition brief's explicit "consider what you'd do
differently." Identified that PIO bakes a 5-bit delay into every
instruction, while our SET/JMP delay-loop pattern costs 2-3 instructions
per wait -- directly responsible for rx_program filling all 32
instructions of program memory with zero spare room.

Prototyped a new instruction format (opcode[15:13] / arg1[12:10] /
delay[9:5] / payload[4:0]) adding a built-in 0-31 cycle post-instruction
hold to every opcode, implemented as a delay_counter + pending_pc
mechanism in isa.ml. Verified it compiles and integrates cleanly with the
existing opcode dispatch logic.

Before rewriting tx_program/rx_program against it, worked out the actual
cycle math: max per-instruction delay is 32 cycles (D+1, D up to 31).
Real UART timing needs ~217 cycles/bit and a ~108-cycle half-bit delay --
both far exceeding what a single instruction's delay field can cover, so
a multi-pass loop is still required either way. The redesign would NOT
have reduced RX's per-bit instruction count for this baud rate (still
needs IN + SET Y + JMP, just with fewer/larger-stride loop passes) --
correcting an earlier, overly optimistic claim made mid-discussion that
it would free up roughly a third of RX's instructions.

Decision: deferred the redesign. Reverted isa.ml/isa.mli to the working
Y-register version via `git checkout` (uncommitted, so no working code
was lost). The idea has real merit -- decouples delay-loop register
width from cycle count (Y no longer needs to hold large values), gives
free delays for anything <=32 cycles (likely relevant for SPI/I2C timing
at different clock/baud ratios), and is a genuine, explainable divergence
from PIO worth having in the write-up -- but doesn't solve today's actual
problem (RX at 32/32 instructions, not currently causing any real issue)
and isn't worth a breaking rewrite on speculation alone.

Revisit if: SPI or I2C's timing genuinely needs sub-32-cycle precision
the current loop approach can't express cleanly; a specific program
actually runs out of instruction memory and needs the space back; or
there's spare time near submission specifically to strengthen the
"divergence from PIO" verification-methodology story.

## 22-09-2026 - Found a serious gap: the chip was never actually reprogrammable
A self-review re-reading the competition brief's actual wording caught
something bigger than the ISA-divergence discussion above: "Your chip
should be reprogrammable enough to support new protocols after
fabrication." Isa.hierarchical ~program takes a plain OCaml list and bakes
it into a fixed hardware mux at synthesis time -- there was no way to
change what program runs after the chip is fabricated. What existed was a
chip that could be *fabricated differently* per protocol, not a chip that
could be *reprogrammed* after fabrication -- a materially weaker claim than
the brief asks for, and arguably the single biggest gap in the project at
the time, since it wasn't "what would we do differently" but "the stated
requirement isn't met at all yet."

Fix, built out over the following days: `Program_memory` (writable,
register-based instruction memory, combinational read, reset-to-HALT) and
`Programmable_core` (wraps it with halt/restart/write_enable/address/
state-readback control, all internal synchronous ports) let a host stop the
core, load or read back instructions, and restart it, without RTL
regeneration. Both reuse `Isa.execute`, the same decoder the original ROM
demos use, refactored out of the old `compute` function so the writable
path and the fixed-ROM path share one implementation rather than diverging.
Verified via `hardcaml/test/programmable_core_test.ml` and
`program_memory_test.ml`: two different programs loaded into one core with
a restart between them (proving the memory survives restart and a shorter
second program's stale tail doesn't get executed), write rejection while
running, HALT interrupting a stalled WAIT, and disable/reset behavior.

This alone was not enough to close the gap: `Programmable_core`'s ports
(explicit halt/restart/address/write_data signals, debug state outputs)
don't match Tiny Tapeout's required top-level pin interface, so it could
not become `src/project.v`'s top module directly. `Host_bridge` closes that
last step -- a crude, byte-wide bus on `uio` advanced by a strobe on
ui_in[1], standing in for the real SPI transport in host-interface.md,
but real enough that it IS the generated `tt_um_silverfox_kleven2k` top
level: no protocol program is baked into silicon anymore, and a program can
be loaded, restarted, and read back entirely through real pins. Verified at
the Hardcaml level (`host_bridge_test.ml`) and against the generated
Verilog via cocotb/Icarus (`test/test.py`), then confirmed through a full
gds/precheck/gl_test pass in CI (see the ihp-sg13cmos5l entry below for
what that pass actually needed).

Remaining, tracked in roadmap.md: replace Host_bridge's crude byte protocol
with the real SPI decoder (CS/SCLK/MOSI synchronization, edge detection,
the full command/result-code framing) described in host-interface.md --
in progress as `Spi_bridge`, not yet complete or promoted into project.v.

## 23-09-2026 - Repo was on a stale PDK target (ihp-sg13g2); switched to ihp-sg13cmos5l
The competition blog's template link now points at ttihp-verilog-template's
cmos5l branch, which targets pdk: ihp-sg13cmos5l with tt-gds-action@ihp-cmos5l
-- this repo (generated earlier, from whatever the link resolved to at the
time) was still on ihp-sg13g2 / @ttihp26b throughout .github/workflows/*,
test/Makefile, and info.yaml. Neither name is obviously wrong on its own
(ttihp26b is a real, current TT shuttle tag; ihp-sg13g2 is a real PDK), so
the mismatch went unnoticed until actually diffing this repo against the
current template.

Confirming this took real effort: an AI web-search/fetch tool returned
plausible-looking but factually wrong file contents for a third party's repo
*twice* in the same investigation, momentarily pointing the conclusion the
wrong way (toward "no change needed"). Only pasting the actual file contents
directly, copied by hand from the browser, resolved it -- for a decision
with real fabrication consequences, treat any AI-fetched web content as
unverified until confirmed by directly reading the source yourself.

Fixed by matching the current template exactly, file by file:
- .github/workflows/{gds,docs,fpga}.yaml: pdk: ihp-sg13cmos5l, tag @ihp-cmos5l
- test/Makefile (GATES=yes): sg13cmos5l_io.v / sg13cmos5l_stdcell.v paths
- .devcontainer/Dockerfile: left as PDK=ihp-sg13g2 -- matches the template
  exactly (checked directly), so this is a real, current asymmetry between
  local devcontainer setup and CI, not a leftover to "fix"

This surfaced two further real, PDK-specific gaps once gl_test/precheck
actually ran against ihp-sg13cmos5l:

1. gl_test: "Unknown module type: ihp_mux2 / ihp_dff_r". sg13cmos5l_stdcell.v
   instantiates these as Verilog UDPs defined in a separate file
   (sg13cmos5l_udp.v) that test/Makefile's GATES=yes block didn't include --
   same class of gap the ihp-sg13g2 PDK had (sg13g2_udp.v), independently
   confirmed by another competition entrant hitting the identical issue.
   Fix: add the PDK's *_udp.v file to VERILOG_SOURCES, ahead of *_stdcell.v.

2. precheck (pin check): "Port VGND/VDPWR has too small width: 1.0 < 2.1 um".
   src/config.json's FP_PDN_VPITCH (38.87, tuned for ihp-sg13g2) had no
   FP_PDN_VWIDTH override, so LibreLane generated 1.0um PDN rails against
   this PDK's 2.1um minimum rail width. Fix: FP_PDN_VPITCH 50.0,
   FP_PDN_VWIDTH 2.1, matching the current template exactly.

Lesson: when a competition/toolchain template updates out from under an
existing repo, a wholesale diff against the current template (workflows,
Makefile, config.json, Dockerfile) catches PDK-coupled settings that don't
announce themselves as wrong -- each one only surfaced as a distinct CI
failure, one gate at a time (gds -> precheck -> gl_test), rather than all at
once.

## 15-10-2026 - Restarted the ISA from scratch (v0.3), rewriting the code by hand
The working design on `main` (Host_bridge + Programmable_core, green on
gds/precheck/gl_test for ihp-sg13cmos5l) stays untouched as a fallback. The
restart happens on the `isa-v0.3` branch, with the old code moved to
`deprecated/` as reference.

Why restart rather than patch:
- Delay loops dominated programs: UART RX used 30 of 32 instruction words,
  mostly SET+JMP countdown loops, because the ISA had no direct way to wait
  a number of cycles.
- Loop timing was fragile and easy to get wrong silently (the delay_loop_n
  off-by-two above), since every bit period was hand-assembled from
  instruction costs.
- Loop counting shared registers with data: X/Y had to double as counters.
- Opcode definitions, field positions and execution were tangled together in
  one isa.ml, with bit positions written separately in encode and in the
  RTL's select calls.

What v0.3 changes (spec in docs/isa.md; it went through v0.1 -> v0.3, each
version reviewed against real protocol programs before the next):
- DELAY instruction: exact 1..8192 cycles in one instruction (encoded as
  cycles - 1), replacing countdown loops.
- Dedicated 8-bit loop counter C, so X/Y stay free for data; JMP C_NZ_DEC
  runs a loop body exactly n times and does not underflow at 0.
- JMP can branch on a pin level (UART stop bit, I2C ACK/NACK).
- OUT gets a bank select (UIO/UO) and an open-drain mode for I2C.
- Program memory 64 words (6-bit PC), still flip-flops.
- HALT is SYS 000 = 0xE000 on purpose: program memory resets to that value,
  so empty memory halts instead of sliding through NOPs.
- Rejected on purpose: a general ALU, memory instructions and interrupts.
  Each would cost area and verification effort and weaken cycle
  determinism, and none is needed by UART/SPI/I2C.

Code structure (hardcaml/lib/isa/isa.ml): one module per instruction, each
with its type, encode, decode and a list of every legal instance. Field
positions are defined once in a Field module shared by encode, decode and
(later) the RTL decoder. Bit codes are explicit to_bits/of_bits tables
rather than derived from constructor order, because the encoding has gaps
and per-instruction codes (e.g. the same GPIO registers are 011-101 in SET
but 101-111 in MOV). Instruction types are shaped so illegal instructions
cannot be constructed (no SET_BITS on X, no open-drain on UO, no MOV into an
input bank); numeric ranges go through Make_bounded smart constructors.

Verification so far (hardcaml/test/isa_test.ml), per instruction as it is
added: round trip over every legal instance, a count of legal instances,
reference encodings computed by hand from the bit layout, and illegal words.
SET and WAIT are done. Once all eight instructions exist, the top-level
decode will re-encode and compare to reject reserved bits, and a test over
all 65,536 words will check encode/decode is one-to-one.

AI use (for the write-up): Claude (Anthropic) reviewed each ISA spec version,
pointing out timing bugs in the spec's own examples (each UART bit came out
2 cycles long because loop overhead was not subtracted from the DELAY) and
gaps such as no pin branch and no OUT bank. It also wrote a complete v0.3
isa.ml with tests as a reference implementation (kept in deprecated/). I am
rewriting isa.ml myself, module by module, using that reference to check my
work, so that I understand and own every part of it; the test helpers were
suggested by Claude, the reference encodings are worked out by hand. Earlier
in the project Claude also wrote Host_bridge, the cocotb tests and most of
the PDK-migration fixes, each verified through the full CI flow.

## 17-10-2026 - ISA v0.3 software side complete: encode/decode verified exhaustively
All eight instructions (SET, WAIT, IN, OUT, JMP, MOV, DELAY, SYS) are in
hardcaml/lib/isa/isa.ml, plus the top-level Opcode table and Instruction
type. Instruction.encode adds the opcode once, on top of each instruction's
own operand bits; Instruction.decode reads the opcode, dispatches to that
instruction's decoder, then re-encodes the result and requires an exact match
with the original word. That last step rejects nonzero reserved bits for every
instruction at once, without listing reserved fields per instruction.

Verification (hardcaml/test/isa_test.ml, 33 tests, all passing):
- Per instruction: round trip over every legal instance, a count of legal
  instances, reference encodings, and illegal words where the instruction's
  own decoder must reject them (reserved SET destinations, SET_BITS on X/Y/C,
  open-drain on UO, MOV into an input bank, reserved JMP/SYS codes).
- Top level: round trip over all instructions, one full-word reference
  encoding per opcode (HALT = 0xE000, DELAY 1 = 0xC000, ...), reserved-bit
  words rejected (e.g. 0x8040, a JMP ALWAYS with a pin bit set), and an
  exhaustive pass over all 65,536 words. Every word either fails to decode
  or decodes to an instruction that re-encodes to exactly that word, and the
  number of legal words (14,674) equals the number of legal instructions, so
  the encoding is one-to-one.

Why both kinds of test are needed: a round trip only proves encode and
decode agree with each other; it cannot catch both being wrong the same way
(e.g. a field at the wrong bit position in both). The reference encodings
were computed by hand from the bit layouts in docs/isa.md, independently of
the code, so they check the code against the spec. Writing them out also
caught a mistake in the hand calculation itself (0x1406 vs the correct
0x1407), which is the point: a disagreement means either the code or the
calculation is wrong, and both get rechecked. Reference cases were chosen so
every field is non-zero at least once, since a field that is always zero in
the references could sit at the wrong position unnoticed.

Lesson from JMP: a per-instruction decoder ignores bits its instruction does
not use, so "ALWAYS with a pin bit set" decodes fine at that level. That
test failed when first placed in the JMP section; it belongs at the top
level, where the re-encode check rejects it. Each layer of tests should
check only what that layer is responsible for.

AI use in this phase: I wrote each instruction module myself, using Claude's
reference isa.ml (deprecated/) as an answer key to compare against, and
Claude explained the OCaml and encoding concepts I had not used before
(Field get/put and masks, functors and private types, Or_error/let%bind,
variants vs records) and reviewed each step. The test helpers and the test
structure were suggested by Claude; the reference encodings were computed by
hand by me.

Next: bring docs/isa.md up to date with every instruction's bit layout, then
write a pure OCaml reference model (a step function over PC, X, Y, C, pins and
the delay counter) that defines what each instruction does, as the oracle for
lockstep testing of the Hardcaml RTL core.

## 18-10-2026 - The PC wraps from 63 to 0
Writing the reference model (hardcaml/lib/model/model.ml) forced an answer
to an open question in docs/isa.md: what happens when the PC passes the last
program word. Decision: it wraps to 0 (`next_pc = (pc + 1) mod 64`).

Why: a 6-bit counter wraps by itself, so this costs no hardware, while
"halt at the end" would need extra detection logic and a special case in the
core. It is also rarely reached: unused program words reset to HALT
(0xE000), so a program shorter than 64 words that runs past its end hits a
HALT, not the wrap. Only a full 64-word program without a final HALT or jump
wraps, and then it restarts from address 0 -- a program bug, but a
predictable one. RP2040 PIO also wraps around its instruction memory.

Recorded in docs/isa.md section 2 (Program counter) and removed from the open
questions; checked by the model test "PC wraps from 63 to 0".

## 29-10-2026 - Reference model complete; four semantics decisions it forced
hardcaml/lib/model/model.ml is a pure OCaml model of the v0.3 ISA: a State
record, program memory initialised to HALT, one execute function per
instruction, and `step`, which advances exactly one clock cycle. `run`
repeats `step` and returns every intermediate state. It uses Isa.decode, so
the model executes the same machine words the hardware will. 75 tests in
hardcaml/test/model_test.ml: per-instruction semantics, plus whole programs
run through `step`, including an 8-N-1 UART transmit of 0x55 that checks
every bit lasts exactly P cycles (making one data bit a cycle too long, the
old delay-loop bug, fails this test at bit 2).

Writing `step` forced answers to four open questions in docs/isa.md:

1. Illegal words halt the core. The PC stays on the word and the halt reason
   records Illegal_instruction with the word, distinct from a HALT
   instruction. Failures are visible and the cause is inspectable, rather
   than silently running on as a NOP.
2. The previous input sample (used by RISE/FALL WAITs) is updated at the end
   of every cycle, whatever is executing, including during DELAY and while
   halted. Consequence, now documented and tested: an edge WAIT only sees an
   edge that happens while it is waiting. Simple to implement and to reason
   about; programs wait for edges while the line is still idle, which is
   what protocol receivers do anyway.
3. The ISA and the model are defined on synchronized inputs. The hardware's
   2-flop input synchronizer adds a fixed latency; that is an RTL detail,
   still listed as open in isa.md, to be documented and accounted for when
   comparing the RTL against the model.
4. A WAIT whose condition already holds costs exactly 1 cycle.

Also: `step` on a halted core changes nothing except the previous input
samples, and a running DELAY continues before anything is fetched.

Test-design lessons from this phase, all from bugs or near-misses:
- Choose inputs where the plausible bug gives a different answer: 0xA5 is a
  binary palindrome and could not detect a swapped bit order (0xB2 can);
  SET_BITS and TOGGLE_BITS give the same result unless the mask covers a bit
  that is already 1; WAIT/IN tests set the other pins and the other bank to
  the opposite value.
- Compare the whole state, not single fields, so an instruction changing
  something it should not is caught.
- A test that does not compile does not test anything: MOV UI_IN read the
  UIO bank from the start, and was only caught once its test compiled.

AI use in this phase: I wrote model.ml and most of its tests. Claude
reviewed each step, explained OCaml errors (argument order, labelled
arguments, record vs variant syntax), suggested test values that tell
plausible bugs apart, and fixed argument-order inconsistencies on request.
Claude also wrote the three whole-program tests above (edge detection across
steps, an edge missed during DELAY, and UART TX timing) and the
documentation updates for these decisions.

Next: the Hardcaml RTL core, tested in lockstep against this model.

## 19-11-2026 - RTL core: SET, SYS, JMP and DELAY verified in lockstep
The Hardcaml core is built from three parts: lib/rtl/decoder.ml (fields and
the illegal flag, matched against Isa.Instruction.decode on all 65,536
words), lib/rtl/program_memory.ml (64 x 16-bit words) and lib/rtl/cpu.ml.
SET, SYS, all seven JMP conditions and DELAY are implemented; WAIT, IN, OUT
and MOV still behave as NOPs.

Decisions:
1. Program memory is built from flip-flops with a combinational read, not
   an SRAM macro. The word at PC is available in the same cycle, so fetch,
   decode and execute take one clock and one RTL clock equals one model
   step. An SRAM macro reads synchronously (adding a cycle to every fetch),
   has no reset, and saves little area at 1 kbit. Latches are the fallback
   if the GDS run shows the area does not fit.
2. Two resets. The chip reset clears CPU state and program memory (to
   HALT). A separate cpu_reset clears only the CPU state, so the host can
   restart a loaded program without reloading it.
3. prog_we pauses the CPU (no fetch, no DELAY countdown) while the host
   writes program memory.
4. One "may this cycle execute" signal. can_fetch (not paused, running, no
   DELAY counting down) feeds execute, trap and halting, so new
   instructions cannot get the pause and halt rules wrong.

Verification: test/lockstep.ml runs the RTL and Model.step side by side
and compares the whole architectural state after every cycle (17 lockstep
tests). Setup is chip reset, load all 64 words, then cpu_reset, so the RTL
starts in exactly Model.State.reset. Every instruction was mutation-checked:
a deliberate bug was put into the RTL (swapped GPIO operations, PC + 2,
wrong JMP register, inverted pin level, wrong bank, bit order reversed,
C_nz_dec off by one, DELAY ending a cycle early, ...) and a test had to fail
with a message naming the instruction. Two lessons:
- Test values again mattered: the first GPIO sequence could not tell
  SET_BITS from TOGGLE_BITS, and a SET/TOGGLE swap passed until the masks
  were chosen so every step separates all four operations.
- Lockstep cannot see behaviour the model does not have (prog_we, cpu_reset),
  so those have directed tests in test/cpu_test.ml.

AI use in this phase: I wrote the decoder, program memory, the cpu
skeleton, the lockstep harness and most tests, and ran every mutation
check. Claude reviewed each step, explained Hardcaml and OCaml errors
(operator precedence, definition order, record annotations), proposed the
structure for each instruction (signal outline plus code fragments that I
typed in and adapted), chose the test values (including the GPIO sequence,
checked with a script), suggested the mutations, did small tidy-ups and the
DELAY code reordering on request, and wrote this entry.

Next: WAIT, IN, OUT and MOV; then the TT wrapper and a first GDS run.

## 26-11-2026 - Host interface: SPI slave, a hold control, status over SPI
The core's program-loading ports (prog_we, prog_addr, prog_data, cpu_reset)
need a transport to the outside. The full contract is in
docs/host-interface.md; the decisions behind it:

1. A 4-wire SPI slave (CS_N, SCLK, MOSI on ui_in[6:4], MISO on uo_out[1]),
   the pinout already in info.yaml. It leaves all eight uio pins free for
   protocol programs (I2C needs them for open-drain), unlike a parallel bus
   on uio; and unlike SPI without MISO, the host can read status, registers
   and the program back.
2. Halt status is exposed only through the SPI STATUS command, with no
   dedicated pin. Pins are the scarce resource in a protocol emulator, and
   polling STATUS (about 56 us per frame at 1 MHz SCLK) is fast enough.
3. The system clock targets 25 MHz, the value the old design passed GDS at;
   static timing analysis of the new design sets the final value. SCLK is
   not a clock: it is synchronized and edge-detected in the clk domain, so
   it must be at most f_clk / 16 (provisionally 1 MHz).
4. A new hold input pauses the CPU like prog_we, but without writing memory.
   Without it the CPU would run a half-loaded program between SPI frames
   and could toggle protocol pins. Loading is STOP, WRITE_INSTR x 64,
   optional READ_INSTR, RESTART. Chip reset sets hold, so the CPU does
   nothing until the host sends RESTART.
5. WRITE_INSTR and READ_INSTR are rejected (result code 0x03) unless the
   CPU is held, so a running program can never be changed mid-execution.
6. Program readback shares the fetch read port: while held, memory is read
   at the host address instead of the PC. A second read port would cost
   another 16-bit 64:1 mux, as large as the fetch path.
7. GPIO registers still reset to 0, as in the model, rather than to a
   protocol idle level (the old design set TX high). The program sets its
   own idle state; while held, the pins keep their last value.
8. Host-reserved inputs (ui_in[6:4]) are masked to 0 before the CPU, and
   uo_out[1] belongs to the wrapper, so programs can neither see host
   traffic nor disturb MISO.
9. prev_ui/prev_uio keep sampling while the CPU is held, so a WAIT after a
   pause compares against recent input, not a value from before the pause.
   This is RTL behaviour the model does not describe.

STATUS returns halt_status (bits 1:0, the CPU's own encoding), HELD (bit 2)
and the PC (bits 13:8); READ_STATE selects X, Y, C, PINS_OUT, PINS_OE or
UO_OUT (selectors 0-5). The frame format, command codes and result codes
are kept from the previous host-interface proposal, with the address range
grown from 0-31 to 0-63.

AI use in this phase: the choices in 1-3 were mine, from options and
recommendations Claude set out (SPI vs a parallel bus vs SPI without MISO;
status over SPI vs an extra pin; the clock target). Claude proposed hold,
the shared read port and keeping reset at 0 (4, 6, 7), and recommended the
smaller choices in 5 and the STATUS/READ_STATE layouts, which I accepted.
I wrote the first draft of host-interface.md; Claude filled in the frame,
command and result-code tables from the previous proposal, corrected the
SCLK limit (the draft gave 25 MHz, the system clock), and wrote this entry
from my notes.

Next: the hold input and shared read address in cpu.ml, then the SPI
wrapper.

## 05-12-2026 - The new core through GDS; 8x4, template sync and a host data path
Four things happened in this phase.

1. The green GDS runs had been building the old design. The Verilog
   generator was disabled on this branch, so src/project.v was still the
   Host_bridge design from main, and every GDS run since October passed on
   that. The cell count gave it away: 578 flip-flops, which fits the old
   32-word memory, not the new 64-word one. Fix: hold input and shared read
   port in cpu.ml (verified with directed tests and nine mutations), a
   temporary top level (lib/rtl/top.ml) with a simple serial loader on the
   future SPI pins, the generator rewritten to emit it, and temporary cocotb
   tests that load a program through the pins and check that it runs.
   Lesson: green CI only means the design that CI built passes. Check that
   it is the design you think it is (here: the flip-flop count).

2. First numbers for the new core (6x4, 25 MHz constraint): 1180
   flip-flops (the memory survived synthesis), 7661 cells, 12.7 %
   utilisation, precheck clean, and the gate-level tests pass. Setup slack
   in the slow corner was 22.0 ns of 40 ns, a path of about 18.3 ns, so
   about 54 MHz before the tools have any reason to optimise. The worst
   path starts in the temporary loader (its write bit, fanning out to the
   memory), not in the CPU's fetch path. Area and timing, the biggest risk
   on the list, are not a problem.

3. The competition announcement was updated: 8x4 tiles (about 32,000
   cells), the template's main branch targets CMOS5L with the ttihp27a
   action, and the demo board makes its clock by integer division of
   120 MHz, so 25 MHz is not available. Switched to 8x4 and synced the
   workflows, test/Makefile, config.json (renamed PDN/IO variables),
   requirements.txt (cocotb 2.1.0) and the devcontainer with the current
   template, by cloning it and diffing file by file. The clock is now chosen
   from 60/40/30/24 MHz.

   Decision: 60 MHz. A GDS run on 8x4 with a 16.667 ns constraint passed
   with 0 setup and 0 hold violations, but only +0.99 ns of setup slack in
   the slow corner (1.08 V, 125 C); +6.8 ns typical. To close it the tools
   swapped in faster cells (mux2/mux4 went from 37 to 899), giving 8937
   cells and 11.7 % utilisation of 8x4. The worst path now runs from the
   host address through the shared read port (prog_addr, the hold mux, the
   64:1 memory mux, the decoder) into the CPU. The SPI wrapper keeps that
   path, so the slack must be checked after every GDS run. Fallbacks, in
   order: register or relax the host read path (the CPU never uses the host
   address while running), or drop to 40 MHz. Why 60 MHz: it is the
   highest clock the demo board offers, and more cycles per protocol bit
   help everything (520 cycles per bit at 115200 baud, 40 per bit for
   low-speed USB); SCLK can then go up to 3.75 MHz.

4. A host data path. Without one, a program could only send bytes built
   into it, and the host could only read registers. Added two commands to
   host-interface.md: WRITE_STATE (write X, Y, C or a GPIO register while
   held) and RESUME (release hold without resetting the CPU). After a HALT
   instruction, RESUME continues at PC + 1, so HALT becomes "yield to the
   host": the program sends or receives one byte, halts, the host exchanges
   the next byte, and resumes it. An illegal-instruction trap is a fault and
   is not resumed. This costs a few multiplexers and a resume input to the
   CPU, instead of a mailbox; a mailbox or FIFO stays a future extension,
   needed only for receivers that cannot pause the sender.

Also noted from the announcement: the judges favour designs that make the
most of the area, and running protocols concurrently is a plus. The new
core uses under a quarter of the 8x4 cell budget, so several cores sharing
the pins is the main candidate for using it; to be decided after the SPI
wrapper.

AI use in this phase: I wrote the hold tests and ran every mutation check,
and chose 8x4, the template sync and the host data path from options Claude
set out. Claude found that the GDS runs were building the old design,
wrote the temporary top level's fixes, the generator and the temporary
cocotb tests (checking the test sequence against the Hardcaml top level
first), read the timing numbers from the GDS logs, compared the updated
announcement with the project, proposed WRITE_STATE and RESUME, and wrote
the spec changes and this entry.

Next: the SPI wrapper (spi_slave, host_controller, the final top level),
then the toolchain and example programs.

## 27-12-2026 - System clock reduced to 40 MHz
A GDS run failed at 60 MHz although src/project.v had not changed since the
run that passed. The Tiny Tapeout action had been updated in between:
LibreLane went from 3.1.0.dev8 to 3.1.0, with a new synthesis option
(SYNTH_ABC_USE_MFS) and a new tool environment, so the same RTL synthesised
to a different netlist. Setup slack in the slow corner (1.08 V, 125 C) went
from +0.99 ns to -0.44 ns, with 10 violations; hold, DRC and LVS were clean.
The flow ran to the end and the timing check failed it.

This was the risk recorded on 05-12: about 1 ns of slack, 6 % of the
period. Switched to the documented fallback, 40 MHz (25 ns, the demo
board's 120 MHz divided by 3), which had about 7 ns of slack in the slow
corner. SCLK is now at most 2.5 MHz (f_clk / 16). For the protocols the
loss is small: 347 cycles per bit at 115200 baud instead of 520.

Why not fix the critical path instead and keep 60 MHz: it runs through the
shared program-memory read port, the decoder and the next-state logic, and
closing it would need RTL changes or custom timing constraints, each
verified by a two-hour GDS run, three weeks before the deadline. The full
SPI host interface also still had to be added to the netlist.

Lesson: a few percent of slack is not a margin when the tools can change
underneath you. How it was found: the failure log only said "harden
failed"; comparing the run's resolved.json and synthesised netlist with the
last passing run showed the tool-version change.

AI use: Claude read the failed run's logs, compared them with the passing
run to find the tool update, and recommended the fallback; I made the
config change, and Claude updated host-interface.md and wrote this entry.

## 28-12-2026 - Four cores, to use the 8x4 area
(Superseded on 30-12-2026: four cores could not be routed; the chip has two.)

The complete single-core chip passed GDS, precheck and the gate-level tests
at 40 MHz (+5.7 ns slack in the slow corner) and was merged to main as
v0.3-chip-complete. It uses only about 12 % of the 8x4 area: one core with
its 64-word memory is about 10-11 %, the host interface a few hundred
cells. The competition favours designs that make the most of the area, and
names running protocols concurrently as a plus.

Decision: up to four independent cores, chosen with a num_cores build
parameter (4 by default), expected to use about 50 % of the area.
- Each core is the existing, verified Cpu with its own program memory,
  registers and hold. The ISA and the model do not change.
- The core is chosen by address[7:6] in every host command. Core 0 keeps
  the single-core frame format, so existing host code still works.
- Inputs go to every core. Each output pin has a 2-bit owner, set by the
  host with WRITE_OWNERS/READ_OWNERS (one frame per bank); after reset core 0
  owns every pin. A uio owner moves value and output enable together.
- Ownership may change while cores run; it is only a multiplexer.

Why about 50 % and not more: the space that is not cells is needed for
routing, the clock tree, hold buffers and the power grid; the Tiny Tapeout
default placement density is 60 %, and congestion and timing get much worse
above roughly 60-70 %. More than four cores would also need a wider core
field than the address byte has room for. Four engines running at once is
a clear, demonstrable use of the area; more would add risk, not much
capability.

Left out to finish in time: communication between cores (which would allow
protocol bridges) and starting several cores on the same clock edge. Both
are listed as future extensions in host-interface.md.

Stop point: if four cores are not green in GDS by 6 January, the submission
falls back to v0.3-chip-complete, or to fewer cores via num_cores.

AI use: Claude proposed multi-core as the way to use the area, the core
field in the address byte, the ownership scheme and the stop point, and
wrote the spec changes and this entry; I decided to go ahead with it.

## 30-12-2026 - Two cores: four fit the area but not the wiring
The four-core build (28-12) was cancelled by GitHub's six-hour job limit.
The log shows that more time would not have helped: detailed routing could
not converge, because the design needs more Metal3 wiring than the whole
8x4 tile has.

| | 1 core | 2 cores | 4 cores |
|---|---|---|---|
| Cell area used | 13.8 % | 27.3 % | 55 % |
| Metal2 / Metal3 / Metal4 used | 20 / 24 / 12 % | 51 / 54 / 30 % | 93 / 123 / 58 % |
| Routing errors, first pass | 8,208 | 21,292 | 214,635 |
| Routing errors, last pass | 0 | 0 | 189,562 (cancelled) |
| Setup slack, slow corner | +5.7 ns | +4.8 ns | - |
| Hold slack, worst corner | +0.12 ns | +0.08 ns | - |

Decision: build two cores. That version passed GDS, DRC, LVS, precheck and
all six gate-level tests at 40 MHz. num_cores is now 2 by default. The host
protocol, the controller and the Hardcaml tests still support four, so the
claim is "designed and simulated for up to four cores, built with two".

What was wrong on 28-12: the estimate only looked at cell area and called
about 50 % safe. This design runs out of wires first. About 86 % of the
two-core chip's flip-flops are program memory, and every bit needs wiring
for write, reset and read. By interpolation three cores would need roughly
87 % of Metal3, which is too close to try with this memory.

Known weakness of the two-core build: in the slow corner 338 pins switch
more slowly than the library limit (37 with one core), and about 78 outputs
drive more load than theirs (none with one core). It does not fail the flow,
but timing is less accurate outside those limits, so the clock stays at
40 MHz.

Lesson: judge a build by the global-routing congestion report, not by
utilisation. It comes about 20 minutes into the run, so a design that cannot
be routed can be stopped then instead of after six hours.

Next: replace the flip-flop memory with the PDK's 64x16 SRAM block
(RM_IHPSG13_1P_64x16_c2), on a separate branch, and try four cores again.
The two-core version stays as the fallback.

AI use: Claude recommended four cores from the area estimate, first blamed
the wrong steps for the timeout, and then found the routing problem in the
raw log. It also compared the runs, changed num_cores and the cocotb tests to
two cores at my request, and wrote this entry. I ran the builds, supplied the
logs and chose SRAM as the next step.
