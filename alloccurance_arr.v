//All occurance
module tb;
	integer arr[9:0];
	integer i,k;
	initial begin
		for(i=0;i<10;i=i+1)begin
			arr[i]=$urandom_range(1,50);
			$display("arr[%0d]=%0d",i,arr[i]);
		end
		$display("arr=%p",arr);
		k=41;
		for(i=0;i<10;i=i+1)begin
			if(arr[i]==k)begin
				$display("Found Index=%0d",i);
			end
		end
	//	$display(

	end
endmodule


