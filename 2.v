//-->Implementation of full subtractor using 2:4 decoder
module decoder(a,e,y);
	input [1:0]a;
	input e;
	output reg [3:0]y;
	always@(*)begin
		y=4'b0;
		if(e==1)begin
		case(a)
			2'b00:y=4'b0001;
			2'b01:y=4'b0010;
			2'b10:y=4'b0100;
			2'b11:y=4'b1000;
		endcase
		end
	end
endmodule

module fs(a,b,bin,diff,borrow);
	input a,b,bin;
	output diff,borrow;
	wire[7:0]n;
	decoder U1(.a({b,bin}),.e(~a),.y(n[3:0]));
	decoder U2(.a({b,bin}),.e(a),.y(n[7:4]));
		
	or G1(diff,n[1],n[2],n[4],n[7]);
	or G2(borrow,n[1],n[2],n[3],n[7]);


endmodule

//-->Testbench
module top();
	reg a,b,bin;
	wire diff,borrow;
	integer i;
	fs dut(a,b,bin,diff,borrow);
	initial begin
		for(i=0;i<8;i=i+1)begin
			{a,b,bin}=i;
			#1;
			$display("A=%b B=%b C=%b || Diff=%b Borrow=%b",a,b,bin,diff,borrow);
		end
	end
endmodule
