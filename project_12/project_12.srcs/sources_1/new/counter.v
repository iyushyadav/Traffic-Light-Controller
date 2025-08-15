`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05.11.2024 20:08:30
// Design Name: 
// Module Name: counter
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


module counter(clk,E,P1,P2,P3,P4,count);
input clk;
input  E;
input P1,P2,P3,P4;
output [3:0]count;
reg [3:0]count=4'b0;
always @(posedge clk)
begin 
if(P1==1)
count=4'b0100;
if(P2==1)
count=4'b0100;
if(P3==1)
count=4'b1100;
if(P4==1)
count=4'b1100;
if(E==1)
count=0;
if(count!=4'b1111)
count=count+1;
else
count=0;

end
endmodule