/*
module tb();
	reg a=1,b=0,c=1;
	reg g1;
	wire result;
	assign result=logic_operation(a,b,c);
	function reg logic_operation(input a,b,c);
		reg temp;
		begin
			temp=(a^b);
			logic_operation=(temp&c);
			if(temp && logic_operation)begin
			g1=1;
			end
			$display("temp=%b logic_operation=%b g1=%b",temp,logic_operation,g1);
	end
	endfunction
endmodule 

module top;
	integer a,b,c;
	function integer sum(input integer a,b);
		begin
			sum=a+b;
			$display("a=%0d b=%0d sum=%0d",a,b,sum);
		end
	endfunction
	initial begin
		a=1;
		b=2;
		c=sum(a,b);
		$display("c=%0d",c);
	end
endmodule */

module top;
	integer a,b,c;
	function integer sub(input integer a,b);
		begin
			sub=a-b;
			$display("a=%0d b=%0d sub=%0d",a,b,sub);
		end
	endfunction
	initial begin
		a=$urandom_range(10,100);
		b=$urandom_range(10,100);
		c=sub(a,b);
		$display("c=%0d",c);
	end
endmodule


