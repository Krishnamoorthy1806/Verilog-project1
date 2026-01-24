//grnerate a random number from 10 t0 100 array size will be 10
module top();
integer arr[9:0];
integer i,fd;
initial begin
	fd=$fopen("sample.Txt");
	for(i=0;i<10;i=i+1)begin
		arr[i]=$urandom_range(10,100);
		$fdisplay(fd,"arr[%0d]=%0d",i,arr[i]);
		//$fmonitor(fd,"arr[%0d]=%0d",i,arr[i]);
		$display("arr[%0d]=%0d",i,arr[i]);

	end

$display("arr=%p",arr);
fd=$fopen("sample.Txt");
$fdisplay(fd,"arr=%p",arr);
end
endmodule
