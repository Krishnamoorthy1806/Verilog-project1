module top;
	real r;
	initial begin
		r=$clog2(65);
		$display("r=%f",r);
		r=$clog2(128);
		$display("r=%f",r);
	end
endmodule

