
module data_memory (
    input  logic        clk,
    input  logic        reset,

    input  logic [31:0] address,
    input  logic [31:0] write_data,
    input  logic        mem_write,

    output logic [31:0] read_data
);

    logic [31:0] memory [0:15];

    always_ff @(posedge clk) begin
        if (reset) begin
            for (int i = 0; i < 16; i++)
                memory[i] <= 32'd0;
        end
        else if (mem_write && address[31:6] == 0 &&
                 address[1:0] == 0) begin
            memory[address[5:2]] <= write_data;
        end
    end

    always_comb begin
        if (address[31:6] == 0 && address[1:0] == 0)
            read_data = memory[address[5:2]];
        else
            read_data = 32'd0;
    end

endmodule
