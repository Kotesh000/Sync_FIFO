# Sync FIFO Verification using SystemVerilog and UVM

## Overview

This repository contains the **design verification of a Synchronous FIFO (First-In-First-Out) memory** using **SystemVerilog and Universal Verification Methodology (UVM)**. The project focuses on building a reusable UVM-based verification environment to validate the functionality of the FIFO design under different operating scenarios.

A **Synchronous FIFO** operates using a single clock for both read and write operations, ensuring that data is read in the same order it was written while maintaining data integrity in digital systems. ([ChipVerify][1])

## Project Objectives

* Verify the functionality of a synchronous FIFO design
* Build a complete **UVM verification environment**
* Test FIFO behavior under multiple scenarios
* Validate **data integrity, full/empty conditions, and pointer updates**

## Design Features

* Parameterized FIFO depth and data width
* Single clock domain operation
* Read and write pointer logic
* Full and Empty flag generation
* Data storage using FIFO memory array

## UVM Testbench Architecture

The verification environment follows the standard **UVM architecture**, including several reusable verification components. ([Wikipedia][2])

### Components

* **Sequence Item (Transaction)** – Defines FIFO transactions such as write and read operations
* **Sequencer** – Controls the flow of transactions to the driver
* **Driver** – Drives stimulus to the DUT through a virtual interface
* **Monitor** – Observes DUT signals and converts them into transactions
* **Agent** – Contains driver, sequencer, and monitor
* **Scoreboard** – Compares expected and actual output data
* **Environment** – Connects all verification components
* **Test** – Runs different verification scenarios

## Test Scenarios

Several test cases were implemented to verify the FIFO under different conditions:

* Write-only operations
* Read-only operations
* Back-to-back write and read operations
* Write-then-read sequence
* Parallel read and write operations

These scenarios ensure the FIFO behaves correctly in **normal operation and boundary conditions**.

## Tools and Technologies

* **SystemVerilog**
* **UVM (Universal Verification Methodology)**
* **QuestaSim / Riviera-PRO**
* **EDA Playground**

## Repository Structure

```
design.sv              → FIFO RTL design
interface.sv           → Interface between DUT and UVM components
sequence_item.sv       → Transaction class
sequence.sv            → Stimulus generation
sequencer.sv           → Sequencer
driver.sv              → Drives signals to DUT
monitor.sv             → Captures DUT activity
agent.sv               → UVM agent
scoreboard.sv          → Data checking
env.sv                 → UVM environment
test.sv                → Base test
testbench.sv           → Top testbench module
```

## How to Run

1. Compile the files using a SystemVerilog simulator (QuestaSim / Riviera-PRO).
2. Ensure UVM library support is enabled.
3. Run the simulation using:

```
vlog -sv include.sv
vsim tbench_top
run -all
```

## Learning Outcomes

* Hands-on experience with **UVM-based verification**
* Understanding of **FIFO architecture and pointer logic**
* Building modular and reusable verification components
* Experience with **constrained random testing and functional verification**

## Author

**Kuncham Koteswar**
Aspiring VLSI Engineer | RTL Design & Verification
GitHub: https://github.com/Kotesh000

[1]: https://www.chipverify.com/verilog/synchronous-fifo?utm_source=chatgpt.com "Synchronous FIFO"
[2]: https://en.wikipedia.org/wiki/Universal_Verification_Methodology?utm_source=chatgpt.com "Universal Verification Methodology"
