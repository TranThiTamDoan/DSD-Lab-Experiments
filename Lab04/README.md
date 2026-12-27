# Lab 04: Basic Building Blocks of the Single-Cycle MIPS Microprocessor (Experiments E1–E10)

> **Student:** Trần Thị Tâm Đoan (`EEEEIU22089`) · **Course:** Digital System Design Laboratory (`EE074IU`) · **Target FPGA:** Terasic DE10-Standard (Cyclone V SoC `5CSXFC6D6F31C6`)

---

## 1. Experiment Number and Title
- **Experiment:** Lab 04 (Experiments E1–E10)
- **Title:** Basic Building Blocks of the Single-Cycle MIPS Microprocessor

## 2. Objectives
- Design, simulate, and synthesize all ten core 32-bit datapath building blocks required for a single-cycle MIPS processor (`flopenr`, `adder`, `pc_inc`, `imem`, `fetch`, `signext`/`sl2`, `regfile`, `alu`, `dmem`, and `rtype_dp`).
- Verify every block both with unit testbenches in Icarus Verilog and interactively on the Terasic DE10-Standard FPGA kit.

## 3. Design Specifications
- **E1–E3:** 32-bit resettable clock-enabled register (`flopenr`), 32-bit ripple/carry-chain `adder`, and `pc_inc` (`PC + 4`).
- **E4–E5:** 64-word instruction ROM (`imem` loaded via `$readmemh("lab4_prog.dat")`) and integrated `fetch` unit.
- **E6–E9:** `signext` + `sl2` branch offset unit, 32×32 dual-read/single-write `regfile` (`$0 = 0`), 32-bit `alu`, and 64-word `dmem`.
- **E10:** Integrated R-type datapath (`rtype_dp`) connecting `regfile` and `alu`.

## 4. Design Methodology
Each RTL module in `src/rtl/` was first verified against its dedicated unit testbench in `testbench/`, then mapped to DE10-Standard switches, keys, LEDs, and 6-digit HEX displays via `src/board/lab4_e*_top_de10.v` and compiled in Quartus Prime Lite `25.1std` with portable relative paths.

## 5. Source Code Description
- [`src/rtl/`](src/rtl/): 13 Verilog RTL modules (`adder.v`, `alu.v`, `dmem.v`, `fetch.v`, `flopenr.v`, `flopr.v`, `imem.v`, `mux2.v`, `pc_inc.v`, `regfile.v`, `rtype_dp.v`, `signext.v`, `sl2.v`).
- [`src/board/`](src/board/) & [`src/quartus_de10/`](src/quartus_de10/): DE10-Standard wrappers (`lab4_e1_top_de10.v`–`lab4_e10_top_de10.v`), `lab4.sdc`, `lab4_de10.qpf`/`.qsf`.
- [`src/prog/`](src/prog/): `mipsasm.py`, `lab4_prog.asm`, `lab4_prog.dat`.
- [`testbench/`](testbench/): 12 unit & board testbenches (`tb_adder.v`, `tb_alu.v`, `tb_regfile.v`, `tb_dmem.v`, `tb_fetch.v`, `tb_rtype_dp.v`, etc.) + `alu.tv`.
- [`report/Lab04_EEEEIU22089.pdf`](report/Lab04_EEEEIU22089.pdf): Formal Lab 4 report.

## 6. Simulation Procedure
```bash
cd Lab04
iverilog -g2005 -o sim_l4.vvp src/rtl/*.v testbench/tb_regfile.v && vvp sim_l4.vvp
iverilog -g2005 -o sim_alu.vvp src/rtl/*.v testbench/tb_alu.v && (cd testbench && vvp ../sim_alu.vvp)
```

## 7. Simulation Results
- Verified log saved in [`simulation/sim_lab4_log.txt`](simulation/sim_lab4_log.txt).
- **Result:** `adder` (`1,004` tests), `alu` (`16` vectors), `dmem`, `flopr/flopenr`, `mux2` (`512` tests), `regfile`, `signext/sl2`, and `fetch` all **PASS (`0` errors)**.

## 8. Hardware Implementation Results
All 10 DE10-Standard bitstreams (`lab4_e1_de10.sof`–`lab4_e10_de10.sof`) compiled cleanly with **0 inferred latches** in Quartus Prime Lite `25.1std` and are stored with board photos in [`evidence/`](evidence/):

| MIPS Datapath Blocks (E1–E10) | E1 — `flopenr` on DE10-Standard | E10 — R-Type Datapath on DE10-Standard |
|---|---|---|
| ![Blocks](evidence/mips_single_cycle_blocks.png) | ![E1](evidence/lab4_e1_flopenr_de10.png) | ![E10](evidence/lab4_e10_rtype_dp_de10.png) |

## 9. Problems Encountered and Solutions
- **Gated clock vs. synchronous clock enable:** Drove all sequential registers directly from `CLOCK_50` and routed debounced `KEY[0]` as a 1-cycle `en` pulse (`key_pulse`) to guarantee clean TimeQuest timing closure.
- **DE10-Standard switch limitation (10 vs. 18 switches):** Multiplexed high/low operand fields and register selection cleanly via `lab4_board_de10.v`.

## 10. Conclusion
All ten foundational microprocessor building blocks were thoroughly verified in Icarus Verilog simulation and validated on physical Cyclone V FPGA hardware with zero latches.
