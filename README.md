# 32-bit ALU Design and Verification using Verilog HDL

## 1. Project Overview

This project focuses on the design and verification of a 32-bit Arithmetic Logic Unit (ALU) using Verilog HDL.

An ALU is a fundamental component of a processor that performs arithmetic and logical operations on binary data.

The ALU takes two 32-bit inputs (A and B) and a 3-bit opcode to select and perform the required operation.

## 2. Features

- 32-bit input operands (A and B)
- 3-bit opcode for operation selection
- 32-bit output result
- Arithmetic operations
- Logical operations
- Left and right shift operations
- Status flags:
  - Carry Flag
  - Zero Flag
  - Sign Flag
  - Parity Flag (Even Parity)
  - Overflow Flag (Addition)

## 3. Supported Operations

| Opcode | Operation | Description |
|:---:|---|---|
| 000 | Addition | A + B |
| 001 | Subtraction | A - B |
| 010 | AND | A & B |
| 011 | OR | A | B |
| 100 | XOR | A ^ B |
| 101 | NOT | ~A |
| 110 | Left Shift | A << B[3:0] |
| 111 | Right Shift | A >> B[3:0] |

## 4. Status Flags

| Flag | Description |
|---|---|
| Carry | Indicates carry-out during addition |
| Zero | Set when the result is zero |
| Sign | Represents the most significant bit of the result |
| Parity | Indicates even parity of the result |
| Overflow | Detects signed overflow during addition |

## 5. Tools and Technologies

- Verilog HDL
- Xilinx Vivado
- XSim Simulator

## 6. Project Structure

```text
32-bit-ALU-using-Verilog/
│
├── rtl/
│   └── ALU.v
│
├── testbench
│   └── ALU_tb.v
│
├── simulation/
│   └── waveform.png
│
└── README.md
```

## 7. Verification

The ALU design is verified using a Verilog testbench.

The testbench applies different input combinations and opcodes to check the functionality of all eight operations.

The test cases include:

- Addition and subtraction
- Bitwise logical operations
- Shift operations
- Zero result condition
- Carry generation
- Negative result condition
- Overflow test cases

Simulation is performed using the Xilinx Vivado XSim simulator.

## 8. Learning Outcomes

Through this project, I gained practical experience in:

- Combinational logic design using Verilog HDL.
- Understanding arithmetic and logical operations.
- Implementing opcode-based operation selection.
- Understanding status flags in digital systems.
- Writing Verilog testbenches.
- Functional simulation and verification using Vivado.

## 9. Author

**Shivam Kumar**

Electronics and Communication Engineering(Advance Communication Technology)

GitHub: https://github.com/shivamkumar852005-wq


**Project:** 32-bit ALU using Verilog HDL  
**Domain:** RTL Design and Digital Electronics
