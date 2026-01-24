//-->Implementation of ALU using block level representation
module mux_2X1(i0,i1,sel,out);
	input[31:0]i0,i1;
	input sel;
	output [31:0] out;
	assign out=sel?i1:i0;
endmodule

module mux_3X1(i0,i1,i2,sel,out);
	input[31:0]i0,i1,i2;
	input [1:0]sel;
	output reg[31:0]out;
	always@(*)begin
		case(sel)
			2'b00:out=i0;
			2'b01:out=i1;
			2'b10:out=i2;
			default:out=32'bx;
		endcase
	end
endmodule

module add32(i0,i1,sum);
	input[31:0]i0,i1;
	output [31:0]sum;
	assign sum=i0+i1;
endmodule

module sub32(i0,i1,diff);
	input[31:0]i0,i1;
	output [31:0]diff;
	assign diff=i0-i1;
endmodule

module mul32(i0,i1,prod);
	input[15:0]i0,i1;
	output [31:0]prod;
	assign prod=i0*i1;
endmodule

//Implementation of ALU
module alu_32(a,b,f,r);
	input [31:0]a,b;
	input [2:0]f;
	output [31:0]r;
	wire [31:0] addmux_out,submux_out;
	wire [31:0] add_out,sub_out,mul_out;
	mux_2X1 U1 (.i0(b),.i1(32'd1),.sel(f[0]),.out(addmux_out));
	mux_2X1 U2(.i0(b),.i1(32'd1),.sel(f[0]),.out(submux_out));
	add32   U3(.i0(a),.i1(addmux_out),.sum(add_out));
	sub32   U4(.i0(a),.i1(submux_out),.diff(sub_out));
	mul32   U5(.i0(a[15:0]),.i1(b[15:0]),.prod(mul_out));
	mux_3X1 U6(.i0(add_out),.i1(sub_out),.i2(mul_out),.sel(f[2:1]),.out(r));

endmodule

//TestBench
module top();
	reg[31:0]a,b;
	reg[2:0]f;
	wire[31:0]r;
	alu_32 dut(a,b,f,r);
	initial begin
		repeat(10)begin
			a=$random;
			b=$random;	
			f=$random;
			#1;
			$display("a=%b b=%b f=%b r=%b",a,b,f,r);
		end
	end

endmodule
