
# Traffic Light Controller with 4-Way Intersection and Emergency Button

## Description
This Verilog module controls traffic lights for an intersection of four roads. It supports:
- **Emergency override** (`E` input) which forces all roads to red.
- **Pedestrian push buttons** (`P1`–`P4`) for each side.
- Sequential light changes for Red, Yellow, and Green for each road.

A separate `counter` module is used to generate the timing sequence, which drives the state transitions.

---

## FSM Diagram
![FSM Diagram](images/fsm.png)

---

## Output Simulation Waveform
![Output Simulation](images/output.png)

---

## Verilog Code

```verilog

`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05.11.2024 20:07:32
// Design Name: 
// Module Name: trafficlight1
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

module trafficlight1(clk,L1R,L1Y,L1G,L2R,L2Y,L2G,L3R,L3Y,L3G,L4R,L4Y,L4G,L1P,L2P,L3P,L4P,P1,P2,P3,P4,E);
input  clk;
input E;
wire [3:0]count;
input P1,P2,P3,P4;
output L1R,L1Y,L1G,L2R,L2Y,L2G,L3R,L3G,L3Y,L4R,L4Y,L4G,L1P,L2P,L3P,L4P;
reg L1R=0;
reg L1G=0;
reg L1Y=0;
reg L2R=0;
reg L2G=0;
reg L2Y=0;
reg L3R=0;
reg L3G=0;
reg L3Y=0;
reg L4R=0;
reg L4G=0;
reg L4Y=0;
reg L1P=0;
reg L2P=0;
reg L3P=0;
reg L4P=0;
counter c(clk,E,P1,P2,P3,P4,count);
always @(posedge clk)
begin
L1R=~count[3]&~count[2]|E;
L1G=count[3]&~count[2]&~E;
L1Y=(~count[3]&count[2]|(count[3]&count[2]))&~E;
L2R=~count[3]&~count[2]|E;
L2G=count[3]&~count[2]&~E;
L2Y=(~count[3]&count[2]|(count[3]&count[2]))&~E;
L3R=count[3]&~count[2]|E;
L3G=~count[3]&~count[2]&~E;
L3Y=(count[3]&count[2]|(~count[3]&count[2]))&~E;
L4R=count[3]&~count[2]|E;
L4G=~count[3]&~count[2]&~E;
L4Y=(count[3]&count[2]|(~count[3]&count[2]))&~E;
if(P1==1|P2==1)
L1P=~L1P;
else
L1P=0;
if(P1==1|P2==1)
L2P=~L2P;
else
L2P=0;
if(P3==1|P4==1)
L3P=~L3P;
else
L3P=0;
if(P3==1|P4==1)
L4P=~L4P;
else
L4P=0;
end
endmodule

```

---

## Notes
- `counter` module must be implemented separately to provide `count` values.
- The emergency signal `E` has the highest priority, forcing all lights to red regardless of count.
- Pedestrian lights (`L1P`–`L4P`) toggle when their respective buttons are pressed.
