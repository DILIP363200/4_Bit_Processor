`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.06.2026 12:45:47
// Design Name: 
// Module Name: RegisterFile
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module RegisterFile(
    input clk,
    input we,
    input [1:0] write_reg,
    input [3:0] write_data,
    input [1:0] read_reg1,
    input [1:0] read_reg2,
    output [3:0] read_data1,
    output [3:0] read_data2
);
reg [3:0] registers [3:0];
integer i;
initial begin
    for(i = 0; i < 4; i = i + 1)
        registers[i] = 4'b0000;
end
assign read_data1 = registers[read_reg1];
assign read_data2 = registers[read_reg2];
always @(posedge clk) begin
    if(we)
        registers[write_reg] <= write_data;
end
endmodule