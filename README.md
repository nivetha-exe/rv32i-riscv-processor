
# RV32I RISC-V Processor Design and Physical Implementation

A Verilog/SystemVerilog-based RISC-V processor implementation with RTL simulation, synthesis, and RTL-to-GDS physical design using the Nangate45 standard-cell library.

## Architecture

The processor integrates the following modules:

- Program Counter and PC Incrementer
- Instruction Fetch and Instruction Memory
- Instruction Decoder
- Register File
- Immediate Generator
- Arithmetic Logic Unit (ALU)
- Data Memory
- Write-back and Branch/Jump Control

## Verification

The design was simulated using Verilator.

The testbench checks:
- Arithmetic and logical operations
- Register write-back
- Memory read and write
- Branch and jump behaviour
- Program counter updates

Previously verified simulation result:

```text
FINAL PC = 92
x1 = 5
x2 = 5
x3 = 10
x4 = 10
x5 = 7
x6 = 56
x7 = 11
x8 = 1
x9 = 0
MEM[0] = 10

ALL RV32I PROCESSOR TESTS PASSED
```

## Physical Design

RTL-to-GDS implementation was completed using OpenROAD-flow-scripts with the Nangate45 platform.

### Reported Results

| Metric | Result |
|---|---:|
| Synthesized chip area | 12482.316 |
| Worst slack | 7.05 ns |
| WNS | 0.00 ns |
| TNS | 0.00 ns |
| Minimum core clock period | 2.43 ns |
| Reported Fmax | 411.09 MHz |

*Results are specific to the configured Nangate45 flow and timing constraints.*

## Physical Design Outputs

- Final GDS layout: `physical_design/6_final.gds`
- Final DEF: `physical_design/6_final.def`
- Timing report: `physical_design/reports/6_finish.rpt`
- Synthesis statistics: `physical_design/reports/synth_stat.txt`
- Placement and routing visualizations: `physical_design/images/`

## Tools Used

- SystemVerilog
- Verilator 5.032
- Yosys 0.52
- OpenROAD-flow-scripts
- Nangate45 standard-cell library
- Ubuntu Linux / WSL

## Repository Structure

```text
riscv_processor/
├── rtl/
├── tb/
├── physical_design/
│   ├── images/
│   ├── reports/
│   ├── 6_final.def
│   └── 6_final.gds
├── README.md
└── riscv_processor_synth.v
```

## Project Scope

This project demonstrates processor RTL development, functional simulation, logic synthesis, timing analysis, and physical implementation through GDS generation.
