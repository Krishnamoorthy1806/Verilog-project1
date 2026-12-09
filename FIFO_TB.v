
module top;

    parameter DEPTH = 16;
    parameter WIDTH = 8;

    reg wr_clk_i;
    reg rd_clk_i;
    reg rst_i;

    reg wr_en_i;
    reg rd_en_i;
    reg [WIDTH-1:0] wdata_i;

    wire [WIDTH-1:0] rdata_o;
    wire full_o;
    wire empty_o;
    wire overflow_o;
    wire underflow_o;

    integer i;

    reg [WIDTH-1:0] expected_data;

    // DUT instantiation
    asynch_fifo #(
        .DEPTH(DEPTH),
        .WIDTH(WIDTH)
    ) dut (
        .wr_clk_i(wr_clk_i),
        .rd_clk_i(rd_clk_i),
        .rst_i(rst_i),

        .wr_en_i(wr_en_i),
        .wdata_i(wdata_i),
        .full_o(full_o),
        .overflow_o(overflow_o),

        .rd_en_i(rd_en_i),
        .rdata_o(rdata_o),
        .empty_o(empty_o),
        .underflow_o(underflow_o)
    );


    // Write clock: 10 ns period
    initial begin
        wr_clk_i = 0;
        forever #5 wr_clk_i = ~wr_clk_i;
    end

    // Read clock: 14 ns period
    initial begin
        rd_clk_i = 0;
        forever #7 rd_clk_i = ~rd_clk_i;
    end


    // Write one item
    task write_one(input [WIDTH-1:0] data);
        begin
            @(negedge wr_clk_i);
            wr_en_i = 1;
            wdata_i = data;

            @(posedge wr_clk_i);
            #1;

            @(negedge wr_clk_i);
            wr_en_i = 0;
            wdata_i = 0;
        end
    endtask


    // Read one item
    task read_one(input [WIDTH-1:0] expected);
        begin
            @(negedge rd_clk_i);
            rd_en_i = 1;

            @(posedge rd_clk_i);
            #1;

            if (rdata_o !== expected) begin
                $display("READ ERROR: Expected=%h Actual=%h",
                         expected, rdata_o);
                $fatal;
            end
            else begin
                $display("READ PASS: Expected=%h Actual=%h",
                         expected, rdata_o);
            end

            @(negedge rd_clk_i);
            rd_en_i = 0;
        end
    endtask


    // Main test
    initial begin

        rst_i = 1;
        wr_en_i = 0;
        rd_en_i = 0;
        wdata_i = 0;

        $display("--------------------------------");
        $display("ASYNC FIFO TEST STARTED");
        $display("--------------------------------");

        // Reset
        #30;
        rst_i = 0;

        // Allow reset release to settle
        repeat(2) @(posedge wr_clk_i);
        repeat(2) @(posedge rd_clk_i);

        // TEST 1: Write all FIFO locations
        $display("\nTEST 1: FIFO WRITE");

        for (i = 0; i < DEPTH; i = i + 1) begin
            expected_data = 8'hA0 + i;
            write_one(expected_data);
        end

        #1;

        if (full_o !== 1'b1)
            $fatal(1, "FULL FLAG ERROR");

        $display("FIFO FULL PASS");


        // TEST 2: Overflow
        $display("\nTEST 2: OVERFLOW");

        @(negedge wr_clk_i);
        wr_en_i = 1;
        wdata_i = 8'hFF;

        @(posedge wr_clk_i);
        #1;

        if (overflow_o !== 1'b1)
            $fatal(1, "OVERFLOW FLAG ERROR");

        $display("OVERFLOW PASS");

        @(negedge wr_clk_i);
        wr_en_i = 0;


        // Allow write pointer to synchronize
        repeat(3) @(posedge rd_clk_i);
        #1;


        // TEST 3: Read all FIFO locations
        $display("\nTEST 3: FIFO READ");

        if (empty_o !== 1'b0)
            $fatal(1, "EMPTY FLAG ERROR BEFORE READ");

        for (i = 0; i < DEPTH; i = i + 1) begin
            expected_data = 8'hA0 + i;
            read_one(expected_data);
        end


        // TEST 4: Empty
        #1;

        if (empty_o !== 1'b1)
            $fatal(1, "EMPTY FLAG ERROR");

        $display("FIFO EMPTY PASS");


        // TEST 5: Underflow
        $display("\nTEST 5: UNDERFLOW");

        @(negedge rd_clk_i);
        rd_en_i = 1;

        @(posedge rd_clk_i);
        #1;

        if (underflow_o !== 1'b1)
            $fatal(1, "UNDERFLOW FLAG ERROR");

        $display("UNDERFLOW PASS");

        @(negedge rd_clk_i);
        rd_en_i = 0;


        $display("\n--------------------------------");
        $display("ALL ASYNC FIFO TESTS PASSED");
        $display("--------------------------------");

        #20;
        $finish;

    end

endmodule
