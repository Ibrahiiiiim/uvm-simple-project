`ifndef BASE_SEQUENCE_SV
	`define BASE_SEQUENCE_SV
	class pipe_base_sequence extends uvm_sequence#(data_packet);
		
		`uvm_declare_p_sequencer(pipe_sequencer)

		`uvm_object_utils(pipe_base_sequence)

		function new(string name="pipe_base_sequence");
			super.new(name);
		endfunction : new
		
	endclass : pipe_base_sequence
`endif