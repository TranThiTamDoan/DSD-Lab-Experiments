// A3 - NOR is also universal: NOT, OR, AND, NAND and XNOR built from 2-input NOR gates only
`timescale 1ns/1ps
module nor_universal (input a,b, output y_not,y_or,y_and,y_nand,y_xnor);
wire n_ab,na,nb,x1,x2;
nor g1(na,a,a),g2(nb,b,b),g3(n_ab,a,b);
nor g4(y_not,a,a),g5(y_or,n_ab,n_ab);
nor g6(y_and,na,nb),g7(y_nand,y_and,y_and);
nor g8(x1,a,n_ab),g9(x2,b,n_ab),g10(y_xnor,x1,x2);
endmodule
