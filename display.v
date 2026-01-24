module top1();
	initial begin
		$write("WENTRY::1");
		$write("WENTRY::2");
		$write("WENTRY::3");
	end
endmodule 

module top2();
	initial begin
		$strobe("SENTRY::1");
		$strobe("SENTRY::2");
		$strobe("SENTRY::2");
		$write("WENTRY::1\n");
		$write("WENTRY::2\n");
		$write("WENTRY::3\n");
	end
endmodule

