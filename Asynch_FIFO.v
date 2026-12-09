
module asynch_fifo #(
    parameter DEPTH = 16,
    parameter WIDTH = 8,
    parameter ADDR_WIDTH = $clog2(DEPTH),
    parameter PTR_WIDTH = ADDR_WIDTH + 1
)(
    input wr_clk_i,
    input rd_clk_i,
    input rst_i,

    input wr_en_i,
    input [WIDTH-1:0] wdata_i,
    output reg full_o,
    output reg overflow_o,

    input rd_en_i,
    output reg [WIDTH-1:0] rdata_o,
    output reg empty_o,
    output reg underflow_o
);

    // FIFO memory
    reg [WIDTH-1:0] fifo [0:DEPTH-1];

    // Binary pointers
    reg [PTR_WIDTH-1:0] wr_bin;
    reg [PTR_WIDTH-1:0] rd_bin;

    // Gray-code pointers
    reg [PTR_WIDTH-1:0] wr_gray;
    reg [PTR_WIDTH-1:0] rd_gray;

    // Synchronizer registers
    reg [PTR_WIDTH-1:0] rd_gray_sync1;
    reg [PTR_WIDTH-1:0] rd_gray_sync2;

    reg [PTR_WIDTH-1:0] wr_gray_sync1;
    reg [PTR_WIDTH-1:0] wr_gray_sync2;

    // Next pointer values
    wire [PTR_WIDTH-1:0] wr_bin_next;
    wire [PTR_WIDTH-1:0] rd_bin_next;

    wire [PTR_WIDTH-1:0] wr_gray_next;
    wire [PTR_WIDTH-1:0] rd_gray_next;

    wire full_next;
    wire empty_next;

    // Binary pointer increment
    assign wr_bin_next = wr_bin + (wr_en_i && !full_o);
    assign rd_bin_next = rd_bin + (rd_en_i && !empty_o);

    // Binary to Gray conversion
    assign wr_gray_next = (wr_bin_next >> 1) ^ wr_bin_next;
    assign rd_gray_next = (rd_bin_next >> 1) ^ rd_bin_next;

    // Full condition:
    // Invert the two MSBs of synchronized read Gray pointer.
    assign full_next =
        (wr_gray_next ==
        {~rd_gray_sync2[PTR_WIDTH-1:PTR_WIDTH-2],
          rd_gray_sync2[PTR_WIDTH-3:0]});

    // Empty condition
    assign empty_next = (rd_gray_next == wr_gray_sync2);


    //========================================
    // Read pointer synchronization
    // Read clock domain -> Write clock domain
    //========================================

    always @(posedge wr_clk_i or posedge rst_i) begin
        if (rst_i) begin
            rd_gray_sync1 <= 0;
            rd_gray_sync2 <= 0;
        end
        else begin
            rd_gray_sync1 <= rd_gray;
            rd_gray_sync2 <= rd_gray_sync1;
        end
    end


    //========================================
    // Write pointer synchronization
    // Write clock domain -> Read clock domain
    //========================================

    always @(posedge rd_clk_i or posedge rst_i) begin
        if (rst_i) begin
            wr_gray_sync1 <= 0;
            wr_gray_sync2 <= 0;
        end
        else begin
            wr_gray_sync1 <= wr_gray;
            wr_gray_sync2 <= wr_gray_sync1;
        end
    end


    //========================================
    // Write logic
    //========================================

    always @(posedge wr_clk_i or posedge rst_i) begin
        if (rst_i) begin
            wr_bin     <= 0;
            wr_gray    <= 0;
            full_o     <= 0;
            overflow_o <= 0;
        end
        else begin
            overflow_o <= 0;

            if (wr_en_i && full_o)
                overflow_o <= 1;

            if (wr_en_i && !full_o)
                fifo[wr_bin[ADDR_WIDTH-1:0]] <= wdata_i;

            wr_bin  <= wr_bin_next;
            wr_gray <= wr_gray_next;

            full_o <= full_next;
        end
    end


    //========================================
    // Read logic
    //========================================

    always @(posedge rd_clk_i or posedge rst_i) begin
        if (rst_i) begin
            rd_bin      <= 0;
            rd_gray     <= 0;
            rdata_o     <= 0;
            empty_o     <= 1;
            underflow_o <= 0;
        end
        else begin
            underflow_o <= 0;

            if (rd_en_i && empty_o)
                underflow_o <= 1;

            if (rd_en_i && !empty_o)
                rdata_o <= fifo[rd_bin[ADDR_WIDTH-1:0]];

            rd_bin  <= rd_bin_next;
            rd_gray <= rd_gray_next;

            empty_o <= empty_next;
        end
    end

endmodule
