//Gates using nand gate
module nor_gate(a,b,y);
	input a,b;
	output y;
	assign y=~(a|b);
endmodule

/*//NOT Gate
module not_gate(a,y);
	input a;
	output y;
	nor_gate G1(.a(a),.b(a),.y(y));
endmodule 

//AND GATE
module and_gate(a,b,y);
	input a,b;
	output y;
	wire n1,n2;
	nor_gate G1(.a(a),.b(a),.y(n1));
	nor_gate G2(.a(b),.b(b),.y(n2));
	nor_gate G3(.a(n1),.b(n2),.y(y));

endmodule  

//NAND GATE
module nand_gate(a,b,y);
	input a,b;
	output y;
	wire n1,n2,n3;
	nor_gate G1(.a(a),.b(a),.y(n1));
	nor_gate G2(.a(b),.b(b),.y(n2));
	nor_gate G3(.a(n1),.b(n2),.y(n3));
	nor_gate G4(.a(n3),.b(n3),.y(y));

endmodule 

//OR GATE
module or_gate(a,b,y);
	input a,b;
	output y;
	wire n1;
	nor_gate G1(.a(a),.b(b),.y(n1));
	nor_gate G2(.a(n1),.b(n1),.y(y));
endmodule */

//XOR GATE
module xor_gate(a,b,y);
	input a,b;
	output y;
	wire n1,n2,n3,n4;
	nor_gate G1(.a(a),.b(b),.y(n1));
	nor_gate G2(.a(a),.b(n1),.y(n2));
	nor_gate G3(.a(b),.b(n1),.y(n3));
	nor_gate G4(.a(n2),.b(n3),.y(n4));
	nor_gate G5(.a(n4),.b(n4),.y(y));

endmodule 

/*//XNOR GATE
module xnor_gate(a,b,y);
	input a,b;
	output y;
	wire n1,n2,n3;
	nor_gate G1(.a(a),.b(b),.y(n1));
	nor_gate G2(.a(a),.b(n1),.y(n2));
	nor_gate G3(.a(b),.b(n1),.y(n3));
	nor_gate G4(.a(n2),.b(n3),.y(y));
endmodule */

//Testbench
module tb;
	reg a,b;
	wire y;
	//nand_gate dut (a,b,y);
	//and_gate dut (a,b,y);
	//or_gate dut(a,b,y);
	//nor_gate dut(a,b,y);
   	xor_gate dut(a,b,y);
	//xnor_gate dut(a,b,y);
    initial begin
		repeat(10)begin			
			{a,b}=$urandom;
			#1;
			$display("a=%b b=%b  y=%b",a,b,y);
		end
	end
endmodule

/*//Testbench For Not
module tb;
	reg a;
	wire y;
	not_gate dut(a,y);
    initial begin
		repeat(10)begin			
			a=$urandom;
			#1;
			$display("a=%b  y=%b",a,y);
		end
	end
endmodule*/



