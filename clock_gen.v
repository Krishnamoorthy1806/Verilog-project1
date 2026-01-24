`timescale 1ns/1ps
//Clock Generation
//a)simple clock generation
module top();
	reg clk;
	initial begin
		clk=0;
		forever #5 clk=~clk;
	end
	initial begin
		#500;
		$finish;
	end
endmodule

//Clock Generation with Frequency and 50% Duty Cycle
module top();
	reg clk;
	real freq,tp;
	initial begin
		clk=0;
		forever #(tp/2) clk=~clk;
	end
	initial begin
		freq=100;
		tp=1000/freq;
		$printtimescale();
		$display("\nFrequency=%0f_MHZ",freq);
		$display("\nTime_period=%0f_ns",tp);
		$display("\nTon=%0f_ns Toff=%0f_ns",(tp/2.0),(tp/2.0));
	end
	initial begin
		#500;
		$finish;
	end
endmodule */

//Clock Generation with Frequency and 50% Duty Cycle Using Command line arguments
module top();
	reg clk;
	real freq,tp;
	initial begin
		clk=0;
		$value$plusargs("freq=%0f",freq);
		tp=1000/freq;
		forever #(tp/2) clk=~clk;
	end
	initial begin
		#500;
		$display("\nFrequency=%0f_MHZ",freq);
		$display("\nTime_period=%0f_ns",tp);
		$display("\nTon=%0f_ns Toff=%0f_ns",(tp/2.0),(tp/2.0));
		$finish;
	end
endmodule

//Clock Generation with Frequency and  Duty Cycle(other Than 50%) using command line Arguments
module top();
	reg clk;
	real freq,tp,duty;
	real t_on,t_off;
	initial begin
		$value$plusargs("freq=%0f",freq);
		$value$plusargs("duty=%0f",duty);	
		tp=1000/freq;
		t_on=((tp*duty)/100.0);
		t_off=((tp*(100-duty))/100.0);
		clk=0;
		forever begin
			clk=1;
		    #t_on;
			clk=0;
			#t_off;
		end
	end
	initial begin
		#500;
		$display("\nFrequency=%0f_MHZ",freq);
		$display("\nTime_period=%0f_ns",tp);
		$display("\nTon=%0f_ns",t_on);
		$display("\nToff=%0f_ns",t_off);
		$finish;
	end
endmodule 

//Clock Generation with Frequency and  Duty Cycle(other Than 50%) using command line Arguments with Jitter
module top();
	reg clk;
	real freq,tp,duty,jitter;
	real freq_jitter,t_on,t_off;
	initial begin
		$value$plusargs("freq=%0f",freq);
		$value$plusargs("duty=%0f",duty);
		$value$plusargs("jitter=%0f",jitter);
		$display("=======================================================");
		$display("\nFrequency=%0f_MHZ",freq);
		$display("\nDuty_cycle=%0f_%%",duty);
		$display("\nJitter=%0f_%%",jitter);
		clk=0;
		forever begin
			freq_jitter=(freq*($urandom_range(100-jitter,100+jitter))/100.0);
			tp=1000/freq_jitter;
			t_on=(tp*(duty)/100.0);
			t_off=(tp*(100-duty)/100.0);
			#5;
			clk=1;
		    #t_on;
			clk=0;
			#t_off;
		end
	end
	always@(posedge clk)begin
		$display("\nFrequency Jitter=%0f_MHz",freq_jitter);
		$display("\ntp=%0f_ns",tp);
		$display("\n T_on=%0f  Toff=%0f_ns",t_on,t_off);
	end
	initial begin
		#300;
		$finish;
	end
endmodule
