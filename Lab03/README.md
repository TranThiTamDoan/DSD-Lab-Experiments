# Lab 03: Finite State Machines, Controller/Datapath, and Memories in FPGA Using Verilog and VHDL

> **Student:** Trần Thị Tâm Đoan (`EEEEIU22089`) · **Course:** Digital System Design Laboratory (`EE074IU`) · **Target FPGA:** Terasic DE10-Standard (Cyclone V SoC `5CSXFC6D6F31C6`)

---

## 1. Experiment Number and Title
- **Experiment:** Lab 03 (Exercises 1–5 + VHDL Moore FSM)
- **Title:** Finite State Machines, Controller/Datapath, and Memories in FPGA Using Verilog and VHDL

## 2. Objectives
- Eliminate button metastability and switch bounce using a 2-FF synchronizer and rising-edge detector.
- Compare Moore vs. Mealy overlapping `1011` sequence detectors in Verilog and implement the Moore detector in VHDL.
- Design a timed 6-state Traffic Light Controller FSM, a synchronous ROM message scroller, and a single-port RAM recorder/playback system.

## 3. Design Specifications
- **Ex 1:** 2-stage synchronizer + 1-clock edge pulse generator with event counter.
- **Ex 2:** Overlapping `1011` sequence detector (Verilog Moore & Mealy + VHDL `seq1011_moore_vhd.vhd`) displaying hit count and 8-bit shift history.
- **Ex 3:** 6-state Traffic Light Controller (NS Green 8s → NS Yellow 2s → All-Red 1s → EW Green 8s → EW Yellow 2s → All-Red 1s) with pedestrian shortening.
- **Ex 4:** 28-character ROM scroller with pause/resume across `HEX5..HEX0`.
- **Ex 5:** Single-port RAM recorder supporting record, play, append, full/empty status, and clear.

## 4. Design Methodology
Every FSM separates state register (`always @(posedge clk)`), next-state combinational logic, and output decoding (`always @(*)` with default assignments to prevent unintended latches), verified first via `tb_lab3_de10.v` and then synthesized across 6 dedicated Quartus projects.

## 5. Source Code Description
- [`src/`](src/): `lab3.v`, `seq1011_moore_vhd.vhd`, `pins_de10.qsf`, `lab3.sdc`, and 6 Quartus project pairs (`lab3_ex1`–`lab3_ex5`, `lab3_ex2_vhdl`).
- [`testbench/tb_lab3_de10.v`](testbench/tb_lab3_de10.v): Automated testbench verifying all 5 experiments.
- [`report/DSD_Lab3_EEEEIU22089.pdf`](report/DSD_Lab3_EEEEIU22089.pdf): Full laboratory report.

## 6. Simulation Procedure
```bash
cd Lab03
iverilog -g2005 -o sim_lab3.vvp src/lab3.v testbench/tb_lab3_de10.v
vvp sim_lab3.vvp
```

## 7. Simulation Results
- Full log recorded in [`simulation/sim_lab3_log.txt`](simulation/sim_lab3_log.txt).
- **Result:** **5/5 Verilog checks PASS** (`Ex1` single pulse, `Ex2` 3 overlapping hits & history `BB`, `Ex3` 6 traffic phases & pedestrian shortening, `Ex4` `HELLO` 28-char wrap, `Ex5` RAM record/play/append/full/clear/empty).

## 8. Hardware Implementation Results
All 6 Quartus projects compiled cleanly for Cyclone V `5CSXFC6D6F31C6` and were tested on the Terasic DE10-Standard board ([`evidence/`](evidence/)):

| Ex 1 — Synchronizer & Edge Detector | Ex 3 — 6-State Traffic Light FSM | Ex 5 — RAM Recorder |
|---|---|---|
| ![Ex 1](evidence/lab3_ex1_sync_edge_de10.jpg) | ![Ex 3](evidence/lab3_ex3_traffic_light_de10.jpg) | ![Ex 5](evidence/lab3_ex5_ram_recorder_de10.jpg) |

## 9. Problems Encountered and Solutions
- **Overlapping pattern detection (`1011011`):** In `Ex 2`, transitioning from state `S4` (`1011`) on input `0` directly back to `S2` (`10`) instead of `S0` preserves overlap so back-to-back patterns are never missed.
- **Mechanical button double-triggering:** Solved by combining a 2-FF synchronizer with debounced edge detection on `CLOCK_50`.

## 10. Conclusion
All five FSM, controller/datapath, ROM, and RAM experiments (including mixed-language VHDL Moore FSM) passed self-checking simulation and physical DE10-Standard hardware verification.
