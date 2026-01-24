//Encoder 4:2
//dataFlow Modelling
/* module encoder4X2(d,y);
input[3:0]d;
output[1:0]y;
assign y[0]=d[1]|d[3];
assign y[1]=d[2]|d[3];
endmodule 

//Gatelevel Modelling
module encoder4X2(d,y);
input[3:0]d;
output[1:0]y;
or G1(y[0],d[1],d[3]);
or G2(y[1],d[2],d[3]);module encoder4X2(d,y);
input[3:0]d;
output[1:0]y;
endmodule */

//Behavioral Modelling
module encoder4X2(d,y);
input[3:0]d;
output reg[1:0]y;
always@(*)begin
case(d)
4'b0001:y=2'b00;
4'b0010:y=2'b01;
4'b0100:y=2'b10;
4'b1000:y=2'b11;
default:y=2'bx;
endcase
end
endmodule


//Testbench
module tb;
reg[3:0]d;
wire[1:0]y;
encoder4X2 dut (.d(d),.y(y));
initial begin
repeat(5)begin
d=$random;
#1;
$display("Input D=%b output Y=%b",d,y);
end
end
endmodule



