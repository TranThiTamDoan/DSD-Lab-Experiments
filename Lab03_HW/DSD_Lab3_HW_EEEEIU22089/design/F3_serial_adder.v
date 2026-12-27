// F3 - Serial adder (book Section 4.6): one full adder plus a D flip-flop that remembers the carry
`timescale 1ns/1ps

module serial_adder_gl (input a,b,clk,clrn,output s,cout_q);
wire c,cn,cnext;
full_adder_gl u(.a(a),.b(b),.cin(c),.s(s),.cout(cnext));
dff_gl f(.d(cnext),.clk(clk),.clrn(clrn),.prn(1'b1),.q(c),.qn(cn));
buf g0(cout_q,c);
endmodule
