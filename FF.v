module sr_ff(clk,rst,s,r,q);
	input clk,rst,s,r;
	output reg q;
	always@(posedge clk)begin
		if(rst) q<=0;
		else begin
			case({s,r})
				2'b00:q<=q;
				2'b01:q<=1'b0;
				2'b10:q<=1'b1;
				2'b11:q<=1'bx;
			endcase
		end
	end
endmodule

//-->Testbench
module top();
	reg clk,rst,s,r;
	wire q;
	sr_ff dut (clk,rst,s,r,q);
	initial begin
		clk=0;
		forever #5 clk=~clk;
	end
	initial begin
		rst=1;
		repeat(2)@(posedge clk);
		rst=0;
		repeat(10)begin
			@(posedge clk);
			{s,r}=$random;
			#1;
			$display("s=%b r=%b q=%b qbar=%b",s,r,q,~q);
		end
			#100;
			$finish;
		/*drive(2'b00);
		drive(2'b01);
		drive(2'b10);
		drive(2'b11);
		$display("s=%b r=%b q=%b qbar=%b",s,r,q,~q);
		#100;
		$finish;*/
	end
/*	task drive(input [1:0]a);
	begin
		@(posedge clk);
		{s,r}=a;
		end
	endtask*/
endmodule
