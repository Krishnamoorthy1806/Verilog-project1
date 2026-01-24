module binary_gray(b,g);
parameter N=5;
input[N-1:0]b;
output[N-1:0]g;
assign g={b[N-1],b[N-1:1]^b[N-2:0]};
endmodule

//Testbench
module top();
parameter N=10;
reg[N-1:0]b;
wire[N-1:0]g;
binary_gray #(.N(N)) dut (.b(b),.g(g));
initial begin
repeat(5)begin
b=$random;
#1;
$display("b=%b g=%b",b,g);
end
end
endmodule
