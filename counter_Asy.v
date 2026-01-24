`timescale 1ns/1ps
//T Flipflop
module t_ff(clk,reset,t,q);
	input t,clk,reset;
	output reg q;
	always@(posedge clk or posedge reset)begin
		if(reset) q<=0;
		else begin
			if(t==0) q<=q;
			else q<=~q;
		end
	end
endmodule

module counter(clk,reset,t,count);
	input clk,reset;
	//input [2:0]t;
	//output [2:0]count;
	input [2:0]t;
	output [2:0]count;

/*	t_ff U1(.clk(clk),.reset(reset),.t(t[0]),.q(count[0]));
	t_ff U2(.clk(~count[0]),.reset(reset),.t(t[1]),.q(count[1]));
	t_ff U3(.clk(~count[1]),.reset(reset),.t(t[2]),.q(count[2])); */


	t_ff U1(.clk(clk),.reset(reset),.t(t[0]),.q(count[0]));
	genvar i;
	generate
		for(i=1;i<3;i=i+1)begin
			t_ff U2(.clk(~count[i-1]),.reset(reset),.t(t[i]),.q(count[i]));

		end
	endgenerate
endmodule

module top();
	reg clk,reset;
	reg [2:0]t;
	wire [2:0]count;
	integer i;
	counter dut(clk,reset,t,count);
	always #2 clk=~clk;
	initial begin
		clk=0;
		reset=1;
		#1 $display("Reset=%b Count=%b",reset,count);
		#5;
		reset=0;
		@(posedge clk);
		#1 $monitor("T=%0t  Reset=%b Count=%b %0d",$time,reset,count,count);
	end
	initial begin
		#150;
		$finish;
	end
endmodule

