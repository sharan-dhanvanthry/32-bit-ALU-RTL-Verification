# 32-bit-ALU-RTL-Verification
32-bit combinational ALU designed in Verilog with automated randomized RTL verification, FPGA synthesis and timing analysis using Xilinx Vivado.

## Overview

This project implements a 32-bit combinational
Arithmetic Logic Unit (ALU) using Verilog HDL.

The design supports arithmetic, logical, shift,
and comparison operations. Functional verification
is performed using directed and randomized
self-checking testbenches in Vivado XSim.

The RTL design is synthesized targeting a
Xilinx Artix-7 FPGA.

## Objectives

- Understand CPU datapath fundamentals.
- Implement synthesizable combinational RTL.
- Develop automated functional verification.
- Analyze FPGA resource utilization.
- Study combinational propagation delays.

## Tools and Technologies

- Verilog HDL
- Xilinx Vivado 2024.1
- Vivado XSim
- Artix-7 XC7A100T FPGA target
- Nexys4 DDR board configuration

## Supported Operations

| Opcode | Operation | Description |
|--------|-----------|-------------|
| 0000 | ADD | Addition |
| 0001 | SUB | Subtraction |
| 0010 | AND | Bitwise AND |
| 0011 | OR  | Bitwise OR |
| 0100 | XOR | Bitwise XOR |
| 0101 | NOT | Bitwise complement |
| 0110 | SLL | Logical left shift |
| 0111 | SRL | Logical right shift |
| 1000 | SRA | Arithmetic right shift |
| 1001 | SLT | Signed less-than comparison |

## Status Flags

- Zero (Z): Result is zero.
- Carry (C): Unsigned addition carry or
  subtraction no-borrow indicator.
- Overflow (V): Signed arithmetic overflow.
- Negative (N): Most significant bit of result.

Carry and overflow are cleared for non-arithmetic
operations.

## RTL Architecture

The ALU accepts two 32-bit operands and a
4-bit operation selector.

The output consists of a 32-bit result and
four status flags.

The design is entirely combinational and
does not require a clock.

![RTL Schematic](images/rtl_schematic.png)

## Functional Verification

The verification methodology consists of:

1. Directed functional test cases.
2. Randomized operand generation.
3. Boundary-condition testing.
4. Reference-model result comparison.
5. Automated pass/fail reporting.

The self-checking testbench generates 1,000
randomized test cases for each of the 10
supported operations.

Six additional boundary-condition tests
are included.

### Verification Results

| Metric | Result |
|--------|--------|
| Initial directed tests | 13 |
| Randomized tests | 10,000 |
| Additional boundary tests | 6 |
| Automated test cases | 10,006 |
| Passed | 10,006 |
| Failed | 0 |
| Automated pass rate | 100% |

![Verification Results](images/verification_results.png)

## Simulation Waveforms

![Simulation Waveform](images/simulation_waveform.png)

## FPGA Synthesis

The design was synthesized targeting the
Artix-7 XC7A100T FPGA.

The synthesis reports are available in the
reports directory.

![Synthesized Schematic](images/synthesized_schematic.png)

## Timing Analysis

Post-synthesis timing analysis was performed
to examine combinational propagation paths.

The design has no clock constraints.

Reported delays are synthesis-stage estimates,
not validated post-route timing measurements
or maximum operating frequency measurements.

## Repository Structure

    rtl/
        alu_32bit.v

    testbench/
        alu_tb.v
        alu_random_tb.v

    reports/
        alu_utilization.rpt
        alu_timing.rpt
        alu_paths.rpt

    images/
        RTL and simulation screenshots

## How to Run

1. Create an RTL project in Xilinx Vivado.
2. Select the Artix-7 XC7A100T target.
3. Add alu_32bit.v as a design source.
4. Add the testbench files as simulation sources.
5. Set alu_tb as the simulation top for
   directed testing.
6. Run behavioral simulation.
7. Set alu_random_tb as the simulation top
   for automated randomized verification.
8. Run behavioral simulation and execute
   "run all" in the Tcl Console.
9. Run synthesis and generate utilization
   and timing reports.

## Limitations

- Randomized verification is not exhaustive
  formal verification.
- Physical FPGA deployment has not been
  performed.
- Timing results are post-synthesis estimates.
- No constrained post-route timing validation
  has been performed.

## Future Improvements

- Parameterizable ALU bit width.
- Pipelined ALU architecture.
- SystemVerilog assertions and functional coverage.
- Independent software reference model.
- Integration into a processor datapath.
- Physical FPGA implementation.

## Author

Velukuchi Sharan Dhanvanthry Sharma

B.Tech Electrical and Electronics Engineering

Manipal Institute of Technology
