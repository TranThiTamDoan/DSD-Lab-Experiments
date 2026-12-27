# Lab 06: Multicycle MIPS Microprocessor on DE10-Standard FPGA (Ex 0–12)

> **Course:** Digital System Design Laboratory (`EE074IU`) · **Student:** Trần Thị Tâm Đoan (`EEEEIU22089`) · **Target Kit:** Terasic DE10-Standard (Cyclone V SoC `5CSXFC6D6F31C6`)

## Deliverables
- **Report:** [`Lab06_EEEEIU22089.pdf`](Lab06_EEEEIU22089.pdf) · [`Lab06_EEEEIU22089.docx`](Lab06_EEEEIU22089.docx)
- **HDL Source & Verification (`code/`):** 64 Verilog files (`src/`, `ex12_bne/` custom `bne` state `S12` extension, `fpga/`, `fpga_de10/`, `tb/`, `prog/`), 9 ready-to-compile DE10-Standard Quartus projects (relative paths).
- **Compiled Bitstreams (`bitstreams/`):** 9 DE10-Standard `.sof` files (`lab6_ex0`, `ex1`–`ex5`, `ex9`, `ex11`, `ex12`).

## Representative Quartus Prime 25.1std Synthesis Metrics (`5CSXFC6D6F31C6`)

| Project | Description | Logic Utilization (ALMs) | Total Registers | Block Memory Bits | Total Pins |
|---|---|---:|---:|---:|---:|
| `lab6_ex0_de10` | Board I/O Demo | `9 / 41,910` (`< 1%`) | `0` | `0` (`0%`) | `65 / 499` (`13%`) |
| `lab6_ex11_de10` | Full Multicycle MIPS (`S0`–`S11`) | `2,192 / 41,910` (`5%`) | `3,628` | `2,048` (`< 1%`) | `65 / 499` (`13%`) |

## Simulation Waveforms & Hardware Photos

| Complete Multicycle MIPS (`Mem[84] = 7`) | Ex 12 Extended `bne` State `S12` Loop |
|---|---|
| ![Ex 10 Wave](media/wave_ex10_multicycle_mips.png) | ![Ex 12 Wave](media/wave_ex12_bne_extension.png) |

| Ex 0 — DE10-Standard Board Check | Ex 12 — Multicycle MIPS + `bne` on DE10-Standard |
|---|---|
| ![Ex 0](media/ex0_de10.png) | ![Ex 12](media/ex12_bne_de10.png) |
