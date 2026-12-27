# Lab 02: Arithmetic, Display, and Sequential Building Blocks in FPGA Using Verilog and VHDL

> **Student:** Trần Thị Tâm Đoan (`EEEEIU22089`) · **Course:** Digital System Design Laboratory (`EE074IU`) · **Target FPGA:** Terasic DE10-Standard (Cyclone V SoC `5CSXFC6D6F31C6`)

---

## 1. Experiment Number and Title
- **Experiment:** Lab 02 (Exercises 1–6)
- **Title:** Arithmetic, Display, and Sequential Building Blocks in FPGA Using Verilog and VHDL

## 2. Objectives
- Implement an active-low hexadecimal 7-segment display decoder with blanking control displaying personalized student ID digits (`2289`).
- Design a 4-bit ALU supporting 8 operations with `Z, C, V, N` status flags.
- Contrast level-sensitive latches against edge-triggered flip-flops, design clock-enable dividers for a stopwatch, build shift registers/LFSRs, and integrate a mixed Verilog/VHDL module (`bcd_counter_vhd.vhd`).

## 3. Design Specifications
- **Ex 1:** Active-low `hex7seg` displaying student ID `2289` on `HEX5..HEX2` and switch input on `HEX1..HEX0` with `SW[9]` blanking.
- **Ex 2:** 4-bit `alu4` (`ADD, SUB, AND, OR, XOR, NOT, SHL, SHR`) with Zero (`Z`), Carry (`C`), Signed Overflow (`V`), and Negative (`N`) flags.
- **Ex 3–Ex 5:** Storage elements, 50 MHz → 1 Hz/10 Hz clock-enable stopwatch, shift register, and 8-bit LFSR.
- **Ex 6:** Mixed-language stopwatch instantiating VHDL `bcd_counter_vhd` inside Verilog top-level.

## 4. Design Methodology
All modules use synchronous single-clock design (`CLOCK_50`) with clock-enable pulses instead of gated clocks, adapted to the Terasic DE10-Standard 6-digit `HEX5..HEX0` and 10-switch layout via `de10_tops.v` and `lab2_de10.qsf`.

## 5. Source Code Description
- [`src/`](src/): `lab2_ex1.v`–`lab2_ex6.v`, `de10_tops.v`, `bcd_counter_vhd.vhd`, `lab2_de10.qpf`, `lab2_de10.qsf`, `lab2.sdc`.
- [`testbench/tb_lab2.v`](testbench/tb_lab2.v): Exhaustive verification of `hex7seg` (16 digits) and `alu4` (all 2,048 input/opcode vectors).
- [`report/DSD_Lab2_Report_EEEEIU22089.pdf`](report/DSD_Lab2_Report_EEEEIU22089.pdf): Full laboratory report.

## 6. Simulation Procedure
```bash
cd Lab02
iverilog -g2005 -o sim_lab2.vvp src/lab2_ex1.v src/lab2_ex2.v testbench/tb_lab2.v
vvp sim_lab2.vvp
```

## 7. Simulation Results
- Logs stored in [`simulation/sim_lab2_log.txt`](simulation/sim_lab2_log.txt) and [`simulation/VALIDATION.txt`](simulation/VALIDATION.txt).
- **Result:** `tb_lab2.v` **PASSES 2,064/2,064 vectors (`0` errors)** covering all 16 hex patterns and all 2,048 ALU operations with `Z, C, V, N` flags.

## 8. Hardware Implementation Results
All 6 experiments compiled cleanly in Quartus Prime Lite `25.1std` on Cyclone V `5CSXFC6D6F31C6` and were verified on the physical Terasic DE10-Standard kit ([`evidence/`](evidence/)):

| Ex 1 — 7-Seg ID `2289` | Ex 3 — Latches & Flip-Flops | Ex 6 — Mixed Verilog/VHDL Stopwatch |
|---|---|---|
| ![Ex 1](evidence/lab2_ex1_7seg_id2289_de10.jpg) | ![Ex 3](evidence/lab2_ex3_sequential_de10.jpg) | ![Ex 6](evidence/lab2_ex6_mixed_vhdl_stopwatch_de10.jpg) |

## 9. Problems Encountered and Solutions
- **DE2-115 to DE10-Standard adaptation:** Reduced 8-digit/18-switch DE2-115 bindings to 6-digit (`HEX5..HEX0`) and 10-switch (`SW[9:0]`) DE10-Standard wrappers inside `de10_tops.v`.
- **BCD ripple carry gating:** Gated carry outputs with the upstream enable pulse so higher stopwatch digits increment strictly on single-cycle `1 Hz` ticks.

## 10. Conclusion
All six arithmetic, display, sequential, and mixed Verilog/VHDL building blocks were verified in simulation and demonstrated live on the Terasic DE10-Standard FPGA board.
