`timescale 1ns/1ps

import uvm_pkg::*;
`include "uvm_macros.svh"
// DUT
`include "design.sv"

// TB infrastructure
`include "interface.sv"

// UVM sequence item and sequences
`include "sequence_item.sv"
`include "sequence.sv"
`include "sequencer.sv"

// Driver and Monitor
`include "driver.sv"
`include "monitor.sv"

// Agent
`include "agent.sv"

// Scoreboard
`include "scoreboard.sv"

// Environment
`include "env.sv"

// Base test
`include "test.sv"

// Test cases
`include "wr_test.sv"
`include "wr_rd_test.sv"
`include "wr_then_rd_test.sv"
`include "wr_rd_parll_test.sv"

// TB top
`include "testbench.sv"