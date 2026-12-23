module tb;
    reg clk, rst, wr_en, rd_en;
    reg [7:0] data_in;
    wire [7:0] data_out;
    wire full, empty;
    integer i;
    integer errors;

    sync_fifo dut (
        .clk(clk), .rst(rst),
        .wr_en(wr_en), .rd_en(rd_en),
        .data_in(data_in), .data_out(data_out),
        .full(full), .empty(empty)
    );

    always #5 clk = ~clk;

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb);

        clk = 0; rst = 1; wr_en = 0; rd_en = 0;
        data_in = 0; errors = 0;
        #20 rst = 0;

        // 1 to 8 write pandrom
        for (i = 1; i <= 8; i = i + 1) begin
            @(negedge clk);
            wr_en = 1;
            data_in = i;
        end

        // 99 poda try pandrom
        @(negedge clk);
        data_in = 99;

        @(negedge clk);
        wr_en = 0;
        $display("After writing 1-8, full = %b", full);
        if (!full) errors = errors + 1;

        // 1 to 8 read panni check pandrom
        for (i = 1; i <= 8; i = i + 1) begin
            @(negedge clk);
            rd_en = 1;
            @(posedge clk);
            #1;
            $display("Read: expected=%0d got=%0d", i, data_out);
            if (data_out !== i) errors = errors + 1;
        end

        @(negedge clk);
        rd_en = 0;
        $display("After reading all, empty = %b", empty);
        if (!empty) errors = errors + 1;

        if (errors == 0)
            $display("TEST PASSED");
        else
            $display("TEST FAILED, errors = %0d", errors);

        #20 $finish;
    end
endmodule
