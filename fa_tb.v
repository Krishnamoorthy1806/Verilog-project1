`include"full_adder.v"
module full_adder_tb;
reg a,b,cin;
wire sum,carry;
full_adder dut (a,b,cin,sum,carry);
initial begin
repeat(10)begin
{a,b,cin}=$random;
#1;
$display("a=%b b=%b cin=%b sum=%b carry=%b",a,b,cin,sum,carry);
end
end

endmodule
