`include "mux_4X1.v"
module top();
	integer f,f1,f2;
	reg i0,i1,i2,i3,s0,s1;
	wire y;
	mux_4X1 dut (i0,i1,i2,i3,s1,s0,y);
	initial begin
		repeat(10)begin
			#1;{i0,i1,i2,i3,s1,s0}=$random;
		end
		$fclose(f);
	end
	initial begin
		f=$fopen("axi_log.txt");
		f1=$fopen("pci_log.txt");
		f2=$fopen("ddr_log.txt");
		$fmonitor(f,"%0t I3=%b I2=%b I1=%b I0=%b S1=%b S0=%b Y=%b",$time,i3,i2,i1,i0,s1,s0,y);
		$fmonitor(f1,"%0t I3=%b I2=%b I1=%b I0=%b S1=%b S0=%b Y=%b",$time,i3,i2,i1,i0,s1,s0,y);
	end
endmodule

/*module top();
integer file_handle;
initial begin
	file_handle=$fopen("sample.txt");
	$fdisplay(file_handle,"Sample message#1");
	$fdisplay(file_handle,"Sample message#2");
	$fclose(file_handle);

end
endmodule */
