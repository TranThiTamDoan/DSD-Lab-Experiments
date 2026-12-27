# Lab 08: 5-Stage Pipelined RISC-V (RV32I) Processor on DE10-Standard FPGA (Ex 0–18)

> **Course:** Digital System Design Laboratory (`EE074IU`) · **Student:** Trần Thị Tâm Đoan (`EEEEIU22089`) · **Target Kit:** Terasic DE10-Standard (Cyclone V SoC `5CSXFC6D6F31C6`)

## Deliverables
- **Report:** [`Lab08_EEEEIU22089.pdf`](Lab08_EEEEIU22089.pdf) · [`Lab08_EEEEIU22089.docx`](Lab08_EEEEIU22089.docx)
- **HDL Source & Verification (`code/`):** 64 Verilog files (`src/`, incremental `steps/`, `ext/` `bne` + `jalr` ISA extension, `fpga/`, `fpga_de10/`, `tb/`), Python RV32I toolchain (`tools/rvgold.py`, `tools/rand_test.py`, `tools/mutate.py`, `tools/step_expect.py`), and 6 portable DE10-Standard Quartus projects (`lab8_ex0`–`ex5`, `lab8_ex17`).
- **Compiled Bitstreams (`bitstreams/`):** 6 DE10-Standard `.sof` files.

## Verification Highlights
- **Directed & Incremental Regression:** **26/26** unit, step, system, FPGA-wrapper, and extension tests **PASS**.
- **Constrained-Random Stress Test:** **200/200** random RV32I programs **PASS** (`11,294` instructions, average **CPI = 1.112**).
- **Mutation Analysis:** **18/18** single-line RTL mutants killed (**100% combined mutation score**).
- **ISA Extension (`Ex 18`):** Adds `bne` and `jalr` subroutine call/return (`t4_bne.s` sum `1..10 = 55`; `t5_call.s` `sum(6)=21`, `sum(3)=6`).

## Quartus Prime 25.1std Synthesis Metrics (`5CSXFC6D6F31C6`, Latches = 0)

| Project | Top-Level Entity | Logic Utilization (ALMs) | Total Registers | Block Memory Bits | Total Pins |
|---|---|---:|---:|---:|---:|
| `lab8_ex0_de10` | `top_de10_standard_lab` (`LAB=0`) | `9 / 41,910` (`< 1%`) | `0` | `0` (`0%`) | `65 / 499` (`13%`) |
| `lab8_ex1_de10` | `top_de10_standard_lab` (`LAB=1`) | `44 / 41,910` (`< 1%`) | `62` | `0` (`0%`) | `65 / 499` (`13%`) |
| `lab8_ex2_de10` | `top_de10_standard_lab` (`LAB=2`) | `23 / 41,910` (`< 1%`) | `0` | `0` (`0%`) | `65 / 499` (`13%`) |
| `lab8_ex3_de10` | `top_de10_standard_lab` (`LAB=3`) | `50 / 41,910` (`< 1%`) | `0` | `0` (`0%`) | `65 / 499` (`13%`) |
| `lab8_ex5_de10` | `top_de10_standard_lab` (`LAB=5`) | `15 / 41,910` (`< 1%`) | `0` | `0` (`0%`) | `65 / 499` (`13%`) |
| `lab8_ex17_de10` | `top_de10_standard` (Full Pipelined RISC-V) | `1,527 / 41,910` (`4%`) | `2,649` | `4,186` (`< 1%`) | `65 / 499` (`13%`) |

## Simulation Waveforms & DE10-Standard Hardware Verification

| Ex 1 — Pipeline Registers Waveform | Ex 18 — `bne` & `jalr` Subroutine Call Waveform |
|---|---|
| ![Ex 1 Wave](media/wave_ex1_pipeline_regs.png) | ![Ex 18 Wave](media/wave_ex18_bne_jalr.png) |

| Ex 17 — STEP Mode Press 17 (`PCF=0x40`, Stall + Flush + MemWrite) | Ex 17 — RUN Mode Complete (`Mem[100] = 0x19 = 25`, `done = 1`) |
|---|---|
| ![Ex 17 Step](media/ex17_step_press17_de10.png) | ![Ex 17 Done](media/ex17_run_done_mem100_25_de10.png) |
