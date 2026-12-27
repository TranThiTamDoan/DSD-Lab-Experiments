# Lab 01: Basic Combinational Logic Circuits in FPGA Using Verilog

> **Course:** Digital System Design Laboratory (`EE074IU`) · **Student:** Trần Thị Tâm Đoan (`EEEEIU22089`) · **Target Kit:** Terasic DE2-115 (Cyclone IV E `EP4CE115F29C7`)

## Deliverables
- **Report:** [`Lab01_EEEEIU22089.pdf`](Lab01_EEEEIU22089.pdf) · [`Lab01_EEEEIU22089.docx`](Lab01_EEEEIU22089.docx)
- **Verilog Source Code (`code/`):** 26 modules spanning Dataflow (`_DF`), Behavioral (`_BH`), Structural/Gate-Level (`_GL`/`_STRU`), and DE2-115 top-level wrappers (`lab1_ex1.v`–`lab1_ex7.v`), verified cleanly with `iverilog -g2005 -Wall` (`0` errors, `0` warnings).
- **Compiled Bitstreams (`bitstreams/`):** 7 `.sof` files (`lab1_ex1.sof`–`lab1_ex7.sof`).

## Quartus Prime 25.1std Synthesis Summary (`EP4CE115F29C7`)

| Experiment | Top-Level Entity | Logic Elements (LEs) | Total Pins Used | Verification |
|---|---|---:|---:|---|
| Exp 1: All 7 Basic Logic Gates | `lab1_ex1` | `7 LEs` (`< 1%`) | `44 / 529` (`8%`) | 4/4 test cases PASS |
| Exp 2: Half Adder | `lab1_ex2` | `2 LEs` (`< 1%`) | `44 / 529` (`8%`) | 4/4 test cases PASS |
| Exp 3: Full Adder | `lab1_ex3` | `2 LEs` (`< 1%`) | `44 / 529` (`8%`) | 5/5 test cases PASS |
| Exp 4: 4-Bit Ripple Carry Adder | `lab1_ex4` | `8 LEs` (`< 1%`) | `44 / 529` (`8%`) | 5/5 test cases PASS |
| Exp 5: 2:1 Multiplexer | `lab1_ex5` | `1 LE` (`< 1%`) | `44 / 529` (`8%`) | Verified on DE2-115 |
| Exp 6: 4:1 Multiplexer | `lab1_ex6` | `2 LEs` (`< 1%`) | `44 / 529` (`8%`) | Verified on DE2-115 |
| Exp 7: 16:1 Structural MUX | `lab1_ex7` | `10 LEs` (`< 1%`) | `46 / 529` (`9%`) | 5/5 channels PASS |

## Hardware Verification Photos on Terasic DE2-115

| Exp 1 — All Basic Logic Gates | Exp 4 — 4-Bit Ripple Carry Adder | Exp 7 — 16:1 Structural MUX |
|---|---|---|
| ![Exp 1](media/exp1_gates_de2.jpg) | ![Exp 4](media/exp4_4bit_adder_de2.jpg) | ![Exp 7](media/exp7_mux16to1_de2.jpg) |
