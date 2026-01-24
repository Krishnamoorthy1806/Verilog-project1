//Data Flow Modelling
/* module half_adder(input a,b,output sum,carry);
	assign sum=a^b;
	assign carry=a&b;
endmodule */

//Gate Level Modelling
/* module half_adder(input a,b,output sum,carry);
	xor g1(sum,a,b);
	and g2(carry,a,b);
endmodule */

//Behavioral Modelling
module half_adder(input a,b,output reg sum,carry);
	always@(a or b)begin
		sum=a^b;
		carry=a&b;
	end
endmodule
