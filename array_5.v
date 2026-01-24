//Real value Generation between 1 to 2
module top();
	real realA[9:0];
	integer i;
	integer VAL;
	initial begin
		for(i=0;i<10;i=i+1)begin
			VAL=$urandom_range(150,200);
			realA[i]=VAL/100.0;
			$display("realA[%0d]=%.2f",i,realA[i]);
		end
	end
endmodule


//

