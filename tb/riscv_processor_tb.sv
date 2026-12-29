
module riscv_processor_tb;

    logic clk;
    logic reset;
    logic [31:0] debug_pc;

    // =========================================================
    // DUT
    // =========================================================

    riscv_processor dut (
        .clk      (clk),
        .reset    (reset),
        .debug_pc (debug_pc)
    );

    // =========================================================
    // CLOCK
    // =========================================================

    initial clk = 0;
    always #5 clk <= ~clk;

    // =========================================================
    // TEST SEQUENCE
    // =========================================================

    initial begin
        reset = 1;

        repeat (2) @(posedge clk);

        @(negedge clk);
        reset = 0;

        // Allow the processor to execute the complete program.
        repeat (20) @(posedge clk);

        #1;

        $display("--------------------------------");
        $display("      RISCV PROCESSOR TEST      ");
        $display("--------------------------------");

        $display("FINAL PC = %0d", debug_pc);

        $display("x1 = %0d", dut.reg_file.registers[1]);
        $display("x2 = %0d", dut.reg_file.registers[2]);
        $display("x3 = %0d", dut.reg_file.registers[3]);
        $display("x4 = %0d", dut.reg_file.registers[4]);
        $display("x5 = %0d", dut.reg_file.registers[5]);
        $display("x6 = %0d", dut.reg_file.registers[6]);
        $display("x7 = %0d", dut.reg_file.registers[7]);
        $display("x8 = %0d", dut.reg_file.registers[8]);
        $display("x9 = %0d", dut.reg_file.registers[9]);

        $display("MEM[0] = %0d", dut.data_mem.memory[0]);

        // =====================================================
        // ASSERTIONS
        // =====================================================

        if (dut.reg_file.registers[1] !== 32'd5)
            $fatal(1, "FAIL: x1");

        if (dut.reg_file.registers[2] !== 32'd5)
            $fatal(1, "FAIL: x2");

        if (dut.reg_file.registers[3] !== 32'd10)
            $fatal(1, "FAIL: x3");

        if (dut.reg_file.registers[4] !== 32'd10)
            $fatal(1, "FAIL: x4");

        if (dut.data_mem.memory[0] !== 32'd10)
            $fatal(1, "FAIL: MEM[0]");

        if (dut.reg_file.registers[5] !== 32'd7)
            $fatal(1, "FAIL: x5");

        if (dut.reg_file.registers[6] !== 32'd56)
            $fatal(1, "FAIL: JAL link address");

        if (dut.reg_file.registers[7] !== 32'd11)
            $fatal(1, "FAIL: JAL target execution");

        if (dut.reg_file.registers[8] !== 32'd1)
            $fatal(1, "FAIL: x8");

        if (dut.reg_file.registers[9] !== 32'd0)
            $fatal(1, "FAIL: skipped instruction executed");

        $display("--------------------------------");
        $display("ALL RV32I PROCESSOR TESTS PASSED");
        $display("--------------------------------");

        $finish;
    end

endmodule
