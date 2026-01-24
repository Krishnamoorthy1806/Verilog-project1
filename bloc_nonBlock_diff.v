//Blocking
module blocking(a,b,c,x,y);
	input a,b,c;
	output x,y;
	reg x,y;
	always@(a or b or c)begin
		x=a&b;
		y=x|c;
	end
endmodule 

//Non Blocking
module nonblocking(a,b,c,x,y);
	input a,b,c;
	output x,y;
	reg x,y;
	always@(a or b or c)begin
		x<=a&b;
		y<=x|c;
	end
endmodule


module top();
	reg a,b,c;
	wire x,y;
	//blocking dut(a,b,c,x,y);
	nonblocking dut(a,b,c,x,y);
	initial begin
		repeat(5)begin
			a=$random;
			b=$random;
			c=$random;
			#1;
			$display("a=%b b=%b c=%b x=%b y=%b",a,b,c,x,y);
		end
	end
endmodule
/*--->Blocking op
# a=0 b=1 c=1 x=0 y=1
# a=1 b=1 c=1 x=1 y=1
# a=1 b=0 c=1 x=0 y=1
# a=1 b=0 c=1 x=0 y=1
# a=1 b=0 c=1 x=0 y=1

--->Nonblocking op

# a=0 b=1 c=1 x=0 y=1
# a=1 b=1 c=1 x=1 y=1
# a=1 b=0 c=1 x=0 y=1
# a=1 b=0 c=1 x=0 y=1
# a=1 b=0 c=1 x=0 y=1

*/
