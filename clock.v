`timescale 1ns/1ps
//clock generation
/*module top();
	reg clk;
	initial begin
		clk=0;
		forever #5 clk=~clk;
	end
	initial begin
		#500;
		$finish;
	end
endmodule */

//User Given Frequency
/*module top();
	reg clk;
	real frequency,tp;
	initial begin
		frequency=100;
		tp=(1000/frequency);
		$display("Frequency=%f_MHz Tp=%f_ns",frequency,tp);
		$display("T_on Period=%f_ns T_off Period=%f_ns",(tp/2.0),(tp/2.0));
	end
	initial begin
		clk=0;
		forever #(tp/2)clk=~clk;
	end
	initial begin
		#500;
		$finish;
	end
endmodule */

//User Given Frequency Using command line Arguments
module top();
	reg clk;
	real frequency,tp;
	initial begin
		$value$plusargs("frequency=%f",frequency);
		tp=(1000/frequency);
		$display("Frequency=%f_MHz Tp=%f_ns",frequency,tp);
		$display("T_on Period=%f_ns T_off Period=%f_ns",(tp/2.0),(tp/2.0));
	end
	initial begin
		clk=0;
		forever #(tp/2)clk=~clk;
	end
	initial begin
		#500;
		$finish;
	end
endmodule


