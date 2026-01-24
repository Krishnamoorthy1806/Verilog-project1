//Gates using 1X2 Demux
module demux_1X2(input i,sel,output[1:0]y);
assign y[0]=~sel&i;
assign y[1]=sel&i;
endmodule
//Not gate and Buffer
module gate_not(input a,output y);
demux_1X2 U1(.i(1),.sel(a),.y(y));
endmodule
//Testbench
module top();
reg a;
wire y;
gate_not dut (a,y);
initial begin
repeat(5)begin
{a}=$random;
#1;
$monitor("a=%b  y=%b",a,y);
end
end
endmodule


