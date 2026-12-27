# Lab 01: Implementation of Basic Combinational Logic Circuits in FPGA Using Verilog

> **Student:** Trần Thị Tâm Đoan (`EEEEIU22089`) · **Course:** Digital System Design Laboratory (`EE074IU`) · **Target FPGA:** Terasic DE2-115 (Cyclone IV E `EP4CE115F29C7`)

---

## 1. Experiment Number and Title
- **Experiment:** Lab 01 (Exercises 1–7)
- **Title:** Implementation of Basic Combinational Logic Circuits in FPGA Using Verilog (All Logic Gates, Half Adder, Full Adder, 4-Bit Ripple Carry Adder, 2:1, 4:1, and 16:1 Multiplexers)

## 2. Objectives
- Master all three Verilog HDL modeling paradigms: **Dataflow** (`assign`), **Behavioral** (`always @(*)`), and **Structural / Gate-Level** (primitive gates and hierarchical instantiation).
- Interface combinational RTL blocks with physical DE2-115 I/O peripherals (`SW`, `KEY`, `LEDR`, `LEDG`).
- Verify every module exhaustively using a self-checking Verilog testbench and synthesize `.sof` bitstreams in Intel Quartus Prime Lite `25.1std`.

## 3. Design Specifications
- **Ex 1 (All Logic Gates):** 7 gates (`AND, OR, NOT, NAND, NOR, XOR, XNOR`) driven by `SW[1:2]`, displayed on `LEDG[6:0]`.
- **Ex 2 (Half Adder):** 1-bit `a + b` → `(Cout, s)` on `LEDG[1:0]`.
- **Ex 3 (Full Adder):** 1-bit `a + b + cin` → `(Cout, S)` on `LEDG[1:0]`.
- **Ex 4 (4-Bit Ripple Carry Adder):** Four cascaded full adders computing `A[3:0] + B[3:0] + Cin` → `{LEDG[4], LEDG[3:0]}`.
- **Ex 5 & Ex 6 (2:1 and 4:1 MUX):** Channel selection routed to `LEDG[0]`.
- **Ex 7 (16:1 Structural MUX):** Two-level tree of five `4:1` MUX instances (`SW[15:0]` data, `{SW[17:16], ~KEY[1:0]}` select, `LEDG[7]` output).

## 4. Design Methodology
Each circuit was first derived mathematically via Boolean truth tables, implemented across Dataflow (`_DF`), Behavioral (`_BH`), and Structural/Gate-Level (`_GL`/`_STRU`) styles, wrapped inside DE2-115 top-level modules (`lab1_ex1.v`–`lab1_ex7.v`) with switch-to-`LEDR` mirroring for visual debugging, simulated in Icarus Verilog, and compiled in Quartus Prime Lite.

## 5. Source Code Description
- [`src/`](src/): 26 Verilog-2001 modules (`allgate_{DF,BH,GL}.v`, `half_adder_{DF,BH,GL}.v`, `full_adder_{DF,BH,STRU}.v`, `four_bit_adder_{DF,STRU}.v`, `mux21_{DF,BH,GL}.v`, `mux41_{DF,BH,STRU,component}.v`, `mux16to1_STRU.v`, and top wrappers `lab1_ex1.v`–`lab1_ex7.v`).
- [`testbench/tb_lab1.v`](testbench/tb_lab1.v): Exhaustive self-checking testbench verifying all 7 experiments (632 test vectors).
- [`report/Lab01_EEEEIU22089.pdf`](report/Lab01_EEEEIU22089.pdf): Formal laboratory report.

## 6. Simulation Procedure
```bash
cd Lab01
iverilog -g2005 -Wall -o sim_lab1.vvp src/*.v testbench/tb_lab1.v
vvp sim_lab1.vvp
```

## 7. Simulation Results
- Full log recorded in [`simulation/sim_lab1_log.txt`](simulation/sim_lab1_log.txt).
- **Result:** All 26 source modules compile with `0` errors and `0` warnings; **`tb_lab1.v` PASSES 632/632 exhaustive vectors (`0` errors)** across Dataflow, Behavioral, and Structural models.

## 8. Hardware Implementation Results
Compiled in Quartus Prime Lite `25.1std` for Cyclone IV E (`EP4CE115F29C7`); all 7 `.sof` bitstreams and 7 DE2-115 hardware verification photos are archived in [`evidence/`](evidence/):

| Experiment | Top-Level | Logic Elements (LEs) | Total Pins | Bitstream |
|---|---|---:|---:|---|
| Exp 1: All Logic Gates | `lab1_ex1` | `7 LEs` (`< 1%`) | `44 / 529` (`8%`) | `evidence/lab1_ex1.sof` |
| Exp 2: Half Adder | `lab1_ex2` | `2 LEs` (`< 1%`) | `44 / 529` (`8%`) | `evidence/lab1_ex2.sof` |
| Exp 3: Full Adder | `lab1_ex3` | `2 LEs` (`< 1%`) | `44 / 529` (`8%`) | `evidence/lab1_ex3.sof` |
| Exp 4: 4-Bit Ripple Carry Adder | `lab1_ex4` | `8 LEs` (`< 1%`) | `44 / 529` (`8%`) | `evidence/lab1_ex4.sof` |
| Exp 5: 2:1 Multiplexer | `lab1_ex5` | `1 LE` (`< 1%`) | `44 / 529` (`8%`) | `evidence/lab1_ex5.sof` |
| Exp 6: 4:1 Multiplexer | `lab1_ex6` | `2 LEs` (`< 1%`) | `44 / 529` (`8%`) | `evidence/lab1_ex6.sof` |
| Exp 7: 16:1 Structural MUX | `lab1_ex7` | `10 LEs` (`< 1%`) | `46 / 529` (`9%`) | `evidence/lab1_ex7.sof` |

| Exp 1 — All Gates (DE2-115) | Exp 4 — 4-Bit Adder (DE2-115) | Exp 7 — 16:1 MUX (DE2-115) |
|---|---|---|
| ![Exp 1](evidence/lab1_ex1_de2_115.jpg) | ![Exp 4](evidence/lab1_ex4_de2_115.jpg) | ![Exp 7](evidence/lab1_ex7_de2_115.jpg) |

## 9. Problems Encountered and Solutions
- **Active-low pushbuttons on DE2-115 (Ex 7):** `KEY[1:0]` idle high (`1`) and pull low (`0`) when pressed. Inverted via `assign sel = {SW[17:16], ~KEY[1:0]};` and displayed `sel` directly on `LEDG[3:0]` for unambiguous channel readout.
- **Unused output LEDs floating:** Explicitly tied unused `LEDG` outputs to `1'b0` in every top wrapper to prevent spurious illumination.

## 10. Conclusion
All seven combinational logic experiments were successfully modeled across three Verilog abstraction levels, exhaustively simulated with zero errors, synthesized cleanly (`1–10` LEs), and verified on the Terasic DE2-115 FPGA board.
