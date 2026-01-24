module jk_msff(j,k,clk,q,qbar);
	input j,k,clk;
	output q,qbar;
	//wire clk_n;
	//wire n1,n2,n3,n4,n5,n6;
	//assign clk_n=~clk;

	//Master
	nand #1 G0(n1,j,qbar,clk);
	nand #1 G1(n2,k,q,clk);
	nand #1 G2(q,qbar,n1);
	nand #1 G3(qbar,q,n2);
	
	/*//Master
	nand #1 G0(n1,j,qbar,clk,~reset);
	nand #1 G1(n2,k,q,clk,~reset);
	nand #1 G2(n3,n4,n1);
	nand #1 G3(n4,n3,n2);

	//Slave
	nand #1 G4(n5,n3,clk_n,~reset);
	nand #1 G5(n6,n4,clk_n,~reset);
	nand #1 G6(q,n5,qbar);
	nand #1 G7(qbar,n6,q);*/
endmodule


module top();
	reg j,k,clk;
	wire q,qbar;
	jk_msff dut(j,k,clk,q,qbar);
	always #5 clk=~clk;
	initial begin
		clk=0;
		repeat(10)begin
			{j,k}=$random;
			//@(posedge clk);
			#10;
			$display("J=%b K=%b Q=%b Qbar=%b",j,k,q,qbar);
		end
		#50 $finish;
	end
endmodule 
