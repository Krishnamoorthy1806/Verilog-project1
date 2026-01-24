module d_ff(d,clk,q,qbar);
	input d,clk;
	output q,qbar;
	wire clk_n;
	assign clk_n=~clk;
	wire n1,n2,n3,n4,n5,n6;
	//-->Master
	and G1(n1,d,clk);
	and G2(n2,~d,clk);
	or G3(n3,n1,n4);
	or G4(n4,n2,n3);

	//-->Slave
	and G5(n5,n3,clk_n);
	and G6(n6,n4,clk_n);
	or G7(q,n5,qbar);
	or G8(qbar,n6,q);
endmodule


//Testbench
module top();
	reg d,clk;
	wire q;
	wire qbar;
	d_ff dut (d,clk,q,qbar);
	always #2 clk=~clk;
	initial begin
		clk=0;
		d=0;
		#1 $display("\n\t Q=%b QBAR=%b",q,qbar);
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
			//@(posedge clk);
			#10;

		 	$display("\n\t D=%b Q=%b QBAR=%b",d,q,qbar);

		end
	endtask
endmodule

	
