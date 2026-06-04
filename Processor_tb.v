`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.06.2026 12:47:41
// Design Name: 
// Module Name: Processor_tb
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


module Processor_tb;
reg clk;
Processor uut(
    .clk(clk)
);
initial begin
    clk = 0;
end
always #5 clk = ~clk;
initial begin
    $display("---------------------------------------------------");
    $display("TIME\tPC\tR0\tR1\tR2\tR3");
    $display("---------------------------------------------------");
    $monitor("%0t\t%d\t%b\t%b\t%b\t%b",
        $time,
        uut.pc,
        uut.rf.registers[0],
        uut.rf.registers[1],
        uut.rf.registers[2],
        uut.rf.registers[3]
    );
    #100;
    $finish;
end
endmodule