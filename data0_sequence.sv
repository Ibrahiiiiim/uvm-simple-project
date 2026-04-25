`ifndef DATA0_SEQUENCE_SV
	`define DATA0_SEQUENCE_SV
	class data0_sequence extends pipe_base_sequence;
		`uvm_object_utils(data0_sequence)
		function new(string name="data0_sequence");
			super.new(name);
		endfunction : new
		virtual task body();
			`uvm_do_with(req,{req.data_in0 == 16'h0000;})
		endtask : body
	endclass : data0_sequence
`endif