# Lab 05: Single-Cycle MIPS Microprocessor Design Using Verilog (Experiments E1–E6)

> **Student:** Trần Thị Tâm Đoan (`EEEEIU22089`) · **Course:** Digital System Design Laboratory (`EE074IU`) · **Target FPGA:** Terasic DE10-Standard (Cyclone V SoC `5CSXFC6D6F31C6`)

---

## 1. Experiment Number and Title
- **Experiment:** Lab 05 (Experiments E1–E6)
- **Title:** Single-Cycle MIPS Microprocessor Design Using Verilog

## 2. Objectives
- Combine the Lab 4 datapath blocks with `maindec`, `aludec`, and `controller` to complete a working 32-bit single-cycle MIPS processor (`add, sub, and, or, slt, addi, lw, sw, beq, j`).
- Extend the instruction set in `exp6/` and verify assembly programs (`memfile.dat`, `fib.asm`) in simulation and on the Terasic DE10-Standard kit.

## 3. Design Specifications
- Single-cycle Harvard architecture: every instruction fetches, decodes, executes, accesses memory, and writes back within one rising clock edge.
- Hardware debug wrapper (`lab8_board.v` / `lab5_e*_top_de10.v`) supporting single-step or continuous run, register/memory inspection on `HEX`, and `PASS` flag when `Mem[84] == 7`.

## 4. Design Methodology
Built incrementally from decoder unit tests (`tb_maindec`, `tb_aludec`, `tb_controller`) to full processor integration (`tb_top`, `tb_top_manual`), cross-checked against golden execution traces (`*_trace.tv`), and synthesized for Cyclone V `5CSXFC6D6F31C6`.

## 5. Source Code Description
- [`src/rtl/`](src/rtl/) & [`src/exp6/`](src/exp6/): Complete single-cycle MIPS core (`mips.v`, `datapath.v`, `controller.v`, `maindec.v`, `aludec.v`, `immext.v`, memories, ALU, regfile).
- [`src/board/`](src/board/) & [`src/quartus_de10/`](src/quartus_de10/): DE10-Standard top wrappers (`lab5_e1_top_de10.v`–`lab5_e6_top_de10.v`), `lab8.sdc`, `lab5_de10.qpf`/`.qsf`.
- [`src/prog/`](src/prog/): 8 MIPS assembly benchmarks (`fib.asm`, `prog_b_alu.asm`, `prog_c_mem.asm`, `prog_d_branch.asm`, `memfile.dat`) and golden traces.
- [`testbench/`](testbench/): 15 unit and system testbenches (`tb_top.v`, `tb_top_manual.v`, `tb_controller.v`, etc.).
- [`report/Lab05_EEEEIU22089.pdf`](report/Lab05_EEEEIU22089.pdf): Formal Lab 5 report.

## 6. Simulation Procedure
```bash
cd Lab05
iverilog -g2005 -o sim_l5.vvp src/rtl/*.v testbench/tb_top_manual.v
(cd src/prog && vvp ../../sim_l5.vvp)
```

## 7. Simulation Results
- Full execution trace logged in [`simulation/sim_lab5_log.txt`](simulation/sim_lab5_log.txt) and waveform in [`simulation/wave_single_cycle_mips.png`](simulation/wave_single_cycle_mips.png).
- **Result:** `tb_top_manual.v` executes `memfile.dat` one instruction per clock and reports **`Wrote 7 to address 84 - compare with the expected value 7` (PASS)**.

![Single-Cycle MIPS Waveform](simulation/wave_single_cycle_mips.png)

## 8. Hardware Implementation Results
All 6 DE10-Standard bitstreams (`lab5_e1_de10.sof`–`lab5_e6_de10.sof`) compiled cleanly with `0` latches and are archived with board evidence in [`evidence/`](evidence/):

| Board Control Mapping | Single-Cycle MIPS Verified on DE10-Standard |
|---|---|
| ![Controls](evidence/de10_board_controls.png) | ![DE10](evidence/lab5_single_cycle_mips_de10.png) |

## 9. Problems Encountered and Solutions
- **Instruction memory path during synthesis:** Co-located `memfile.dat` and `fib.dat` directly inside `src/quartus_de10/` so Quartus `$readmemh` resolves cleanly on Windows/VMware without absolute paths.

## 10. Conclusion
The complete 32-bit single-cycle MIPS processor and `exp6` extensions passed all directed/trace simulations and ran live benchmarks on the Terasic DE10-Standard FPGA board.
