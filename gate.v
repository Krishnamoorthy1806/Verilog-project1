
module gate(a,b,y);
	input a,b;
	output y;
	and #5(y,a,b);
endmodule

module top();
	reg a,b;
	wire y;
	integer seed=12;
	gate u1(a,b,y);
	initial begin
		repeat(10)begin
		{a,b}=$random(seed);
		#5;
		$display("%0t a=%b b=%b y=%b",$time,a,b,y);
		end
	end
endmodule
