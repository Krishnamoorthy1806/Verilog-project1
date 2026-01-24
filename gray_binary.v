module gray_binary(g,b);
parameter N=5;
input[N-1:0]g;
output[N-1:0]b;
assign b={g[N-1],b[N-1:1]^g[N-2:0]};
endmodule

//Testbench
module top();
parameter N=10;
reg[N-1:0]g;
wire[N-1:0]b;
gray_binary #(.N(N)) dut (.b(b),.g(g));//Parameter overriding
initial begin
repeat(5)begin
g=$random;
#1;
$display("g=%b b=%b",g,b);
end
end
endmodule
