`ifndef RANDOM_TEST_SV
	`define RANDOM_TEST_SV
	class random_test extends base_test;
		
		`uvm_component_utils(random_test)

		function new(string name="",uvm_component parent);
			super.new(name,parent)
		endfunction : new

		virtual function void build_phase(uvm_phase phase);
			super.build_phase(phase);
		endfunction : build_phase

		virtual task run_phase(uvm_phase phase);
			random_sequence seq;
			super.run_phase(phase);
			phase.raise_objection(this);
			seq = random_sequence::type_id::create("seq");
			seq.start(env.penv_in.agent.sequencer);
			phase.drop_objection(this);
		endtask : run_phase

	endclass : random_test
`endif