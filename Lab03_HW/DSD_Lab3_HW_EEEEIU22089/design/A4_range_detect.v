// A4 - Range detector (book Example 3.2): z1 = 1 when 3 < N <= 8 or 10 <= N < 15
`timescale 1ns/1ps

module range_detect (input x1,x2,x3,x4, output z1);
wire x1n,x2n,x3n,x4n,t1,t2,t3,t4;
nand g1(x1n,x1,x1),g2(x2n,x2,x2);
nand g3(x3n,x3,x3),g4(x4n,x4,x4);
nand g5(t1,x1n,x2),g6(t2,x2,x3n);
nand g7(t3,x1,x4n),g8(t4,x1,x2n,x3);
nand g9(z1,t1,t2,t3,t4);
endmodule
