//Full Subtractor using Half Subtractor
module half_subtractor(input a,b,output diff,borrow);
xor g1 (diff,a,b);
and g2(borrow,~a,b);
endmodule

module full_adder(input a,b,bin,output diff,brr);
wire w1,w2,w3;
half_adder d1 (.a(a),.b(b),.diff(w1),.brr(w2));
half_adder d2 (.a(w1),.b(bin),.diff(sum),.brr(w3));
or O1(brr,w2,w3);
endmodule

//Testbench For Full Subtractor
module full_subtractor_tb;
reg a,b,brrin;
wire diff,brr;
full_subtractor dut (a,b,brrin,diff,brr);
initial begin
repeat(10)begin
{a,b,brrin}=$random;
#1;
$display("a=%b b=%b brrin=%b diff=%b brr=%b",a,b,brrin,diff,brr);
end
end
endmodule

