# Digital System Design & Laboratory (`EE074IU`)

![Course](https://img.shields.io/badge/Course-EE074IU_Digital_System_Design-1B365D?style=flat-square)
![Semester](https://img.shields.io/badge/Semester-Fall_2026-2B6CB0?style=flat-square)
![Status](https://img.shields.io/badge/Labs_Completed-9%2F9_(Labs_1–8_%2B_HW)-2E7D32?style=flat-square)
![HDL](https://img.shields.io/badge/HDL-Verilog--2001_%7C_VHDL-4A5568?style=flat-square)
![FPGA](https://img.shields.io/badge/FPGA-DE2--115_%7C_DE10--Standard-0070C0?style=flat-square)
[![Live Portfolio](https://img.shields.io/badge/Live_Dashboard-GitHub_Pages-10B981?style=flat-square)](https://tranthitamdoan.github.io/DSD-Lab-EEEEIU22089/)

> **Live Academic Showcase:** Browse the interactive lab dashboard, hardware photo gallery, and direct PDF previews at **[https://tranthitamdoan.github.io/DSD-Lab-EEEEIU22089/](https://tranthitamdoan.github.io/DSD-Lab-EEEEIU22089/)**

Complete Verilog-2001 and VHDL hardware descriptions, self-checking simulation suites, Python golden reference models, portable Intel Quartus Prime FPGA projects, compiled bitstreams (`.sof`), and verified laboratory reports for **Digital System Design & Laboratory (`EE074IU`)** — progressing from basic logic gates and finite state machines to full **Single-Cycle MIPS**, **Multicycle MIPS**, **5-Stage Pipelined MIPS**, and **5-Stage Pipelined RISC-V (`RV32I`)** processors synthesized and verified on physical FPGA kits.

---

## Student & Course Information

| Field | Details |
| :--- | :--- |
| **Course** | Digital System Design & Laboratory (`EE074IU`) |
| **Institution** | School of Electrical Engineering — International University (VNU-HCMC) |
| **Student Name** | Trần Thị Tâm Đoan |
| **Student ID** | `EEEEIU22089` |
| **Instructor** | Vo Minh Thanh, M.Eng |
| **Semester / Year** | Fall 2026 |
| **Target Hardware** | Terasic **DE2-115** (Cyclone IV E `EP4CE115F29C7`) & Terasic **DE10-Standard** (Cyclone V SoC `5CSXFC6D6F31C6`) |
| **EDA & Verification Tools** | Intel Quartus Prime Lite `25.1std`, Icarus Verilog (`iverilog`/`vvp`), GTKWave, Python 3 |

---

## Lab Completion & Verification Overview

Every folder below contains its own dedicated **`README.md`** with synthesis metrics, hardware photos, and simulation waveforms, alongside full RTL source code, portable relative-path Quartus projects, compiled `.sof` bitstreams, and formal PDF/DOCX reports.

| Lab # | Topic / Architecture | Key Deliverables | Verification & Synthesis Highlights | Status | Direct Links |
| :---: | :--- | :--- | :--- | :---: | :--- |
| **Lab 01** | Basic Combinational Logic Circuits (Gates, Adders, 2:1–16:1 MUX) | `26` Verilog files (`_DF`, `_BH`, `_GL`/`_STRU`, `lab1_ex1..7.v`), `7` `.sof` bitstreams, Report + `7` DE2-115 photos | `26/26` files compile cleanly (`iverilog -Wall`, `0` warnings); `1–10` LEs (`<1%`) on Cyclone IV E; **100%** board checks PASS | ✅ Completed | [Lab01/](./Lab01/) · [PDF](./Lab01/Lab01_EEEEIU22089.pdf) |
| **Lab 02** | Arithmetic, Display & Sequential Building Blocks | `7` Verilog files, `1` VHDL (`bcd_counter_vhd.vhd`), Quartus project (`.qpf`/`.qsf`/`.sdc`), Report + DE10 photos | Active-low 7-seg ID `2289`, 4-bit ALU (`N,V,C,Z`), LFSR & mixed Verilog/VHDL stopwatch verified on DE10-Standard | ✅ Completed | [Lab02/](./Lab02/) · [PDF](./Lab02/DSD_Lab2_Report_EEEEIU22089.pdf) |
| **Lab 03** | Finite State Machines, Controller/Datapath & Memories | Verilog + VHDL RTL & testbench, `6` Quartus projects (`lab3_ex1..5` + `ex2_vhdl`), Report + DE10 photos | Synchronizer/edge detector, Moore & Mealy `1011` FSM (Verilog + VHDL), 6-state Traffic Light, ROM & RAM verified | ✅ Completed | [Lab03/](./Lab03/) · [PDF](./Lab03/DSD_Lab3_EEEEIU22089.pdf) |
| **Lab 03 HW** | Gate-Level Structural Design Suite (`A1`–`G2`, 53 Exercises) | `54` gate-level Verilog designs, `58` self-checking testbenches, `run.sh`, Report (`.pdf`/`.docx`) | **58/58** testbenches **PASS** (`0` errors) under Icarus Verilog | ✅ Completed | [Lab03_HW/](./Lab03_HW/) · [PDF](./Lab03_HW/DSD_Lab3_HW_Report_EEEEIU22089.pdf) |
| **Lab 04** | Single-Cycle MIPS CPU Building Blocks (`E1`–`E10`) | `47` Verilog files (`rtl/`, `board/`, `tb/`), `mipsasm.py`, DE10 Quartus project, `10` `.sof` bitstreams, Report | All 10 CPU datapath blocks (`flopenr` → `rtype_dp`) verified in simulation & synthesized with `0` latches on DE10-Standard | ✅ Completed | [Lab04/](./Lab04/) · [PDF](./Lab04/Lab04_EEEEIU22089.pdf) |
| **Lab 05** | Single-Cycle MIPS Microprocessor (`E1`–`E6`) | `46` Verilog files (`rtl/`, `exp6/`, `board/`, `tb/`), `8` MIPS `.asm` benchmarks, DE10 project, `6` `.sof`, Report | Full single-cycle MIPS executes `memfile.dat` (`Mem[84]=7`) & `fib.asm` on simulation + DE10-Standard hardware | ✅ Completed | [Lab05/](./Lab05/) · [PDF](./Lab05/Lab05_EEEEIU22089.pdf) |
| **Lab 06** | Multicycle MIPS Processor + `bne` Extension (`Ex 0`–`12`) | `64` Verilog files (`src/`, `ex12_bne/`, `fpga_de10/`, `tb/`), `9` DE10 Quartus projects, `9` `.sof`, Report | Moore FSM (`S0`–`S12`); `2,192` ALMs (`5%`), `3,628` regs, `0` latches; `Mem[84]=7` & `bne` loop verified on DE10-Standard | ✅ Completed | [Lab06/](./Lab06/) · [PDF](./Lab06/Lab06_EEEEIU22089.pdf) |
| **Lab 07** | 5-Stage Pipelined MIPS Processor (`Ex 1`–`13`) | `61` Verilog files (`src/`, `steps/`, `fpga_de10/`, `tb/`), `mipsgold.py`, `5` DE10 projects, `5` `.sof`, Report | Forwarding, load-use stall & branch flush (`22` cycles, `Mem[84]=7`); `1,242` ALMs (`3%`), `2,027` regs, `0` latches | ✅ Completed | [Lab07/](./Lab07/) · [PDF](./Lab07/Lab07_EEEEIU22089.pdf) |
| **Lab 08** | 5-Stage Pipelined RISC-V `RV32I` + `bne`/`jalr` (`Ex 0`–`18`) | `64` Verilog files (`src/`, `steps/`, `ext/`, `fpga_de10/`, `tb/`), `rvgold.py` + `mutate.py`, `6` DE10 projects, `6` `.sof`, Report | **26/26** directed tests, **200/200** random (`CPI=1.112`), **18/18** mutants killed (**100%**); `1,527` ALMs (`4%`), `2,649` regs, `0` latches | ✅ Completed | [Lab08/](./Lab08/) · [PDF](./Lab08/Lab08_EEEEIU22089.pdf) |

---

## FPGA Synthesis & Verification Benchmarks (Processor Progression)

| Processor Milestone | Target FPGA | Logic Utilization | Total Registers | Block Memory Bits | Inferred Latches | Key Hardware Result |
| :--- | :--- | :---: | :---: | :---: | :---: | :--- |
| **Lab 01 — 16:1 Structural MUX** (`lab1_ex7`) | Cyclone IV E (`EP4CE115F29C7`) | `10 LEs` (`< 1%`) | `0` | `0` | `0` | 5/5 MUX channels verified on DE2-115 |
| **Lab 06 — Multicycle MIPS** (`lab6_ex11_de10`) | Cyclone V (`5CSXFC6D6F31C6`) | `2,192 / 41,910 ALMs` (`5%`) | `3,628` | `2,048` (`< 1%`) | `0` | Unified memory FSM (`S0`–`S12`), `Mem[84] = 7` |
| **Lab 07 — Pipelined MIPS** (`lab7_ex13_de10`) | Cyclone V (`5CSXFC6D6F31C6`) | `1,242 / 41,910 ALMs` (`3%`) | `2,027` | `4,096` (`< 1%`) | `0` | 5-stage pipeline + hazards, `22` cycles (`Mem[84] = 7`) |
| **Lab 08 — Pipelined RISC-V** (`lab8_ex17_de10`) | Cyclone V (`5CSXFC6D6F31C6`) | `1,527 / 41,910 ALMs` (`4%`) | `2,649` | `4,186` (`< 1%`) | `0` | `RV32I` + `bne`/`jalr`, `26` cycles (`Mem[100] = 25`), `1.88×` speedup |

---

## Visual Hardware & Simulation Highlights

| Lab 01 — 16:1 MUX on DE2-115 | Lab 02 — 7-Seg ID `2289` on DE10-Standard | Lab 03 — Traffic Light FSM on DE10-Standard |
| :---: | :---: | :---: |
| ![Lab 1](Lab01/media/exp7_mux16to1_de2.jpg) | ![Lab 2](Lab02/media/ex1_7seg_id2289_de10.jpg) | ![Lab 3](Lab03/media/ex3_traffic_light_de10.jpg) |

| Lab 06 — Multicycle MIPS + `bne` (`S12`) | Lab 07 — Pipelined MIPS (`done = 1`) | Lab 08 — Pipelined RISC-V (`Mem[100] = 0x19`) |
| :---: | :---: | :---: |
| ![Lab 6](Lab06/media/ex12_bne_de10.png) | ![Lab 7](Lab07/media/ex13_run_done_de10.png) | ![Lab 8](Lab08/media/ex17_run_done_mem100_25_de10.png) |

| Lab 07 — Pipelined MIPS Complete Simulation (`22 Cycles`) | Lab 08 — RISC-V `bne` & `jalr` Subroutine Simulation |
| :---: | :---: |
| ![Lab 7 Wave](Lab07/media/wave_ex11_pipelined_mips.png) | ![Lab 8 Wave](Lab08/media/wave_ex18_bne_jalr.png) |

---

## Repository Structure

```text
DSD-Lab-EEEEIU22089/
├── .gitignore                  # Excludes OS junk, Quartus build artifacts, and simulation dumps
├── .nojekyll                   # Serves static GitHub Pages cleanly
├── index.html                  # Interactive academic showcase dashboard (GitHub Pages)
├── README.md                   # Root course overview & verification matrix
├── Lab01/                      # Combinational Logic Circuits (DE2-115) — README, code/ (26 .v), bitstreams/, media/, reports
├── Lab02/                      # Arithmetic, Display & Sequential Blocks (DE10-Standard) — README, HDL, Quartus, media/, reports
├── Lab03/                      # FSMs, Controller/Datapath & Memories (DE10-Standard) — README, HDL, 6 Quartus projects, media/, reports
├── Lab03_HW/                   # Lab 3 Homework (53 Gate-Level Exercises A1–G2) — README, 54 designs, 58 testbenches, run.sh, reports
├── Lab04/                      # Single-Cycle MIPS Building Blocks (E1–E10) — README, code/, bitstreams/ (10 .sof), media/, reports
├── Lab05/                      # Single-Cycle MIPS Microprocessor (E1–E6) — README, code/, bitstreams/ (6 .sof), media/, reports
├── Lab06/                      # Multicycle MIPS + bne Extension (Ex 0–12) — README, code/, bitstreams/ (9 .sof), media/, reports
├── Lab07/                      # 5-Stage Pipelined MIPS (Ex 1–13) — README, code/, bitstreams/ (5 .sof), media/, reports
└── Lab08/                      # 5-Stage Pipelined RISC-V RV32I + bne/jalr (Ex 0–18) — README, code/, bitstreams/ (6 .sof), media/, reports
```

---

## How to Inspect Reports, Simulate & Synthesize

### 1. Browse Reports & Per-Lab Summaries
- Click any **Lab Folder** link above to view that lab's dedicated `README.md` (with Quartus resource tables, board photos, and waveforms), or click **PDF** to open the full formal report directly in GitHub.

### 2. Run Automated Verilog Simulations (`iverilog`)
```bash
# Clone the repository
git clone https://github.com/TranThiTamDoan/DSD-Lab-EEEEIU22089.git
cd DSD-Lab-EEEEIU22089

# Lab 08: Full Pipelined RISC-V RV32I regression (directed + random + mutation + extension)
cd Lab08/code && bash run_all.sh

# Lab 03 HW: Run all 58 gate-level self-checking testbenches
cd ../../Lab03_HW/DSD_Lab3_HW_EEEEIU22089 && bash run.sh
```

### 3. Compile or Flash Directly in Intel Quartus Prime Lite (`25.1std`)
- **Compile from source:** Open any `.qpf` file inside `LabXX/code/fpga_de10/` or `LabXX/code/quartus_de10/` (all `.qsf` references use portable relative paths and co-located memory initialization files) and press `Ctrl + L`.
- **Direct FPGA programming:** Open **Tools → Programmer**, select **DE-SoC**, click **Auto Detect** (`5CSXFC6D6`), assign the corresponding `.sof` file from `LabXX/bitstreams/`, check **Program/Configure**, and click **Start**.
