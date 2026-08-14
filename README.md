
[# DSP48A1-Based Arithmetic Logic Unit (Spartan-6)

A pipelined ALU datapath modeled after the Xilinx DSP48A1 primitive, implemented

in Verilog and verified in QuestaSim with Questa lint analysis.

## Overview

The `Spartan_6` module implements a full DSP48A1-style datapath with:

- **Preadder / subtractor**  `D +/- B`, selected via `OPMODE[6]`

- **18x18 multiplier**  `A * B`

- **48-bit post-adder/subtractor**  `Z +/- (X + carry_in)`, selected via `OPMODE[7]`

- **OPMODE-driven muxing** for the X and Z operand paths (direct, cascade, or

  concatenated inputs)

- **Per-stage pipelining**  every input/output (A, B, C, D, M, P, OPMODE,

  carry-in) is individually registered via the reusable `bypass_register`

  module, each independently enabled through its `REG` parameter

- **Cascade connectivity**  BCIN/BCOUT and PCIN/PCOUT for chaining multiple

  slices

## Files

- `spartan6.v`  top-level DSP48A1 datapath

- `bypass_register_v2.v`  parameterizable pipeline register used throughout

  `spartan6.v`

- `Spartan_6_tb.v`  testbench

- `spartan6.prj` / `Spartan6.mpf`  QuestaSim project/config files

- `lint.rpt`  Questa lint analysis report


## Tools & Technologies

Verilog  Spartan-6 FPGA  Xilinx Vivado  QuestaSim  Questa Lint

## How to Run

Simulate in QuestaSim:

vlog spartan6.v bypass_register_v2.v Spartan_6_tb.v

vsim work.Spartan_6_tb

run -all

Or open `spartan6.prj` directly in QuestaSim.

For synthesis/implementation, add `spartan6.v` and `bypass_register_v2.v` to a

Vivado project targeting a Spartan-6 device.

## Notes

Built during an external Digital Design/Verification training program, focused on FPGA DSP-slice design, pipelining, and
simulation-based verification methodology. Verified using QuestaSim, with
static lint analysis via Questa Lint and synthesis/implementation targeting
the Spartan-6 FPGA in Xilinx Vivado.
]

