module top();
	integer a[4:0];//-->Array
	integer b[4:0];
	integer c[4:0];
	integer i;
	function integer sum(input integer a,b);
		begin
			sum=a+b;
		end
	endfunction
	initial begin	
		for(i=0;i<5;i=i+1)begin
			a[i]=$urandom_range(20,40);
			b[i]=$urandom_range(30,60);
			c[i]=sum(a[i],b[i]);
			$display("a[%0d]=%0d b[%0d]=%0d c[%0d]=%0d",i,a[i],i,b[i],i,c[i]);
		end
	end
endmodule
