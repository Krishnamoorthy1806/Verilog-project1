//Count Frequency
module top();
	integer intA[9:0];
	integer i,count,key;
	initial begin
		for(i=0;i<10;i=i+1)begin
			intA[i]=$urandom_range(10,100);
		end
		$display("intA=%p",intA);
		count=0;
		key=87;
		for(i=0;i<10;i=i+1)begin
			if(intA[i]==key) count=count+1;
		end
		$display("Key=%0d count=%0d",key,count);
	end
endmodule
