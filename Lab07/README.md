# Lab 07: Design of a 5-Stage Pipelined MIPS Processor on an FPGA Kit (Exercises 1–13)

> **Student:** Trần Thị Tâm Đoan (`EEEEIU22089`) · **Course:** Digital System Design Laboratory (`EE074IU`) · **Target FPGA:** Terasic DE10-Standard (Cyclone V SoC `5CSXFC6D6F31C6`)

---

## 1. Experiment Number and Title
- **Experiment:** Lab 07 (Exercises 1–13)
- **Title:** Design of a 5-Stage Pipelined MIPS Processor on an FPGA Kit

## 2. Objectives
- Partition the 32-bit MIPS processor into five pipeline stages (`IF → ID → EX → MEM → WB`) separated by parameterized pipeline registers (`flopr`, `flopenr`, `floprc`, `flopenrc`).
- Design and verify the **Hazard Unit** (`hazard.v`) handling EX-to-EX and MEM-to-EX forwarding (`ForwardAE/BE`), load-use stalling (`StallF`, `StallD`, `FlushE`), and Decode-stage branch resolution (`ForwardAD/BD`, `FlushD`).
- Validate every stage against Python golden models (`mipsgold.py`, `stage_expect.py`) and deploy the complete processor on DE10-Standard (`lab7_ex13_de10`).

## 3. Design Specifications
- Half-cycle WB-to-ID register file write on `negedge clk` with combinational reads (`$0 = 0`).
- Early branch comparison (`eqcmp.v`) in Decode with dedicated Decode forwarding (`ForwardAD/BD`) and `branchstall` handling.
- Full benchmark `mipstest.asm` completes in **22 clock cycles** writing `Mem[84] = 7`.

## 4. Design Methodology
Constructed incrementally in `src/steps/` (`lab05_fetch` → `lab06_decode` → `lab07_execute` → `lab08_memwb` → `lab09_forward` → `lab10_stall`), tested against hazard programs (`nohazard.asm`, `t1_forward.asm`, `t2_lwstall.asm`, `t3_branch.asm`, `mipstest.asm`), fault-injected via `lab12_faults.sh`, and synthesized across 5 DE10-Standard Quartus projects.

## 5. Source Code Description
- [`src/src/`](src/src/): Complete 5-stage pipelined MIPS RTL (`mips.v`, `datapath.v`, `controller.v`, `hazard.v`, `eqcmp.v`, `alu.v`, `regfile.v`, pipeline registers).
- [`src/steps/`](src/steps/): 6 incremental pipeline assembly milestones.
- [`src/prog/`](src/prog/): 9 assembly benchmarks + `mipsgold.py` and `stage_expect.py`.
- [`src/fpga_de10/`](src/fpga_de10/): 5 portable DE10-Standard Quartus projects (`lab7_ex1`–`ex4`, `lab7_ex13`).
- [`testbench/`](testbench/): 15 unit, stage, hazard, and board testbenches.
- [`report/Lab07_EEEEIU22089.pdf`](report/Lab07_EEEEIU22089.pdf): Formal Lab 7 report.

## 6. Simulation Procedure
```bash
cd Lab07
iverilog -g2005 -o sim_l7.vvp src/src/*.v testbench/testbench.v
(cd src && vvp ../sim_l7.vvp)
```

## 7. Simulation Results
- Verified log recorded in [`simulation/sim_lab7_log.txt`](simulation/sim_lab7_log.txt); waveforms in [`simulation/`](simulation/).
- **Result:** **`Simulation succeeded (cycle 22)`** writing `7` to `Mem[84]` with all forwarding, load-use stall, and branch flush hazards resolved.

| Ex 9 — Forwarding (`ForwardAE/BE`) | Ex 11 — Complete Pipelined MIPS (`22 Cycles, Mem[84] = 7`) |
|---|---|
| ![Ex 9 Wave](simulation/wave_ex9_forwarding.png) | ![Ex 11 Wave](simulation/wave_ex11_pipelined_mips.png) |

## 8. Hardware Implementation Results
All 5 DE10-Standard bitstreams compiled cleanly in Quartus Prime Lite `25.1std` with **0 inferred latches** ([`evidence/`](evidence/)):

| Project | Top-Level Entity | Logic Utilization (ALMs) | Total Registers | Block Memory Bits | Total Pins |
|---|---|---:|---:|---:|---:|
| `lab7_ex1_de10` | `top_de10_standard_lab` (`LAB=1`) | `38 / 41,910` (`< 1%`) | `65` | `0` (`0%`) | `65 / 499` (`13%`) |
| `lab7_ex2_de10` | `top_de10_standard_lab` (`LAB=2`) | `17 / 41,910` (`< 1%`) | `0` | `0` (`0%`) | `65 / 499` (`13%`) |
| `lab7_ex3_de10` | `top_de10_standard_lab` (`LAB=3`) | `49 / 41,910` (`< 1%`) | `0` | `0` (`0%`) | `65 / 499` (`13%`) |
| `lab7_ex4_de10` | `top_de10_standard_lab` (`LAB=4`) | `13 / 41,910` (`< 1%`) | `0` | `0` (`0%`) | `65 / 499` (`13%`) |
| `lab7_ex13_de10` | `top_de10_standard` (Full Pipelined MIPS) | `1,242 / 41,910` (`3%`) | `2,027` | `4,096` (`< 1%`) | `65 / 499` (`13%`) |

| Ex 1 — Pipeline Registers | Ex 13 — STEP Mode | Ex 13 — RUN Mode Complete |
|---|---|---|
| ![Ex 1](evidence/lab7_ex1_de10.png) | ![Ex 13 Step](evidence/lab7_ex13_step_de10.png) | ![Ex 13 Done](evidence/lab7_ex13_run_done_de10.png) |

## 9. Problems Encountered and Solutions
- **Branch data hazards in Decode:** Added Decode-stage forwarding (`ForwardAD/BD`) plus `branchstall` so `beq` following an ALU or `lw` producer never compares stale operands.
- **Quartus memory initialization:** Co-located `mipstest.hex` and `memfile.dat` in `src/fpga_de10/lab7_ex13_de10/` for zero-config compilation.

## 10. Conclusion
The 5-stage pipelined MIPS processor achieved full hazard resolution (`22` cycles, `Mem[84]=7`), passed all fault-injection checks, and ran cleanly on Cyclone V DE10-Standard hardware (`1,242` ALMs, `0` latches).
