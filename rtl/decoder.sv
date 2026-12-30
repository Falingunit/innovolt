`timescale 1ns/1ps

module decoder
#(
    parameter int OPCODE_WIDTH = 5,
    parameter int REGISTER_WIDTH = 4,
    parameter int F3_WIDTH = 3,
    parameter int IMMEDIATE_WIDTH = 12,             // width of immediate field in instruction
    parameter int EXTENDED_IMMEDIATE_WIDTH = 32,    // width of immediate field after extension (as register)

    localparam int INSTRUCTION_WIDTH = OPCODE_WIDTH + REGISTER_WIDTH + REGISTER_WIDTH + REGISTER_WIDTH + F3_WIDTH + IMMEDIATE_WIDTH
)
(
    input logic [INSTRUCTION_WIDTH-1:0] instruction,

    output logic [OPCODE_WIDTH-1:0] opcode,
    output logic [REGISTER_WIDTH-1:0] rd,
    output logic [REGISTER_WIDTH-1:0] rs1,
    output logic [REGISTER_WIDTH-1:0] rs2,
    output logic [F3_WIDTH-1:0] f3,
    output logic [EXTENDED_IMMEDIATE_WIDTH-1:0] imm
);

    always_comb begin
        logic [IMMEDIATE_WIDTH-1:0] immediate; // immedieate / unused field

        immediate   = instruction[IMMEDIATE_WIDTH-1:0];
        f3          = instruction[IMMEDIATE_WIDTH + F3_WIDTH-1:IMMEDIATE_WIDTH];
        rs2         = instruction[IMMEDIATE_WIDTH + F3_WIDTH + REGISTER_WIDTH-1:IMMEDIATE_WIDTH + F3_WIDTH];
        rs1         = instruction[IMMEDIATE_WIDTH + F3_WIDTH + REGISTER_WIDTH + REGISTER_WIDTH-1:IMMEDIATE_WIDTH + F3_WIDTH + REGISTER_WIDTH];
        rd          = instruction[IMMEDIATE_WIDTH + F3_WIDTH + REGISTER_WIDTH + REGISTER_WIDTH + REGISTER_WIDTH-1:IMMEDIATE_WIDTH + F3_WIDTH + REGISTER_WIDTH + REGISTER_WIDTH];
        opcode      = instruction[IMMEDIATE_WIDTH + F3_WIDTH + REGISTER_WIDTH + REGISTER_WIDTH + REGISTER_WIDTH + OPCODE_WIDTH-1:IMMEDIATE_WIDTH + F3_WIDTH + REGISTER_WIDTH + REGISTER_WIDTH + REGISTER_WIDTH];

        case (opcode)
            5'h01, 5'h07:
                imm = EXTENDED_IMMEDIATE_WIDTH'( $signed({rs2, immediate}) ); // I or custom I
            5'h02, 5'h03:
                imm = EXTENDED_IMMEDIATE_WIDTH'( $signed({rd, rs2, immediate}) ); // S or B
            5'h04:
                imm = EXTENDED_IMMEDIATE_WIDTH'( {rs1, rs2, f3, immediate} ); // U
            5'h05:
                imm = EXTENDED_IMMEDIATE_WIDTH'( $signed({rs1, rs2, f3, immediate}) ); // J
            default:
                imm = 0;
        endcase
    end
endmodule
