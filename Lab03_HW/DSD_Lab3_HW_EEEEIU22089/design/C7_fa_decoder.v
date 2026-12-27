// C7 - Full adder from a 3:8 decoder and two OR gates (book Example 2.15: a decoder generates all minterms)
`timescale 1ns/1ps

module fa_dec_gl (input a,b,cin,output s,cout);
wire [7:0] m;
dec3to8_gl u(.a({a,b,cin}),.en(1'b1),.y(m));
or g1(s,m[1],m[2],m[4],m[7]);
or g2(cout,m[3],m[5],m[6],m[7]);
endmodule
