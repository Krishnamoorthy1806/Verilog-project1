`include"half_adder.v"
module half_adder_tb;
reg a,b;
wire sum,carry;
half_adder dut(a,b,sum,carry);
initial begin
a=0;b=0;
#1;
$display("a=%b b=%b sum=%b carry=%b",a,b,sum,carry);
a=0;b=1;
#1;
$display("a=%b b=%b sum=%b carry=%b",a,b,sum,carry);
a=1;b=0;
#1;
$display("a=%b b=%b sum=%b carry=%b",a,b,sum,carry);
a=1;b=1;
#1;
$display("a=%b b=%b sum=%b carry=%b",a,b,sum,carry);
end
endmodule
