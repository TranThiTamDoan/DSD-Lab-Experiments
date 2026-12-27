// G2 - Capstone: a 4-bit accumulator datapath, the core of a simple CPU
`timescale 1ns/1ps

module acc4_gl (input [3:0] din,input [1:0] op,input en,clk,clrn,output [3:0] acc,output cout,v,zero);
wire [3:0] alu_y;
alu4_gl alu(.a(acc),.b(din),.op(op),.y(alu_y),.cout(cout),.v(v),.zero(zero));
reg4_gl regacc(.din(alu_y),.load(en),.clk(clk),.clrn(clrn),.q(acc));
endmodule
