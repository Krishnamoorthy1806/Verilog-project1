//-->define a string with 8 characters and assign name VLSIGURU through user?
module top1();
	reg[8*8:1] str;
	initial begin
		$value$plusargs("str=%0s",str);
		$display("str=%0s",str);
	end
endmodule
//# str=VLSIGURU

//-->define a sum function for two integer variable
module top2();
	integer a,b,c,d;
	function sum(input integer a,b);
		begin
			sum=a+b;
		end
	endfunction
	initial begin
		a=20;
		b=30;
		c=sum(a,b);
		$display("A=%0d B=%0d || C=%0d ",a,b,c);
	end
endmodule
//# A=20 B=30 || C=50 

//-->3
module top3();
	integer intA[9:0];
	integer intB[9:0];
	integer intC[9:0];
	integer i;
		function integer sum(input integer a,b);
		begin
			sum=a+b;
		end
	endfunction

	initial begin
	for(i=0;i<10;i=i+1)begin
		intA[i]=$urandom_range(10,20);
		intB[i]=$urandom_range(10,20);

	end
	for(i=0;i<10;i=i+1)begin
		intC[i]=sum(intA[i],intB[i]);
	end
	for(i=0;i<10;i=i+1)begin
		$display("intA[%0d]=%0d intB[%0d]=%0d || intC[%0d]=%0d",i,intA[i],i,intB[i],i,intC[i]);
	end
	end
endmodule
/*
# intA[0]=17 intB[0]=20 || intC[0]=37
# intA[1]=18 intB[1]=13 || intC[1]=31
# intA[2]=15 intB[2]=19 || intC[2]=34
# intA[3]=13 intB[3]=20 || intC[3]=33
# intA[4]=16 intB[4]=13 || intC[4]=29
# intA[5]=19 intB[5]=13 || intC[5]=32
# intA[6]=14 intB[6]=12 || intC[6]=26
# intA[7]=20 intB[7]=20 || intC[7]=40
# intA[8]=15 intB[8]=12 || intC[8]=27
# intA[9]=15 intB[9]=13 || intC[9]=28
*/
