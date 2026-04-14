`timescale 1ns/1ps
module decoder (
    input [6:0] instr,
    output [2:0] alu_op,
    output [1:0] rd,
    output [1:0] rs,
    output reg we
);

assign alu_op = instr[6:4];
assign rd     = instr[3:2];
assign rs     = instr[1:0];

always @(*) begin
    case(alu_op)
        3'b000: we = 1; // ADD
        3'b001: we = 1; // SUB
        3'b010: we = 1; // AND
        3'b011: we = 1; // OR
        default: we = 0; // future instructions
    endcase
end

endmodule
