//Data Flow Modelling
/*module half_subtractor(input a,b,output diff,borrow);
	assign diff=a^b;
	assign borrow=(~a&b);
endmodule*/

//Behavioral Modelling
/*module half_subtractor(input a,b,output reg diff,borrow);
	always@(a or b)begin
		diff=a^b;
		borrow=(~a&b);
	end
endmodule*/

//Gate Level Modelling
module half_subtractor(input a,b,output diff,borrow);
	xor g1 (diff,a,b);
	and g2(borrow,~a,b);
endmodule

