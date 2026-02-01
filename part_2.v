`timescale 1ns / 1ps



module part_two(input clk, input rst, output [31:0] z);
reg[31:0] gpr[15:0];
reg [31:0] mem[0:1023];
reg [31:0] pc;
reg [31:0] sp;
reg [3:0] cc;
always@(*)begin
pc=gpr[0];
sp=gpr[1];
end
//instruction encoding
wire [31:0] instruction;
wire[5:0] opcode;
wire[3:0] s1;
wire[3:0] s2;
wire[3:0] dt;
wire[4:0]func;
wire[13:0] offset;
//assigning fields
assign opcode = instruction[5:0];
assign s1 = instruction[9:6];
assign s2 = instruction[13:10];
assign dt = instruction[17:14];
assign func = instruction[22:18];
assign offset = instruction[31:23];
//
always@(*)begin
case(opcode)
6'b000001:  
       case(func[19:15])    //ALU
       5'b00000: gpr[dt] = gpr[s1] + gpr[s2];
       5'b00001: gpr[dt] = gpr[s1] - gpr[s2];
       5'b00010: gpr[dt] = gpr[s1] * gpr[s2];
       5'b00011: gpr[dt] = gpr[s1] & gpr[s2];
       5'b00100: gpr[dt] = gpr[s1] | gpr[s2];
       5'b00101: gpr[dt] = ~gpr[s1];
       default: gpr[dt] = 32'b0;
       endcase

6'b001000: //ALU with immediates
       case(func[19:15])    //ALU
       5'b00000: gpr[dt] = gpr[s1] + offset;
       5'b00001: gpr[dt] = gpr[s1] - offset;
       5'b00010: gpr[dt] = gpr[s1] * offset;
       5'b00011: gpr[dt] = gpr[s1] & offset;
       5'b00100: gpr[dt] = gpr[s1] | offset;
       5'b00101: gpr[dt] = ~gpr[s1];
       default: gpr[dt] = 32'b0;
       endcase

6'b000010://LOAD
       gpr[dt] = mem[gpr[s1+offset]];
6'b000011://store
       mem[gpr[s1+offset]] = gpr[s2];
6'b000100://unconditional jump
       pc=gpr[s1];
6'b000101://conditional jump
       if(gpr[s1]==0)begin
       pc=gpr[s1];
       end
6'b000110:begin//call procedure
       gpr[15]=pc;
       pc=gpr[s1];
       end
6'b000110://return from procedure
       pc = gpr[15];      
6'b000111://branch
       if(gpr[s1]<gpr[s2])begin
       cc[0]=1;  
       end      
endcase  
end   
endmodule
