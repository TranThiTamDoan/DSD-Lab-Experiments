// A2 - NAND is a universal gate: NOT, AND, OR, NOR and XOR built from 2-input NAND gates only
`timescale 1ns/1ps
module nand_universal (input a,b, output y_not,y_and,y_or,y_nor,y_xor);
wire n_ab,na,nb,x1,x2;
nand g1(na,a,a),g2(nb,b,b),g3(n_ab,a,b);
nand g4(y_not,a,a),g5(y_and,n_ab,n_ab);
nand g6(y_or,na,nb),g7(y_nor,y_or,y_or);
nand g8(x1,a,n_ab),g9(x2,b,n_ab),g10(y_xor,x1,x2);
endmodule
