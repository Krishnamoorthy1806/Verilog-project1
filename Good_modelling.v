//Good Modelling(Non Blocking)
module trial(clk,reset,d,q1,q2,q3);
	input clk,reset,d;
	output reg q1,q2,q3;
	always@(posedge clk or negedge reset)begin
		if(!reset)begin
			q1<=0;
			q2<=0;
			q3<=0;
		end
		else begin
			q1<=d;
			q2<=q1;
			q3<=q2;
		end
	end
endmodule 

//Bad Modelling(Blocking)
module trial(clk,reset,d,q1,q2,q3);
	input clk,reset,d;
	output reg q1,q2,q3;
	always@(posedge clk or negedge reset)begin
		if(!reset)begin
			q1=0;
			q2=0;
			q3=0;
		end
		else begin
			q1=d;
			q2=q1;
			q3=q2;
		end
	end
endmodule


//Testbench
module top();
	reg clk,reset,d;
	wire q1,q2,q3;
	trial dut(clk,reset,d,q1,q2,q3);
	always #2 clk=~clk;
	initial begin
		clk=0;
		reset=0;
		d=0;
		repeat(5)begin
			#1 d=$random;
			@(posedge clk);
			#1 $display("d=%0h q1=%0h q2=%0h q3=%0h",d,q1,q2,q3);
		end
		#10 reset=1;
		$display("reset released");
		repeat(5)begin
			#1 d=$random;
			@(posedge clk);
			#1	$display("d=%0h q1=%0h q2=%0h q3=%0h",d,q1,q2,q3);
		end
		#100 $finish;
	end
	initial begin
		$dumpfile("dump.vcd");
		$dumpvars(1);
	end
endmodule


