//Maximum and minimum number
module tb;
integer arr[9:0];
integer i;
reg max,min,avg,sum;
	initial begin
		max=-1;
		min=100;
		for(i=0;i<10;i=i+1)begin
			arr[i]=$urandom_range(1,10);
		end
	 /*	for(i=0;i<10;i=i+1)begin
			if(arr[i]>max) begin max=arr[i];
			end
			if(arr[i]<min) begin min=arr[i];
			end
		 end */
$display("arr=%p max=%d min=%d",arr,max,min);
end
endmodule

