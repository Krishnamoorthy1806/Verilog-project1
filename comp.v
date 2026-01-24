//Comparator using case statement
module comparator(a,b,gt,eq,lt);
input a,b;
output reg gt,eq,lt;
always@(*)begin
gt=0;eq=0;lt=0;
case({a,b})
2'b10:gt=1'b1;
2'b01:lt=1'b1;
2'b00,2'b11:eq=1'b1;
endcase
end
endmodule

//Testbench
module top();
reg a,b;
wire gt,eq,lt;
comparator dut (.a(a),.b(b),.gt(gt),.eq(eq),.lt(lt));
initial begin
repeat(10)begin
{a,b}=($random)%2;
#1;
$display("a=%d b=%d gt=%d eq=%d lt=%d",a,b,gt,eq,lt);
end
end
endmodule



