<div align="center">

<img src="./assets/vsuart_logo.png" width="350" alt="VSUART Logo"/>

# VSUART

### Vietnamese Systemware UART IP

A reusable UART IP and UVM verification environment developed by VS Team

<br>

![SystemVerilog](https://img.shields.io/badge/SystemVerilog-8A2BE2?style=for-the-badge)
![Bash](https://img.shields.io/badge/Verilog-4EAA25?style=for-the-badge&logoColor=white)
![UVM](https://img.shields.io/badge/UVM-FF6F00?style=for-the-badge)
![SVA](https://img.shields.io/badge/SVA-1E90FF?style=for-the-badge)

<br>

![UART](https://img.shields.io/badge/UART-Verified-success?style=for-the-badge)
![APB](https://img.shields.io/badge/APB_Slave-Supported-success?style=for-the-badge)
![RAL](https://img.shields.io/badge/UVM--RAL-Supported-orange?style=for-the-badge)
![Regression](https://img.shields.io/badge/Regression-Passing-brightgreen?style=for-the-badge)
![Coverage](https://img.shields.io/badge/Functional_Coverage-100%25-brightgreen?style=for-the-badge)
![PDK](https://img.shields.io/badge/PDK-SkyWater_130nm-008080?style=for-the-badge)
![Synthesis](https://img.shields.io/badge/Synthesis-Yosys-008080?style=for-the-badge)
![Pre-STA](https://img.shields.io/badge/Pre--STA-OpenSTA-008080?style=for-the-badge)

</div>

---

# 📖 Overview (T.B.D)

VSUART is a configurable UART IP developed in SystemVerilog and verified using the UVM methodology.

The project contains:

- UART RTL Design
- APB Slave Register Interface
- UVM Testbench
- UVM Register Model (RAL)
- Assertion-Based Verification (SVA)
- Functional Coverage
- Automated Regression Flow
- ASIC Synthesis (Yosys with `sky130_fd_sc_hs`) & Pre-STA Estimation (OpenSTA)

## RTL Features (T.B.D)
- Configurable Baudrate Divider
- UART TX/RX Engine
- Interrupt Generation
- APB Slave Interface
- Configurable Data Width
- Parity Support
- FIFO Support

add architechture diagram here
---
## Verification Features (T.B.D)

- APB Agent
- UART Agent
- UVM Scoreboard
- UVM Register Model
- Assertions (SVA)
- Functional Coverage
- Regression Automation

add testbench architechture diagram here
---

# 📁 Project Structure

```text
VSUART
├── 0_rtl
│   ├── common
│   │   ├── asc_fifo
│   │   ├── bit_cnt.v
│   │   ├── cdc_unit_hs.v
│   │   ├── cdc_unit.v
│   │   ├── edge_det.v
│   │   ├── r1c_reg.v
│   │   ├── w1c_reg.v
│   │   └── wr_reg.v
│   ├── vsuart_apb_slv.v
│   ├── vsuart_define.v
│   ├── vsuart_ifs.v
│   ├── vsuart_reg.v
│   ├── vsuart_rx_brg.v
│   ├── vsuart_rx_checker.v
│   ├── vsuart_rx_ctrl.v
│   ├── vsuart_rx_fifo.v
│   ├── vsuart_rx_s2p_shifter.v
│   ├── vsuart_rx_start.v
│   ├── vsuart_rx.v
│   ├── vsuart_sync_a2u.v
│   ├── vsuart_sync_u2a.v
│   ├── vsuart_tx_brg.v
│   ├── vsuart_tx_ctrl.v
│   ├── vsuart_tx_gen.v
│   ├── vsuart_tx_p2s_shifter.v
│   ├── vsuart_tx_parity.v
│   ├── vsuart_tx.v
│   └── vsuart.v
├── 1_tb
│   ├── sva
│   │   ├── sva_if.sv
│   │   ├── vsuart_reset_checker.sv
│   │   └── vsuart_tx_checker.sv
│   ├── tb_vsuart.sv
│   └── uvm
│       ├── env
│       ├── seq
│       └── test
├── 2_script
│   ├── regress.sh
│   ├── run.sh
│   ├── src_file.f
│   └── tb_file.f
├── 3_third_party
│   └── VLSI_COMMON
├── 4_synth_sta
│   ├── abc_hs.constr
│   ├── synth.sh
│   ├── vsuart_gate_hs_FF.v
│   ├── vsuart_gate_hs_SS.v
│   ├── vsuart_gate_hs_TT.v
│   ├── vsuart_sta.sdc
│   └── yosys_syn.tcl
├── assets
│   └── vsuart_logo.png
├── .gitignore
├── .gitmodules
└── README.md
```

### 0_rtl/
RTL of the UART IP: top level (`vsuart.v`), APB slave, register block, TX/RX paths, and APB/UART clock-domain synchronizers.
`common/` holds reusable blocks (async FIFO, CDC units, W1C/R1C registers, edge detector, bit counter).

### 1_tb/
Testbench top (`tb_vsuart.sv`) and verification environment.
- `sva/`: SystemVerilog assertion checkers (reset, TX).
- `uvm/env/`: UVM environments (APB master, UART, clock/reset, interrupt, RAL, top-level VSUART env).
- `uvm/seq/`: APB, UART, reset, and test sequences.
- `uvm/test/`: UVM tests.

### 2_script/
Simulation scripts: `run.sh` (compile/simulate a single test with VCS or Xcelium), `regress.sh` (run the full regression), and the `src_file.f`/`tb_file.f` filelists.

### 3_third_party/
`VLSI_COMMON` git submodule.

### 4_synth_sta/
Yosys synthesis script (`sky130_fd_sc_hs`), SDC constraints, pre-STA estimation scripts (`synth.sh`), and the gate-level netlists for the TT/SS/FF corners.

### assets/
Vietnamese Systemware team logo.

---

# 🚀 Quick Start

## Prerequisites

| Flow | Tool |
|------|------|
| Simulation | Synopsys VCS (default) or Cadence Xcelium, with UVM 1.2 |
| Lint check | Verilator |
| Synthesis | Yosys (with SkyWater `sky130B` PDK) |
| Pre-STA estimation | OpenSTA |

## Simulation

All simulation commands run from `2_script/`:

```bash
cd 2_script
./run.sh -h                                  # show all options
```

| Option | Description |
|--------|-------------|
| `-vcs` / `-xrun` | Select simulator (default: VCS) |
| `-c` / `-s` | Compile only / simulate only (default: both) |
| `-w` | Dump waveform (`wave.vpd` for VCS, `waves.shm` for Xcelium) |
| `-cov` | Enable functional coverage (Xcelium) |
| `-seed <value>` | Fix the random seed (default: random) |
| `-verb <value>` | UVM verbosity (default: `UVM_LOW`) |
| `-gen` | Regenerate `src_file.f` and `tb_file.f`, then exit |

The test name is the last argument.

### Run a single test

```bash
./run.sh vsuart_tx_basic_test                # VCS
./run.sh -xrun vsuart_tx_basic_test          # Xcelium
```

### Compile once, then run several tests

```bash
./run.sh -c
./run.sh -s vsuart_tx_basic_test
./run.sh -s vsuart_rx_basic_test
```

### Rerun with waveform and a fixed seed

```bash
./run.sh -w -seed 12345 vsuart_rx_frame_formats_test
```

Logs are written to `2_script/log/<test>_<seed>.log`.
### Run regression

```bash
./regress.sh                                 # VCS
./regress.sh -xrun                           # Xcelium
```

Every test in `1_tb/uvm/test/` (except `base_test`) runs once with a random seed. A test fails if its log has any `UVM_ERROR`/`UVM_FATAL` or the simulator exits with an error. Results are saved to `2_script/regression/summary.tsv`, and each test log is copied into `2_script/regression/`.

## Lint

```bash
cd 2_script
verilator -Wall --lint-only -f src_file.f
```

## Synthesis and pre-STA Estimation

Run from `4_synth_sta/` with `PDK_ROOT` set (targeting `sky130B` / `sky130_fd_sc_hs`):

```bash
cd 4_synth_sta
./synth.sh                                   # run Yosys synthesis, OpenSTA pre-STA estimation, and print summary
```

---
# 📊 Test Results (T.B.D)

## 🧪 Supported Tests (T.B.D)
[pass]: https://img.shields.io/badge/PASS-brightgreen
[fail]: https://img.shields.io/badge/FAIL-red

| Test Name |  Purpose | Status |
|------------|--|--------|
| `uart_reset_test` | Verify DUT reset behavior and default register values. | ![][pass] |
| `uart_tx_test` | Verify UART transmission path functionality. | ![][fail] |
| `uart_rx_test` | Verify UART reception path functionality. | ![][pass] |
| `uart_interrupt_test` | Verify interrupt generation and clearing mechanism. | ![][fail] |
| `uart_fifo_test` | Verify TX/RX FIFO functionality, overflow and underflow scenarios. | ![][fail] |
| `uart_parity_test` | Verify parity generation and parity error detection. |![][fail] |
| `uart_random_test` | Randomized verification covering multiple UART configurations and corner cases. |![][pass] |
## Coverage Summary (T.B.D)

| Coverage Type | Result |
|---------------|---------|
| Functional Coverage | 100% |
| Register Coverage | 100% |
| Assertion Coverage | PASS |

## Regression Summary (T.B.D)

```text
Total Tests : XX
Passed      : XX
Failed      : 0

Pass Rate   : 100%
```

## Synthesis and pre-STA Estimation Results

Synthesized with Yosys using SkyWater `sky130_fd_sc_hs` (`FIFO_DEPTH = 128`) and evaluated with OpenSTA (`SYS_CYCLE = 7 ns`, `APB_CYCLE = 7.8 ns`):

```
Name                                |      Area (um2) |  Violated count
--------------------------------------------------------------------------
vsuart_gate_hs_TT.v                 |   146157.696000 |               0
vsuart_gate_hs_SS.v                 |   146130.523200 |               0
vsuart_gate_hs_FF.v                 |   145917.936000 |               0
--------------------------------------------------------------------------
```

---
# 💬 Feedback

Contributions, bug reports, and feature requests are welcome!

If you encounter any issues or have questions about the RTL, UVM testbench, or synthesis/pre-STA flow, please open a **GitHub Issue** and include:

- **Flow / Test name** (e.g., `vsuart_tx_basic_test` or `4_synth_sta/synth.sh`)
- **Tool & version** (VCS / Xcelium / Verilator / Yosys / OpenSTA)
- **Log file** (from `2_script/log/` or `4_synth_sta/`)
- **Waveform** (if applicable)
- **Steps to reproduce**

---
# 📜 License

This project is licensed under the **MIT License** — see [LICENSE](./LICENSE) for details.
