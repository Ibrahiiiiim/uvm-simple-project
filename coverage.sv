`ifndef COVERAGE_SV
	`define COVERAGE_SV
	class pipe_coverage extends uvm_subscriber#(data_packet);
		
		data_packet pkt;
		int count;

		`uvm_component_utils(pipe_coverage)

		function new(string name="",uvm_component parent);
			super.new(name,parent);
			cg = new();
		endfunction : new

		covergroup cg;
			option.per_instance = 1;
			cov_cf: coverpoint pkt.cf;
			cov_en: coverpoint pkt.enable;
			cov_ino: coverpoint pkt.data_in0; 
			cov_in1: coverpoint pkt.data_in1;
			cov_outo: coverpoint pkt.data_out0; 
			cov_out1: coverpoint pkt.data_out1;
			cov_del: coverpoint pkt.delay;
			 
		endgroup : cg

		virtual function void write(data_packet t);
			pkt = t;
			count++;
			cg.sample();
		endfunction : write

		virtual function void extract_phase(uvm_phase phase);
			`uvm_info(get_full_name(),$sformatf("number of coverage point collected is %0d",count),UVM_LOW)
			`uvm_info(get_full_name(),$sformatf("current coverage=%f",cg.get_coverage(),UVM_LOW))
		endfunction : extract_phase

	endclass : pipe_coverage
`endif