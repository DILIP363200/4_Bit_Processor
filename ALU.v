`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.06.2026 12:44:51
// Design Name: 
// Module Name: ALU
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


module ALU(
    input [3:0] A,
    input [3:0] B,
    input [2:0] opcode,
    output reg [3:0] result
);
always @(*) begin
    case(opcode)
        3'b000: result = A + B; 
        3'b001: result = A - B; 
        3'b010: result = A & B; 
        3'b011: result = A | B; 
        3'b101: result = B;     
        default: result = 4'b0000;
    endcase
end
endmodule
