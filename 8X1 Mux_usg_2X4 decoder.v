//Decoder 2X4
//Using Case statement
module decoder([a,E,y);
	input [1:0]a;
	input E;
	output reg[3:0] y;
	always@(*)begin
		case(a)
			2'b00:y=4'b0001;
			2'b01:y=4'b0010;
			2'b10:y=4'b0100;
			2'b11:y=4'b1000;
			default:y=4'bz;
		endcase
	end
endmodule 

module mux_8X1(input i0,i1,i2,i3,i4,i5,i6,i7,s2,s1,s0,output y);
	decoder U1(.a[0](s1),.a[1](s0),.E(~s2),.y[0](i0),.y[1](i1),.y[2](i2),.y[3](i3));
	decoder U1(.a[0](s1),.a[1](s0),.E(s2),.y[0](i4),.y[1](i5),.y[2](i6),.y[3](i7));	
endmodule


//Testbench for 8X1 Mux
module top();
reg i0,i1,i2,i3,i4,i5,i6,i7,s2,s1,s0;
wire y;
mux_8X1 dut (i0,i1,i2,i3,i4,i5,i6,i7,s2,s1,s0,y);
initial begin
repeat(10)begin
{i7,i6,i5,i4,i3,i2,i1,i0,s2,s1,s0}=$random;
#1;
$display("%0t I7=%b I6=%b I5=%b I4=%b I3=%b I2=%b I1=%b I0=%b S2=%b S1=%b S0=%b Y=%b",$time,i7,i6,i5,i4,i3,i2,i1,i0,s2,s1,s0,y);
end
end
endmodule

