//Unique value generation between 100 t0 200
module tb;
	integer arr[9:0];
	integer i,j,value;
	reg  exist;
	initial begin
	    //Initial condition is important
		for(i=0;i<10;)begin 
			value=$urandom_range(100,200);
			exist=0;
			for(j=0;j<i;j=j+1)begin
				if(value==arr[j])begin
					exist=1;
					j=i;
				end
			end
		    if(exist==0)begin
		   		arr[i]=value;
				$display("arr[%0d]=%0d",i,arr[i]);
				i=i+1;
			end

		end
        $display("arr=%p",arr); 		
	end
endmodule
//arr='{13, 16, 20, 13, 19, 15, 13, 18, 20, 17}

//Random Value Generation without using $urandom_range
/*module tb;
integer arr[10:1];
integer i;
initial begin
for(i=1;i<11;i=i+1)begin
arr[i]=((10+1)/2)+$random%(((10-1)/2)+1);
//i=i+1;
end
$display("arr=%p",arr);
end
endmodule*/

