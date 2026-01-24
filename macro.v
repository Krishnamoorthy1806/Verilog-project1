module top;
	`define BUS(WIDTH,LSB) reg[WIDTH+LSB-1:LSB]
	`BUS(64,2) vec1;
	`BUS(16,1) vec2;
	`BUS(4,3) vec3;
	initial begin
		$display("vec1=%b",vec1);
		$display("vec2=%b",vec2);
		$display("vec3=%b",vec3);		
	end
endmodule
