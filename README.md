
# 32-bit Single-Cycle RISC-V Processor

## Project Overview

A 32-bit single-cycle RISC-V processor designed in
Verilog HDL supporting a subset of the RV32I instruction
set architecture.

The project demonstrates processor datapath design,
instruction decoding, arithmetic operations, memory
access and branch control.

## Features

- 32-bit single-cycle processor architecture.
- 32 general-purpose registers, including hardwired x0.
- Eight supported RV32I instructions.
- Instruction and data memory.
- Immediate generation and sign extension.
- Conditional branching.
- Self-checking Verilog testbench.

## Supported Instructions

| Instruction | Operation | Format |
|---|---|---|
| ADD | Addition | R-Type |
| SUB | Subtraction | R-Type |
| AND | Bitwise AND | R-Type |
| OR | Bitwise OR | R-Type |
| ADDI | Addition with immediate | I-Type |
| LW | Load word | I-Type |
| SW | Store word | S-Type |
| BEQ | Branch if equal | B-Type |

## Design Specifications

| Parameter | Specification |
|---|---|
| Architecture | Single-Cycle |
| Data Width | 32-bit |
| Instruction Width | 32-bit |
| Register File | 32 x 32-bit |
| Instruction Memory | 64 x 32-bit |
| Data Memory | 64 x 32-bit |
| Simulation Clock | 100 MHz |
| Reset | Asynchronous active-high |

## Tools Used

- Xilinx Vivado
- Verilog HDL
- Vivado Simulator

## Repository Structure

| File | Description |
|---|---|
| [riscv_processor.v](riscv_processor.v) | RTL design |
| [tb_riscv_processor.v](tb_riscv_processor.v) | Self-checking testbench |
| [simulation_waveform.png](simulation_waveform.png) | Simulation waveform |
| [elaborated_design_1.png](elaborated_design_1.png) | RTL schematic page 1 |
| [elaborated_design_2.png](elaborated_design_2.png) | RTL schematic page 2 |
| [elaborated_design_3.png](elaborated_design_3.png) | RTL schematic page 3 |

## Elaborated Design

The following schematics show the elaborated RTL
structure generated using Xilinx Vivado.

### Page 1

![Elaborated Design Page 1](elaborated_design_1.png)

### Page 2

![Elaborated Design Page 2](elaborated_design_2.png)

### Page 3

![Elaborated Design Page 3](elaborated_design_3.png)

## Simulation

The self-checking testbench compares register and
memory values against expected results for arithmetic,
logical, memory and branch instructions.

![Simulation Waveform](simulation_waveform.png)

## Expected Verification Results

| Operation | Expected Value |
|---|---|
| x0 | 0 |
| ADDI (x1) | 10 |
| ADDI (x2) | 5 |
| ADD | 15 |
| SUB | 5 |
| AND | 0 |
| OR | 15 |
| SW | 15 |
| LW | 15 |
| BEQ (skipped x8) | 0 |
| ADDI (x9) | 20 |

## How to Simulate

1. Create a new RTL project in Vivado.
2. Add riscv_processor.v as a design source.
3. Add tb_riscv_processor.v as a simulation source.
4. Set tb_riscv_processor as the simulation top.
5. Run Behavioral Simulation.
6. Check the Tcl console for verification results.

## Current Limitations

- Supports a subset of RV32I instructions.
- Instruction memory is initialized by the testbench.
- FPGA implementation is pending.

## Future Improvements

- Extend RV32I instruction support.
- Implement a five-stage pipelined architecture.
- Add hazard detection and forwarding logic.
- Implement SystemVerilog assertions.
- Perform FPGA implementation and timing analysis.

## Author

Vikram Kumar
