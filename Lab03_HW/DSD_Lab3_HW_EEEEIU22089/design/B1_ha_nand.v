// B1 - Half adder with 2-input NAND gates only (5 gates)
`timescale 1ns/1ps

module ha_nand (input a,b,output s,c);
wire n1,n2,n3;
nand g1(n1,a,b),g2(n2,a,n1),g3(n3,b,n1);
nand g4(s,n2,n3),g5(c,n1,n1);
endmodule
