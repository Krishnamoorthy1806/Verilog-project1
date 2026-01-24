//CaseZ Priority
/*module top();
	initial begin
		casez(2'b1x)
			2'b00:$display("E1");
			2'b1z:$display("E2");
			2'b11:$display("E3");
			2'b1x:$display("E4");
			2'b1z:$display("E5");
		endcase
	end
endmodule
// E2

module top();
	initial begin
		casez(2'b1x)
			2'b00:$display("E1");
			2'b10:$display("E2");
			2'b11:$display("E3");
			2'b1z:$display("E4");
			2'b1x:$display("E5");
		endcase
	end
endmodule
// E4 
module top();
	initial begin
		casex(2'b1x)
			2'b00:$display("E1");
			2'b10:$display("E2");
			2'b11:$display("E3");
			2'b1z:$display("E4");
			2'b1x:$display("E5");
		endcase
	end
endmodule
//E2 
module top();
	initial begin
		casez(2'b1?)
			2'b?0:$display("E1");
			2'b10:$display("E2");
			2'b11:$display("E3");
			2'b1z:$display("E4");
			2'b1x:$display("E5");
		endcase
	end
endmodule
//# E1 */

module top();
	initial begin
		casex(2'b1x)
			2'b00:$display("E1");
			2'b1z:$display("E2");
			2'b11:$display("E3");
			2'b1x:$display("E4");
			2'b10:$display("E5");
		endcase
	end
endmodule
//# E2






