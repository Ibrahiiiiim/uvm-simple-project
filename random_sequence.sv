`ifndef RANDOM_SEQUENCE_SV
	`define RANDOM_SEQUENCE_SV
	class random_sequence extends pipe_base_sequence;
		
		`uvm_object_utils(random_sequence)
		
		function new(string name="random_sequence");
			super.new(name);
		endfunction : new

		virtual task body();
			`uvm_do(req);
		endtask : body
	
	endclass : random_sequence
`endif