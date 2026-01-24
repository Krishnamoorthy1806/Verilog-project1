//Intra Delay
module top1();
	reg[5:0]a,b,c,delay;
	always@(a) begin
		$display("%0t:Entry",$time);
		b=#10 a;
		c=#5 b;
	end
	initial begin
	$display("============");
		repeat(30)begin
			delay=$urandom_range(5,10);
			$display("delay=========%0d ",delay);
			#delay;
			a=$random%100;
			$display("a=%0d b=%0d c=%0d delay=%0d",a,b,c,delay);
		end
		#10;
		$finish;
	end
endmodule 

//inter delay
module top();
	reg[5:0]a,b,c,delay;
	always begin
		$display("%0t:Entry",$time);
		#0 b=a;
		#5 c= b;
	end
	initial begin
	$display("============");
		repeat(30)begin
			delay=$urandom_range(5,10);
			$display("delay=========%0d ",delay);
			#delay;
			a=$random%100;
			$display("a=%0d b=%0d c=%0d delay=%0d",a,b,c,delay);
		end
		#100;
		$finish;
	end
endmodule 
/* 8:Entry
# 17:Entry
# 31:Entry
# 56:Entry
# 65:Entry
# 73:Entry
# 82:Entry
# 90:Entry
# 100:Entry
# 107:Entry
# 114:Entry
# 120:Entry
# 127:Entry
# 137:Entry
# 147:Entry
# 154:Entry   
# 160:Entry
# 167:Entry
# 174:Entry
# 180:Entry
# 187:Entry
# 195:Entry
# 212:Entry */

