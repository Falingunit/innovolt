`timescale 1ns/1ps

module alu (
    input [3:0] a,
    input [3:0] b,
    input [3:0] opcode,

    output reg [3:0] y
);

    reg adder_carry_out;

    reg adder_carry_out_a;
    reg adder_carry_out_b;

    reg [3:0] adder_result;
    adder adder_instance (
        .a(a),
        .b(b),

        .y(adder_result),
        .carry_out(adder_carry_out_a)
    );

    reg [3:0] carry_adder_result;
    carry_adder carry_adder_instance (
        .a(a),
        .b(b),
        .carry_in(adder_carry_out),

        .y(carry_adder_result),
        .carry_out(adder_carry_out_b)
    );

    always @(*) begin
        case (opcode)
            4'b0000: y = adder_result;
            4'b0001: y = a - b;
            4'b0010: y = a & b;
            4'b0011: y = a | b;
            4'b0100: y = a ^ b;
            4'b0101: y = carry_adder_result;
            4'b0110: y = a << b[1:0];
            4'b0111: y = a >> b[1:0];
            default: y = 4'b0000;
        endcase

        if (opcode == 4'b0101) begin
            adder_carry_out = adder_carry_out_b;
        end 
        else if (opcode == 4'b0000) begin
            adder_carry_out = adder_carry_out_a;
        end
        else begin
            adder_carry_out = adder_carry_out;
        end
    end

endmodule
