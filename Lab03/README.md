# Lab 03: Finite State Machines, Controller/Datapath & Memories

> **Course:** Digital System Design Laboratory (`EE074IU`) · **Student:** Trần Thị Tâm Đoan (`EEEEIU22089`) · **Target Kit:** Terasic DE10-Standard (Cyclone V SoC `5CSXFC6D6F31C6`)

## Deliverables
- **Report:** [`DSD_Lab3_EEEEIU22089.pdf`](DSD_Lab3_EEEEIU22089.pdf) · [`DSD_Lab3_EEEEIU22089.docx`](DSD_Lab3_EEEEIU22089.docx)
- **HDL & Testbench:** `lab3.v`, `seq1011_moore_vhd.vhd` (VHDL Moore sequence detector), and `tb_lab3_de10.v`.
- **Quartus Projects:** 6 ready-to-compile projects (`lab3_ex1`–`lab3_ex5` + `lab3_ex2_vhdl`) with shared `pins_de10.qsf` and `lab3.sdc`.

## Experiments Implemented
1. **Ex 1:** Two-stage synchronizer and rising-edge detector.
2. **Ex 2:** Overlapping `1011` sequence detector implemented in both **Moore & Mealy Verilog** and **Moore VHDL** (`seq1011_moore_vhd.vhd`).
3. **Ex 3:** Timed 6-state Traffic Light Controller FSM (`NS`/`EW` green, yellow, all-red safety states).
4. **Ex 4:** Synchronous ROM message scroller across `HEX5..HEX0`.
5. **Ex 5:** Single-port RAM recorder & playback controller.

## Hardware Verification Photos on Terasic DE10-Standard

| Ex 1 — Synchronizer & Edge Detector | Ex 3 — 6-State Traffic Light FSM | Ex 5 — RAM Recorder |
|---|---|---|
| ![Ex 1](media/ex1_sync_edge_de10.jpg) | ![Ex 3](media/ex3_traffic_light_de10.jpg) | ![Ex 5](media/ex5_ram_recorder_de10.jpg) |
