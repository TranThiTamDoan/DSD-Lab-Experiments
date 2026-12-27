# Lab 07: 5-Stage Pipelined MIPS Processor on DE10-Standard FPGA (Ex 1–13)

> **Course:** Digital System Design Laboratory (`EE074IU`) · **Student:** Trần Thị Tâm Đoan (`EEEEIU22089`) · **Target Kit:** Terasic DE10-Standard (Cyclone V SoC `5CSXFC6D6F31C6`)

## Deliverables
- **Report:** [`Lab07_EEEEIU22089.pdf`](Lab07_EEEEIU22089.pdf) · [`Lab07_EEEEIU22089.docx`](Lab07_EEEEIU22089.docx)
- **HDL Source & Verification (`code/`):** 61 Verilog files (`src/`, incremental `steps/`, `fpga/`, `fpga_de10/`, `tb/`), Python golden models (`prog/mipsgold.py`, `prog/stage_expect.py`), 5 portable DE10-Standard Quartus projects (`lab7_ex1`–`ex4`, `lab7_ex13`).
- **Compiled Bitstreams (`bitstreams/`):** 5 DE10-Standard `.sof` files.

## Quartus Prime 25.1std Synthesis Metrics (`5CSXFC6D6F31C6`, Latches = 0)

| Project | Top-Level Entity | Logic Utilization (ALMs) | Total Registers | Block Memory Bits | Total Pins |
|---|---|---:|---:|---:|---:|
| `lab7_ex1_de10` | `top_de10_standard_lab` (`LAB=1`) | `38 / 41,910` (`< 1%`) | `65` | `0` (`0%`) | `65 / 499` (`13%`) |
| `lab7_ex2_de10` | `top_de10_standard_lab` (`LAB=2`) | `17 / 41,910` (`< 1%`) | `0` | `0` (`0%`) | `65 / 499` (`13%`) |
| `lab7_ex3_de10` | `top_de10_standard_lab` (`LAB=3`) | `49 / 41,910` (`< 1%`) | `0` | `0` (`0%`) | `65 / 499` (`13%`) |
| `lab7_ex4_de10` | `top_de10_standard_lab` (`LAB=4`) | `13 / 41,910` (`< 1%`) | `0` | `0` (`0%`) | `65 / 499` (`13%`) |
| `lab7_ex13_de10` | `top_de10_standard` (Full Pipelined MIPS) | `1,242 / 41,910` (`3%`) | `2,027` | `4,096` (`< 1%`) | `65 / 499` (`13%`) |

## Simulation Waveforms & Hardware Photos

| Ex 9 — Forwarding Unit (`ForwardAE/BE`) | Ex 11 — Complete Pipelined MIPS (`22 Cycles, Mem[84]=7`) |
|---|---|
| ![Ex 9 Wave](media/wave_ex9_forwarding.png) | ![Ex 11 Wave](media/wave_ex11_pipelined_mips.png) |

| Ex 13 — STEP Mode Inspection | Ex 13 — RUN Mode Complete (`done = 1`) |
|---|---|
| ![Ex 13 Step](media/ex13_step_de10.png) | ![Ex 13 Done](media/ex13_run_done_de10.png) |
