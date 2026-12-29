
module instruction_fetch_tb;

    logic clk;
    logic reset;
    logic redirect_valid;
    logic [31:0] redirect_pc;
    logic [31:0] pc;

    instruction_fetch dut (
        .clk           (clk),
        .reset         (reset),
        .redirect_valid(redirect_valid),
        .redirect_pc   (redirect_pc),
        .pc            (pc)
    );

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        reset = 1;
        redirect_valid = 0;
        redirect_pc = 0;

        @(posedge clk);
        #1;

        if (pc !== 32'd0)
            $fatal(1, "RESET FAILED");

        reset = 0;

        @(posedge clk);
        #1;

        if (pc !== 32'd4)
            $fatal(1, "PC INCREMENT FAILED");

        @(posedge clk);
        #1;

        if (pc !== 32'd8)
            $fatal(1, "SECOND INCREMENT FAILED");

        redirect_valid = 1;
        redirect_pc = 32'd40;

        @(posedge clk);
        #1;

        if (pc !== 32'd40)
            $fatal(1, "REDIRECT FAILED");

        redirect_valid = 0;

        @(posedge clk);
        #1;

        if (pc !== 32'd44)
            $fatal(1, "POST-REDIRECT INCREMENT FAILED");

        $display("ALL TESTS PASSED");
        $finish;
    end

endmodule
