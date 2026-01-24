//First occurance of the data
module tb;
	integer arr[9:0];
	integer i,k,found_index;
	initial begin
		for(i=0;i<10;i=i+1)begin
			arr[i]=$urandom_range(1,50);
			$display("arr[%0d]=%0d",i,arr[i]);
		end
		$display("arr=%p",arr);
		found_index=-1;
		k=41;
		for(i=9;i>-1;i=i-1)begin
			if(arr[i]==k)begin
				found_index=i;
			end
		end
		if(found_index>=0)
			$display("arr=%p k=%0d found_index=%0d",arr,k,found_index);
		else
			$display("arr=%p k=%0d ",arr,k);

	end
endmodule


