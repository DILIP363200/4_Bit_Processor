`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.06.2026 12:46:35
// Design Name: 
// Module Name: Processor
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


module Processor(
    input clk
);
reg [2:0] pc = 0;
reg [7:0] instruction_memory [7:0];
wire [7:0] instruction;
assign instruction = instruction_memory[pc];
wire [2:0] opcode;
wire [1:0] rd;
wire [1:0] rs;
assign opcode = instruction[7:5];
assign rd     = instruction[4:3];
assign rs     = instruction[2:1];
wire [3:0] reg_data1;
wire [3:0] reg_data2;
reg we;
reg [3:0] write_data;
wire [3:0] alu_result;
ALU alu(
    .A(reg_data1),
    .B(reg_data2),
    .opcode(opcode),
    .result(alu_result)
);
RegisterFile rf(
    .clk(clk),
    .we(we),
    .write_reg(rd),
    .write_data(write_data),
    .read_reg1(rd),
    .read_reg2(rs),
    .read_data1(reg_data1),
    .read_data2(reg_data2)
);
initial begin
    instruction_memory[0] = 8'b10000000;
    instruction_memory[1] = 8'b10001000;
    instruction_memory[2] = 8'b00000010;
    instruction_memory[3] = 8'b00100010;
    instruction_memory[4] = 8'b01000010;
    instruction_memory[5] = 8'b01100010;
    instruction_memory[6] = 8'b10100010;
    instruction_memory[7] = 8'b11100000;
end
always @(posedge clk) begin
    we = 1'b1;
    case(opcode)
        3'b100: begin
            if(rd == 2'b00)
                write_data = 4'b0011;
            else if(rd == 2'b01)
                write_data = 4'b0101;
            else
                write_data = 4'b0000;
        end
        default: begin
            write_data = alu_result;
        end
    endcase
    if(pc < 7)
        pc <= pc + 1;
    else
        pc <= 0;
end
endmodule