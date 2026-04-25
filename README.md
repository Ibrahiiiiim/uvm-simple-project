# UVM Verification of Pipelined DUT

## Overview

This repository contains a **UVM-based verification environment** for a simple pipelined DUT with two 16-bit input channels. The project demonstrates standard UVM architecture including agents, sequencer, driver, monitor, scoreboard, and functional coverage.

The DUT processes input data using a correction factor when enabled and holds previous outputs when disabled.

---

## DUT Description

The DUT has:

### Inputs

* `clk` : System clock
* `rst_n` : Active-low reset
* `i_en` : Enable signal
* `i_cf[1:0]` : 2-bit correction factor
* `i_data0[15:0]` : Input data channel 0
* `i_data1[15:0]` : Input data channel 1

### Outputs

* `o_data0[15:0]` : Output data channel 0
* `o_data1[15:0]` : Output data channel 1

### Functional Behavior

* When `i_en = 1`:

  * Valid input data is multiplied by the correction factor.

* Special values:

  * `16'h0000`
  * `16'hFFFF`

  are excluded from normal multiplication handling.

* When `i_en = 0`:

  * Outputs retain their previous values.

---

## DUT Block Diagram

> Add your image file to the repository (recommended path: `docs/dut_block_diagram.png`)

```markdown
![DUT Block Diagram](docs/dut_block_diagram.png)
```

Example:

![DUT Block Diagram](<img width="423" height="189" alt="image" src="https://github.com/user-attachments/assets/a801cea6-9e47-4b91-9f25-edab3cbeba6e" />
)

---

## Verification Environment

This project uses standard UVM components:

```text
test
 └── env
      ├── active agent
      │    ├── sequencer
      │    ├── driver
      │    └── monitor
      │
      ├── passive agent
      │    └── monitor
      │
      ├── scoreboard
      └── coverage
```

### Components

#### Active Agent

Used to generate and drive transactions to the DUT.

#### Passive Agent

Used to monitor DUT outputs without driving signals.

#### Driver

Converts sequence items into pin-level DUT stimulus.

#### Monitor

Captures DUT transactions and sends them through analysis ports.

#### Scoreboard

Compares expected behavior against DUT outputs.

#### Functional Coverage

Tracks stimulus scenarios and feature completion.

---

## Test Features

* Random stimulus generation
* Directed sequences
* Input/output checking
* Functional coverage collection
* Active/passive agent architecture
* Reusable UVM testbench structure

---

## Directory Structure

```text
.
├── rtl/              # DUT RTL files
├── tb/               # Testbench files
│   ├── agent/
│   ├── sequences/
│   ├── env/
│   ├── tests/
│   └── top.sv
├── docs/
│   └── dut_block_diagram.png
├── sim/
└── README.md
```

---

## How to Run

Example (tool dependent):

```bash
vlog rtl/*.sv tb/*.sv
vsim top -c -do "run -all"
```

Or using your simulator script:

```bash
make run
```

---

## Coverage Goals

* Enable asserted/deasserted
* Different correction factor values
* Boundary values (`0000`, `FFFF`)
* Random data combinations
* Output response scenarios

---

## Learning Objectives

This project is useful for learning:

* UVM basics
* Sequence creation
* Driver / monitor interaction
* Scoreboard methodology
* Functional coverage
* Active vs passive agents
* Reusable verification environments


