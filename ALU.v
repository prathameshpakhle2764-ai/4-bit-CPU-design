`timescale 1ns/1ps
module ALU(
    input [3:0] a,
    input [3:0] b, 
    input [2:0] Operation,   // FIXED: now 3-bit
    output reg [3:0] result,
    output zero              // OPTIONAL but useful
);

always @(*) begin
    case(Operation)
        3'b000: result = a + b;   // ADD
        3'b001: result = a - b;   // SUB
        3'b010: result = a & b;   // AND
        3'b011: result = a | b;   // OR
        default: result = 4'b0000;
    endcase
end

// Zero flag (useful for future branching)
assign zero = (result == 4'b0000);

endmodule