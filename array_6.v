//Write Verilog code to declare an array of 10 integers, assign each value as (i+1)*5, and display all values.
/*
module tb;
integer arr[9:0];
integer i;
initial begin
for(i=0;i<10;)begin
arr[i]=(i+1)*5;
$display("arr[%0d]=%0d",i,arr[i]);
i=i+1;
end
$display("arr=%p",arr);
end
endmodule
*/
 //arr='{50, 45, 40, 35, 30, 25, 20, 15, 10, 5}

//Write a module that stores 10 values in an array and reverses the array contents. Print before and after reversing.
module top();
	integer intA[9:0];
	integer i;
	integer st_loc,end_loc,temp;
	initial begin
		for(i=0;i<10;i=i+1)begin
			intA[i]=$urandom_range(10,20);
		end
		$display("intA=%p",intA);
		st_loc=0;
		end_loc=9;
		while(st_loc<end_loc)begin
			temp=intA[st_loc];
			intA[st_loc]=intA[end_loc];
			intA[end_loc]=temp;
			st_loc=st_loc+1;
			end_loc=end_loc-1;

		end
		$display("After Reversing Array=%p",intA);
	end
endmodule





// arr='{19, 12, 3, 3, 11, 7, 3, 3, 11, 13}
// arr='{13, 11, 3, 3, 7, 11, 3, 3, 12, 19}
