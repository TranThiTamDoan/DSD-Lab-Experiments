// A1 - All basic gates with three inputs (built-in primitives)
`timescale 1ns/1ps
module gates3_gl (input a,b,c, output y_and,y_or,y_nand,y_nor,y_xor,y_xnor,y_not,y_buf);
and g0 (y_and, a,b,c);
or g1 (y_or, a,b,c);
nand g2 (y_nand, a,b,c);
nor g3 (y_nor, a,b,c);
xor g4 (y_xor, a,b,c);
xnor g5 (y_xnor, a,b,c);
not g6 (y_not, a);
buf g7 (y_buf, a);
endmodule
