//Decoder 2X4
//Using Case statement
module decoder(a1,a0,E,y0,y1,y2,y3);
	input a1,a0;
	input E;
	output reg y0,y1,y2,y3;
	always@(*)begin
		case({a1,a0})
			2'b00:y0=1'b1;
			2'b01:y1=1'b1;
			2'b10:y2=1'b1;
			2'b11:y3=1'b1;
			//default:y=1'bz;
		endcase
	end
endmodule 

module mux_8X1( i0,i1,i2,i3,i4,i5,i6,i7,s2,s1,s0, y);
	input i0,i1,i2,i3,i4,i5,i6,i7,s2,s1,s0;
	output y;
	wire n1,n2;
	decoder U1(.a0(s1),.a1(s0),.E(~s2),.y0(i0),.y1(i1),.y2(i2),.y3(i3));
	decoder U2(.a0(s1),.a1(s0),.E(s2),.y0(i4),.y1(i5),.y2(i6),.y3(i7));	
	or G1(n1,i0,i1,i2,i3);
	or G2(n2,i4,i5,i6,i7);
	or G3(y,n1,n2);
endmodule


//Testbench for 8X1 Mux
module top();
	reg i0,i1,i2,i3,i4,i5,i6,i7,s2,s1,s0;
	wire y;
	mux_8X1 dut (i0,i1,i2,i3,i4,i5,i6,i7,s2,s1,s0,y);
	initial begin
		repeat(10)begin
			//{i7,i6,i5,i4,i3,i2,i1,i0,s2,s1,s0}=$random;
			{i7,i6,i5,i4,i3,i2,i1,i0,s2,s1,s0}=8'b1111_1111;
			{s2,s1,s0}=$random;
			#1;
			$display("%0t I7=%b I6=%b I5=%b I4=%b I3=%b I2=%b I1=%b I0=%b S2=%b S1=%b S0=%b Y=%b",$time,i7,i6,i5,i4,i3,i2,i1,i0,s2,s1,s0,y);
		end
	end
endmodule

