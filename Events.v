/*
module top();
	event e1,e2,e3;
	initial begin
	@e1;
	$display("EVENT:-1");
	->e2;
	end
	initial begin
	@e3;
	$display("EVENT:-2");
	end
	initial begin
	@e2;
	$display("EVENT:-3");
	->e3;
	end
	initial begin
	$display("EVENT:-4");
	->e1;
	end
endmodule */
 module top();
 event e1;
 reg[30*8:1]testname;
 	initial begin
	@e1;
	$display("running %0s test",testname);
	end
	initial begin
	$display("reading the test name");
	$value$plusargs("testname=%0s",testname);
	->e1;
	end
 endmodule
