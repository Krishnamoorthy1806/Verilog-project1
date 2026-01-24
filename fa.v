//-->Implementation of full adder using all types of modelling
//1)Dataflow
module dataflow(a,b,cin,sum,carry);
	input a,b,cin;
	output sum,carry;
	/*//-->Type 1
	assign sum = a^b^cin;
	assign carry = a&b |b&cin |a&cin;*/
	//-->Type 2
	assign {sum,carry}=a+b+cin;

endmodule

//2)Gate Level 
module gatelevel(a,b,cin,sum,carry);
	input a,b,cin;
	output sum,carry;
	xor G1(w1,a,b);
	xor G2(sum,w1,cin);
	and G3(w2,a,b);
	and G4(w3,b,cin);
	and G5(w4,a,cin);
	or G6(carry,w2,w3,w4);
endmodule

//3)Behavioral 
module behavioral(a,b,cin,sum,carry);
	input a,b,cin;
	output reg sum,carry;
	always@(*)begin
	//-->Type 1
	 sum = a^b^cin;
	 carry = a&b |b&cin |a&cin;
	//-->Type 2
	{sum,carry}=a+b+cin;
		
	end
endmodule

//-->Testbench
module top();
	reg a,b,cin;
	wire sum,carry;
	//dataflow dut (a,b,cin,sum,carry);
	//gatelevel dut (a,b,cin,sum,carry);
	behavioral dut (a,b,cin,sum,carry);
	initial begin
		repeat(10)begin
			{a,b,cin}=$random;
			#1;
			$display("A=%b B=%b Cin=%b Sum=%b Carry=%b",a,b,cin,sum,carry);
		end
	end
endmodule
