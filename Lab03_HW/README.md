# Lab 03 Homework: Gate-Level Design and Simulation of Combinational & Sequential Circuits (A1–G2)

> **Student:** Trần Thị Tâm Đoan (`EEEEIU22089`) · **Course:** Digital System Design Laboratory (`EE074IU`) · **Reference:** J. Cavanagh, *Computer Arithmetic and Verilog HDL Fundamentals*

---

## 1. Experiment Number and Title
- **Experiment:** Lab 03 Homework (53 Exercises: Groups A1–G2)
- **Title:** Gate-Level Design and Simulation of Basic Combinational and Sequential Circuits in Verilog

## 2. Objectives
- Practice strict structural/gate-level Verilog design across 7 topic groups: basic gates & universal logic (`A`), arithmetic circuits (`B`), mux/demux/decoders/encoders/ALU (`C`), latches & flip-flops (`D`), counters & shift registers (`E`), finite state machines (`F`), and memory/datapath blocks (`G`).
- Validate every circuit automatically against 58 supplied self-checking testbenches using Icarus Verilog.

## 3. Design Specifications
All 53 exercises (`A1`–`G2`) adhere strictly to port interfaces defined in `DSD_Lab3_HW_EEEEIU22089/compile_lists.txt` and pass automated vector checks with zero mismatches.

## 4. Design Methodology
Each module in `DSD_Lab3_HW_EEEEIU22089/design/` was built using Verilog gate primitives and hierarchical structural instantiation, then batch-verified via `run.sh`.

## 5. Source Code Description
- `DSD_Lab3_HW_EEEEIU22089/design/`: 54 structural Verilog design files (`A1_gates3.v` through `G2_*`).
- `DSD_Lab3_HW_EEEEIU22089/tb/`: 58 self-checking Verilog testbenches.
- `DSD_Lab3_HW_EEEEIU22089/run.sh`: Automated regression script.
- `DSD_Lab3_HW_Report_EEEEIU22089.pdf`: Complete homework report.

## 6. Simulation Procedure
```bash
cd Lab03_HW/DSD_Lab3_HW_EEEEIU22089
bash run.sh
```

## 7. Simulation Results
- **58/58** testbenches **PASS** with `0` errors under Icarus Verilog.

## 8. Hardware Implementation Results
Simulation-focused gate-level verification assignment (no separate FPGA bitstream required).

## 9. Problems Encountered and Solutions
- **Latch vs. master-slave flip-flop timing glitches:** Resolved using clean structural cross-coupled NAND/NOR feedback and non-overlapping clock phases in Group D designs.

## 10. Conclusion
All 53 structural gate-level exercises (`A1`–`G2`) were implemented and verified 100% (`58/58` testbenches passing).
