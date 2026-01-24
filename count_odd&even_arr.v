module tb;
	integer arr[9:0];
	integer i;
	integer count_odd,count_even;
	initial begin
		count_odd=0;
		count_even=0;
		for(i=0;i<10;i=i+1)begin
			arr[i]=$urandom_range(10,50);
			$display("arr[%0d]=%0d",i,arr[i]);
			if(arr[i]%2==0)count_even=count_even+1;
			else count_odd=count_odd+1;
		end
		$display("arr=%p Count_Odd=%0d Count_Even=%0d",arr,count_odd,count_even);
	end
endmodule

