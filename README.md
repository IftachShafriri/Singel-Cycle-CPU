# Single-Cycle CPU

## Overview

A personal project of a single-cycle CPU implemented in Verilog.
The CPU is based on a Harvard architecture with separate instruction and data memories.

## Features

- Single-cycle instruction execution
- Harvard architecture
- 32-bit data path
- 64 general purpose registers
- Modular RTL design

## Hardware Modules

- Arithmetic Logic Unit (ALU)
- Program Counter (PC)
- Register File (RF)
- Control Unit
- Instruction Memory
- Data Memory

## Architecture

The CPU consists of several hardware modules connected to form a complete datapath.

![CPU Architecture](More%20Files/CPU_Architecture.svg)

## RTL Schematics

The schematics generated ny using AMD Vivado

<details>
<summary>CPU Top-Level</summary>

![CPU RTL](More%20Files/CPU_RTL.svg)
</details>

<details>
<summary>Control Unit</summary>

![Contol Unit RTL](More%20Files/Control_Unit_RTL.svg)
</details>


<details>
<summary>Program Counter</summary>

![PC RTL](More%20Files/PC_RTL.svg)
</details>


<details>
<summary>ALU</summary>

![ALU RTL](More%20Files/ALU_RTL.svg)
</details>

## Instruction Set

| Category | Instructions |
|----------|--------------|
| Arithmetic | ADD, ADDI, SUB, NEG |
| Logical | AND, ANDI, OR, ORI, XOR, XORI, NOT |
| Comparison | LT, LTI, EQ, EQI |
| Shift | SHIFT_LEFT, SHIFT_RIGHT, SHIFT_RIGHT_SIGN, SHIFT_CYCLE |
| Memory and Addressing | LA, LAR, LD, LDR, ST, STR |
| Control Flow | BRANCH, JUMP |

## Instruction Format

| Field | Bit Width | Description |
|-------|-----------|-------------|
| Opcode | 5 bits | Instruction code |
| Ra | 6 bits | Destination or source register address |
| Rb | 6 bits | Source register address |
| Rc | 6 bits | Source register address |
| C1 | 21 bits | Constant |
| C2 | 15 bits | Constant |
| C3 | 9 bits | Constant |

## OPCODES

| Opcode | Instruction | Category | Command | Operation | Cond |
|--------|-------------|----------|---------|-----------|------|
| 00000 | Reserved | - | - | - | - |
| 00001 | ADD | ADD | add ra, rb, rc | R[ra] = R[rb] + R[rc] | - |
| 00010 | ADDI | ADD | addi ra, rb, c2 | R[ra] = R[rb] + c2 | - |
| 00011 | SUB | SUB | sub ra, rb, rc | R[ra] = R[rb] - R[rc] | - |
| 00100 | NEG | SUB | neg ra, rc | R[ra] = -R[rc] | - |
| 00101 | NOT | NOT | not ra, rc | R[ra] = NOT(R[rc]) | - |
| 00110 | AND | AND | and ra, rb, rc | R[ra] = R[rb] AND R[rc] | - |
| 00111 | ANDI | AND | andi ra, rb, c2 | R[ra] = R[rb] AND c2 | - |
| 01000 | OR | OR | or ra, rb, rc | R[ra] = R[rb] OR R[rc] | - |
| 01001 | ORI | OR | ori ra, rb, c2 | R[ra] = R[rb] OR c2 | - |
| 01010 | XOR | XOR | xor ra, rb, rc | R[ra] = R[rb] XOR R[rc] | - |
| 01011 | XORI | XOR | xori ra, rb, c2 | R[ra] = R[rb] XOR c2 | - |
| 01100 | SHIFT_LEFT | SHIFT | shl ra, rb, c3 | R[ra] = R[rb] << c3[4:0] | c3[4:0] != 0 |
| 01100 | SHIFT_LEFT | SHIFT | shl ra, rb, rc | R[ra] = R[rb] << R[rc][4:0] | c3[4:0] == 0 |
| 01101 | SHIFT_RIGHT | SHIFT | shr ra, rb, c3 | R[ra] = R[rb] >> c3[4:0] | c3[4:0] != 0 |
| 01101 | SHIFT_RIGHT | SHIFT | shr ra, rb, rc | R[ra] = R[rb] >> R[rc][4:0] | c3[4:0] == 0 |
| 01110 | SHIFT_RIGHT_SIGN | SHIFT | shra ra, rb, c3 | R[ra] = R[rb] >>> c3[4:0] | c3[4:0] != 0 |
| 01110 | SHIFT_RIGHT_SIGN | SHIFT | shra ra, rb, rc | R[ra] = R[rb] >>> R[rc][4:0] | c3[4:0] == 0 |
| 01111 | SHIFT_CYCLE | SHIFT | rol ra, rb, c3 | R[ra] = ROL(R[rb], c3[4:0]) | c3[4:0] != 0 |
| 01111 | SHIFT_CYCLE | SHIFT | rol ra, rb, rc | R[ra] = ROL(R[rb], R[rc][4:0]) | c3[4:0] == 0 |
| 10000 | LT | LT | lt ra, rb, rc | R[ra] = (R[rb] < R[rc]) | - |
| 10001 | LTI | LT | lti ra, rb, c2 | R[ra] = (R[rb] < c2) | - |
| 10010 | EQ | EQ | eq ra, rb, rc | R[ra] = (R[rb] == R[rc]) | - |
| 10011 | EQI | EQ | eqi ra, rb, c2 | R[ra] = (R[rb] == c2) | - |
| 10100 | LA | LOAD | la ra, c2 | R[ra] = c2 | rb == 0 |
| 10100 | LA | LOAD | la ra, c2(rb) | R[ra] = c2 + R[rb] | rb != 0 |
| 10101 | LAR | LOAD | lar ra, c1 | R[ra] = c1 + PC | - |
| 10110 | LD | LOAD | ld ra, c2 | R[ra] = M[c2] | rb == 0 |
| 10110 | LD | LOAD | ld ra, c2(rb) | R[ra] = M[c2 + R[rb]] | rb != 0 |
| 10111 | LDR | LOAD | ldr ra, c1 | R[ra] = M[c1 + PC] | - |
| 11000 | ST | STORE | st ra, c2 | M[c2] = R[ra] | rb == 0 |
| 11000 | ST | STORE | st ra, c2(rb) | M[c2 + R[rb]] = R[ra] | rb != 0 |
| 11001 | STR | STORE | str ra, c1 | M[c1 + PC] = R[ra] | - |
| 11010 | BRANCH | BRANCH | brz rb, offset | if (R[rb] == 0) PC = PC + (offset << 2) | c3[2:0] == 000 |
| 11010 | BRANCH | BRANCH | brnz rb, offset | if (R[rb] != 0) PC = PC + (offset << 2) | c3[2:0] == 001 |
| 11010 | BRANCH | BRANCH | brpl rb, offset | if (R[rb] >= 0) PC = PC + (offset << 2) | c3[2:0] == 010 |
| 11010 | BRANCH | BRANCH | brmi rb, offset | if (R[rb] < 0) PC = PC + (offset << 2) | c3[2:0] == 011 |
| 11011 | JUMP | JUMP | jump address | PC = address & 0xFFFC | - |
| 11100 | Reserved | - | - | - | - |
| 11101 | Reserved | - | - | - | - |
| 11110 | Reserved | - | - | - | - |
| 11111 | Reserved | - | - | - | - |

## Future Improvements

- FPGA Implementation and Testing
- Multi-Cycle CPU Implementation
- Pipelined CPU Implementation

## Tools and Technologies

- Verilog HDL
- Git and GitHub
- AMD Vivado
