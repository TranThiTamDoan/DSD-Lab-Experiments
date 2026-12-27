# Digital System Design Laboratory (DSD Lab)

![Course](https://img.shields.io/badge/Course-Digital_System_Design_Lab-1B365D?style=flat-square)
![Semester](https://img.shields.io/badge/Semester-Fall_2026-2B6CB0?style=flat-square)
![Status](https://img.shields.io/badge/Labs_Completed-8%2F8_%2B_HW-2E7D32?style=flat-square)
![HDL](https://img.shields.io/badge/HDL-Verilog_%7C_VHDL-4A5568?style=flat-square)
![FPGA](https://img.shields.io/badge/Target_FPGA-DE2--115_%7C_DE10--Standard-0070C0?style=flat-square)
[![GitHub Pages](https://img.shields.io/badge/Live_Portfolio-GitHub_Pages-10B981?style=flat-square)](https://tranthitamdoan.github.io/DSD-Lab-EEEEIU22089/)

> **Live Web Presentation:** View the formatted coursework dashboard at **[https://tranthitamdoan.github.io/DSD-Lab-EEEEIU22089/](https://tranthitamdoan.github.io/DSD-Lab-EEEEIU22089/)**

Complete HDL source code, self-checking simulation testbenches, Quartus Prime FPGA projects, compiled bitstreams (`.sof`), and verified laboratory reports for **Digital System Design Laboratory (Labs 1–8 and Lab 3 Homework)** at the School of Electrical Engineering, International University – VNU-HCMC.

---

## Student & Course Information

| Field | Details |
| :--- | :--- |
| **Course** | Digital System Design Laboratory (DSD Lab) |
| **Institution** | School of Electrical Engineering — International University (VNU-HCMC) |
| **Student Name** | Trần Thị Tâm Đoan |
| **Student ID** | `EEEEIU22089` |
| **Instructor** | Vo Minh Thanh, M.Eng |
| **Semester / Year** | Fall 2026 |
| **Target Hardware** | Terasic DE2-115 (Cyclone IV E `EP4CE115F29C7`) & Terasic DE10-Standard (Cyclone V SoC `5CSXFC6D6F31C6`) |

---

## Lab Completion Overview

| Lab # | Topic / Title | Key Deliverables (Code, Reports, Bitstreams) | Status | Direct Links |
| :---: | :--- | :--- | :---: | :--- |
| **Lab 01** | Basic Combinational Logic Circuits (Gates, Half/Full/4-Bit Adders, 2:1, 4:1, 16:1 MUX) | 26 Verilog files (`code/`: Dataflow, Behavioral, Structural & DE2-115 top modules), 7 `.sof` bitstreams, Report (`.pdf`, `.docx` with 7 board photos) | ✅ Completed | [Folder](./Lab01/) · [PDF Report](./Lab01/Lab01_EEEEIU22089.pdf) |
| **Lab 02** | Arithmetic, Display & Sequential Building Blocks (7-Seg, ALU, Flip-Flops, Counters, Shift Registers, LFSR, Mixed Verilog/VHDL) | 7 Verilog files (`.v`), 1 VHDL file (`.vhd`), Quartus project (`.qpf`/`.qsf`/`.sdc`), Report (`.pdf`, `.docx`) | ✅ Completed | [Folder](./Lab02/) · [PDF Report](./Lab02/DSD_Lab2_Report_EEEEIU22089.pdf) |
| **Lab 03** | Finite State Machines, Controller/Datapath & Memories (Synchronizer, Moore/Mealy FSMs, Traffic Light, ROM, RAM) | Verilog + VHDL RTL & testbench (`.v`, `.vhd`), 6 Quartus projects (`.qpf`/`.qsf`/`.sdc`), Report (`.pdf`, `.docx`) | ✅ Completed | [Folder](./Lab03/) · [PDF Report](./Lab03/DSD_Lab3_EEEEIU22089.pdf) |
| **Lab 03 HW** | Gate-Level Design & Simulation of Basic Combinational and Sequential Circuits (53 Exercises: A1–G2) | 112 Verilog designs & self-checking testbenches (`design/`, `tb/`, `run.sh`), Report (`.pdf`, `.docx`) | ✅ Completed | [Folder](./Lab03_HW/) · [PDF Report](./Lab03_HW/DSD_Lab3_HW_Report_EEEEIU22089.pdf) |
| **Lab 04** | Basic Building Blocks of the Single-Cycle Microprocessor (Experiments E1–E10) | 47 Verilog files (`rtl/`, `board/`, `tb/`), MIPS assembler & traces (`prog/`), DE10 Quartus project, 10 `.sof` bitstreams, Report (`.pdf`, `.docx`) | ✅ Completed | [Folder](./Lab04/) · [PDF Report](./Lab04/Lab04_EEEEIU22089.pdf) |
| **Lab 05** | Single-Cycle MIPS Microprocessor Design Using Verilog | 46 Verilog files (`rtl/`, `exp6/`, `board/`, `tb/`), assembly programs & traces (`prog/`), DE10 Quartus project, 6 `.sof` bitstreams, Report (`.pdf`, `.docx`) | ✅ Completed | [Folder](./Lab05/) · [PDF Report](./Lab05/Lab05_EEEEIU22089.pdf) |
| **Lab 06** | Multicycle MIPS Microprocessor on FPGA (Exercises 0–12, including `bne` Extension) | 64 Verilog files (`src/`, `ex12_bne/`, `fpga/`, `fpga_de10/`, `tb/`), golden model & scripts, 9 DE10 Quartus projects, 9 `.sof` bitstreams, Report (`.pdf`, `.docx`) | ✅ Completed | [Folder](./Lab06/) · [PDF Report](./Lab06/Lab06_EEEEIU22089.pdf) |
| **Lab 07** | 5-Stage Pipelined MIPS Processor on FPGA (Exercises 1–13) | 61 Verilog files (`src/`, `steps/`, `fpga/`, `fpga_de10/`, `tb/`), `mipsgold.py` & `stage_expect.py`, 5 DE10 Quartus projects, 5 `.sof` bitstreams, Report (`.pdf`, `.docx`) | ✅ Completed | [Folder](./Lab07/) · [PDF Report](./Lab07/Lab07_EEEEIU22089.pdf) |
| **Lab 08** | 5-Stage Pipelined RISC-V (`RV32I`) Processor on FPGA (Exercises 0–18, including `bne`/`jalr` Extension & Mutation Analysis) | 64 Verilog files (`src/`, `steps/`, `ext/`, `fpga/`, `fpga_de10/`, `tb/`), Python RV32I assembler & `rvgold.py`, 6 DE10 Quartus projects, 6 `.sof` bitstreams, Report (`.pdf`, `.docx`) | ✅ Completed | [Folder](./Lab08/) · [PDF Report](./Lab08/Lab08_EEEEIU22089.pdf) |

> **Verification Note:** All hardware photographs, Quartus compilation summaries, and simulation waveforms are embedded directly inside each lab's PDF/DOCX report. All Quartus `.qsf` projects in Labs 2–8 use portable relative paths.

---

## Repository Structure

```text
.
├── .gitignore
├── README.md
├── Lab01/                      # Combinational Logic Circuits (DE2-115)
│   ├── Lab01_EEEEIU22089.pdf
│   ├── Lab01_EEEEIU22089.docx
│   ├── code/                   # 26 Verilog files (DF, BH, GL/STRU & lab1_ex1..ex7.v)
│   └── bitstreams/             # lab1_ex1.sof .. lab1_ex7.sof
├── Lab02/                      # Arithmetic, Display & Sequential Blocks (DE10-Standard)
│   ├── DSD_Lab2_Report_EEEEIU22089.pdf
│   ├── DSD_Lab2_Report_EEEEIU22089.docx
│   ├── lab2_ex1.v .. lab2_ex6.v, de10_tops.v, bcd_counter_vhd.vhd
│   └── lab2_de10.qpf, lab2_de10.qsf, lab2.sdc
├── Lab03/                      # FSMs, Controller/Datapath & Memories (DE10-Standard)
│   ├── DSD_Lab3_EEEEIU22089.pdf
│   ├── DSD_Lab3_EEEEIU22089.docx
│   ├── lab3.v, seq1011_moore_vhd.vhd, tb_lab3_de10.v
│   └── lab3_ex1..ex5 (.qpf/.qsf), pins_de10.qsf, lab3.sdc
├── Lab03_HW/                   # Lab 3 Homework (53 Gate-Level Exercises A1–G2)
│   ├── DSD_Lab3_HW_Report_EEEEIU22089.pdf
│   ├── DSD_Lab3_HW_Report_EEEEIU22089.docx
│   └── DSD_Lab3_HW_EEEEIU22089/
│       ├── design/             # Verilog module implementations
│       ├── tb/                 # 58 self-checking testbenches
│       └── run.sh              # Batch simulation script
├── Lab04/                      # Single-Cycle CPU Building Blocks (E1–E10)
│   ├── Lab04_EEEEIU22089.pdf / .docx
│   ├── bitstreams/             # 10 DE10-Standard .sof files
│   └── code/                   # rtl/, board/, tb/, prog/, quartus_de10/
├── Lab05/                      # Single-Cycle MIPS Microprocessor
│   ├── Lab05_EEEEIU22089.pdf / .docx
│   ├── bitstreams/             # 6 DE10-Standard .sof files
│   └── code/                   # rtl/, exp6/, board/, tb/, prog/, quartus_de10/
├── Lab06/                      # Multicycle MIPS Processor (Ex 0–12)
│   ├── Lab06_EEEEIU22089.pdf / .docx
│   ├── bitstreams/             # 9 DE10-Standard .sof files
│   └── code/                   # src/, ex12_bne/, fpga/, fpga_de10/, tb/, prog/
├── Lab07/                      # Pipelined MIPS Processor (Ex 1–13)
│   ├── Lab07_EEEEIU22089.pdf / .docx
│   ├── bitstreams/             # 5 DE10-Standard .sof files
│   └── code/                   # src/, steps/, fpga/, fpga_de10/, tb/, prog/
└── Lab08/                      # Pipelined RISC-V (RV32I) Processor (Ex 0–18)
    ├── Lab08_EEEEIU22089.pdf / .docx
    ├── bitstreams/             # 6 DE10-Standard .sof files
    └── code/                   # src/, steps/, ext/, fpga/, fpga_de10/, tb/, tools/
```

---

## Tools & Environment

- **HDLs:** Verilog-2001 (`.v`) and VHDL (`.vhd`)
- **FPGA Synthesis & Programming:** Intel Quartus Prime Lite Edition (`25.1std`)
- **Simulation & Waveform Analysis:** Icarus Verilog (`iverilog` / `vvp`), GTKWave
- **Verification & Assembly Scripts:** Python 3 (`mipsasm.py`, `mipsgold.py`, `rvgold.py`, `stage_expect.py`, mutation & constrained-random test runners), POSIX Shell (`bash`)
- **FPGA Kits:** Terasic DE2-115 (Cyclone IV E) and Terasic DE10-Standard (Cyclone V SoC)

---

## How to View Reports & Run Code

### 1. Inspecting Lab Reports
- Click any **PDF Report** link in the **Lab Completion Overview** table above to preview directly on GitHub (or download the corresponding `.docx` source).

### 2. Running Verilog Simulations (Icarus Verilog)
Example for **Lab 8** (Pipelined RISC-V):
```bash
cd Lab08/code
bash run_lab.sh
```
Example for **Lab 3 Homework** (all 58 testbenches):
```bash
cd Lab03_HW/DSD_Lab3_HW_EEEEIU22089
bash run.sh
```

### 3. Opening & Compiling in Quartus Prime Lite
1. Open **Quartus Prime Lite Edition** → **File → Open Project...** and select any `.qpf` project file inside `LabXX/code/fpga_de10/` or `LabXX/code/quartus_de10/` (all `.qsf` source references use relative paths).
2. Run **Processing → Start Compilation** (`Ctrl + L`).
3. To program the DE10-Standard kit directly without recompiling, open **Tools → Programmer**, select **DE-SoC**, run **Auto Detect** (`5CSXFC6D6`), assign the corresponding `.sof` file from `LabXX/bitstreams/`, check **Program/Configure**, and click **Start**.
