
module alu_tb;

    logic [31:0] operand_a;
    logic [31:0] operand_b;
    logic [3:0] alu_control;
    logic [31:0] result;
    logic zero;

    alu dut (
        .operand_a(operand_a),
        .operand_b(operand_b),
        .alu_control(alu_control),
        .result(result),
        .zero(zero)
    );

    initial begin

        // ADD: 10 + 5 = 15
        operand_a = 32'd10;
        operand_b = 32'd5;
        alu_control = 4'b0000;
        #1;
        if (result !== 32'd15)
            $fatal(1, "ADD FAILED");

        // SUB: 10 - 5 = 5
        alu_control = 4'b0001;
        #1;
        if (result !== 32'd5)
            $fatal(1, "SUB FAILED");

        // AND
        operand_a = 32'h0000000F;
        operand_b = 32'h00000003;
        alu_control = 4'b0010;
        #1;
        if (result !== 32'h00000003)
            $fatal(1, "AND FAILED");

        // OR
        alu_control = 4'b0011;
        #1;
        if (result !== 32'h0000000F)
            $fatal(1, "OR FAILED");

        // XOR
        alu_control = 4'b0100;
        #1;
        if (result !== 32'h0000000C)
            $fatal(1, "XOR FAILED");

        // SLL: 4 << 1 = 8
        operand_a = 32'd4;
        operand_b = 32'd1;
        alu_control = 4'b0101;
        #1;
        if (result !== 32'd8)
            $fatal(1, "SLL FAILED");

        // SRL: 8 >> 1 = 4
        operand_a = 32'd8;
        alu_control = 4'b0110;
        #1;
        if (result !== 32'd4)
            $fatal(1, "SRL FAILED");

        // SRA: -8 >> 1 = -4
        operand_a = -32'sd8;
        alu_control = 4'b0111;
        #1;
        if ($signed(result) !== -32'sd4)
            $fatal(1, "SRA FAILED");

        // SLT: -5 < 3 = 1
        operand_a = -32'sd5;
        operand_b = 32'd3;
        alu_control = 4'b1000;
        #1;
        if (result !== 32'd1)
            $fatal(1, "SLT FAILED");

        // SLTU: unsigned 251 < 3 = 0
        operand_a = 32'h000000FB;
        operand_b = 32'd3;
        alu_control = 4'b1001;
        #1;
        if (result !== 32'd0)
            $fatal(1, "SLTU FAILED");

        // ZERO FLAG: 5 - 5 = 0
        operand_a = 32'd5;
        operand_b = 32'd5;
        alu_control = 4'b0001;
        #1;
        if (result !== 32'd0 || zero !== 1'b1)
            $fatal(1, "ZERO FLAG FAILED");

        $display("ALL ALU TESTS PASSED");
        $finish;

    end

endmodule
