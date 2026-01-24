//ALU Implementation using function
//1)
module top();
	reg [15:0]a,b;
	reg[3:0]operation;
	integer c;

	parameter ADD = 4'b0000;
	parameter SUB = 4'b0001;
	parameter MUL = 4'b0010;
	parameter DIV = 4'b0011;
	parameter MOD = 4'b0100;
	parameter POW = 4'b0101;
	parameter LEFT_SHIFT = 4'b0110;
	parameter RIGHT_SHIFT = 4'b0111;

	function reg[31:0] alu(input [15:0] a,b,input [3:0] operation);
		begin
			case(operation)
				ADD:alu=a+b;
				SUB:alu=a-b;
				MUL:alu=a*b;
				DIV:alu=a/b;
				MOD:alu=a%b;
				POW:alu=a**b;
				LEFT_SHIFT:alu=a<<b;
				RIGHT_SHIFT:alu=a>>b;
				
			endcase
		end
	endfunction
	initial begin
		a=$urandom_range(10,20);
		b=$urandom_range(1,10);
		operation=MUL;
		c=alu(a,b,operation);
		$display("A=%0d b=%0d operation=%b c=%0d",a,b,operation,c);
	end
endmodule

//2)
module top();
	integer c;
	reg[7:0]a,b;
	reg[3:0]operation;
	parameter ADD=4'b0001;
	parameter SUB=4'b0010;
	parameter MUL=4'b0011;
	parameter DIV=4'b00100;
	parameter MOD=4'b0101;
	parameter POW=4'b0110;
	parameter LEFT_SHIFT=4'b0111;
    parameter RIGHT_SHIFT=4'b1000;
	function reg[31:0]alu_fun(input[7:0]a,input[7:0]b,input[3:0]operation);
		begin
			case(operation)
				ADD:begin
					alu_fun=a+b;
				end
				SUB:begin
					alu_fun=a-b;
				end
				MUL:begin
					alu_fun=a*b;
				end
				DIV:begin
					alu_fun=a/b;
				end
				MOD:begin
					alu_fun=a%b;
				end
				POW:begin
					alu_fun=a**b;
				end
				LEFT_SHIFT:begin
					alu_fun=a<<2;
				end
				RIGHT_SHIFT:begin
					alu_fun=a>>4;
				end
			endcase
		end
	endfunction
	initial begin
	//	repeat(10)begin
			a=$urandom_range(10,50);
			b=$urandom_range(10,50);
			operation=LEFT_SHIFT;
			c=alu_fun(a,b,operation);
			$display("\t\na=%0d %0b",a,a);
			$display("\t\nb=%0d %0b",b,b);
			$display("\t\nc=%0d %0b",c,c);

	//	end
	end
endmodule
