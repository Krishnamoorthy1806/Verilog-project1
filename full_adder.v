//Data  Flow Modelling
/*module full_adder(a,b,cin,sum,carry);
	input a,b,cin;
	output sum,carry;
	assign sum=a^b^cin;
	assign carry=a&b | b&cin | a&cin; 
endmodule*/

//Behavioral modelling
/*module full_adder(input a,b,cin,output reg sum,carry);
	always@(a or b or cin)begin
	sum=a^b^cin;
	carry=a&b | b&cin | a&cin; 
	end
endmodule*/

//Gate Level Modelling
module full_adder(input a,b,cin,output sum,carry);
	xor G1(w1,a,b);
	xor G2(sum,w1,cin);
	and G3(w2,a,b);
	and G4(w3,b,cin);
	and G5(w4,a,cin);
	or G6(carry,w2,w3,w4);
endmodule

