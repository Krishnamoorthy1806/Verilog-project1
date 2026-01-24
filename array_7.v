//Write a testbench that generates 10 random values using $urandom_range(0, 255) into an array, and find the maximum, minimum, and average value.
module tb;
integer arr[9:0];
integer i;
integer max,min,avg,sum;
initial begin
max=-1;
min=999;
sum=0;
for(i=0;i<10;i=i+1)begin
arr[i]=$urandom_range(0,255);
end
$display("arr=%p",arr);
for(i=0;i<10;i=i+1)begin
	if(arr[i]>max)  max=arr[i];
	if(arr[i]<min)  min=arr[i];
	sum=sum+arr[i];
end
avg=sum/10.0;
$display("max=%0d min=%0d sum=%0d avg=%0d",max,min,sum,avg);
end
endmodule

