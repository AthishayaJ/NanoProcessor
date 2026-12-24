<h1 align="center">
  NanoProcessor using VHDL
</h1>

<p align="center">
  A Modular 4-bit NanoProcessor Designed Using VHDL and Implemented on Basys 3 FPGA
</p>

---

## 📖 Overview

This project presents the design and implementation of a **4-bit NanoProcessor** using **VHDL**. The processor follows a **modular hardware architecture**, allowing each functional block to be independently designed, verified, and integrated into the complete system.

The project was developed as part of the **CS1050 — Computer Organization & Digital Design Laboratory** and successfully implemented on the **Basys 3 FPGA** using **Xilinx Vivado**.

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

## 📂 Repository Structure

```text
NanoProcessor/
├── README.md
├── bitstreams/
│   ├── v1_basic/
│   │   └── nanoprocessor_v1.bit
│   └── v2_extended/
│       └── nanoprocessor_v2.bit
├── constraints/
│   └── Basys3_Master.xdc
├── docs/
│   ├── Manual_for_Version_1_(basic).txt
│   ├── Manual_for_Version_2_(extended).txt
│   └── NanoProcessort_LabReport.pdf
└── source/
    ├── v1_basic/
    └── v2_extended/
```

---

## 🏗 System Architecture

```text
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

## ⚙ Processor Components

- **Control Unit:** Responsible for instruction fetch, decoding, and generation of control signals required for processor execution.
- **Program Counter:** Maintains the address of the next instruction stored in Program ROM.
- **Program ROM:** Stores all executable instructions of the NanoProcessor.
- **Register Bank:** Provides temporary storage for operands and computation results.
- **Arithmetic Logic Unit (ALU):** Executes Addition, Negation, and Data Transfer (V1), plus Carry Look-Ahead Addition and Comparison (V2).
- **Comparator (Version 2):** Produces Equal, Less Than, and Greater Than flags.
- **Seven Segment Display:** Displays processor output directly on the Basys 3 FPGA board.

### Processor Flags (Version 2)

| Flag | Description |
| :--- | :--- |
| Zero | Result equals zero |
| Overflow | Arithmetic overflow |
| Equal | Operands are equal |
| Less Than | Operand A < Operand B |
| Greater Than | Operand A > Operand B |

---

## 📋 Instruction Set

| Instruction | Description |
| :--- | :--- |
| `MOV` | Move Data |
| `ADD` | Addition |
| `NEG` | Two's Complement |
| `JZR` | Jump if Zero |
| `CMP` | Compare Registers *(V2)* |
| `CLA ADD` | Carry Look-Ahead Addition *(V2)* |

---

## 💻 FPGA Implementation

- **Target Board:** Digilent Basys 3 FPGA
- **Development Software:** Xilinx Vivado
- **Constraint File:** `constraints/Basys3_Master.xdc`

**Implementation Flow:** `Design → Simulation → Synthesis → Implementation → Bitstream Generation → FPGA Programming`

---

## 🚀 Getting Started

### Clone Repository

```bash
git clone https://github.com/AthishayaJ/NanoProcessor.git
```

### Run in Vivado

1. Create a new RTL project targeting the **Basys 3** board in **Xilinx Vivado**.
2. Add the VHDL source files from `source/v1_basic/` or `source/v2_extended/`, along with `constraints/Basys3_Master.xdc`.
3. Run **Synthesis → Implementation → Generate Bitstream → Program FPGA**.

*(Prebuilt bitstreams are also available under `bitstreams/` for direct programming.)*

---

## 📚 Documentation

Complete documentation is available in the `docs` directory.

| Document | Description |
| :--- | :--- |
| [`NanoProcessort_LabReport.pdf`](docs/NanoProcessort_LabReport.pdf) | Complete project report |
| [`Manual_for_Version_1_(basic).txt`](docs/Manual_for_Version_1_(basic).txt) | Basic processor manual |
| [`Manual_for_Version_2_(extended).txt`](docs/Manual_for_Version_2_(extended).txt) | Extended processor manual |

---

## 🛠 Tools & Technologies

- **HDL:** VHDL
- **FPGA:** Basys 3 FPGA
- **IDE:** Xilinx Vivado
- **Methodology:** Structural & Modular Design
- **Version Control:** Git & GitHub

---

## 👨‍💻 Team Contributions

| Team Member | Contribution |
| :--- | :--- |
| Ayesmantha U.W.D.J | Execution Unit (Arithmetic & Logic) |
| Athishaya J. | Control Unit (Instruction Fetch & Decode) |
| Bandara P.M.D | Register Bank (Data Storage) |
| Wijenayake W.M.P.S | Top-Level Integration, Routing & I/O |

---

## Acknowledgements

This project was completed as part of the **CS1050 — Computer Organization & Digital Design Laboratory** conducted by the **Department of Computer Science & Engineering, University of Moratuwa**.

Special thanks to the course instructors and laboratory staff for their guidance throughout the project.
