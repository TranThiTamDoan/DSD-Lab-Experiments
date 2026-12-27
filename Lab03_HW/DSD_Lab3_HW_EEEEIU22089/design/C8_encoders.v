// C8 - 8:3 encoder (book Equation 2.13) and 4:2 priority encoder with a valid output
`timescale 1ns/1ps

module enc8to3_gl (input [7:0] x,output [2:0] y);
or g2(y[2],x[4],x[5],x[6],x[7]);
or g1(y[1],x[2],x[3],x[6],x[7]);
or g0(y[0],x[1],x[3],x[5],x[7]);
endmodule

module pri4to2_gl (input [3:0] d,output [1:0] y,output v);
wire d2n,t;
not g0(d2n,d[2]);
and g1(t,d2n,d[1]);
or g2(y[1],d[3],d[2]),g3(y[0],d[3],t);
or g4(v,d[3],d[2],d[1],d[0]);
endmodule
