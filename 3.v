module add(a,b,c);
	input a,b;
	output c;
	assign c=a+b;
endmodule

module top();
	 reg a,b;
	wire c;
	add dut(a,b,c);
	initial begin
		repeat(10)begin
			{a,b}=$random;
			#1;
			$display("A=%b B=%b || C=%b",a,b,c);
		end
	end
	
endmodule
