`timescale 1ns/1ps
module cpu_tb;

reg clk;
reg reset;

wire [3:0] pc_out;
wire [6:0] instr;
wire [3:0] alu_result;

cpu_top uut (
    .clk(clk),
    .reset(reset),
    .pc_out(pc_out),
    .instr(instr),
    .alu_result(alu_result)
);

always #5 clk = ~clk;

initial begin
    clk = 0;
    reset = 1;

    #10 reset = 0;

    #100 $finish;
end

always @(posedge clk) begin
    $display("Time = %0t", $time);
    $display("PC = %d", pc_out);
    $display("Instruction = %b", instr);
    $display("ALU Result = %d", alu_result);

    $display("R0=%d R1=%d R2=%d R3=%d",
        uut.RF.regmem[0],
        uut.RF.regmem[1],
        uut.RF.regmem[2],
        uut.RF.regmem[3]);
end
endmodule