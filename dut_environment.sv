`ifndef DUT_ENVIRONMENT_SV
	`define DUT_ENVIRONMENT_SV
	class dut_environment extends uvm_env;
		
		pipe_env penv_in;
		pipe_env penv_out;
		pipe_scoreboard sb;
		pipe_coverage coverage;

		`uvm_component_utils(dut_environment)
		
		function new(string name="",uvm_component parent);
			super.new(name,parent);
		endfunction : new

		virtual function void build_phase(uvm_phase phase);
			
			super.build_phase(phase);

			uvm_config_db#(int)::set(this, "penv_in.agent.sequencer", "max_count", 22);
			
			uvm_config_db#(int)::set(this, "penv_in.agent", "is_active",UVM_ACTIVE);
			
			uvm_config_db#(int)::set(this, "penv_out.agent", "is_active",UVM_PASSIVE);

			// uvm_config_db#(int)::set(this, "penv_in.agent", "active_passive",UVM_ACTIVE);
			
			// uvm_config_db#(int)::set(this, "penv_out.agent", "active_passive",UVM_PASSIVE);
			

			uvm_config_db#(string)::set(this, "penv_in.agent.monitor", "monitor_intf","in_intf" );

			uvm_config_db#(string)::set(this, "penv_out.agent.monitor", "monitor_intf","out_intf" );

			penv_in  = pipe_env::type_id::create("penv_in",this);
			penv_out = pipe_env::type_id::create("penv_out",this);
			sb       = pipe_scoreboard::type_id::create("sb",this);
			coverage = pipe_coverage::type_id::create("coverage",this);

			`uvm_info(get_full_name(),"Build stage complete.",UVM_LOW)
		endfunction : build_phase

		virtual function void connect_phase(uvm_phase phase);
			penv_in.agent.monitor.item_collected_port.connect(sb.input_packets_collected.analysis_export);
			
			penv_out.agent.monitor.item_collected_port.connect(sb.output_packets_collected.analysis_export);

			penv_in.agent.monitor.item_collected_port.connect(coverage.analysis_export);

			penv_out.agent.monitor.item_collected_port.connect(coverage.analysis_export);

			`uvm_info(get_full_name(),"Connect stage complete.",UVM_LOW)
		endfunction : connect_phase

	endclass : dut_environment
`endif