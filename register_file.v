`timescale 1ns/1ps
module reg_file(
  input clk, we,
  input reset,  
  input [1:0]read_addr1 , 
  input [1:0]read_addr2,  
  input [1:0]write_addr , 
  input [3:0]write_data, 
  output [3:0]read_data1 , read_data2 
);

reg[3:0] regmem [3:0]; 

always @(posedge clk or posedge reset)
begin
  if(reset) begin
    regmem[0] <= 4'd1;
    regmem[1] <= 4'd2;
    regmem[2] <= 4'd3;
    regmem[3] <= 4'd4;
  end
  else if(we) begin
    regmem[write_addr] <= write_data;
  end
end

assign read_data1 = regmem[read_addr1]; 
assign read_data2 = regmem[read_addr2]; 

endmodule

