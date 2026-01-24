//-->Implementation of dynamic explicit pattern detector :-(BBCBC or 11010)

module dynamic_pattern(clk_i,rst_i,d_in,pattern_detect_o);

	parameter PATTERN = 5'b11010;
	parameter S_RST   = 6'b000001;
	parameter S_B     = 6'b000010;
	parameter S_BB    = 6'b000100;
	parameter S_BBC   = 6'b001000;
	parameter S_BBCB  = 6'b010000;
	parameter S_BBCBC = 6'b100000;

	parameter B = 1'b1;
	parameter C = 1'b0;

	input clk_i,rst_i,d_in;
	output reg pattern_detect_o;

	integer count;
	reg [4:0] collected_bits;
	reg [5:0] state,nxt_state;
	always@(nxt_state) state = nxt_state;

	always@(posedge clk_i)begin
		if(rst_i == 1)begin
			pattern_detect_o=0;
			count=0;
			collected_bits=0;
			state = S_RST;
			nxt_state = S_RST;
		end
		else begin
			collected_bits ={collected_bits[3:0],d_in};//-->for every iteration 5bits need to be collected
			count=count+1;
			pattern_detect_o=0;
			case(state)
				S_RST:begin
					if(collected_bits[0] == PATTERN[4]) nxt_state = S_B;
					else nxt_state = S_RST;
				end
				S_B:begin
					if(collected_bits[1:0] == PATTERN[4:3]) nxt_state = S_BB;
					else if(collected_bits[0] == PATTERN[4]) nxt_state = S_B;
					else nxt_state = S_RST;
				end
				S_BB:begin
					if(collected_bits[2:0] == PATTERN[4:2]) nxt_state = S_BBC;
					else if(collected_bits[1:0] == PATTERN[4:3]) nxt_state = S_BB;
					else if(collected_bits[0] == PATTERN[4]) nxt_state = S_B;
					else nxt_state = S_RST;
				end
				S_BBC:begin
					if(collected_bits[3:0] == PATTERN[4:1]) nxt_state = S_BBCB;
					else if(collected_bits[2:0] == PATTERN[4:2]) nxt_state = S_BBC;
					else if(collected_bits[1:0] == PATTERN[4:3]) nxt_state = S_BB;
					else if(collected_bits[0] == PATTERN[4]) nxt_state = S_B;
					else nxt_state = S_RST;
				end
				S_BBCB:begin
					if(collected_bits[4:0] == PATTERN[4:0]) nxt_state = S_BBCBC;
					else if(collected_bits[3:0] == PATTERN[4:1]) nxt_state = S_BBCB;
					else if(collected_bits[2:0] == PATTERN[4:2]) nxt_state = S_BBC;
					else if(collected_bits[1:0] == PATTERN[4:3]) nxt_state = S_BB;
					else if(collected_bits[0] == PATTERN[4]) nxt_state = S_B;
					else nxt_state = S_RST;
				end
				S_BBCBC:begin
					`ifdef NON_OVERLAP	
					if(count == 5) pattern_detect_o=1;
						count=0;
						if(collected_bits[0] == PATTERN[4]) nxt_state = S_B;
						else nxt_state = S_RST;
						`elsif OVERLAP
						if(collected_bits[0] == PATTERN[4]) nxt_state = S_B;
						else if(collected_bits[1:0] == PATTERN[4:3]) nxt_state = S_BB;
						else if(collected_bits[2:0] == PATTERN[4:2]) nxt_state = S_BBC;
						else if(collected_bits[3:0] == PATTERN[4:1]) nxt_state = S_BBCB;
						else if(collected_bits[4:0] == PATTERN[4:0]) nxt_state = S_B;
						else nxt_state = S_RST;
						`endif
				end
			endcase
		end
	end

endmodule

//-->Testbech
module top();
	reg  clk_i,rst_i,d_in;
	wire pattern_detect_o;
	
	integer count;

	dynamic_pattern dut(clk_i,rst_i,d_in,pattern_detect_o);
	initial begin
		clk_i=0;
		forever #5 clk_i=~clk_i;
	end
	initial begin
		rst_i=1;
		count=0;
		d_in=0;

		repeat(2)@(posedge clk_i);
		rst_i=0;
		repeat(200)begin
			@(posedge clk_i);
			d_in=$random;
		end
		#200;
		$display("\n=================================================================");
		`ifdef NON_OVERLAP
		$display("\t Total No of Times Got Printed for Non Overlapping Count=%0d",count);
		`elsif OVERLAP
		$display("\t Total No of Times Got Printed for  Overlapping Count=%0d",count);
		`endif
		$display("=================================================================");
		$finish;
	end
	always@(posedge pattern_detect_o)count=count+1;
endmodule

