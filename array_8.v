//Write Verilog code to sort an array of 10 random integers using Bubble Sort.
module top();
	integer intA[9:0];
	integer i,j,temp;
	initial begin
		for(i=0;i<10;i=i+1)begin
			intA[i]=$urandom_range(100,200);
		end
		$display("Array=%p",intA);
		for(i=0;i<10;i=i+1)begin
			for(j=0;j<10;j=j+1)begin
			//for(j=0;j<9-i;j=j+1)begin
				if(intA[j]>intA[j+1])begin
					temp=intA[j];
					intA[j]=intA[j+1];
					intA[j+1]=temp;
				end
			end

		end
		$display("Array=%p",intA);
	end
endmodule

//Find How many odd and How many even numbers are there in an array
/*module top();
	integer intA[9:0];
	integer i,odd_count,even_count;
	initial begin
		for(i=0;i<10;i=i+1)begin
			intA[i]=$urandom_range(10,20);
		end
		$display("Array=%p",intA);
		odd_count=0;
		even_count=0;
		for(i=0;i<10;i=i+1)begin
			if(intA[i]%2 == 0)even_count=even_count+1;
			else odd_count=odd_count+1;
		end
		$display("Even_count=%0d   Odd_count=%0d",even_count,odd_count);
	end
endmodule*/
