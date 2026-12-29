
module instruction_decoder (
    input  logic [31:0] instruction,

    output logic [4:0]  rd,
    output logic [4:0]  rs1,
    output logic [4:0]  rs2,

    output logic [3:0]  alu_control,
    output logic [2:0]  imm_type,

    output logic        alu_src,
    output logic [1:0]  alu_a_sel,
    output logic [1:0]  wb_sel,

    output logic        reg_write,
    output logic        mem_write,
    output logic        branch,
    output logic        branch_ne,
    output logic        jump
);

    logic [6:0] opcode;
    logic [2:0] funct3;
    logic [6:0] funct7;

    assign opcode = instruction[6:0];
    assign rd     = instruction[11:7];
    assign rs1    = instruction[19:15];
    assign rs2    = instruction[24:20];
    assign funct3 = instruction[14:12];
    assign funct7 = instruction[31:25];

    always_comb begin

        alu_control = 4'b0000;
        imm_type    = 3'b000;
        alu_src     = 1'b0;
        alu_a_sel   = 2'b00;
        wb_sel      = 2'b00;

        reg_write   = 1'b0;
        mem_write   = 1'b0;
        branch      = 1'b0;
        branch_ne   = 1'b0;
        jump        = 1'b0;

        case (opcode)

            // R-type arithmetic
            7'h33: begin
                reg_write = 1'b1;

                case (funct3)
                    3'b000: begin
                        if (funct7 == 7'h20)
                            alu_control = 4'b0001;
                        else if (funct7 == 7'h00)
                            alu_control = 4'b0000;
                        else
                            reg_write = 1'b0;
                    end

                    3'b111: alu_control = 4'b0010;
                    3'b110: alu_control = 4'b0011;
                    3'b100: alu_control = 4'b0100;
                    3'b001: alu_control = 4'b0101;

                    3'b101: begin
                        if (funct7 == 7'h20)
                            alu_control = 4'b0111;
                        else
                            alu_control = 4'b0110;
                    end

                    3'b010: alu_control = 4'b1000;
                    3'b011: alu_control = 4'b1001;

                    default: reg_write = 1'b0;
                endcase
            end

            // I-type arithmetic
            7'h13: begin
                imm_type  = 3'b000;
                alu_src   = 1'b1;
                reg_write = 1'b1;

                case (funct3)
                    3'b000: alu_control = 4'b0000;
                    3'b111: alu_control = 4'b0010;
                    3'b110: alu_control = 4'b0011;
                    3'b100: alu_control = 4'b0100;
                    3'b010: alu_control = 4'b1000;
                    3'b011: alu_control = 4'b1001;

                    3'b001: alu_control = 4'b0101;
                    3'b101: alu_control = 4'b0110;

                    default: reg_write = 1'b0;
                endcase
            end

            // Load
            7'h03: begin
                imm_type  = 3'b000;
                alu_src   = 1'b1;
                alu_control = 4'b0000;
                reg_write = 1'b1;
                wb_sel    = 2'b01;
            end

            // Store
            7'h23: begin
                imm_type  = 3'b001;
                alu_src   = 1'b1;
                alu_control = 4'b0000;
                mem_write = 1'b1;
            end

            // BEQ / BNE
            7'h63: begin
                imm_type = 3'b010;
                alu_control = 4'b0001;

                if (funct3 == 3'b000) begin
                    branch = 1'b1;
                end
                else if (funct3 == 3'b001) begin
                    branch = 1'b1;
                    branch_ne = 1'b1;
                end
            end

            // LUI
            7'h37: begin
                imm_type  = 3'b011;
                alu_src   = 1'b1;
                alu_a_sel = 2'b10;
                reg_write = 1'b1;
            end

            // AUIPC
            7'h17: begin
                imm_type  = 3'b011;
                alu_src   = 1'b1;
                alu_a_sel = 2'b01;
                reg_write = 1'b1;
            end

            // JAL
            7'h6F: begin
                imm_type  = 3'b100;
                reg_write = 1'b1;
                wb_sel    = 2'b10;
                jump      = 1'b1;
            end

            default: begin
                // Unsupported instruction: no side effects
            end

        endcase

    end

endmodule
