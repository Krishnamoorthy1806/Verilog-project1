//With Automatic
module tb;
	initial begin
		with_auto(1);
		with_auto(2);
		with_auto(3);
	end
	task automatic with_auto(input integer num);
		integer temp=0;
		begin
			temp=temp+num;
			$display("With Auto Result=%1d",temp);
		end
	endtask
endmodule

//Without Automatic
/*module tb;
	initial begin
		without_auto(1);
		without_auto(2);
		without_auto(3);
	end
	task  without_auto(input integer num);
		integer temp;
		begin
			temp=0;
			temp=temp+num;
			$display("Without Auto Result=%1d",temp);
		end
	endtask
endmodule*/
