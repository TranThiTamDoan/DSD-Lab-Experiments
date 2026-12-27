# Lab 02: Arithmetic, Display & Sequential Building Blocks (Verilog & VHDL)

> **Course:** Digital System Design Laboratory (`EE074IU`) · **Student:** Trần Thị Tâm Đoan (`EEEEIU22089`) · **Target Kit:** Terasic DE10-Standard (Cyclone V SoC `5CSXFC6D6F31C6`)

## Deliverables
- **Report:** [`DSD_Lab2_Report_EEEEIU22089.pdf`](DSD_Lab2_Report_EEEEIU22089.pdf) · [`DSD_Lab2_Report_EEEEIU22089.docx`](DSD_Lab2_Report_EEEEIU22089.docx)
- **HDL Source Files:** 7 Verilog files (`lab2_ex1.v`–`lab2_ex6.v`, `de10_tops.v`), 1 VHDL module (`bcd_counter_vhd.vhd`) for mixed-language stopwatch integration.
- **Quartus Project:** `lab2_de10.qpf`, `lab2_de10.qsf`, `lab2.sdc`, and `VALIDATION.txt`.

## Scope & Hardware Highlights
- **Ex 1:** Active-low hexadecimal 7-segment decoder displaying personalized student ID digits **`2289`** with blanking control.
- **Ex 2:** 4-bit Arithmetic Logic Unit with `N`, `V`, `C`, `Z` status flags.
- **Ex 3:** Latches and edge-triggered flip-flops with synchronous/asynchronous controls.
- **Ex 4:** Clock-enable divider (50 MHz → 1 Hz / 10 Hz) and stopwatch counter.
- **Ex 5:** Shift registers and Linear Feedback Shift Register (LFSR) pseudo-random generator.
- **Ex 6:** Mixed-language Verilog + VHDL (`bcd_counter_vhd.vhd`) stopwatch verified on DE10-Standard.

## Hardware Verification Photos on Terasic DE10-Standard

| Ex 1 — 7-Segment Display (`2289`) | Ex 3 — Sequential Elements | Ex 6 — Mixed Verilog/VHDL Stopwatch |
|---|---|---|
| ![Ex 1](media/ex1_7seg_id2289_de10.jpg) | ![Ex 3](media/ex3_sequential_de10.jpg) | ![Ex 6](media/ex6_mixed_stopwatch_de10.jpg) |
