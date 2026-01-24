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

//TestBench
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
	
