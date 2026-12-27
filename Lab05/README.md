# Lab 05: Single-Cycle MIPS Microprocessor Design Using Verilog (E1–E6)

> **Course:** Digital System Design Laboratory (`EE074IU`) · **Student:** Trần Thị Tâm Đoan (`EEEEIU22089`) · **Target Kit:** Terasic DE10-Standard (Cyclone V SoC `5CSXFC6D6F31C6`)

## Deliverables
- **Report:** [`Lab05_EEEEIU22089.pdf`](Lab05_EEEEIU22089.pdf) · [`Lab05_EEEEIU22089.docx`](Lab05_EEEEIU22089.docx)
- **HDL Source & Verification (`code/`):** 46 Verilog files across `rtl/`, `exp6/` (extended control/immediate unit), `board/` (`lab5_e1_top_de10.v`–`lab5_e6_top_de10.v`), `tb/`, `prog/` (8 MIPS assembly benchmarks including `fib.asm` & `memfile.dat`), and `quartus_de10/` (`lab5_de10.qpf`/`.qsf`).
- **Compiled Bitstreams (`bitstreams/`):** 6 DE10-Standard `.sof` files (`lab5_e1_de10.sof`–`lab5_e6_de10.sof`).

## Simulation Waveform & DE10-Standard Verification

| Single-Cycle MIPS Execution Waveform (`memfile.dat`) |
|---|
| ![Waveform](media/wave_single_cycle_mips.png) |

| Board Control & Display Map | Single-Cycle MIPS Running on DE10-Standard |
|---|---|
| ![Controls](media/de10_board_controls.png) | ![DE10](media/mips_single_cycle_de10.png) |
