// B9 - 2 x 2 unsigned array multiplier: 4 AND gates (partial products) and 2 half adders
`timescale 1ns/1ps

module mult2x2_gl (input [1:0] a,b,output [3:0] p);
wire pp01,pp10,pp11,c1;
and g0(p[0],a[0],b[0]),g1(pp01,a[0],b[1]);
and g2(pp10,a[1],b[0]),g3(pp11,a[1],b[1]);
half_adder_gl h1(.a(pp10),.b(pp01),.s(p[1]),.c(c1));
half_adder_gl h2(.a(pp11),.b(c1),.s(p[2]),.c(p[3]));
endmodule
