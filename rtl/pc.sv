`timescale 1ns/1ps

module pc
#(
    parameter INSTRUCTION_ADDRESS_WIDTH = 32
)
(
    output logic [INSTRUCTION_ADDRESS_WIDTH-1:0] pc_out,
    input logic [INSTRUCTION_ADDRESS_WIDTH-1:0] jump_addr,
    input logic take_jump,

    input logic clk
);


    always_ff @(posedge clk) begin
        if (take_jump) begin
            pc_out <= jump_addr;
        end else begin
            pc_out <= pc_out + INSTRUCTION_ADDRESS_WIDTH;
        end
    end
    
endmodule
