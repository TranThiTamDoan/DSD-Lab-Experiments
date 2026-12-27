# Lab 06: Design of a Multicycle MIPS Microprocessor on an FPGA Kit (Exercises 0–12)

> **Student:** Trần Thị Tâm Đoan (`EEEEIU22089`) · **Course:** Digital System Design Laboratory (`EE074IU`) · **Target FPGA:** Terasic DE10-Standard (Cyclone V SoC `5CSXFC6D6F31C6`)

---

## 1. Experiment Number and Title
- **Experiment:** Lab 06 (Exercises 0–12, including `Ex 12` `bne` Extension)
- **Title:** Design of a Multicycle MIPS Microprocessor on an FPGA Kit

## 2. Objectives
- Refactor the single-cycle MIPS datapath into a resource-sharing **multicycle architecture** using a unified memory, shared ALU, and intermediate non-architectural registers (`IR`, `Data`, `A`, `B`, `ALUOut`).
- Implement the 12-state Moore FSM controller (`S0`–`S11`) and extend it with state **`S12`** (`ex12_bne/`) to support the `bne` instruction.
- Synthesize and verify 9 experiments (`Ex 0`–`Ex 5`, `Ex 9`, `Ex 11`, `Ex 12`) on the Terasic DE10-Standard FPGA board.

## 3. Design Specifications
- **Unified Memory (`mem.v`):** Multiplexed via `IorD` between instruction fetch (`PC`) and data load/store (`ALUOut`).
- **Moore FSM (`maindec.v`):** 3–5 clock cycles per instruction (`lw`: 5, `sw`/`R-type`/`addi`: 4, `beq`/`j`/`bne`: 3).
- **Ex 12 Extension (`src/ex12_bne/`):** Adds `bne` branch-not-equal state `S12` (`BranchNE` control) and backward loop benchmark verification.

## 4. Design Methodology
Assembled incrementally from individual building blocks (`mux4`, `flopenr`, `alu`, `regfile`, `mem`) through fetch/R-type/memory/branch datapath stages (`tb_dp_fetch` → `tb_dp_full`), Moore FSM verification (`tb_maindec`), full processor trace validation (`tb_top_manual`), and DE10-Standard synthesis across 9 portable Quartus projects.

## 5. Source Code Description
- [`src/src/`](src/src/): Core multicycle MIPS RTL (`mips.v`, `datapath.v`, `controller.v`, `maindec.v`, `aludec.v`, `alu.v`, `regfile.v`, `mem.v`, `flopenr.v`, `mux4.v`).
- [`src/ex12_bne/`](src/ex12_bne/): Extended `maindec_bne.v`, `controller_bne.v`, `mips_dbg_bne.v`, and `memfile.dat`.
- [`src/fpga_de10/`](src/fpga_de10/): `top_de10_standard.v`, `top_de10_standard_lab.v`, and 9 portable Quartus projects (`lab6_ex0_de10`–`lab6_ex12_de10`).
- [`testbench/`](testbench/): 22 unit, datapath, controller, and full-CPU testbenches.
- [`report/Lab06_EEEEIU22089.pdf`](report/Lab06_EEEEIU22089.pdf): Formal Lab 6 report.

## 6. Simulation Procedure
```bash
cd Lab06
iverilog -g2005 -o sim_l6.vvp src/src/*.v testbench/mips_monitor.v testbench/tb_top_manual.v
(cd src/prog/main && vvp ../../../sim_l6.vvp)
```

## 7. Simulation Results
- Full cycle-by-cycle FSM log saved in [`simulation/sim_lab6_log.txt`](simulation/sim_lab6_log.txt); key waveforms in [`simulation/`](simulation/).
- **Result:** **`Wrote 7 to address 84 after 62 cycles - expected value 7` (PASS)**; `Ex 12` `bne` loop passes cleanly.

| Complete Multicycle MIPS (`Mem[84] = 7`) | Ex 12 — Extended `bne` State `S12` Loop |
|---|---|
| ![Ex 10 Wave](simulation/wave_ex10_multicycle_mips.png) | ![Ex 12 Wave](simulation/wave_ex12_bne_extension.png) |

## 8. Hardware Implementation Results
All 9 DE10-Standard bitstreams compiled cleanly in Quartus Prime Lite `25.1std` with **0 inferred latches** ([`evidence/`](evidence/)):

| Project | Description | Logic Utilization (ALMs) | Total Registers | Block Memory Bits | Total Pins |
|---|---|---:|---:|---:|---:|
| `lab6_ex0_de10` | Board I/O Demo | `9 / 41,910` (`< 1%`) | `0` | `0` (`0%`) | `65 / 499` (`13%`) |
| `lab6_ex11_de10` | Full Multicycle MIPS (`S0`–`S11`) | `2,192 / 41,910` (`5%`) | `3,628` | `2,048` (`< 1%`) | `65 / 499` (`13%`) |

| Ex 0 — DE10-Standard Check | Ex 11 — Multicycle MIPS | Ex 12 — `bne` Extension on DE10 |
|---|---|---|
| ![Ex 0](evidence/lab6_ex0_de10.png) | ![Ex 11](evidence/lab6_ex11_multicycle_de10.png) | ![Ex 12](evidence/lab6_ex12_bne_de10.png) |

## 9. Problems Encountered and Solutions
- **Absolute Windows paths in `.qsf`:** Converted all 9 `.qsf` files to portable relative paths (`../`, `../../`) and co-located `memfile.dat` in `lab6_ex11_de10/` and `lab6_ex12_de10/`.
- **Branch-not-equal polarity (`Ex 12`):** Computed `PCEn = PCWrite | (Branch & Zero) | (BranchNE & ~Zero)` in `controller_bne.v` so `beq` and `bne` share ALU subtraction cleanly.

## 10. Conclusion
The multicycle MIPS processor and `Ex 12` `bne` extension achieved 100% agreement between Moore FSM simulation traces and physical DE10-Standard FPGA execution.
