`ifndef SCOREBOARD_SV
	`define SCOREBOARD_SV
	class pipe_scoreboard extends uvm_scoreboard;
		
		uvm_tlm_analysis_fifo #(data_packet) input_packets_collected;
		uvm_tlm_analysis_fifo #(data_packet) output_packets_collected;
		//declaring handles of data_packet.
		data_packet input_packets;
		data_packet output_packets;

		`uvm_component_utils(pipe_scoreboard)

		function new(string name="",uvm_component parent);
			super.new(name,parent);
		endfunction : new

		virtual function void build_phase(uvm_phase phase);
			super.build_phase(phase);

			input_collected_packets=new("input_collected_packets",this);
			output_collected_packets=new("output_collected_packets",this);

			input_packets = data_packet::type_id::create("input_packets");
			output_packets = data_packet::type_id::create("output_packets");

			`uvm_info(get_full_name(),"Build stage complete.",UVM_LOW)
		endfunction : build_phase

		virtual task run_phase(uvm_phase phase);
			watcher();
		endtask : run_phase

		virtual task watcher();
			forever begin
				input_packets_collected.get(input_packets);//there is coping handles here.
				output_packets_collected.get(output_packets);
				compare_data();
			end
		endtask : watcher

		virtual task compare_data();
			bit [15:0] exp_data0;
			bit [15:0] exp_data1;
			if (input_packets.data_in0 == 16'h0000 || input_packets.data_in0 == 16'hFFFF) begin
			exp_data0 = input_packets.data_in0;
			end
			else begin
				exp_data0 = input_packets.data_in0 * input_packets.cf;
			end
			if (input_packets.data_in1 == 16'h0000 || input_packets.data_in1 == 16'hFFFF) begin
			exp_data1 = input_packets.data_in1;
			end
			else begin
				exp_data1 = input_packets.data_in1 * input_packets.cf;
			end

			if (exp_data0 != output_packets.data_out0) begin
				`uvm_error(get_full_name(),$sformatf("the Actual output %0h doesn't match the expected output %0h",output_packets.data_out0,exp_data0))
			end

			if (exp_data1 != output_packets.data_in1) begin
				`uvm_error(get_full_name(),$sformatf("the Actual output %0h doesn't match the expected output %0h",output_packets.data_out1,exp_data1))
			end
			
		endtask : compare_data
	endclass : pipe_scoreboard
`endif