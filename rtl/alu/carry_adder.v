`timescale 1ns/1ps

module carry_adder (
    input [3:0] a,
    input [3:0] b,
    input carry_in,

    output reg [3:0] y,
    output reg carry_out
);

    always @(*) begin
        y = a + b;
        carry_out = (a[3:3] & b[3:3]) ? 1'b1 : 1'b0;

        y = y + carry_in;
        carry_out = carry_out | (y[3:3] & carry_in);
    end

endmodule
