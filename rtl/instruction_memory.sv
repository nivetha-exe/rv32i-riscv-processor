module instruction_memory (
    input  logic [31:0] pc,
    output logic [31:0] instruction
);

    logic [31:0] memory [0:15];

    initial begin
        // Arithmetic
        memory[0]  = 32'h00500093; // ADDI x1, x0, 5
        memory[1]  = 32'h00500113; // ADDI x2, x0, 5
        memory[2]  = 32'h002081B3; // ADD  x3, x1, x2

        // Store and load
        memory[3]  = 32'h00302023; // SW   x3, 0(x0)
        memory[4]  = 32'h00002203; // LW   x4, 0(x0)

        // BEQ taken: skip instruction 6
        memory[5]  = 32'h00208463; // BEQ  x1, x2, +8
        memory[6]  = 32'h06300293; // ADDI x5, x0, 99 (skip)

        // BNE not taken
        memory[7]  = 32'h00209463; // BNE  x1, x2, +8
        memory[8]  = 32'h00700293; // ADDI x5, x0, 7

        // Set x8 = 1
        memory[9]  = 32'h00100413; // ADDI x8, x0, 1

        // BNE taken: skip instruction 11
        memory[10] = 32'h00809463; // BNE  x1, x8, +8
        memory[11] = 32'h06300493; // ADDI x9, x0, 99 (skip)

        // BEQ not taken
        memory[12] = 32'h00808463; // BEQ  x1, x8, +8

        // JAL: jump to instruction 15, save PC+4 in x6
        memory[13] = 32'h0080036F; // JAL  x6, +8
        memory[14] = 32'h06300393; // ADDI x7, x0, 99 (skip)
        memory[15] = 32'h00B00393; // ADDI x7, x0, 11
    end

    always_comb begin
        if (pc[31:6] == 0 && pc[1:0] == 0)
            instruction = memory[pc[5:2]];
        else
            instruction = 32'h00000013;
    end

endmodule
