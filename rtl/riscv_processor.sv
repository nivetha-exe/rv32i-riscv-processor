
module riscv_processor (
    input  logic        clk,
    input  logic        reset,
    output logic [31:0] debug_pc
);

    // =========================================================
    // INSTRUCTION FETCH
    // =========================================================

    logic [31:0] pc;
    logic [31:0] pc_plus4;
    logic [31:0] instruction;

    logic        redirect_valid;
    logic [31:0] redirect_pc;

    assign debug_pc = pc;

    pc_incrementer pc_inc (
        .pc      (pc),
        .next_pc (pc_plus4)
    );

    instruction_fetch fetch_unit (
        .clk            (clk),
        .reset          (reset),
        .redirect_valid (redirect_valid),
        .redirect_pc    (redirect_pc),
        .pc             (pc)
    );

    instruction_memory instruction_mem (
        .pc          (pc),
        .instruction (instruction)
    );

    // =========================================================
    // INSTRUCTION DECODE
    // =========================================================

    logic [4:0] rd;
    logic [4:0] rs1;
    logic [4:0] rs2;

    logic [3:0] alu_control;
    logic [2:0] imm_type;

    logic       alu_src;
    logic [1:0] alu_a_sel;
    logic [1:0] wb_sel;

    logic reg_write;
    logic mem_write;
    logic branch;
    logic branch_ne;
    logic jump;

    instruction_decoder decoder (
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

    // =========================================================
    // REGISTER FILE
    // =========================================================

    logic [31:0] reg_data1;
    logic [31:0] reg_data2;
    logic [31:0] write_data;

    register_file reg_file (
        .clk         (clk),
        .reset       (reset),
        .rs1         (rs1),
        .rs2         (rs2),
        .rd          (rd),
        .write_data  (write_data),
        .write_enable(reg_write),
        .read_data1  (reg_data1),
        .read_data2  (reg_data2)
    );

    // =========================================================
    // IMMEDIATE GENERATOR
    // =========================================================

    logic [31:0] immediate;

    immediate_generator imm_gen (
        .instruction (instruction),
        .imm_type    (imm_type),
        .immediate   (immediate)
    );

    // =========================================================
    // ALU OPERAND SELECTION
    // =========================================================

    logic [31:0] alu_operand_a;
    logic [31:0] alu_operand_b;

    always_comb begin
        case (alu_a_sel)
            2'b00:   alu_operand_a = reg_data1;
            2'b01:   alu_operand_a = pc;
            2'b10:   alu_operand_a = 32'b0;
            default: alu_operand_a = reg_data1;
        endcase
    end

    assign alu_operand_b = alu_src ? immediate : reg_data2;

    // =========================================================
    // ALU
    // =========================================================

    logic [31:0] alu_result;
    logic        alu_zero;

    alu alu_unit (
        .operand_a   (alu_operand_a),
        .operand_b   (alu_operand_b),
        .alu_control (alu_control),
        .result      (alu_result),
        .zero        (alu_zero)
    );

    // =========================================================
    // DATA MEMORY
    // =========================================================

    logic [31:0] memory_read_data;

    data_memory data_mem (
        .clk        (clk),
        .reset      (reset),
        .address    (alu_result),
        .write_data (reg_data2),
        .mem_write  (mem_write),
        .read_data  (memory_read_data)
    );

    // =========================================================
    // WRITE BACK
    // =========================================================

    always_comb begin
        case (wb_sel)
            2'b00:   write_data = alu_result;
            2'b01:   write_data = memory_read_data;
            2'b10:   write_data = pc_plus4;
            default: write_data = 32'b0;
        endcase
    end

    // =========================================================
    // BRANCH AND JUMP CONTROL
    // =========================================================

    logic        branch_taken;
    logic [31:0] branch_target;

    assign branch_taken =
        branch && (branch_ne ? !alu_zero : alu_zero);

    assign branch_target = pc + immediate;

    assign redirect_valid = jump || branch_taken;
    assign redirect_pc    = branch_target;

endmodule
