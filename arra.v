module top();
	real intA[9:0];
	real intB[9:0];
	integer i;
	initial begin
		for(i=0;i<10;i=i+1)begin
			intA[i]=$urandom_range(4,5)/10.0;
			intB[i]=intA[i]+1;
			//$display("intA[%0d]=%0d",i,intA[i]);
			//$display("i=%0d intA=%0d",i,intA[i]);
			$display("Array at index=%0d has %0f",i,intB[i]);
		end
			if(intA[i]==intB[i]) $display("Array Matched");
			else $display("Array Mismatched");

	end
endmodule
