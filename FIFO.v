//Implement Synchronous FIFO 
module synch_fifo(clk_i,rst_i,wr_en_i,wdata_i,full_o,overflow_o,rd_en_i,rdata_o,empty_o,underflow_o);
	//-->Parameter Declaration
	parameter DEPTH = 16;
	parameter WIDTH = 08;
	parameter PTR_WIDTH = $clog2(DEPTH);

	//-->Declare input and output
	input clk_i,rst_i,wr_en_i,rd_en_i;
	input [WIDTH-1:0] wdata_i;
	output reg full_o,overflow_o,empty_o,underflow_o;
	output reg[WIDTH-1:0] rdata_o;
	
	//-->Declare FIFO
	reg [WIDTH-1:0] fifo [DEPTH-1:0];

	//-->Declare Internal signal
	integer i;
	reg[PTR_WIDTH-1:0] rd_ptr,wr_ptr;
	reg wr_toggle_f,rd_toggle_f;

 	//-->Implementation of Fifo:-
	always@(posedge clk_i)begin
		if(rst_i == 1)begin
			full_o = 0;
			overflow_o = 0;
			empty_o = 0;
			underflow_o = 0;
		  	rdata_o = 0;
			wr_ptr = 0;
			rd_ptr = 0;
			wr_toggle_f = 0;
			rd_toggle_f = 0;
			for(i=0;i<DEPTH;i=i+1) fifo[i]=0;
		end
		else begin
			overflow_o = 0;
			underflow_o = 0;
			if(wr_en_i == 1) begin
				if(full_o == 1) overflow_o = 1;
				else begin
					fifo[wr_ptr] = wdata_i;
					if(wr_ptr == DEPTH-1) wr_toggle_f = ~wr_toggle_f;
					wr_ptr = wr_ptr+1;

				end
			end
			if(rd_en_i == 1) begin
				if(empty_o == 1) underflow_o = 1;
				else begin
					rdata_o = fifo[rd_ptr];
					if(rd_ptr == DEPTH-1) rd_toggle_f = ~rd_toggle_f; 
					rd_ptr = rd_ptr+1; 
				end
			end
		
		end
		
	end

	//-->Checking for the full&empty condition
	always@(*)begin
		full_o=0;
		empty_o=0;
		if(wr_ptr == rd_ptr && wr_toggle_f != rd_toggle_f) full_o=1;
		if(wr_ptr == rd_ptr && wr_toggle_f == rd_toggle_f) empty_o=1;
	end	
endmodule
