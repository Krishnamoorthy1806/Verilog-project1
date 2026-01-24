module top();
	reg [3:0]a,b;
	reg cin;
	reg [3:0]sum;
	reg carry;
	function reg[4:0] fa(input reg[3:0] a,b,input reg cin);
		begin
			fa=a+b+cin;
		end
	endfunction
	initial begin
		repeat(10)begin
			a=$random;
			b=$random;
			cin=$random;
			{carry,sum}=fa(a,b,cin);
			$display("a=%d  %b b=%d %b cin=%d %b sum=%d %b carry=%d %b",a,a,b,b,cin,cin,sum,sum,carry,carry);
		end
	end
	endmodule
