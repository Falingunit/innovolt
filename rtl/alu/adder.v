`timescale 1ns/1ps

module adder (
    input [3:0] a,
    input [3:0] b,

    output reg [3:0] y,
    output reg carry_out
);

    always @(*) begin
        y = a + b;
        carry_out = (a[3:3] & b[3:3]) ? 1'b1 : 1'b0;
    end


endmodule
