//Display an array size 10  with random number 1 to 100 and also even position is odd division of 5 and odd position is even division of 5
module top();
	integer intA[9:0];
	integer i,val;
	initial begin
		for(i=0;i<10;)begin
			val=$urandom_range(1,100);
			if(val%5 == 0)begin
				if(i%2==0 && val%2!=0) begin
					intA[i]=val;
					i=i+1;
				end
				else if(i%2!=0 && val%2 == 0) begin
					intA[i]=val;
					i=i+1;
				end
			end
		end
		$display("VAL=%p",intA);
	end
endmodule
