module top();
	integer count;
	reg[8*20:1]name;
	initial begin
		$value$plusargs("count=%0d",count);
		$value$plusargs("name=%0s",name);
	end
	initial begin
		$display("count=%0d",count);
		$display("name-%0s",name);
	end
endmodule 


