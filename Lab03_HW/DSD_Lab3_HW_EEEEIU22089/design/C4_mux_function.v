// C4 - Implementing a Boolean function with a multiplexer 
`timescale 1ns/1ps

module mux_func (input A,B,C,output F);
wire Cn;
not g1(Cn,C);
mux4_gl m(.d({1'b1,1'b0,Cn,C}),.s({A,B}),.y(F));
endmodule

