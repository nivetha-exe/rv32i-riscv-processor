
module data_memory_tb;

    logic clk;
    logic reset;
    logic [31:0] address;
    logic [31:0] write_data;
    logic mem_write;
    logic [31:0] read_data;

    data_memory dut (
        .clk        (clk),
        .reset      (reset),
        .address    (address),
        .write_data (write_data),
        .mem_write  (mem_write),
        .read_data  (read_data)
    );

    always #5 clk <= ~clk;

    initial begin
        clk = 0;
        reset = 1;
        address = 0;
        write_data = 0;
        mem_write = 0;

        repeat (2) @(posedge clk);
        @(negedge clk);
        reset = 0;

        // write 0x12345678 to address 0
        address = 0;
        write_data = 32'h12345678;
        mem_write = 1;
        @(posedge clk);
        #1;
        mem_write = 0;

        if (read_data !== 32'h12345678)
            $fatal(1, "Address 0 read failed");

        // write 0xAABBCCDD to address 4
        @(negedge clk);
        address = 4;
        write_data = 32'hAABBCCDD;
        mem_write = 1;
        @(posedge clk);
        #1;
        mem_write = 0;

        if (read_data !== 32'hAABBCCDD)
            $fatal(1, "Address 4 read failed");

        // verify address 0 still holds its original value
        address = 0;
        #1;

        if (read_data !== 32'h12345678)
            $fatal(1, "Address 0 data was corrupted");

        // invalid address must return zero
        address = 64;
        #1;

        if (read_data !== 32'd0)
            $fatal(1, "Invalid address test failed");

        // misaligned address must return zero
        address = 3;
        #1;

        if (read_data !== 32'd0)
            $fatal(1, "Misaligned address test failed");

        $display("ALL DATA MEMORY TESTS PASSED");
        $finish;
    end

endmodule
