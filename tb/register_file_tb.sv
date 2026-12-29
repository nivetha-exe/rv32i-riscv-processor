module register_file_tb;

    logic clk;
    logic reset;
    logic [4:0] rs1, rs2, rd;
    logic [31:0] write_data;
    logic write_enable;
    logic [31:0] read_data1, read_data2;

    register_file dut (
        .clk(clk),
        .reset(reset),
        .rs1(rs1),
        .rs2(rs2),
        .rd(rd),
        .write_data(write_data),
        .write_enable(write_enable),
        .read_data1(read_data1),
        .read_data2(read_data2)
    );

    initial clk = 0;
    always #5 clk <= ~clk;

    initial begin
        reset = 1;
        write_enable = 0;
        rs1 = 0;
        rs2 = 0;
        rd = 0;
        write_data = 0;

        @(posedge clk);
        #1;
        reset = 0;

        // Write 25 into x1
        rd = 1;
        write_data = 32'd25;
        write_enable = 1;
        @(posedge clk);
        #1;

        // Write 15 into x2
        rd = 2;
        write_data = 32'd15;
        @(posedge clk);
        #1;

        // Read x1 and x2 simultaneously
        write_enable = 0;
        rs1 = 1;
        rs2 = 2;
        #1;

        if (read_data1 !== 32'd25)
            $fatal(1, "READ X1 FAILED");

        if (read_data2 !== 32'd15)
            $fatal(1, "READ X2 FAILED");

        // Attempt to write into x0
        rd = 0;
        write_data = 32'd99;
        write_enable = 1;
        @(posedge clk);
        #1;

        rs1 = 0;
        #1;

        if (read_data1 !== 32'd0)
            $fatal(1, "X0 PROTECTION FAILED");

        $display("ALL REGISTER FILE TESTS PASSED");
        $finish;
    end

endmodule
