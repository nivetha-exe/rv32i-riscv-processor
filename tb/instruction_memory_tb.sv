module instruction_memory_tb;

    logic [31:0] pc;
    logic [31:0] instruction;

    instruction_memory dut (
        .pc          (pc),
        .instruction (instruction)
    );

    initial begin
        pc = 32'd0;
        #1;
        if (instruction !== 32'h00500093)
            $fatal(1, "INSTRUCTION 0 FAILED");

        pc = 32'd4;
        #1;
        if (instruction !== 32'h00308113)
            $fatal(1, "INSTRUCTION 1 FAILED");

        pc = 32'd8;
        #1;
        if (instruction !== 32'h002081B3)
            $fatal(1, "INSTRUCTION 2 FAILED");

        pc = 32'd12;
        #1;
        if (instruction !== 32'h00000013)
            $fatal(1, "INSTRUCTION 3 FAILED");

        pc = 32'd64;
        #1;
        if (instruction !== 32'h00000013)
            $fatal(1, "INVALID ADDRESS FAILED");

        pc = 32'd3;
        #1;
        if (instruction !== 32'h00000013)
            $fatal(1, "MISALIGNED ADDRESS FAILED");

        $display("ALL INSTRUCTION MEMORY TESTS PASSED");
        $finish;
    end

endmodule
