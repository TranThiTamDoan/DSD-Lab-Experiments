# Lab 08: Design and Verification of a 5-Stage Pipelined RISC-V (RV32I) Processor on FPGA (Exercises 0–18)

> **Student:** Trần Thị Tâm Đoan (`EEEEIU22089`) · **Course:** Digital System Design Laboratory (`EE074IU`) · **Target FPGA:** Terasic DE10-Standard (Cyclone V SoC `5CSXFC6D6F31C6`)

---

## 1. Experiment Number and Title
- **Experiment:** Lab 08 (Exercises 0–18, including Constrained-Random Testing, Mutation Analysis, and `bne`/`jalr` ISA Extension)
- **Title:** Design and Verification of a 5-Stage Pipelined RISC-V (`RV32I`) Processor on FPGA

## 2. Objectives
- Implement a complete 5-stage pipelined **RISC-V `RV32I`** processor (`add, sub, and, or, slt, addi, andi, ori, slti, lw, sw, beq, jal`) incrementally across 9 architectural steps.
- Stress-test hazard logic using **200 constrained-random programs** and **18 single-line RTL mutants** against a Python golden reference model (`rvgold.py`).
- Synthesize and demonstrate the live CPU on the Terasic DE10-Standard kit (`Ex 0`–`Ex 5`, `Ex 17`), and extend the ISA (`Ex 18`) with **`bne`** and **`jalr`** subroutine call/return support.

## 3. Design Specifications
- **ISA & Datapath:** 32-bit `RV32I` with 4 immediate formats (`I/S/B/J`), overflow-safe signed `SLT`, `negedge`-write register file (`x0 = 0`), Execute-stage branch resolution (`PCSrcE = (BranchE & ZeroE) | JumpE`), EX forwarding, load-use stall (`lwStallD`), and 2-cycle control-hazard flush (`FlushD`, `FlushE`).
- **Extension (`src/ext/`):** Adds `bne` (`BneE` polarity inversion) and `jalr` (`PCTargetE = {ALUResultE[31:1], 1'b0}` + `rd = PCPlus4W`).

## 4. Design Methodology
Followed a strict 3-part engineering workflow: Part A verified each building block in simulation and on FPGA (`Ex 0`–`6`); Part B assembled the 5-stage pipeline in 9 verified steps (`Ex 7`–`15`, achieving `1.88×` speedup over nop-padded execution); Part C executed constrained-random verification, 18-mutant mutation analysis, full DE10-Standard hardware validation (`Ex 17`), and `bne`/`jalr` ISA extension (`Ex 18`).

## 5. Source Code Description
- [`src/src/`](src/src/): Base 5-stage pipelined `RV32I` processor (`riscv.v`, `datapath.v`, `controller.v`, `hazard.v`, `alu.v`, `extend.v`, `regfile.v`, pipeline registers).
- [`src/steps/`](src/steps/): Incremental Steps 1–8 (`step1_fetch.v`–`step8_stall.v`).
- [`src/ext/`](src/ext/): Extended `RV32I` core with `bne` and `jalr`.
- [`src/tools/`](src/tools/): Python RV32I assembler, `rvgold.py`, `step_expect.py`, `rand_test.py`, `mutate.py`.
- [`src/fpga_de10/`](src/fpga_de10/): 6 portable DE10-Standard Quartus projects (`lab8_ex0_de10`–`lab8_ex17_de10`).
- [`testbench/`](testbench/): 18 unit, step, board, and full-CPU testbenches.
- [`report/Lab08_EEEEIU22089.pdf`](report/Lab08_EEEEIU22089.pdf): Formal Lab 8 report (29 pages with verified TOC, LOF, LOT).

## 6. Simulation Procedure
```bash
cd Lab08
# Run complete RV32I processor testbench
iverilog -g2005 -o sim_l8.vvp src/src/*.v testbench/testbench.v
mkdir -p logs && (cd src && vvp ../sim_l8.vvp)
```

## 7. Simulation Results
- Verified log recorded in [`simulation/sim_lab8_log.txt`](simulation/sim_lab8_log.txt); waveforms in [`simulation/`](simulation/).
- **Directed & Incremental Suite:** **26/26 tests PASS** (`riscvtest.s` completes in **26 cycles**, `Mem[100] = 25`, **`1.88×` speedup** over 49-cycle Step 6 with nops).
- **Constrained-Random Suite:** **200/200 programs PASS** (`11,294` instructions, **average CPI = 1.112**).
- **Mutation Analysis:** **18/18 mutants killed (`100%` combined kill rate)**.
- **Extension (`Ex 18`):** `t4_bne.s` (`sum 1..10 = 55`) and `t5_call.s` (`sum(6) = 21`, `sum(3) = 6`) **PASS**.

| Ex 1 — Pipeline Registers Waveform | Ex 18 — `bne` & `jalr` Subroutine Call Waveform |
|---|---|
| ![Ex 1 Wave](simulation/wave_ex1_pipeline_regs.png) | ![Ex 18 Wave](simulation/wave_ex18_bne_jalr.png) |

## 8. Hardware Implementation Results
All 6 DE10-Standard bitstreams compiled cleanly in Quartus Prime Lite `25.1std` with **0 inferred latches** ([`evidence/`](evidence/)):

| Project | Top-Level Entity | Logic Utilization (ALMs) | Total Registers | Block Memory Bits | Total Pins |
|---|---|---:|---:|---:|---:|
| `lab8_ex0_de10` | `top_de10_standard_lab` (`LAB=0`) | `9 / 41,910` (`< 1%`) | `0` | `0` (`0%`) | `65 / 499` (`13%`) |
| `lab8_ex1_de10` | `top_de10_standard_lab` (`LAB=1`) | `44 / 41,910` (`< 1%`) | `62` | `0` (`0%`) | `65 / 499` (`13%`) |
| `lab8_ex2_de10` | `top_de10_standard_lab` (`LAB=2`) | `23 / 41,910` (`< 1%`) | `0` | `0` (`0%`) | `65 / 499` (`13%`) |
| `lab8_ex3_de10` | `top_de10_standard_lab` (`LAB=3`) | `50 / 41,910` (`< 1%`) | `0` | `0` (`0%`) | `65 / 499` (`13%`) |
| `lab8_ex5_de10` | `top_de10_standard_lab` (`LAB=5`) | `15 / 41,910` (`< 1%`) | `0` | `0` (`0%`) | `65 / 499` (`13%`) |
| `lab8_ex17_de10` | `top_de10_standard` (Full Pipelined RISC-V) | `1,527 / 41,910` (`4%`) | `2,649` | `4,186` (`< 1%`) | `65 / 499` (`13%`) |

| Ex 0 — DE10-Standard Check | Ex 17 — STEP Press 17 (Stall + Flush + MemWrite) | Ex 17 — RUN Complete (`Mem[100] = 0x19 = 25`) |
|---|---|---|
| ![Ex 0](evidence/lab8_ex0_de10.png) | ![Ex 17 Step](evidence/lab8_ex17_step_press17_de10.png) | ![Ex 17 Done](evidence/lab8_ex17_run_done_mem100_25_de10.png) |

## 9. Problems Encountered and Solutions
- **Silent SLT overflow bug (`Mutant M15`):** Small-integer system benchmarks miss signed overflow in `SLT`; unit-level corner vectors (`0x80000000 < 0x00000001`) in `tb_alu.v` uniquely caught overflow-sign errors.
- **Portable Quartus synthesis on VMware/Windows:** Replaced all absolute paths in the 6 `.qsf` files with relative paths, created `.qpf` project files, and placed `riscvtest64.txt` directly in `lab8_ex17_de10/`.

## 10. Conclusion
All 19 exercises (`Ex 0`–`Ex 18`) of the 5-stage pipelined RISC-V (`RV32I`) processor were completely verified (`26/26` directed, `200/200` random, `18/18` mutants killed) and demonstrated live on Terasic DE10-Standard Cyclone V hardware with zero inferred latches.
