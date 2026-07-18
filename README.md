<!-- ========================================================= -->
<!--                         BANNER                            -->
<!-- ========================================================= -->

<h1 align="center">
  NanoProcessor using VHDL
</h1>

<p align="center">
  A Modular 4-bit NanoProcessor Designed Using VHDL and Implemented on Basys 3 FPGA
</p>



---

## 📖 Overview

This project presents the design and implementation of a **4-bit NanoProcessor** using **VHDL**. The processor follows a **modular hardware architecture**, allowing each functional block to be independently designed, verified, and integrated into the complete system.

The project was developed as part of the **Computer Organization & Digital Design Laboratory** and successfully implemented on the **Basys 3 FPGA** using **Xilinx Vivado**.

The repository contains both the **Basic** and **Extended** versions of the NanoProcessor together with their source code, FPGA bitstreams, documentation, and implementation resources.

---

## ✨ Key Features

### ✅ Version 1 (Basic)

- 4-bit NanoProcessor
- Structural VHDL Design
- Modular Architecture
- Program Counter
- Program ROM
- Register Bank
- Arithmetic Logic Unit (ALU)
- Instruction Decoder
- Control Unit
- FPGA Implementation
- Functional Simulation

---

### 🚀 Version 2 (Extended)

Includes every feature from Version 1 together with:

- Carry Look-Ahead Adder (CLA)
- Comparator Unit
- Seven Segment Display Output
- Zero Flag
- Overflow Flag
- Equal Flag
- Less Than Flag
- Greater Than Flag
- Enhanced Instruction Set
- Improved FPGA Demonstration

---

# 📸 Project Preview

### Processor Architecture

> *(Add architecture image here)*

```
docs/images/architecture.png
```

---

### FPGA Demonstration

> *(Add FPGA board image here)*

```
screenshots/board.jpg
```

---

### Simulation Results

> *(Add waveform image here)*

```
screenshots/waveform.png
```

---

# 📂 Repository Structure

```
NanoProcessor-VHDL/

├── README.md
├── LICENSE
├── .gitignore
│
├── docs/
│   ├── NanoProcessor_Lab_Report.pdf
│   ├── User_Manual_V1.pdf
│   ├── User_Manual_V2.pdf
│   │
│   └── images/
│       ├── architecture.png
│       ├── datapath.png
│       ├── instruction_format.png
│       ├── rtl.png
│       ├── simulation.png
│       └── fpga_output.png
│
├── bitstreams/
│   ├── v1_basic/
│   │   └── nanoprocessor_v1.bit
│   │
│   └── v2_extended/
│       └── nanoprocessor_v2.bit
│
├── source/
│   ├── v1_basic/
│   └── v2_extended/
│
├── constraints/
│   └── Basys3.xdc
│
└── screenshots/
    ├── architecture.png
    ├── waveform.png
    ├── board.jpg
    └── output.jpg
```

---

# 🏗 System Architecture

```
                +------------------+
                |   Program ROM    |
                +------------------+
                         │
                         ▼
                +------------------+
                | Program Counter  |
                +------------------+
                         │
                         ▼
                +------------------+
                | Instruction      |
                | Decoder          |
                +------------------+
                         │
                         ▼
                +------------------+
                | Control Unit     |
                +------------------+
                         │
        ┌────────────────┼─────────────────┐
        ▼                ▼                 ▼
+---------------+  +---------------+  +--------------+
| Register Bank |  | Immediate     |  | Multiplexers |
+---------------+  +---------------+  +--------------+
        │
        ▼
+------------------------+
| Arithmetic Logic Unit  |
|         (ALU)          |
+------------------------+
        │
        ▼
+------------------------+
| Output Register        |
+------------------------+
        │
        ▼
 LEDs / Seven Segment Display
```

---

# ⚙ Processor Components

## Control Unit

Responsible for instruction fetch, decoding, and generation of control signals required for processor execution.

---

## Program Counter

Maintains the address of the next instruction stored in Program ROM.

---

## Program ROM

Stores all executable instructions of the NanoProcessor.

---

## Register Bank

Provides temporary storage for operands and computation results.

---

## Arithmetic Logic Unit (ALU)

Executes arithmetic and logical operations including:

- Addition
- Negation
- Data Transfer

Version 2 additionally supports:

- Carry Look-Ahead Addition
- Comparison Operations

---

## Comparator (Version 2)

Produces the following processor flags:

- Equal
- Less Than
- Greater Than

---

## Processor Flags

Version 2 introduces processor status flags.

| Flag | Description |
|-------|-------------|
| Zero | Result equals zero |
| Overflow | Arithmetic overflow |
| Equal | Operands are equal |
| Less Than | Operand A < Operand B |
| Greater Than | Operand A > Operand B |

---

## Seven Segment Display

Displays processor output directly on the Basys 3 FPGA board.

---

# 📋 Instruction Set

| Instruction | Description |
|------------|-------------|
| MOV | Move Data |
| ADD | Addition |
| NEG | Two's Complement |
| JZR | Jump if Zero |
| CMP | Compare Registers *(V2)* |
| CLA ADD | Carry Look-Ahead Addition *(V2)* |

---

# 🚀 Project Versions

## Version 1 — Basic NanoProcessor

Features:

- ALU
- Register Bank
- Decoder
- Program Counter
- Program ROM
- Control Unit

---

## Version 2 — Extended NanoProcessor

Additional Features:

- Comparator
- Carry Look-Ahead Adder
- Seven Segment Display
- Processor Flags
- Enhanced FPGA Demonstration

---

# 💻 FPGA Implementation

**Target Board**

- Basys 3 FPGA

**Development Software**

- Xilinx Vivado

**Constraint File**

```
constraints/Basys3.xdc
```

Implementation Flow

```
Design

↓

Simulation

↓

Synthesis

↓

Implementation

↓

Bitstream Generation

↓

FPGA Programming
```

---

# 📊 Functional Verification

The processor was validated through simulation and FPGA implementation.

Verified functionalities include:

- Instruction execution
- Register operations
- ALU computations
- Comparator outputs
- Processor flags
- Seven Segment Display
- FPGA output behavior

---

# 🚀 Getting Started

## Clone Repository

```bash
git clone https://github.com/<your-username>/NanoProcessor-VHDL.git
```

---

## Open in Vivado

Open the project using:

```
Xilinx Vivado
```

---

## Run

1. Synthesis

2. Implementation

3. Generate Bitstream

4. Program FPGA

---

# 📚 Documentation

Complete documentation is available in the `docs` directory.

| Document | Description |
|-----------|-------------|
| NanoProcessor_Lab_Report.pdf | Complete project report |
| User_Manual_V1.pdf | Basic processor manual |
| User_Manual_V2.pdf | Extended processor manual |

---

# 🛠 Tools & Technologies

### Hardware Description Language

- VHDL

### FPGA

- Basys 3 FPGA

### IDE

- Xilinx Vivado

### Design Methodology

- Structural Design
- Modular Design

### Version Control

- Git
- GitHub

---

# 👨‍💻 Team Contributions

| Team Member | Contribution |
|-------------|--------------|
| Ayesmantha U.W.D.J | Execution Unit (Arithmetic & Logic) |
| Athishaya J. | Control Unit (Instruction Fetch & Decode) |
| Bandara P.M.D | Register Bank (Data Storage) |
| Wijenayake W.M.P.S | Top-Level Integration, Routing & I/O |



---



# Acknowledgements

This project was completed as part of the **Computer Organization & Digital Design Laboratory** conducted by the **Department of Computer Science & Engineering, University of Moratuwa**.

Special thanks to the course instructors and laboratory staff for their guidance throughout the project.

---

