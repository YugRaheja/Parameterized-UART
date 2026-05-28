# Parameterized UART

A fully parameterized **Universal Asynchronous Receiver/Transmitter (UART)** core implemented in Verilog and targeting Xilinx FPGAs via the Vivado design suite.

---

## Overview

This project implements a flexible UART transceiver in Verilog HDL where key communication parameters such as baud rate, data width, and stop bits which are driven by top-level parameters rather than hard-coded constants. This makes the core easily reusable across different FPGA designs and system clock frequencies without modifying RTL logic.

The project is packaged as a Vivado project (`.xpr`) with an accompanying Tcl rebuild script, making it straightforward to recreate the project environment from scratch.

---

## Features

- **Parameterized design** — configure baud rate, data width, stop bits, and clock frequency at instantiation time
- **Transmitter (TX)** — parallel-to-serial conversion with start/stop bit framing
- **Receiver (RX)** — serial-to-parallel conversion with baud-rate sampling
- **Baud rate generator** — derived from system clock via configurable divisor parameter
- **Vivado-ready** — includes `.xpr` project file and `.tcl` rebuild script for Xilinx toolchain
- **DRC & power reports** included (`.rpx` report files)

---

## Repository Structure

```
Parameterized-UART/
├── Parameterized UART.srcs/       # Verilog RTL sources and testbenches
│   ├── sources_1/                 # Design source files (.v)
│   └── sim_1/                    # Simulation/testbench files (.v)
├── Parameterized UART.xpr         # Vivado project file
├── Parameterized UART.tcl         # Tcl script to recreate the Vivado project
├── drc_1.rpx                      # Design Rule Check report
├── power_1.rpx                    # Power analysis report
├── ultrafast_methodology_1.rpx    # Xilinx UltraFast methodology report
└── .gitignore
```

---

## Parameters

| Parameter     | Default | Description                                     |
|---------------|---------|-------------------------------------------------|
| `CLK_FREQ`    | `100_000_000` | System clock frequency in Hz            |
| `BAUD_RATE`   | `9600`  | Target baud rate (bits per second)              |
| `DATA_BITS`   | `8`     | Number of data bits per UART frame              |
| `STOP_BITS`   | `1`     | Number of stop bits (`1` or `2`)                |
| `PARITY`      | `0`     | Parity enable (`0` = none, `1` = enabled)       |

> Actual parameter names may vary — refer to the top-level module in `sources_1/` for the exact port and parameter definitions.

---

## Getting Started

### Prerequisites

- [Xilinx Vivado Design Suite](https://www.xilinx.com/support/download.html) (2020.x or later recommended)
- A Xilinx FPGA target (e.g., Artix-7, Kintex-7, Zynq)

### Option 1 — Open the existing project

1. Clone the repository:
   ```bash
   git clone https://github.com/YugRaheja/Parameterized-UART.git
   ```
2. Open Vivado and select **File → Open Project**.
3. Navigate to `Parameterized UART.xpr` and open it.

### Option 2 — Recreate from the Tcl script

1. Clone the repository:
   ```bash
   git clone https://github.com/YugRaheja/Parameterized-UART.git
   ```
2. Launch the Vivado Tcl console or use the batch mode:
   ```bash
   vivado -mode batch -source "Parameterized UART.tcl"
   ```

---

## Simulation

Testbench files are located in `Parameterized UART.srcs/sim_1/`. To run simulation in Vivado:

1. Open the project in Vivado.
2. In the **Flow Navigator**, click **Run Simulation → Run Behavioral Simulation**.
3. Inspect the waveform to verify TX and RX data integrity.

---

## UART Frame Format

```
IDLE  START  D0  D1  D2  D3  D4  D5  D6  D7  STOP  IDLE
 ___   ____________________________          ____   ___
    | |                            |        |    | |
    |_|  (1 start bit, 8 data bits, 1 stop bit)  |_|
```

- **Line idle state**: Logic HIGH (`1`)
- **Start bit**: Logic LOW (`0`)
- **Data bits**: LSB first
- **Stop bit(s)**: Logic HIGH (`1`)

---

## Instantiation Example

```verilog
uart_top #(
    .CLK_FREQ  (100_000_000),
    .BAUD_RATE (115200),
    .DATA_BITS (8),
    .STOP_BITS (1)
) uart_inst (
    .clk      (sys_clk),
    .rst      (reset),
    .tx_data  (data_to_send),
    .tx_valid (send_en),
    .tx_ready (tx_ready),
    .txd      (uart_tx_pin),
    .rxd      (uart_rx_pin),
    .rx_data  (received_data),
    .rx_valid (rx_data_valid)
);
```

---

## Tools Used

| Tool | Purpose |
|------|---------|
| Verilog HDL | RTL design |
| Xilinx Vivado | Synthesis, implementation, simulation |
| Tcl | Project automation and scripting |

---

## License

This project is open source. Feel free to use, modify, and distribute it. If you find it helpful, consider giving the repo a ⭐.

---

## Author

**Yug Raheja**  
