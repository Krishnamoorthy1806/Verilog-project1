//display an array with even position is random rumber from 10 to 20 and odd position with 0 
module top();
	integer intA[9:0];
	integer i,value;
	initial begin
		for(i=0;i<10;i=i+1)begin
			value=$urandom_range(50,100);
			if(i%2 == 0)intA[i]=value;
			else intA[i]=0;
		end
		$display("intA=%p",intA);
	end
endmodule
