//-->Implementation of Implicit Dynamic pattern detector 
module dynamic_pattern_detector(clk_i,rst_i,d_in,pattern_detect_o);
	parameter PATTERN = 4'b1011;

	input clk_i,rst_i,d_in;
	output reg pattern_detect_o;
	
	//-->Internal signal 
	integer count;
	reg [3:0] collected_bits;

	always@(posedge clk_i)begin
		if(rst_i)begin
			pattern_detect_o = 0;
			collected_bits = 0;
			count = 0;
		end
		else begin
			collected_bits={collected_bits[2:0],d_in};
			count=count+1;
			if(count==4)begin
				if(PATTERN == collected_bits)begin
					pattern_detect_o=1;
					`ifdef NON_OVERLAP
					count=0;//-->Non overlapping
					`elsif OVERLAP
					count=count-1;//-->Overlapping
					`endif
				end
				else begin
					pattern_detect_o=0;
					count=count-1;
				end
			end
		end
	end
endmodule
