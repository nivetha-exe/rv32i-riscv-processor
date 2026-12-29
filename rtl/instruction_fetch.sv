module instruction_fetch (
    input  logic        clk,
    input  logic        reset,
    input  logic        redirect_valid,
    input  logic [31:0] redirect_pc,
    output logic [31:0] pc
);

    logic [31:0] sequential_pc;
    logic [31:0] next_pc;

    pc_incrementer pc_inc (
        .pc      (pc),
        .next_pc (sequential_pc)
    );

    assign next_pc = redirect_valid ? redirect_pc : sequential_pc;

    program_counter pc_reg (
        .clk     (clk),
        .reset   (reset),
        .next_pc (next_pc),
        .pc      (pc)
    );

endmodule