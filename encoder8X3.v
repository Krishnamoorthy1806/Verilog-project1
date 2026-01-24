//priority_Encoder 8X3 using case
module encoder(d,y);
input [7:0]d;
output reg[2:0]y;
always@(*)begin
casex(d)
8'b0000_0001:y=3'b000;
8'b0000_001x:y=3'b001;
8'b0000_01xx:y=3'b010;
8'b0000_1xxx:y=3'b011;
8'b0001_xxxx:y=3'b100;
8'b001x_xxxx:y=3'b101;
8'b01xx_xxxx:y=3'b110;
8'b1xxx_xxxx:y=3'b111;
default:y=3'bx;
endcase
end
endmodule
//Testbench 
module tb;
reg [7:0]d;
wire[2:0]y;
encoder dut(.*);
initial begin
//$monitor("time=%0t Input Values:D=%b Output Values:Y=%b",$time,d,y);
repeat(10)begin
d=$random;
#1;
end
end
initial
$monitor("time=%0t Input Values:D=%b Output Values:Y=%b",$time,d,y);
endmodule

