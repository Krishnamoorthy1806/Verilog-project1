//Factorial
module tb;
	initial
	$display("factorial of 4=%1d",factorial(4));

	function automatic integer factorial(input integer num);
		begin
			if(num>1)
				factorial=num*factorial(num-1);
			else
				factorial=1;

		end
	endfunction
endmodule
