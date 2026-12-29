
module instruction_decoder_tb;

    logic [31:0] instruction;

    logic [4:0] rd, rs1, rs2;
    logic [3:0] alu_control;
    logic [2:0] imm_type;
    logic alu_src;
    logic [1:0] alu_a_sel, wb_sel;
    logic reg_write, mem_write, branch, branch_ne, jump;

    instruction_decoder dut (
        .instruction (instruction),
        .rd          (rd),
        .rs1         (rs1),
        .rs2         (rs2),
        .alu_control (alu_control),
        .imm_type    (imm_type),
        .alu_src     (alu_src),
        .alu_a_sel   (alu_a_sel),
        .wb_sel      (wb_sel),
        .reg_write   (reg_write),
        .mem_write   (mem_write),
        .branch      (branch),
        .branch_ne   (branch_ne),
        .jump        (jump)
    );

    initial begin

        // ADDI x1, x0, 5
        instruction = 32'h00500093;
        #1;

        if (rd != 1 || rs1 != 0 ||
            alu_control != 0 || imm_type != 0 ||
            alu_src != 1 || reg_write != 1 ||
            mem_write != 0 || branch != 0 || jump != 0)
            $fatal(1, "ADDI FAILED");

        // ADD x3, x1, x2
        instruction = 32'h002081B3;
        #1;

        if (rd != 3 || rs1 != 1 || rs2 != 2 ||
            alu_control != 0 || alu_src != 0 ||
            reg_write != 1)
            $fatal(1, "ADD FAILED");

        // SW x5, 8(x2)
        instruction = 32'h00512423;
        #1;

        if (rs1 != 2 || rs2 != 5 ||
            imm_type != 1 || alu_src != 1 ||
            mem_write != 1 || reg_write != 0)
            $fatal(1, "SW FAILED");

        // BEQ x1, x2, 16
        instruction = 32'h00208863;
        #1;

        if (rs1 != 1 || rs2 != 2 ||
            imm_type != 2 || branch != 1 ||
            branch_ne != 0 || jump != 0)
            $fatal(1, "BEQ FAILED");

        // BNE x1, x2, 16
        instruction = 32'h00209863;
        #1;

        if (branch != 1 || branch_ne != 1)
            $fatal(1, "BNE FAILED");

        // LW x5, 8(x2)
        instruction = 32'h00812283;
        #1;

        if (imm_type != 0 || alu_src != 1 ||
            reg_write != 1 || wb_sel != 1)
            $fatal(1, "LW FAILED");

        // LUI x5, 0x12345
        instruction = 32'h123452B7;
        #1;

        if (imm_type != 3 || alu_a_sel != 2 ||
            reg_write != 1)
            $fatal(1, "LUI FAILED");

        // AUIPC x5, 0x12345
        instruction = 32'h12345297;
        #1;

        if (imm_type != 3 || alu_a_sel != 1 ||
            reg_write != 1)
            $fatal(1, "AUIPC FAILED");

        // JAL x1, 100
        instruction = 32'h064000EF;
        #1;

        if (imm_type != 4 || wb_sel != 2 ||
            jump != 1 || reg_write != 1)
            $fatal(1, "JAL FAILED");

        $display("ALL UPDATED DECODER TESTS PASSED");
        $finish;

    end

endmodule
