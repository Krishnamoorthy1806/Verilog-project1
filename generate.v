//Generate For loop
module half_adder(a,b,sum,carry);
input a,b;
output sum,carry;
assign sum=a^b;
assign carry=a&b;
endmodule

module example(a,b,sum,carry);
input[3:0]a,b;
output[3:0]sum,carry;
genvar i;
generate
for(i=0;i<4;i=i+1)begin
half_adder h1(a[i],b[i],sum[i],carry[i]);
end
endgenerate
endmodule

//Testbench
module tb;
reg[3:0]a,b;
wire[3:0]sum,carry;
example dut(a,b,sum,carry);
initial begin
repeat(10)begin
{a,b}=$random;
#1;
$display("a=%d %b b=%0d %b sum=%0d %b carry=%0d %b",a,a,b,b,sum,sum,carry,carry);
end
end
endmodule




