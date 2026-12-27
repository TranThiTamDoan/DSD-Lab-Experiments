// B3 - Full adder with nine 2-input NAND gates
`timescale 1ns/1ps
module fa_nand9 (input a,b,cin,output s,cout);
wire n1,n2,n3,x,n4,n5,n6;
nand g1(n1,a,b),g2(n2,a,n1),g3(n3,b,n1),g4(x,n2,n3);
nand g5(n4,x,cin),g6(n5,x,n4),g7(n6,cin,n4);
nand g8(s,n5,n6),g9(cout,n1,n4);
endmodule
