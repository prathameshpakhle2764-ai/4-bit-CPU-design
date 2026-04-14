`timescale 1ns/1ps
module instruction_memory(
    input [3:0] addr,
    output reg [6:0] instr
);

reg [6:0] mem [15:0];

integer i;
initial begin
    mem[0] = 7'b000_00_01;
    mem[1] = 7'b001_01_10;

    for(i = 2; i < 16; i = i + 1)
        mem[i] = 7'b000_00_00; // safe instruction
end

always @(*) begin
    instr = mem[addr];
end

endmodule