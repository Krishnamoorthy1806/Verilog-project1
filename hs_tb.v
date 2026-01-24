`include"half_subtractor.v"
/*module half_subtractor_tb;
reg a,b;
wire diff,borrow;
half_subtractor dut(a,b,diff,borrow);
initial begin
repeat(5)begin
{a,b}=$random;
#1;
$display("$time=%0t a=%b b=%b diff=%b borrow=%b",$time,a,b,diff,borrow);
end
end
endmodule */

module half_subtractor_tb;
reg a,b;
wire diff,borrow;
half_subtractor dut(a,b,diff,borrow);
initial begin
a=0;b=0;
#10 a=0;b=1;
#10 a=1;b=0;
#10 a=1;b=1;
#50 $finish;
end
always@(*)
$display("$time=%0t a=%b b=%b diff=%b borrow=%b",$time,a,b,diff,borrow);
endmodule
//# $time=0 a=0 b=0 diff=0 borrow=0
//# $time=10 a=0 b=1 diff=1 borrow=1
//# $time=20 a=1 b=0 diff=1 borrow=0
//# $time=30 a=1 b=1 diff=0 borrow=0

