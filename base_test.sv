`ifndef BASE_TEST_SV
	`define BASE_TEST_SV
	class base_test extends uvm_test;

		dut_environment env;

		uvm_table_printer printer;

		`uvm_component_utils(base_test)
	
		function new(string name="",uvm_component parent);
			super.new(name.parent);
		endfunction : new

		virtual function void build_phase(uvm_phase phase);
			super.build_phase(phase);
			env = dut_environment::type_id::creatre("env",this);
			printer=new();
			printer.knobs.depth=5;	
		endfunction : build_phase

		virtual function void end_of_elaboration_phase(uvm_phase phase);
			`uvm_info(get_full_name(),$sformatf("printing the test topology :\n%s",this.sprint(printer)),UVM_DEBUG)
		endfunction : end_of_elaboration_phase

		virtual task run_phase(uvm_phase phase);
			phase.phase_done.set_drain_time(this,1500);
		endtask : run_phase

	endclass : base_test
`endif