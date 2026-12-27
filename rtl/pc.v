`timescale 1ns/1ps

module pc (
    input clk
);
    reg [36:0] instructions [1023:0];
    reg [3:0] memory [2047:0];

    reg [9:0] current_instruction_address = 10'd0;
    
    wire [36:0] current_instruction;
    
    wire [3:0] current_opcode;
    wire [10:0] memory_address_a;
    wire [10:0] memory_address_b;
    wire [10:0] memory_address_y;
    
    wire [3:0] alu_result;

    alu alu_instance (
        .a(memory[memory_address_a]),
        .b(memory[memory_address_b]),
        .opcode(current_opcode),

        .y(alu_result)
    );

    assign current_instruction = instructions[current_instruction_address];

    assign current_opcode = current_instruction[3:0];
    assign memory_address_a = current_instruction[14:4];
    assign memory_address_b = current_instruction[25:15];
    assign memory_address_y = current_instruction[36:26];

    initial begin
        current_instruction_address = 10'd0;
    end    

    always @(posedge clk) begin

        if (current_opcode <= 4'b0111)
            memory[memory_address_y] <= alu_result;

        if (current_opcode == 4'b1001)
                memory[memory_address_y] <= current_instruction[7:4];

        if (current_opcode == 4'b1000)
            current_instruction_address <= current_instruction[13:4];
        else
            current_instruction_address <= current_instruction_address + 1;
    end

endmodule
