//UP Counter
module counter(clk,reset,count);
	input clk,reset;
	output reg [3:0]count;
	always@(posedge clk or posedge reset)begin
		if (reset) count<=0;
		else count<=count+1;
	end
endmodule

//DOWN Counter
/*module counter(clk,reset,count);
	input clk,reset;
	output reg [3:0]count;
	always@(posedge clk or posedge reset)begin
		if (reset) count=0;
		else count=count-1;
	end
endmodule */

//UPDOWN COUNTER
/*module counter(clk,reset,upcount,count);
	input clk,reset,upcount;
	output reg [3:0]count;
	always@(posedge clk or posedge reset)begin
		if (reset) count=0;
		else begin
			if(upcount==1) count=count-1;
			else count=count+1;
		end
	end
endmodule

module top();
	reg clk,reset,upcount;
	wire [3:0]count;
	counter dut(clk,reset,upcount,count);
	always #2 clk=~clk;
	initial begin
		clk=0;
		reset=1;
		#1 $display("T=%0t Reset=%b Count=%b",$time,reset,count);
		#5;
		reset=0;
		upcount=0;
		@(posedge clk);
		 $monitor("T=%0t Reset=%b Count=%b %0d",$time,reset,count,count);
		#70 upcount=1;
	end
	initial begin
		#150;
		$finish;
	end
endmodule */



/*module top();
	reg clk,reset;
	wire [3:0]count;
	counter dut(clk,reset,count);
	always #2 clk=~clk;
	initial begin
		clk=0;
		reset=1;
		#1 $display("Reset=%b Count=%b",reset,count);
		#5;
		reset=0;
		@(posedge clk);
		#1 $monitor("T=%0t Reset=%b Count=%b %0d",$time,reset,count,count);
	end
	initial begin
		#150;
		$finish;
	end
endmodule*/

//Testbench for up counter
module top();
	reg clk,reset;
	wire [3:0]count;
	counter dut(clk,reset,count);
	always #5 clk=~clk;
	initial begin
		clk=0;
		reset=1;
		#17 reset=0;
		#50 reset=1;
		#15 reset=0;
		#200 $finish;
	end
	always@(count)
		 $display("T=%0t Reset=%b Count=%b %0d",$time,reset,count,count);
	initial begin
		$dumpfile("vcd.dump");
		$dumpvars(1);
	end
endmodule


