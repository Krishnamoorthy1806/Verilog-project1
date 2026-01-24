/*module top();
	reg[3:0] y;
	initial begin
		y=('bx)? 7:12; 
		$display("Y=%b",y);
	end
endmodule*/

/*module top();
	wire [3:0]d;
	assign d=4'bx ? 1 : 1;
	initial begin
		#1;
		$display("D=%b",d);
	end
endmodule*/
/*module top();
	reg c,b,d;
	initial begin
	fork
		#5 d=c;
		$display("%0t d=%b",$time,d);
		begin	
		#4 c=1;$display("%0t c=%b",$time,c);
		#2 b=0;	$display("%0t b=%b",$time,b);
		end
	join
	end
endmodule*/
module top();
	reg clk;
	initial begin
		clk=0;
		forever #5 clk=~clk;
	end
	always@(posedge clk)begin
		$display("%0t ENTRY::1",$time);
	end
	always@(posedge clk )begin
		#15;
		$display("\t %0t ENTRY::2",$time);
	end
	initial begin
	#101;
	$finish;
	end
endmodule

