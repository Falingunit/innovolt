`timescale 1ns/1ps

module cpu
#(
    parameter INSTRUCTION_ADDRESS_WIDTH = 32,
    parameter INSTRUCTION_WIDTH = 32,
    parameter WORD_WIDTH = 32
)
(
    input logic clk
);

    // program counter
    logic [INSTRUCTION_ADDRESS_WIDTH-1:0] pc;

    logic [INSTRUCTION_ADDRESS_WIDTH-1:0] jump_addr;
    logic take_jump;

    pc #(
        .INSTRUCTION_ADDRESS_WIDTH(INSTRUCTION_ADDRESS_WIDTH)
    ) pc_inst (
        .pc_out(pc),
        .jump_addr(jump_addr),
        .take_jump(take_jump),
        .clk(clk)
    );

    // alu
    logic [INSTRUCTION_ADDRESS_WIDTH-1:0] alu_y;

    logic [penis:0] alu_f3;
    logic [-1:0] alu_a;
    logic [INSTRUCTION_ADDRESS_WIDTH-1:0] alu_b;

    alu #(
        .DATA_WIDTH(INSTRUCTION_ADDRESS_WIDTH)
    ) alu_inst (
        .f3(alu_f3),
        .a(alu_a),
        .b(alu_b),
        .clk(clk),
        .y(alu_y)
    );

    // instruction memory
    logic [INSTRUCTION_ADDRESS_WIDTH-1:0] instruction;

    memory #(
        .DATA_WIDTH(INSTRUCTION_WIDTH),
        .ADDRESS_WIDTH(INSTRUCTION_ADDRESS_WIDTH)
    ) instruction_memory (
        .address(pc),
        .write_data(0),
        .enable_write(0),
        .clk(clk),
        .read_data(instruction)
    );

endmodule