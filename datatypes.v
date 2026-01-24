`timescale 1ns/100ps
module tb();
	//real r;
	//integer k;
	time t;
	realtime rt;
	initial begin
		#1.623;
		t=$time;
		rt=$realtime;
		$display("t=%f,rt=%f",t,rt);
		/*r=2.9;
		$display("Default Value of Real=%f",r);
		k=r;
		$display("Default value of integer=%0d",k);*/
	end
endmodule

//2)
module top();
	time t;
	realtime rt;
	initial begin
		#1.6234;
		t=$time;
		rt=$realtime;
		$display("t=%.2f rt=%.2f",t,rt);
	end
endmodule
