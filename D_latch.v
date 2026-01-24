//D Latch using DataFlow Modelling
/*module d_latch(d,q,qbar);
	input d;
	output q,qbar;
	assign q=~(~d|qbar);
	assign qbar=~(d|q);
endmodule */

//D Latch using Gate Level Modelling
/*module d_latch(d,q,qbar);
	input d;
	output q,qbar;
	nor G1(q,~d,qbar);
	nor G2(qbar,d,q);
endmodule */

//D Latch using  Behavioral Modelling
module d_latch(d,q,qbar);
	input d;
	output reg q,qbar;
	always@(*)begin	
		q<=d;
		qbar<=~d;
	end
endmodule 



//Testbench
module top();
	integer seed;
	reg d;
	wire q,qbar;
	d_latch dut (d,q,qbar);
	initial begin
		seed=19;
		repeat(10)begin
			d=$random(seed);
			#1;
			$display("d=%b q=%b qbar=%b",d,q,qbar);
		end
	end
endmodule
