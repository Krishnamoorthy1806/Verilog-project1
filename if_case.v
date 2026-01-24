//Mux4X1 
module mux_4X1(i,s,y);
	input[3:0]i;
	input[1:0]s;
	output reg y;
	/*always@(*)begin  //using if else
		if(s==0)
			y=i[0];
		else if(s==1)
			y=i[1];
		else if(s==2)
			y=i[2];
		else if(s==3) 
			y=i[3];
		else
			y=2'bx;
	end*/
	always@(*)begin
		case(s)
			0:y=i[0];
			1:y=i[1];
			2:y=i[2];
			3:y=i[3];
		endcase
	end

endmodule

//Testbench for 4X1 Mux
module top();
	reg [3:0]i;
	reg[1:0]s;
	wire y;
	mux_4X1 dut (i,s,y);
	initial begin
		repeat(10)begin
			{i,s}=$random;
			#1;
			$display("%0t I=%b S=%b Y=%b",$time,i,s,y);
		end
	end
endmodule

