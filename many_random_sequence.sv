`ifndef MANY_RANDOM_SEQUENCE_SV
	`define MANY_RANDOM_SEQUENCE_SV
	class many_random_sequence extends uvm_sequence#(data_packet);
		
		rand int loop;
		// constraint limit {
		// 	loop inside {[5:10]};
		// }

		constraint limit {
			loop inside {[5:p_sequencer.max_count]};
		}

		`uvm_object_utils(many_random_sequence)
		
		function new(string name="many_random_sequence");
			super.new(name);
		endfunction : new

		function void post_randomize();
      		$display("max_count after randomize = %d", p_sequencer.max_count);
   		endfunction

   		virtual task body( );
      		$display ("max count = %d, loop count = %d", p_sequencer.max_count, loop);
      		for(int i = 0; i < loop; i++) begin
        		`uvm_do(req);
      		end
   		endtask: body
	endclass : many_random_sequence
`endif