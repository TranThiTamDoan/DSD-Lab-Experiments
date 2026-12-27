// B11 - One-digit BCD adder 
`timescale 1ns/1ps

module bcd_add1_gl (input [3:0] a,b,input cin,output [3:0] s,output cout);
wire [3:0] z; wire c4,t32,t31,cx;
rca4_gl r1(.a(a),.b(b),.cin(cin),.s(z),.cout(c4));
and g1(t32,z[3],z[2]),g2(t31,z[3],z[1]);
or g3(cout,c4,t32,t31);
rca4_gl r2(.a(z),.b({1'b0,cout,cout,1'b0}),
 .cin(1'b0),.s(s),.cout(cx));
endmodule
