`timescale 1ns/1ps

module alu 
#(
    parameter DATA_WIDTH = 4
)
(
    input logic [2:0] f3,
    input logic [DATA_WIDTH-1:0] a,
    input logic [DATA_WIDTH-1:0] b,

    input logic clk,

    output logic [DATA_WIDTH-1:0] y
);

    always_comb begin
        case (f3)
            3'b000: y = a + b;             // ADD
            3'b001: y = a - b;             // SUB
            3'b010: y = a & b;             // AND
            3'b011: y = a | b;             // OR
            3'b100: y = a ^ b;             // XOR
            3'b101: y = (a < b) ? 1 : 0;   // SLT
            3'b110: y = a << 1;            // SLL
            3'b111: y = a >> 1;            // SRL
        endcase
    end

endmodule
