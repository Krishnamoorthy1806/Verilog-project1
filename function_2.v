module top();
	integer a[4:0];
	integer b[4:0];
	integer c[4:0];
	integer i;
	function integer sum(input integer a,b);
		begin
			sum=a+b;
		end
	endfunction
	initial begin	
	{a[0],a[1],a[2],a[3],a[4]}={1,2,3,7,8};
	{b[0],b[1],b[2],b[3],b[4]}={3,4,5,6,7};
		for(i=0;i<5;i=i+1)begin
			c[i]=sum(a[i],b[i]);
			$display("a[%0d]=%0d b[%0d]=%0d c[%0d]=%0d",i,a[i],i,b[i],i,c[i]);
			
		end
	end
endmodule
