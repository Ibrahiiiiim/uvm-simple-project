`ifndef DATA1_SEQUENCE_SV
	`define DATA1_SEQUENCE_SV
	class data1_sequence extends pipe_base_sequence;
		`uvm_object_utils(data1_sequence)
		function new(string name="data1_sequence");
			super.new(name);
		endfunction : new
		virtual task body();
			req = data_packet::type_id::create("req");
			start_item(req);
			assert(req.randomize() with {req.data_in1 == 16'hFFFF;});
			finish_item(req);
		endtask : body
	endclass : data1_sequence
`endif