`include"Asynch_FIFO.v"
module top();
	//-->Parameter Declaration
	parameter DEPTH = 16;
	parameter WIDTH = 08;
	parameter PTR_WIDTH = $clog2(DEPTH);

	//-->Declare input as reg and output as wire
	reg clk_i,rst_i,wr_en_i,rd_en_i;
	reg [WIDTH-1:0] wdata_i;
	wire full_o,overflow_o,empty_o,underflow_o;
	wire [WIDTH-1:0] rdata_o;

	integer i,j,k,wr_delay,rd_delay;

	reg[30*8:1] testname;
	
	asynch_fifo #(.DEPTH(DEPTH),.WIDTH(WIDTH)) dut (.clk_i    (clk_i),
											.rst_i     (rst_i),
											.wr_en_i   (wr_en_i),
											.wdata_i   (wdata_i),
											.full_o    (full_o),
											.overflow_o(overflow_o),
											.rd_en_i    (rd_en_i),
											.rdata_o    (rdata_o),
											.empty_o    (empty_o),
											.underflow_o(underflow_o));
	initial begin
		clk_i=0;
		forever #5 clk_i=~clk_i;
	end
	initial begin
		$value$plusargs("testname=%0s",testname);
		reset_fifo();
		case(testname)
			"test_1wr":write_fifo(1);
			"test_5wr":write_fifo(5);
			"test_nwr":write_fifo(DEPTH);
			"test_1wr_1rd":begin
				write_fifo(1);
				read_fifo(1);
			end
			"test_5wr_5rd":begin
				write_fifo(5);
				read_fifo(5);
			end
			"test_nwr_nrd":begin
				write_fifo(DEPTH);
				read_fifo(DEPTH);
			end
			"test_full":begin
				write_fifo(DEPTH);
			end
			"test_empty":begin
				write_fifo(DEPTH);
				read_fifo(DEPTH);
			end
			"test_overflow":begin
				write_fifo(DEPTH+5);
			end
			"test_underflow":begin
				write_fifo(DEPTH+5);
				read_fifo(DEPTH+5);
			end
			"test_concurrent_wr_rd":begin
				fork
				//-->write
				begin
						for(j=0;j<DEPTH;j=j+1)begin
							wr_delay=$urandom_range(1,5);
							write_fifo(1);
							repeat(wr_delay)@(posedge clk_i);
						end
				end
				//-->read
				begin
					for(k=0;k<DEPTH;k=k+1)begin
						rd_delay=$urandom_range(1,10);
						read_fifo(1);
						repeat(rd_delay)@(posedge clk_i);	
					end
				end		
			join
		end
		endcase
		//write_fifo(DEPTH);
		//read_fifo(DEPTH);
		#100;
		$finish;
	end
	task reset_fifo();
		begin
			rst_i=1;
			wr_en_i=0;
			rd_en_i=0;
			wdata_i=0;
			repeat(2)@(posedge clk_i);
			rst_i=0;
		end
	endtask

	task write_fifo(input integer end_loc);
		begin
			for(i=0;i<end_loc;i=i+1)begin
				@(posedge clk_i);
				wr_en_i=1;
				wdata_i=$random;
				$monitor("Pointer = %0d Write_data =%0d ",i,wdata_i);
			end
				@(posedge clk_i);
				wr_en_i=0;
				wdata_i=0;
		end
	endtask

	task read_fifo(input integer end_loc);
		begin
			for(i=0;i<end_loc;i=i+1)begin
				@(posedge clk_i);
				rd_en_i=1;
				$monitor("Pointer = %0d Read_data =%0d ",i,rdata_o);
			end
				@(posedge clk_i);
				rd_en_i=0;
				
		end
	endtask

endmodule
