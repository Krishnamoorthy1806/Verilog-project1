`include"Full_subtractor.v"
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

