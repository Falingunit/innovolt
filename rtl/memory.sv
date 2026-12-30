`timescale 1ns/1ps

module memory
#(
    parameter int DATA_WIDTH = 32,
    parameter int ADDRESS_WIDTH = 32,
    parameter int DEPTH = 1024
)
(
    input logic [ADDRESS_WIDTH-1:0] address,
    input logic [DATA_WIDTH-1:0] write_data,
    input logic enable_write,
    
    input logic clk,

    output logic [DATA_WIDTH-1:0] read_data
);

    logic [DATA_WIDTH-1:0] memory [DEPTH-1:0];

    always_ff @(posedge clk) begin
        if (enable_write) begin
            memory[address] <= write_data;
        end

        read_data <= memory[address];
    end

endmodule
