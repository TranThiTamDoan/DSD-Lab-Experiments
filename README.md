# Digital System Design Laboratory Experiments (`EE074IU`)

![Course](https://img.shields.io/badge/Course-EE074IU_Digital_System_Design_Lab-1B365D?style=flat-square)
![Semester](https://img.shields.io/badge/Semester-Fall_2026-2B6CB0?style=flat-square)
![Status](https://img.shields.io/badge/Experiments-8%2F8_Labs_%2B_Lab_3_HW_Completed-2E7D32?style=flat-square)
![HDL](https://img.shields.io/badge/HDL-Verilog--2001_%7C_VHDL-4A5568?style=flat-square)
![FPGA](https://img.shields.io/badge/FPGA-DE2--115_%7C_DE10--Standard-0070C0?style=flat-square)
[![Live Portfolio](https://img.shields.io/badge/Live_Portfolio-GitHub_Pages-10B981?style=flat-square)](https://tranthitamdoan.github.io/DSD-Lab-Experiments/)

> **Live Web Portfolio:** Browse the interactive course dashboard, FPGA resource benchmarks, hardware photo/waveform gallery, and direct PDF previews at **[https://tranthitamdoan.github.io/DSD-Lab-Experiments/](https://tranthitamdoan.github.io/DSD-Lab-Experiments/)**

---

## 1. Student & Course Information

| Field | Details |
| :--- | :--- |
| **Student Name** | Trần Thị Tâm Đoan |
| **Student ID** | `EEEEIU22089` |
| **GitHub Username** | [`TranThiTamDoan`](https://github.com/TranThiTamDoan) |
| **Repository URL** | [`https://github.com/TranThiTamDoan/DSD-Lab-Experiments`](https://github.com/TranThiTamDoan/DSD-Lab-Experiments) |
| **Course Name / Code** | Digital System Design Laboratory (`EE074IU`) |
| **Instructor** | Vo Minh Thanh, M.Eng (School of Electrical Engineering, International University – VNU-HCMC) |
| **Semester** | Fall 2026 |
| **Target FPGA Kits** | Terasic **DE2-115** (Cyclone IV E `EP4CE115F29C7`) & Terasic **DE10-Standard** (Cyclone V SoC `5CSXFC6D6F31C6`) |

---

## 2. Course Objectives

This repository serves as a complete, version-controlled digital system design laboratory portfolio demonstrating proficiency in:

1. **Multi-Paradigm Hardware Description:** Designing combinational, sequential, FSM, memory, and processor systems in **Verilog-2001** and **VHDL** across Dataflow, Behavioral, and Structural abstraction levels.
2. **Self-Checking Verification:** Writing exhaustive and constrained-random testbenches, comparing RTL against Python golden models (`mipsgold.py`, `rvgold.py`), and running mutation analysis in **Icarus Verilog** (`iverilog`/`vvp`).
3. **FPGA Synthesis & Hardware Deployment:** Compiling portable **Intel Quartus Prime Lite (`25.1std`)** projects with timing constraints (`.sdc`), verifying zero inferred latches, and demonstrating physical execution on **DE2-115** and **DE10-Standard** boards.
4. **Processor Microarchitecture Progression:** Building full 32-bit **Single-Cycle MIPS**, **Multicycle MIPS**, **5-Stage Pipelined MIPS**, and **5-Stage Pipelined RISC-V (`RV32I` + `bne`/`jalr`)** processors from scratch.
5. **Professional Version Control & Documentation:** Managing all eight experiments cleanly inside a single GitHub repository (`DSD-Lab-Experiments`) with structured directories (`src/`, `testbench/`, `simulation/`, `evidence/`, `report/`), meaningful Git commits, and thorough Markdown documentation.

---

## 3. List of Laboratory Experiments & Completion Summary

**Overall Completion Status:** **8 / 8 Laboratory Experiments + Lab 03 Homework — 100% Completed**

| Experiment | Title | Key Deliverables (`src/`, `testbench/`, `simulation/`, `evidence/`, `report/`) | Verification & FPGA Results | Status | Direct Links |
| :---: | :--- | :--- | :--- | :---: | :--- |
| **Lab01** | Implementation of Basic Combinational Logic Circuits | `26` Verilog modules, `tb_lab1.v`, `sim_lab1_log.txt`, `7` `.sof` + `7` DE2-115 photos, PDF/DOCX report | **632/632** vectors PASS (`0` warnings); `1–10` LEs on Cyclone IV E | ✅ Completed | [Lab01/](./Lab01/) · [PDF](./Lab01/report/Lab01_EEEEIU22089.pdf) |
| **Lab02** | Arithmetic, Display & Sequential Building Blocks | `7` Verilog + `1` VHDL, Quartus project, `tb_lab2.v`, `sim_lab2_log.txt`, `6` DE10 photos, PDF/DOCX report | **2,064/2,064** vectors PASS (`hex7seg` + `alu4`); ID `2289` & mixed VHDL stopwatch on DE10 | ✅ Completed | [Lab02/](./Lab02/) · [PDF](./Lab02/report/DSD_Lab2_Report_EEEEIU22089.pdf) |
| **Lab03** | Finite State Machines, Controller/Datapath & Memories | Verilog + VHDL RTL, `6` Quartus projects, `tb_lab3_de10.v`, `sim_lab3_log.txt`, `5` DE10 photos, PDF/DOCX report | **5/5** Verilog suites PASS (`Ex1`–`Ex5`) + VHDL Moore `1011` FSM verified on DE10 | ✅ Completed | [Lab03/](./Lab03/) · [PDF](./Lab03/report/DSD_Lab3_EEEEIU22089.pdf) |
| **Lab03_HW** | Gate-Level Structural Design Suite (`A1`–`G2`, 53 Exercises) | `54` structural Verilog designs, `58` self-checking testbenches, `run.sh`, PDF/DOCX report | **58/58** testbenches **PASS** (`0` errors) | ✅ Completed | [Lab03_HW/](./Lab03_HW/) · [PDF](./Lab03_HW/DSD_Lab3_HW_Report_EEEEIU22089.pdf) |
| **Lab04** | Basic Building Blocks of the Single-Cycle MIPS CPU (`E1`–`E10`) | `47` Verilog files, DE10 Quartus project, `12` testbenches, `sim_lab4_log.txt`, `10` `.sof` + `6` photos, PDF/DOCX | All unit TBs **PASS** (`0` errors); `10/10` DE10 bitstreams (`0` latches) | ✅ Completed | [Lab04/](./Lab04/) · [PDF](./Lab04/report/Lab04_EEEEIU22089.pdf) |
| **Lab05** | Single-Cycle MIPS Microprocessor Design (`E1`–`E6`) | `46` Verilog files, `8` ASM benchmarks, `15` testbenches, `sim_lab5_log.txt` + waveform, `6` `.sof` + photos, PDF/DOCX | `tb_top_manual` **PASS** (`Mem[84] = 7`); `6/6` DE10 bitstreams (`0` latches) | ✅ Completed | [Lab05/](./Lab05/) · [PDF](./Lab05/report/Lab05_EEEEIU22089.pdf) |
| **Lab06** | Multicycle MIPS Microprocessor + `bne` Extension (`Ex 0`–`12`) | `64` Verilog files (`ex12_bne/`), `9` DE10 projects, `22` TBs, `sim_lab6_log.txt` + `4` waves, `9` `.sof` + photos, PDF/DOCX | Moore FSM `S0`–`S12` **PASS** (`62` cycles, `Mem[84]=7`); `2,192` ALMs (`5%`), `0` latches | ✅ Completed | [Lab06/](./Lab06/) · [PDF](./Lab06/report/Lab06_EEEEIU22089.pdf) |
| **Lab07** | 5-Stage Pipelined MIPS Processor (`Ex 1`–`13`) | `61` Verilog files (`steps/`), `mipsgold.py`, `5` DE10 projects, `15` TBs, `sim_lab7_log.txt` + `4` waves, `5` `.sof` + photos | `testbench.v` **PASS** (`22` cycles, `Mem[84]=7`); `1,242` ALMs (`3%`), `0` latches | ✅ Completed | [Lab07/](./Lab07/) · [PDF](./Lab07/report/Lab07_EEEEIU22089.pdf) |
| **Lab08** | 5-Stage Pipelined RISC-V `RV32I` + `bne`/`jalr` (`Ex 0`–`18`) | `64` Verilog files (`steps/`, `ext/`), `rvgold.py` + `mutate.py`, `6` DE10 projects, `18` TBs, `sim_lab8_log.txt` + `4` waves, `6` `.sof` + photos | **26/26** directed, **200/200** random (`CPI=1.112`), **18/18** mutants killed (**100%**); `1,527` ALMs (`4%`) | ✅ Completed | [Lab08/](./Lab08/) · [PDF](./Lab08/report/Lab08_EEEEIU22089.pdf) |

---

## 4. FPGA Synthesis Benchmarks Across Processor Milestones

| Milestone | Target FPGA | Logic Utilization | Total Registers | Block Memory Bits | Inferred Latches | Verified Hardware Result |
| :--- | :--- | :---: | :---: | :---: | :---: | :--- |
| **Lab01 — 16:1 Structural MUX** (`lab1_ex7`) | Cyclone IV E (`EP4CE115F29C7`) | `10 LEs` (`< 1%`) | `0` | `0` | `0` | 5/5 MUX channels verified on DE2-115 |
| **Lab06 — Multicycle MIPS** (`lab6_ex11_de10`) | Cyclone V (`5CSXFC6D6F31C6`) | `2,192 / 41,910 ALMs` (`5%`) | `3,628` | `2,048` (`< 1%`) | `0` | Moore FSM `S0`–`S12`, `Mem[84] = 7` |
| **Lab07 — Pipelined MIPS** (`lab7_ex13_de10`) | Cyclone V (`5CSXFC6D6F31C6`) | `1,242 / 41,910 ALMs` (`3%`) | `2,027` | `4,096` (`< 1%`) | `0` | 5-stage pipeline + hazards, `22` cycles (`Mem[84] = 7`) |
| **Lab08 — Pipelined RISC-V** (`lab8_ex17_de10`) | Cyclone V (`5CSXFC6D6F31C6`) | `1,527 / 41,910 ALMs` (`4%`) | `2,649` | `4,186` (`< 1%`) | `0` | `RV32I` + `bne`/`jalr`, `26` cycles (`Mem[100] = 25`), `1.88×` speedup |

---

## 5. Hardware Verification & Simulation Showcase

| Lab01 — 16:1 MUX on DE2-115 | Lab02 — 7-Seg ID `2289` on DE10-Standard | Lab03 — Traffic Light FSM on DE10-Standard |
| :---: | :---: | :---: |
| ![Lab01](Lab01/evidence/lab1_ex7_de2_115.jpg) | ![Lab02](Lab02/evidence/lab2_ex1_7seg_id2289_de10.jpg) | ![Lab03](Lab03/evidence/lab3_ex3_traffic_light_de10.jpg) |

| Lab06 — Multicycle MIPS + `bne` (`S12`) | Lab07 — Pipelined MIPS (`done = 1`) | Lab08 — Pipelined RISC-V (`Mem[100] = 0x19`) |
| :---: | :---: | :---: |
| ![Lab06](Lab06/evidence/lab6_ex12_bne_de10.png) | ![Lab07](Lab07/evidence/lab7_ex13_run_done_de10.png) | ![Lab08](Lab08/evidence/lab8_ex17_run_done_mem100_25_de10.png) |

| Lab07 — Pipelined MIPS Waveform (`22 Cycles`) | Lab08 — RISC-V `bne` & `jalr` Subroutine Waveform |
| :---: | :---: |
| ![Lab07 Wave](Lab07/simulation/wave_ex11_pipelined_mips.png) | ![Lab08 Wave](Lab08/simulation/wave_ex18_bne_jalr.png) |

---

## 6. Repository Directory Structure

Organized strictly according to the DSD Laboratory GitHub structure specification:

```text
DSD-Lab-Experiments/
├── README.md                   # Main course portfolio & completion matrix
├── .gitignore                  # Excludes OS junk, Quartus build outputs, and .vcd/.vvp dumps
├── .nojekyll                   # Clean static serving for GitHub Pages
├── index.html                  # Interactive academic showcase dashboard (GitHub Pages)
├── Lab01/                      # Combinational Logic Circuits (DE2-115)
│   ├── README.md               # 10-section structured experiment documentation
│   ├── src/                    # 26 Verilog-2001 design & top-level modules
│   ├── testbench/              # tb_lab1.v (632 exhaustive vectors)
│   ├── simulation/             # sim_lab1_log.txt
│   ├── evidence/               # 7 .sof bitstreams + 7 DE2-115 board photos
│   └── report/                 # Lab01_EEEEIU22089.pdf & .docx
├── Lab02/                      # Arithmetic, Display & Sequential Building Blocks (DE10-Standard)
│   ├── README.md
│   ├── src/                    # Verilog + VHDL + Quartus project (.qpf/.qsf/.sdc)
│   ├── testbench/              # tb_lab2.v (2,064 exhaustive vectors)
│   ├── simulation/             # sim_lab2_log.txt, VALIDATION.txt
│   ├── evidence/               # 6 DE10-Standard board photos
│   └── report/                 # DSD_Lab2_Report_EEEEIU22089.pdf & .docx
├── Lab03/                      # FSMs, Controller/Datapath & Memories (DE10-Standard)
│   ├── README.md
│   ├── src/                    # lab3.v, seq1011_moore_vhd.vhd, 6 Quartus projects
│   ├── testbench/              # tb_lab3_de10.v
│   ├── simulation/             # sim_lab3_log.txt
│   ├── evidence/               # 5 DE10-Standard board photos
│   └── report/                 # DSD_Lab3_EEEEIU22089.pdf & .docx
├── Lab03_HW/                   # Lab 03 Homework: 53 Gate-Level Structural Exercises (A1–G2)
│   ├── README.md
│   ├── DSD_Lab3_HW_EEEEIU22089/ # design/ (54 .v), tb/ (58 TBs), run.sh
│   └── DSD_Lab3_HW_Report_EEEEIU22089.pdf & .docx
├── Lab04/                      # Single-Cycle MIPS Building Blocks (E1–E10)
│   ├── README.md
│   ├── src/                    # rtl/, board/, prog/, quartus_de10/
│   ├── testbench/              # 12 unit & board testbenches
│   ├── simulation/             # sim_lab4_log.txt
│   ├── evidence/               # bitstreams/ (10 .sof) + 6 DE10-Standard photos/diagrams
│   └── report/                 # Lab04_EEEEIU22089.pdf & .docx
├── Lab05/                      # Single-Cycle MIPS Microprocessor (E1–E6)
│   ├── README.md
│   ├── src/                    # rtl/, exp6/, board/, prog/, quartus_de10/
│   ├── testbench/              # 15 unit & processor testbenches
│   ├── simulation/             # sim_lab5_log.txt + wave_single_cycle_mips.png
│   ├── evidence/               # bitstreams/ (6 .sof) + DE10-Standard photos
│   └── report/                 # Lab05_EEEEIU22089.pdf & .docx
├── Lab06/                      # Multicycle MIPS + bne Extension (Ex 0–12)
│   ├── README.md
│   ├── src/                    # src/, ex12_bne/, fpga/, fpga_de10/, prog/
│   ├── testbench/              # 22 unit, datapath, FSM & top testbenches
│   ├── simulation/             # sim_lab6_log.txt + 4 waveforms
│   ├── evidence/               # bitstreams/ (9 .sof) + DE10-Standard photos
│   └── report/                 # Lab06_EEEEIU22089.pdf & .docx
├── Lab07/                      # 5-Stage Pipelined MIPS Processor (Ex 1–13)
│   ├── README.md
│   ├── src/                    # src/, steps/, fpga/, fpga_de10/, prog/
│   ├── testbench/              # 15 unit, stage, hazard & board testbenches
│   ├── simulation/             # sim_lab7_log.txt + 4 waveforms
│   ├── evidence/               # bitstreams/ (5 .sof) + DE10-Standard photos
│   └── report/                 # Lab07_EEEEIU22089.pdf & .docx
└── Lab08/                      # 5-Stage Pipelined RISC-V RV32I + bne/jalr (Ex 0–18)
    ├── README.md
    ├── src/                    # src/, steps/, ext/, fpga/, fpga_de10/, tests/, tools/
    ├── testbench/              # 18 unit, step, board & top testbenches
    ├── simulation/             # sim_lab8_log.txt + 4 waveforms
    ├── evidence/               # bitstreams/ (6 .sof) + DE10-Standard photos
    └── report/                 # Lab08_EEEEIU22089.pdf & .docx
```

---

## 7. How to Reproduce Simulations & FPGA Compilation

```bash
git clone https://github.com/TranThiTamDoan/DSD-Lab-Experiments.git
cd DSD-Lab-Experiments

# Example 1: Lab 01 exhaustive verification (632 vectors)
cd Lab01 && iverilog -g2005 -Wall -o sim1.vvp src/*.v testbench/tb_lab1.v && vvp sim1.vvp

# Example 2: Lab 08 full pipelined RISC-V RV32I processor simulation
cd ../Lab08 && iverilog -g2005 -o sim8.vvp src/src/*.v testbench/testbench.v && mkdir -p src/logs && (cd src && vvp ../sim8.vvp)
```

For FPGA synthesis on **Intel Quartus Prime Lite `25.1std`**, open any `.qpf` project file under `LabXX/src/fpga_de10/` or `LabXX/src/quartus_de10/` (all `.qsf` paths are relative and portable) and run **Start Compilation (`Ctrl + L`)**, or flash the pre-compiled `.sof` files inside `LabXX/evidence/bitstreams/` directly onto the DE10-Standard (`5CSXFC6D6`) or DE2-115 (`EP4CE115F29C7`).
