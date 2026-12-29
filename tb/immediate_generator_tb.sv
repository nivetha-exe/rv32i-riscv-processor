
module immediate_generator_tb;

    logic [31:0] instruction;
    logic [2:0]  imm_type;
    logic [31:0] immediate;

    immediate_generator dut (
        .instruction (instruction),
        .imm_type    (imm_type),
        .immediate   (immediate)
    );

    initial begin

        // Test 1: Positive immediate (+5)
        instruction = 32'h00500093;
        imm_type = 3'b000;
        #1;

        if (immediate !== 32'd5)
            $fatal(1, "I-type positive immediate FAILED");

        
        // Test 3: S-type positive immediate (+8)
        instruction = 32'h00512423;
        imm_type = 3'b001;
        #1;

        if (immediate !== 32'd8)
            $fatal(1, "S-type positive immediate FAILED");


        // Test 4: B-type positive immediate (+16)
        instruction = 32'h00208863;
        imm_type = 3'b010;
        #1;

        if (immediate !== 32'd16)
            $fatal(1, "B-type positive immediate FAILED");


        // Test 5: U-type immediate
        instruction = 32'h123452B7;
        imm_type = 3'b011;
        #1;

        if (immediate !== 32'h12345000)
            $fatal(1, "U-type immediate FAILED");


        // Test 6: J-type immediate (+100)
        instruction = 32'h064000EF;
        imm_type = 3'b100;
        #1;

        if (immediate !== 32'd100)
            $fatal(1, "J-type immediate FAILED");


        // Test 7: S-type negative immediate (-8)
        instruction = 32'hFE000C00;
        imm_type = 3'b001;
        #1;

        if (immediate !== -32'sd8)
            $fatal(1, "S-type negative immediate FAILED");

        // Test 8: B-type negative immediate (-4)
        instruction = 32'hFE000F80;
        imm_type = 3'b010;
        #1;

        if (immediate !== -32'sd4)
            $fatal(1, "B-type negative immediate FAILED");

        // Test 9: J-type negative immediate (-4)
        instruction = 32'hFFDFF06F;
        imm_type = 3'b100;
        #1;

        if (immediate !== -32'sd4)
            $fatal(1, "J-type negative immediate FAILED");

        $display("ALL IMMEDIATE GENERATOR TESTS PASSED");

        $finish;

    end

endmodule
