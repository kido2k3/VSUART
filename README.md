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

- 🔧 **UART RTL Design :** 
Full-duplex 16550-compatible UART core supporting dual clock domains (System clock and PCLK) with Cross domain clock synchronization. Features configurable 8/9-bit data, even/odd/no parity, 1/2 stop bits, $4\times$/$16\times$ oversampling, parameterized TX/RX FIFOs up to 128 entries, error detection, and three interrupt outputs.

- 🔌 **APB Slave Register Interface :** 
AMBA APB4 slave interface supporting 32-bit accesses, byte strobes (PSTRB), and continuous FIFO read/write bursts at 0xFFFF. Manages control/status registers (RW, RO, W1C, R1C) and asserts PSLVERR on empty RX FIFO reads or illegal writes while enabled.

- 🧪 **UVM Testbench :** 
Modular UVM verification environment featuring APB4 and UART serial agents, virtual sequencer, and a reference scoreboard. Supports full-duplex traffic, error injection (parity, framing, overflow), asynchronous resets, and end-to-end data integrity and interrupt checking across clock domains. (See more in Test_env.xlsx)

- 🗂️ **UVM Register Model (RAL) :** 
Explicitly predicted UVM RAL layer modeling 6 VSUART CSRs RW, RO, RC, W1C (see more in VSUART_FunctionalSpec.docx) with byte-lane (PSTRB) support and automatic mirror reset on rst_n release.(See more in Test_env.xlsx)

- 🛡️ **Assertion-Based Verification (SVA) :** 
SystemVerilog Assertions bound to RTL to verify reset states, serial frame timing, and baud rate accuracy in real time.

- 📊 **Functional Coverage :** 
Predictor-sampled UVM register coverage  integrated into RAL block and individual register classes, tracking valid byte-lane reads/writes, status flags, and interrupt cross-coverage.

- ⚙️ **Automated Regression Flow :** 
 supporting VCS and Xcelium . Automatically discovers and runs all UVM tests with random seeds and summarize and exports into a file.

 - 🛠️ **ASIC Synthesis :**  (Yosys with `sky130_fd_sc_hs`) & Pre-STA Estimation (OpenSTA)

---
## RTL Features

- **Configurable Baudrate Divider :** 
  16-bit baud rate divisor with programmable `16x` or `4x` oversampling, supporting a wide range of baud rates derived from the system clock (40–200 MHz).
- **UART TX/RX Engine :**
  Dual-clock architecture with integrated clock domain crossing (CDC), start-bit edge detection, programmable `1` or `2` stop bits, and framing error detection.
- **Interrupt Generation :**
  Three active-high interrupt lines (TX, RX, and error) with individual enable masks, write-1-to-clear (`W1C`) status flags, and configurable TX/RX trigger modes.
- **APB Slave Interface :**
  AMBA APB4 slave interface (up to 72 MHz) supporting byte-lane strobes (`PSTRB`), continuous FIFO read/write bursts, and slave error (`PSLVERR`) protection on illegal accesses.
- **Configurable Data Width :**
  Supports `8-bit` and `9-bit` serial character frame formats.
- **Parity Support :**
  Hardware parity generation (TX) and checking (RX) supporting even, odd, or no parity modes, with automatic parity error flagging.
- **FIFO Support :**
  Parameterizable asynchronous TX and RX FIFOs (depths up to 128) bridging the bus and core clock domains, featuring empty, full, data-available, and RX overflow status indicators.

<img src="./assets/vsuart_achitect.png" width="350" alt="VSUART Logo"/>

---
## Verification Features (T.B.D)

- **APB Agent :**
  Active UVM master agent driving single and back-to-back APB4 transfers with byte-strobe (`PSTRB`) support and continuous FIFO accesses, capturing `PSLVERR` responses, and broadcasting transactions via a TLM analysis port.
- **UART Agent :**
  Configurable serial agent tracking dynamic frame formats (`8/9-bit` data, parity, `1/2` stop bits, and baud rate), driving RX stimulus, and monitoring TX serial frames.
- **UVM Scoreboard :**
  Full-duplex end-to-end checker collecting TLM transactions from the APB, UART, clock/reset, and interrupt agents alongside the register mirror to verify TX/RX data integrity, FIFO behavior, error flags, and interrupt handling.
- **UVM Register Model :**
  Explicit-prediction UVM RAL model with a byte-enable-aware APB adapter, register predictor, live configuration tracking for the scoreboard, and automatic hardware reset synchronization.
- **Assertions (SVA) :**
  Bound SystemVerilog Assertion checkers verifying register and output pin power-on reset (POR) values, unknown-free (`X/Z`) serial transmission, bit-edge alignment, and baud rate accuracy within tolerance.
- **Functional Coverage :**
  Predictor-sampled UVM coverage tracking register address-by-direction cross bins as well as byte-enable-filtered configuration fields, status bits, and `W1C` interrupt cross bins across all control and status registers.
- **Regression Automation :**
  Automated Bash regression flow supporting commercial simulators (VCS and Xcelium) to execute test suites with random seeds, parse UVM severity logs (`UVM_ERROR`/`UVM_FATAL`), and generate summary reports.

<img src="./assets/vsuart_tb_env.png" width="350" alt="VSUART Logo"/>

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

| Test Name | Purpose | Status |
|---|---|---|
| `vsuart_apb_reset_test` | Verify APB slave recovery after PRESETn, including PRESETn in the middle of an APB transfer. | ![][pass] |
| `vsuart_brg_boundary_140m_test` | Verify baud rate generation at the BRG limits (BRG=1, BRG=65535) and with the illegal value BRG=0 at 140 MHz sys_clk. | ![][pass] |
| `vsuart_brg_boundary_test` | Verify baud rate generation at the BRG limits (BRG=1, BRG=65535) and with the illegal value BRG=0. | ![][pass] |
| `vsuart_brg_range_140m_test` | Verify TX baud rate for the standard baud rates in 16x (BSEL=0) and 4x (BSEL=1) oversampling at 140 MHz sys_clk. | ![][pass] |
| `vsuart_brg_range_test` | Verify TX baud rate for the standard baud rates in 16x (BSEL=0) and 4x (BSEL=1) oversampling. | ![][pass] |
| `vsuart_clock_cdc_40m_39m_test` | Verify TX and RX data transfer between PCLK (39 MHz) and sys_clk (40 MHz) domains (minimum sys_clk, PCLK just below sys_clk). | ![][pass] |
| `vsuart_clock_cdc_140m_10m_test` | Verify TX and RX data transfer between PCLK (10 MHz) and sys_clk (140 MHz) domains (large sys_clk/PCLK ratio). | ![][pass] |
| `vsuart_clock_cdc_140m_100m_test` | Verify TX and RX data transfer between PCLK (100 MHz) and sys_clk (140 MHz) domains (maximum sys_clk, maximum PCLK). | ![][pass] |
| `vsuart_clock_cdc_base_test` | Verify TX and RX data transfer between PCLK (72 MHz) and sys_clk (112 MHz) domains under default setup clocks. | ![][pass] |
| `vsuart_csr_rw_access_test` | Verify register write/read-back with byte strobes, back-to-back APB transfers, RO and reserved bits. | ![][pass] | |
| `vsuart_full_duplex_test` | Verify simultaneous transmission and reception with independent data streams. | ![][pass] |
| `vsuart_irq_w1c_clear_test` | Verify write-1-to-clear of IFS bits and de-assertion of the interrupt pins. | ![][pass] |
| `vsuart_pslverr_locked_write_test` | Verify PSLVERR when protected registers are written while UART is enabled. | ![][pass] |
| `vsuart_reset_value_test` | Verify register reset values after power-on reset and after rst_n assertion during operation. | ![][pass] |
| `vsuart_rx_basic_test` | Verify reception on rx, RX FIFO read via APB and back-to-back reception. | ![][pass] |
| `vsuart_rx_baud_mismatch_test` | Verify reception with +-2% baud rate mismatch on rx. | ![][pass] |
| `vsuart_rx_enable_disable_test` | Verify that rx is ignored while UEN[1]=0. | ![][pass] |
| `vsuart_rx_error_detect_test` | Verify framing and parity error detection and read-to-clear of FRERR / PRERR. | ![][pass] |
| `vsuart_rx_fifo_full_overflow_test` | Verify RX FIFO boundaries, the full interrupt (RXISEL=2'b11) and RX FIFO overflow (RBOSTA). | ![][pass] |
| `vsuart_rx_fifo_underflow_test` | Verify PSLVERR on reading an empty RX FIFO. | ![][pass] |
| `vsuart_rx_frame_formats_test` | Verify reception in all frame formats (8/9 data bits, none/even/odd parity, 1/2 stop bits). | ![][pass] |
| `vsuart_rx_irq_test` | Verify RX interrupt generation for RXISEL=2'b0x and 2'b10. | ![][pass] |
| `vsuart_sta_rd_stall_test` | Verify UART reception path functionality. | ![][pass] |
| `vsuart_tx_basic_test` | Verify TX FIFO write via APB, the serial frame sequence on tx and back-to-back transmission. | ![][pass] |
| `vsuart_tx_enable_disable_test` | Verify that clearing UEN[0] aborts transmission and clears TX FIFO. | ![][pass] |
| `vsuart_tx_fifo_overflow_test` | Verify TX FIFO overflow: the extra character is dropped and TXIFS is set (TXISEL=2'b11). | ![][pass] |
| `vsuart_tx_fifo_status_test` | Verify TX FIFO status flags from empty through full and back to empty (TBSTA, TISTA, TRSTA). | ![][pass] |
| `vsuart_tx_frame_formats_test` | Verify transmission in all frame formats (8/9 data bits, none/even/odd parity, 1/2 stop bits). | ![][pass] |
| `vsuart_tx_irq_test` | Verify TX interrupt generation for TXISEL=2'b00, 2'b10 and 2'b01. | ![][pass] |

## Coverage Summary (T.B.D)


| Coverage Type | Result |
|---------------|---------|
| Functional Coverage | 100% |
| Register Coverage | 100% |
| Assertion Coverage | PASS |

## Regression Summary (T.B.D)

```text
Total Tests : 29
Passed      : 29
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
