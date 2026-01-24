//Full Adder Using Half Adder
module half_adder(input a,b,output reg sum,carry);
always@(a or b)begin
sum=a^b;
carry=a&b;
end
endmodule


module full_adder(input a,b,cin,output sum,carry);
wire w1,w2,w3;
half_adder d1 (.a(a),.b(b),.sum(w1),.carry(w2));
half_adder d2 (.a(w1),.b(cin),.sum(sum),.carry(w3));
or O1(carry,w2,w3);
endmodule

//Testbench For Full Adder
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


