`ifndef MONITOR_SV
	`define MONITOR_SV
	class pipe_monitor extends uvm_monitor;
		
		virtual pipe_if vif;
		string monitor_intf;
		int num_pkts;

		uvm_analysis_port#(data_packet) item_collected_port;
		data_packet data_collected;
		data_packet data_clone;

		`uvm_component_utils(pipe_monitor)
		
		function new(string name="",uvm_component parent);
			super.new(name,parent);
		endfunction : new

		virtual function void build_phase(uvm_phase phase);
			super.build_phase(phase);
			if (!uvm_config_db#(string)::get(this, "", "monitor_intf", monitor_intf)) begin
				`uvm_fatal("NOSTRING",{"need interface name for",get_full_name(),".monitor_intf"})
			end
			`uvm_info(get_full_name(),$sformatf("INTERFACE USED is %0s",monitor_intf),UVM_LOW)

			if (!uvm_config_db#(virtual pipe_if)::get(this, "", monitor_intf,vif)) begin
				`uvm_fatal("NOVIF",{"virtual interface must be set for:",get_full_name(),".vif"})
			end
			item_collected_port=new("item_collected_port",this);
			data_collected=data_packet::type_id::create("data_collected");
			data_clone=data_packet::type_id::create("data_clone");
		endfunction : build_phase

		virtual task run_phase();
			collect_data();
		endtask : run_phase

		virtual task collect_data();
			forever begin
				wait(vif.enable)
				data_collected.cf=vif.cf;
				data_collected.data_in0=vif.data_in0;
				data_collected.data_in1=vif.data_in1;
				repeat(3) @(posedge vif.clk);
				data_collected.data_out0=vif.data_out0;
				data_collected.data_out1=vif.data_out1;
				$cast(data_clone,data_collected.clone());
				item_collected_port.write(data_clone);
				num_pkts++;
			end
		endtask : collect_data
		virtual function void report_phase(uvm_phase phase);
			`uvm_info(get_full_name(),$sformatf("REPORT COLLECTED PACKETS = %0d",num_pkts),UVM_LOW)
		endfunction : report_phase
	endclass : pipe_monitor
`endif