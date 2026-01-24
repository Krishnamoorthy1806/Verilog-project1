`timescale 1ns/1ps
//SR Flipflop
module sr_ff(clk,reset,s,r,q,qbar);
	input clk,reset,s,r;
	output reg q;
	output qbar;
	always@(posedge clk or posedge reset)begin
		if(reset) q<=0;
		else begin
			case({s,r})
				2'b00:q<=q;
				2'b01:q<=1'b0;
				2'b10:q<=1'b1;
				2'b11:q<=1'bx;
			endcase
		end
	end
	assign qbar=~q;
endmodule

//SR FF Testbench
module top();
	reg clk,reset,s,r;
	wire q;
	wire qbar;
	sr_ff dut(clk,reset,s,r,q,qbar);
	always #5 clk=~clk;
	initial begin
		clk=0;
		reset=1;
		#1 $display("\n\tReset=%b q=%b qbar=%b",reset,q,qbar);
		#5 reset=0;
		#1 $display("\n\tReset Released");
		#1 $display("\n\tReset=%b q=%b qbar=%b",reset,q,qbar);
		drive(2'b00);
		drive(2'b01);
		drive(2'b10);
		drive(2'b11);
		#50 $finish(1);
	end
	initial begin
		$dumpfile("dump.vcd");
		$dumpvars(1);
	end
	task drive(input reg[1:0]a);
		begin
			{s,r}=a;
			@(posedge clk);
			#1 $display("\n\tS=%b R=%b q=%b qbar=%b",s,r,q,qbar);
		end
	endtask
endmodule

//JK Flipflop
module jk_ff(j,k,clk,reset,q);
	input j,k,clk,reset;
	output reg q;
	always@(posedge clk)begin
		if(reset) q<=0;
		else begin
			case({j,k})
				2'b00:q<=q;
				2'b01:q<=0;
				2'b10:q<=1;
				2'b11:q<=~q;
			endcase
		end
	end
endmodule

//JK FF TestBench
module top();
	reg j,k,clk,reset;
	wire q;
    jk_ff dut(j,k,clk,reset,q);
	always #2 clk=~clk;
	initial begin
		clk=0;
		reset=1;
		#1 $display("Reset=%b q=%b qbar=%b",reset,q,~q);
		#4 reset=0;
		$display("Reset released");
		drive(2'b00);
		drive(2'b01);
		drive(2'b10);
		drive(2'b11);
		#50 $finish;
	end
	task drive(input reg[2:0]a);
		begin
		{j,k}=a;
		@(posedge clk);
		#1 $display("Reset=%b j=%b k=%b q=%b qbar=%b",reset,j,k,q,~q);
		end
	endtask
	initial begin
		$dumpfile("dump.vcd");
		$dumpvars(1);
	end
endmodule

//D Flipflop
module d_ff(d_i,clk,reset,q,qbar);
	input clk,reset;
	output reg q;
	output qbar;
	always@(posedge clk or posedge reset)begin
		if(reset) q<=0;
		else 
			q<=d_i;
	end
	assign qbar=~q;
endmodule

//Testbench
module top();
	 reg d_i,clk,reset;
	wire q;
	wire qbar;
	d_ff dut (d_i,clk,reset,q,qbar);
	always #2 clk=~clk;
	initial begin
		clk=0;
		reset=1;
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
			d_i=a;
			@(posedge clk);
		 	#1 $display("\n\t D=%b Q=%b QBAR=%b",d_i,q,qbar);

		end
	endtask
endmodule

//T Flipflop
module t_ff(t,clk,reset,q,qbar);
	input t,clk,reset;
	output reg q;
	output qbar;
	always@(posedge clk or posedge reset)begin
		if(reset) q<=0;
		else begin
			if(t==0) q<=q;
			else q<=~q;
		end
	end
	assign qbar=~q;
endmodule

//T FF Testbench
module top();
	reg t,clk,reset;
	wire q;
	wire qbar;
	t_ff dut (t,clk,reset,q,qbar);
	always #2 clk=~clk;
	initial begin
		clk=0;
		reset=1;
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
			t=a;
			@(posedge clk);
		 	#1 $display("\n\t T=%b Q=%b QBAR=%b",t,q,qbar);

		end
	endtask
endmodule



	
