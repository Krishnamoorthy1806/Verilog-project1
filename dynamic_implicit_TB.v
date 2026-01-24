`include"dynamic_implicit.v"
module top();
	parameter PATTERN=4'b1011;
	reg  clk_i,rst_i,d_in;
	wire pattern_detect_o;
	
	integer count;

	dynamic_pattern_detector dut(clk_i,rst_i,d_in,pattern_detect_o);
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
