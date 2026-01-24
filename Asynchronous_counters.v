//N Bit Asynchronous Posedge Upcounter 
`timescale 1ns/1ps
`define VAL 5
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

//Up Counter
module counter(clk,reset,t,count);
	input clk,reset;
	input [`VAL-1:0]t;
	output [`VAL-1:0]count;

	t_ff U1(.clk(clk),.reset(reset),.t(t[0]),.q(count[0]));
	genvar i;
	generate
		for(i=1;i<`VAL;i=i+1)begin
			t_ff U2(.clk(~count[i-1]),.reset(reset),.t(t[i]),.q(count[i]));

		end
	endgenerate
endmodule

//testbench
module top();
	reg clk,reset;
	reg [`VAL-1:0]t;
	wire [`VAL-1:0]count;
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
		#1 $monitor(" Count=%b %0d",count,count);
	end
	initial begin
		#150;
		$finish;
	end
endmodule

//N Bit Asynchronous Negedge Upcounter 
`timescale 1ns/1ps
`define VAL 5
//T Flipflop
module t_ff(clk,reset,t,q);
	input t,clk,reset;
	output reg q;
	always@(negedge clk or posedge reset)begin
		if(reset) q<=0;
		else begin
			if(t==0) q<=q;
			else q<=~q;
		end
	end
endmodule

//Up Counter
module counter(clk,reset,t,count);
	input clk,reset;
	input [`VAL-1:0]t;
	output [`VAL-1:0]count;

	t_ff U1(.clk(clk),.reset(reset),.t(t[0]),.q(count[0]));
	genvar i;
	generate
		for(i=1;i<`VAL;i=i+1)begin
			t_ff U2(.clk(count[i-1]),.reset(reset),.t(t[i]),.q(count[i]));

		end
	endgenerate
endmodule

//Testbench
module top();
	reg clk,reset;
	reg [`VAL-1:0]t;
	wire [`VAL-1:0]count;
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
		#1 $monitor(" Count=%b %0d",count,count);
	end
	initial begin
		#150;
		$finish;
	end
endmodule


//N Bit Asynchronous Posedge Downcounter 
`timescale 1ns/1ps
`define VAL 5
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

//Down Counter
module counter(clk,reset,t,count);
	input clk,reset;
	input [`VAL-1:0]t;
	output [`VAL-1:0]count;

	t_ff U1(.clk(clk),.reset(reset),.t(t[0]),.q(count[0]));
	genvar i;
	generate
		for(i=1;i<`VAL;i=i+1)begin
			t_ff U2(.clk(count[i-1]),.reset(reset),.t(t[i]),.q(count[i]));

		end
	endgenerate
endmodule

//TestBench
module top();
	reg clk,reset;
	reg [`VAL-1:0]t;
	wire [`VAL-1:0]count;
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
		#1 $monitor(" Count=%b %0d",count,count);
	end
	initial begin
		#150;
		$finish;
	end
endmodule


//N Bit Asynchronous Negedge Downcounter 
`timescale 1ns/1ps
`define VAL 5
//T Flipflop
module t_ff(clk,reset,t,q);
	input t,clk,reset;
	output reg q;
	always@(negedge clk or posedge reset)begin
		if(reset) q<=0;
		else begin
			if(t==0) q<=q;
			else q<=~q;
		end
	end
endmodule

//Down Counter
module counter(clk,reset,t,count);
	input clk,reset;
	input [`VAL-1:0]t;
	output [`VAL-1:0]count;

	t_ff U1(.clk(clk),.reset(reset),.t(t[0]),.q(count[0]));
	genvar i;
	generate
		for(i=1;i<`VAL;i=i+1)begin
			t_ff U2(.clk(~count[i-1]),.reset(reset),.t(t[i]),.q(count[i]));

		end
	endgenerate
endmodule

//Testbench
module top();
	reg clk,reset;
	reg [`VAL-1:0]t;
	wire [`VAL-1:0]count;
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
		#1 $monitor(" Count=%b %0d",count,count);
	end
	initial begin
		#150;
		$finish;
	end
endmodule



