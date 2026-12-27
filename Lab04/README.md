# Lab 04: Basic Building Blocks of the Single-Cycle MIPS Microprocessor (E1–E10)

> **Course:** Digital System Design Laboratory (`EE074IU`) · **Student:** Trần Thị Tâm Đoan (`EEEEIU22089`) · **Target Kit:** Terasic DE10-Standard (Cyclone V SoC `5CSXFC6D6F31C6`)

## Deliverables
- **Report:** [`Lab04_EEEEIU22089.pdf`](Lab04_EEEEIU22089.pdf) · [`Lab04_EEEEIU22089.docx`](Lab04_EEEEIU22089.docx)
- **HDL Source & Verification (`code/`):** 47 Verilog files across `rtl/` (13 building blocks), `board/` (DE2-115 + DE10-Standard wrappers for E1–E10), `tb/` (unit testbenches + `alu.tv`), `prog/` (`mipsasm.py` & `lab4_prog.asm`), and `quartus_de10/` (`lab4_de10.qpf`/`.qsf` with relative paths).
- **Compiled Bitstreams (`bitstreams/`):** 10 DE10-Standard `.sof` files (`lab4_e1_de10.sof`–`lab4_e10_de10.sof`).

## Architecture & Hardware Verification

| MIPS Single-Cycle Blocks (E1–E10) | E1 — `flopenr` on DE10-Standard | E10 — R-Type Datapath on DE10-Standard |
|---|---|---|
| ![MIPS Blocks](media/mips_single_cycle_blocks.png) | ![E1](media/e1_flopenr_de10.png) | ![E10](media/e10_rtype_dp_de10.png) |
