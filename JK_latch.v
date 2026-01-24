//JK Latch using DataFlow Modelling
module jk_latch(j,k,en,q,qbar);
	input j,k;
	output q,qbar;
	wire s,r;
	assign s=(j&qbar);
	assign r=(k&q);
	assign q=~(r|qbar);
	assign qbar=~(s|q);
endmodule 

//SR Latch using Gate Level Modelling
module jk_latch(j,k,en,q,qbar);
	input j,k,en;
	output q,qbar;
	and G1(s,j,en,qbar);
	and G2(r,k,en,q);
	nor G3(q,r,qbar);
	nor G4(qbar,s,q);
endmodule 

//SR Latch using  Behavioral Modelling
/*module sr_latch(s,r,q,qbar);
	input s,r;
	output reg q,qbar;
	always@(*)begin
		if(s!=r)begin
			q<=s;
			qbar<=r;
		end
	end
endmodule */



//Testbench
module top();
	integer seed;
	reg j,k,en;
	wire q,qbar;
	jk_latch dut (j,k,en,q,qbar);
	initial begin
		seed=2025;
		repeat(10)begin
			{j,k,en}=$random(seed);
			#1;
			$display("j=%b k=%b en=%b q=%b qbar=%b",j,k,en,q,qbar);
		end
	end
endmodule

