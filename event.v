module top();
	event e1;
	reg[30*8:1]testname;
	initial begin
		@(e1);
		$display("running %0s test",testname);
	end
	initial begin
		$display("reading the testname");
		$value$plusargs("testname=%s",testname);
		->e1;
	end
endmodule
