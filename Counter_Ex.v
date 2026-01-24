//3 bit Up counter using synchronous d_FF
/*module d_ff(clk,reset,d,q);
	input clk,reset,d;
	output reg q;
	always@(posedge clk or posedge reset)begin
		if(reset)q<=0;
		else q<=d;
	end
endmodule

module counter(d,clk,reset,count);
	input d,clk,reset;
	output [3:0]count;
	d_ff U0(.clk(clk),.reset(reset),.d(~count[0]),.q(count[0]));
	d_ff U1(.clk(clk),.reset(reset),.d((count[1]^count[0])),.q(count[1]));
	d_ff U2(.clk(clk),.reset(reset),.d(count[2]^count[1]&count[0]),.q(count[2]));
endmodule

module top();
	reg d,clk,reset;
	wire [2:0]count;
	counter dut(d,clk,reset,count);
	always #5 clk=~clk;
	initial begin
		clk=0;
		reset=1;
		#5;
		reset =0;
		@(posedge clk);
	end
	initial begin
		#150;
		$finish;
	end
endmodule */

//3 bit Up counter using Asynchronous d_FF
module d_ff(clk,reset,d,q);
	input clk,reset,d;
	output reg q;
	always@(negedge clk or posedge reset)begin
		if(reset)q<=0;
		else q<=d;
	end
endmodule

module counter(d,clk,reset,count);
	input d,clk,reset;
	output [3:0]count;
	d_ff U0(.clk(clk),.reset(reset),.d(~count[0]),.q(count[0]));
	d_ff U1(.clk(count[0]),.reset(reset),.d((count[1]^count[0])),.q(count[1]));
	d_ff U2(.clk(count[1]),.reset(reset),.d(count[2]^count[1]&count[0]),.q(count[2]));
endmodule

module top();
	reg d,clk,reset;
	wire [2:0]count;
	counter dut(d,clk,reset,count);
	always #5 clk=~clk;
	initial begin
		clk=0;
		reset=1;
		#5;
		reset =0;
		@(negedge clk);
		$display("count=%b",count);
	end
	initial begin
		#150;
		$finish;
	end
endmodule
