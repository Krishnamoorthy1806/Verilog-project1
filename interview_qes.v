//Write a code for Any Mathematical Table
/*module top();
	parameter WIDTH=20;
	parameter NUM=3;
	integer intA[WIDTH-1:0];
	integer i;
	initial begin
		for(i=0;i<WIDTH;i=i+1)begin
			intA[i]=i*NUM;
			$display("intA[%0d]=%0d",i,intA[i]);
		end
		
	end
endmodule */

//Write a code for Generating random variable and print in Asc/Des Order and find Max and Minimum Number 
/*`define VAL 20
`define MAX_VAL 100
`define MIN_VAL 10
module top();
	integer intA[`VAL-1:0];
	integer i,j,Num,temp;
	reg exist;
	initial begin//{
		for(i=0;i<`VAL;)begin//{
			Num=$urandom_range(`MIN_VAL,`MAX_VAL);
			exist=0;
			for(j=0;j<i;j=j+1)begin//{
				if(intA[j]==Num)begin//{
					exist=1;
					i=j;
				end//}
			end//}
			if(exist==0)begin//{
				intA[i]=Num;
				//$display("intA[%0d]=%0d",i,intA[i]);
				i=i+1;
			end//}
		end//}
		$display("\nBefore Sorting Array");
		$display("\nintA=%p",intA);
		for(i=0;i<`VAL;i=i+1)begin//{
			for(j=i+1;j<`VAL;j=j+1)begin//{
				if(intA[i]<intA[j])begin//{
					temp=intA[i];
					intA[i]=intA[j];
					intA[j]=temp;
				end//}
			end//}
			//$display("intA[%0d]=%0d",i,intA[i]);
		end//}
		$display("\nAfter Sorting Array in Decending Order ");
		$display("\nintA=%p",intA);
		for(i=0;i<`VAL;i=i+1)begin//{
			for(j=i+1;j<`VAL;j=j+1)begin//{
				if(intA[i]>intA[j])begin//{
					temp=intA[i];
					intA[i]=intA[j];
					intA[j]=temp;
				end//}
			end//}
		//	$display("intA[%0d]=%0d",i,intA[i]);
		end//}

		$display("\nAfter Sorting Array in Ascending Order ");
		$display("\nintA=%p",intA);	
		$display("\n Maximum Number=%0d",intA[`VAL-1]);
		$display("\n Minimum Number=%0d",intA[0]);


	end//}
endmodule */

//Write a verilog code for declare 3 Arrays,Generate random data for Two Array And Add it to the 3rd Array
/*module top();
	integer intA[9:0];
	integer intB[9:0];
	integer intC[9:0];
	integer i;
	initial begin
		for(i=0;i<10;i=i+1)begin
			intA[i]=$urandom_range(10,90);
			intB[i]=$urandom_range(10,90);
			intC[i]=intA[i]+intB[i];
			$display("%0d || intA=%0d || intB=%0d || intC=%0d ",i,intA[i],intB[i],intC[i]);
		end
		
	end
endmodule */

//Write a Program to check even and odd value of the data
/*module top();
	integer intA[9:0];
	integer i,VAL;
	integer even,odd;
	initial begin
		even=0;
		odd=0;
		for(i=0;i<10;i=i+1)begin
			//intA[i]=$urandom_range(10,90);
			VAL=((90+10)/2)+$random % (((90-10)/2)+1);
			$display("VAL=%0d",VAL);
			if(VAL%2==0)begin
				even=even+1;
			end
			else 
				odd=odd+1;
		end
		$display("Number of Even Numbers=%0d",even);
		$display("Number of Odd Numbers=%0d",odd);

	end
endmodule */

//Patern Generation 0 1 0 1 0 1 0 1 0 1 0 1 0 1
/*module top();
	integer intA[9:0];
	integer i;
	initial begin
		for(i=0;i<10;i=i+1)begin
			if(i%2==0)
				intA[i]=0;
			else
			 	intA[i]=1;
			$display("intA[%0d]=%0d",i,intA[i]);
		end
	end
endmodule
//Patern Generation 1 0 1 0 1 0 1 0 1 0 1 0 1 0 1
module top();
	integer intA[9:0];
	integer i;
	initial begin
		for(i=0;i<10;i=i+1)begin
			if(i%2==0)
				intA[i]=1;
			else
			 	intA[i]=0;
			$display("intA[%0d]=%0d",i,intA[i]);
		end
	end
endmodule*/

//Write a verilog code for declare 3 Arrays,Generate random data for Two Array And Add it to the 3rd Array with random Index
/*module top();
	integer intA[9:0];
	integer intB[9:0];
	integer intC[9:0];
	integer i,a,b;
	initial begin
		for(i=0;i<10;i=i+1)begin
			intA[i]=$urandom_range(10,90);
			intB[i]=$urandom_range(10,90);
		end
		for(i=0;i<10;i=i+1)begin
			a = $urandom_range(0,9);
			b = $urandom_range(0,9);
			intC[i]=intA[a]+intB[b];
			$display(" intA[%0d]=%0d || intB[%0d]=%0d || intC[%0d]=%0d ",a,intA[a],b,intB[b],i,intC[i]);
		end
	end
endmodule */

//Pattern Generation 1 22 333 4444  55555 666666
module top();
	integer intA[9:0];
	integer i,j;
	initial begin
		for(i=0;i<10;i=i+1)begin
			for(j=0;j<i;j=j+1)begin
				intA[i]=i;
				$display("intA[%0d]=%0d",i,intA[i]);
			end
		end
		
	end
endmodule

