module tb;
	integer arr[9:0];
	integer i;
	integer max,min,sum,avg;
	initial begin
		max=-1;
		min=999;
		sum=0;
		avg=0;
		for(i=0;i<10;i=i+1)begin
			arr[i]=$urandom_range(0,255);
			$display("arr[%0d]=%0d",i,arr[i]);
			if(arr[i]>max)begin 
				max=arr[i];
			end
			if(arr[i]<min)begin
				min=arr[i];
			end
			sum=sum+arr[i];
			avg=sum/10.0;
		
		end
		$display("arr=%p max=%0d min=%0d sum=%0d avg=%0d",arr,max,min,sum,avg);
	end
endmodule

