module sample();
	integer a;
	function reg print(input integer b);
	begin
		$display("a=%m",a);
		print=1;
	end
	endfunction
endmodule
module tb();
real s;
reg[60:0]regvec;
reg f;
sample s_inst();
initial begin
	$display("s=%m",);
	s_inst.a=200;
	f=s_inst.print(100);
end
endmodule
