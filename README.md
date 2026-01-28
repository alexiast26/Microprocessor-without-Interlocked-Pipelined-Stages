# Microprocessor-without-Interlocked-Pipelined-Stage

## Project Overview
This project consists of the design and implementation of a **32-bit Pipelined MIPS Processor**. Developed at the Technical University of Cluj-Napoca (2024-2025), the processor features a classic segmented data path capable of executing complex instructions across 5 pipeline stages.



## Technical Features
* **Architecture**: 32-bit pipelined data path.
* **ISA**: Full support for MIPS32 instruction set, including R-type, I-type, and J-type formats.
* **Extension Units**: Implemented logic for **Sign-Extension (S-EXT)** used for memory offsets and **Zero-Extension (Z-EXT)** for logical immediate operations.
* **Validation**: Functionality verified through both physical FPGA board testing in the laboratory and independent simulations to ensure precise calculations.

## Supported Instruction Set

| Type | Instructions | Description |
| :--- | :--- | :--- |
| **R-Type** | `add`, `sub`, `and`, `or`, `xor`, `slt`, `sll`, `srl` | Arithmetic, Logical, and Shift operations |
| **I-Type** | `addi`, `andi`, `ori`, `lw`, `sw`, `beq` | Memory access, conditional branches, and immediates |
| **J-Type** | `j` | Unconditional jump to an absolute address |

## Test Program: Conditional Array Sum
The processor's reliability was demonstrated using an assembly program designed with the following logic:
1. **Parameter Retrieval**: Reads the lower bound ($X$), upper bound ($Y$), and element count ($N$) from memory addresses 0, 4, and 8 respectively.
2. **Data Processing**: Iterates through an array of $N$ numbers starting at memory address 16 and identifies elements within the range $[X, Y]$.
3. **Calculation**: Precisely computes the sum of all elements that meet the interval criteria.
4. **Output**: Writes the final result back to memory at address 12.

## Implementation Details
* **ALU Operations**: Handles standard operations like addition and set-on-less-than comparisons.
* **Memory Access**: Implements `lw` (Load Word) and `sw` (Store Word) instructions using calculated effective addresses.
* **Branching**: Executes `beq` (Branch on Equal) to handle conditional control flow based on register equality.
* **Optimization**: Designed to support additional instructions without requiring structural modifications to the existing pipeline schema.
