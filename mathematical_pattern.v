module top();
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
endmodule
