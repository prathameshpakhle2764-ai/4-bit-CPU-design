`timescale 1ns/1ps
module cpu_top(
    input clk,
    input reset, 
    output [3:0] pc_out,
    output [6:0] instr,
    output [3:0] alu_result
);


// Decoder outputs
wire [2:0] alu_op;
wire [1:0] rd, rs;
wire we;

// Register file outputs
wire [3:0] read_data1, read_data2;

// ALU output
// wire [3:0] alu_result;
wire zero;


// =======================
// Module Instantiations
// =======================

// 1. Program Counter
program_counter PC (
    .clk(clk),
    .reset(reset),
    .pc_out(pc_out)
);

// 2. Instruction Memory
instruction_memory IMEM (
    .addr(pc_out),
    .instr(instr)
);

// 3. Decoder
decoder DEC (
    .instr(instr),
    .alu_op(alu_op),
    .rd(rd),
    .rs(rs),
    .we(we)
);

// 4. Register File
reg_file RF (
    .clk(clk),
    .we(we),
    .reset(reset),
    .read_addr1(rd),     // first operand
    .read_addr2(rs),     // second operand
    .write_addr(rd),     // destination
    .write_data(alu_result),
    .read_data1(read_data1),
    .read_data2(read_data2)
);

// 5. ALU
ALU ALU_unit (
    .a(read_data1),
    .b(read_data2),
    .Operation(alu_op),
    .result(alu_result),
    .zero(zero)
);

endmodule


