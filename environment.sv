`ifndef ENVIRONMENT_SV
	`define ENVIRONMENT_SV
	class pipe_environment extends uvm_env;
		
		pipe_agent agent;

		`uvm_component_utils(pipe_environment)

		function new(string name="",uvm_component parent);
			super.new(name,parent);
		endfunction : new

		virtual function void build_phase(uvm_phase phase);
			super.build_phase(phase);

			agent = pipe_agent::type_id::create("agent",this);

			`uvm_info(get_full_name(),"Build stage complete.",UVM_LOW)

		endfunction : build_phase
	endclass : pipe_environment
`endif