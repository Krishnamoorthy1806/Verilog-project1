//Find the given number is inside the arr or not
module top();
	integer intA[9:0];
	integer i,j,key,found_index;
	reg found_f;
	initial begin
		for(i=0;i<10;i=i+1)begin
			intA[i]=$urandom_range(10,70);
		end
		$display("intA=%p",intA);
		key=7;
		found_f=0;
		for(i=0;i<10;i=i+1)begin
			for(j=0;j<10;j=j+1)begin
				if(key==intA[j])begin
					found_f=1;
					found_index=j;
				end
			end
		end
		if(found_f==1)$display(" intA=%p Key=%0d found=%b found_index=%0d",intA,key,found_f,found_index);
		else $display(" intA=%p Key=%0d found=%b",intA,key,found_f);

	end
endmodule


