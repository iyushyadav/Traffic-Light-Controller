`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05.11.2024 20:22:34
// Design Name: 
// Module Name: clock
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


module clock(L1R,L1Y,L1G,L2R,L2Y,L2G,L3R,L3Y,L3G,L4R,L4Y,L4G,L1P,L2P,L3P,L4P);
output L1R,L1Y,L1G,L2R,L2Y,L2G,L3R,L3Y,L3G,L4R,L4Y,L4G,L1P,L2P,L3P,L4P;
reg clk=0;
reg E=0;
reg P1=0;
reg P2=0;
reg P3=0;
reg P4=0;
trafficlight1 a(clk,L1R,L1Y,L1G,L2R,L2Y,L2G,L3R,L3Y,L3G,L4R,L4Y,L4G,L1P,L2P,L3P,L4P,P1,P2,P3,P4,E);
initial
#50 P1=1;
initial 
#100 P1=0;
initial
#250 P4=1;
initial 
#300 P4=0;
initial 
#700 E=1;
initial 
#800 E=0;
always 
begin 

#5 clk=~clk;

end
initial
#1000 $finish;
endmodule
