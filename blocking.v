//swapping of two numbers using blocking statements
module top();
	integer a,b;
	initial begin
		#0;a=10;b=20;
		$display("A=%0d B=%0d",a,b);
		#10 $display("A=%0d B=%0d",a,b);
	end
	initial 
		#5 a=b;
	initial 
		#5 b=a;
endmodule


/*module top();
	reg clk;
	reg d,q1,q2,q3;
	initial begin
		clk=0; forever #5 clk=~clk;
	end
	initial begin
		d=0; #12;
		d=1; #10;
		d=0; #13;
		d=1; #12;
		d=0; $finish;
	end
	always@(posedge clk)begin
		q2=q1;//q3=q2;//q3=q2;
		q3=q2;//q1=d;//q2=q1;
		q1=d;//q2=q1;//q1=d;
		$display("value of D=%b Q1=%b Q2=%b Q3=%b",d,q1,q2,q3);
	end
endmodule*/
