module top();
	reg[3:0]a;
	reg[25*8:1]b;
	reg[8:1]c;
	initial begin
		repeat(10)begin
			a=$random();
			b="HELLO EVERYONE";
			c="z";
			$display("Time=%0t a=%b %o %d %h %e %f %g ",$time,a,a,a,a,a,a,a);
		end
		$display(" STRING:- %0s",b);
		$display("Character:- %c",c);
	end
endmodule

module sample();
	integer a;
	function reg print(input integer b);
	begin
		$display("a=%0m",a);
		print=1;
	end
	endfunction
endmodule
module top1();
	real s;
	reg [63:0] regvec;
	reg f;
	sample s_inst();
	initial begin
		$display("s=%m",s);
		s_inst.a=200;
		f=s_inst.print(100);
	end
endmodule

module top2();
	reg[25*8:1] str;
	integer a,my_net;
	initial begin
		a='b1;
		str=$sformatf("%v",my_net);
		if(a&&(str=="We1"))$display("a is weak 1");
	end
endmodule
