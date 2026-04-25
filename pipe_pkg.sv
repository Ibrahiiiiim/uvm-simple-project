`ifndef PIPE_PKG_SV
	`define PIPE_PKG_SV
	`include "uvm_macros.svh"
	`include "interface.sv"
	package pipe_pkg;
	   `include "data_packet.sv"
	   `include "pipe_driver.sv"
	   `include "pipe_monitor.sv"
	   `include "pipe_sequencer.sv"
	   `include "pipe_agent.sv"
	   `include "pipe_scoreboard.sv"
	   `include "pipe_coverage.sv"
	   `include "pipe_env.sv"
	   `include "dut_environment.sv"

	   `include "base_sequence.sv"
	   `include "random_sequence.sv"
	   `include "many_random_sequence.sv"
	   `include "data0_sequence.sv"
	   `include "data1_sequence.sv"
	endpackage : pipe_pkg
`endif