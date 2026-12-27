// C10 - Binary-to-Gray and Gray-to-binary code converters (4 bits)
`timescale 1ns/1ps

module bin2gray_gl (input [3:0] b,output [3:0] g);
buf g3(g[3],b[3]);
xor g0(g[0],b[1],b[0]);
xor g1(g[1],b[2],b[1]);
xor g2(g[2],b[3],b[2]);
endmodule

module gray2bin_gl (input [3:0] g,output [3:0] b);
buf g3(b[3],g[3]);
xor g2(b[2],b[3],g[2]);
xor g1(b[1],b[2],g[1]);
xor g0(b[0],b[1],g[0]);
endmodule

module gray_top (input [3:0] b, output [3:0] g, b_back);
  bin2gray_gl u1 (.b(b), .g(g));
  gray2bin_gl u2 (.g(g), .b(b_back));
endmodule
