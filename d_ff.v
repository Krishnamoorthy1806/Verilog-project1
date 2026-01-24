`timescale 1ns/1ps
//D Flipflop
module d_ff(d,clk,reset,q,qbar);
	input d,clk,reset;
	output reg q;
	output qbar;
	always@(posedge clk or posedge reset)begin//Asynchronous
		if(reset) q=0;
		else 
			q=d;
	end
	assign qbar=~q;
endmodule

//Testbench
module top();
	reg d,clk,reset;
	wire q;
	wire qbar;
	d_ff dut (d,clk,reset,q,qbar);
	always #2 clk=~clk;
	initial begin
		clk=0;
		reset=1;
		d=0;
		#1 $display("\n\tReset=%b Q=%b QBAR=%b",reset,q,qbar);
		#5 reset=0;
		#1 $display("\n\tRESET RELEASED");
		#1 $display("\n\tReset=%b Q=%b QBAR=%b",reset,q,qbar);
		drive(1'b0);
		drive(1'b1);
		drive(1'b0);
		drive(1'b1);
		drive(1'b0);
		drive(1'b1);
		drive(1'b0);
		drive(1'b1);
		drive(1'b0);
		drive(1'b1);
		#50 $finish;
	end
	task drive(input reg a);
		begin
			d=a;
			@(posedge clk);
		 	#1 $display("\n\t D=%b Q=%b QBAR=%b",d,q,qbar);

		end
	endtask
endmodule


