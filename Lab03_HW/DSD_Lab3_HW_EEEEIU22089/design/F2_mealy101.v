// F2 - Mealy sequence detector for "101" (overlapping): only three states
`timescale 1ns/1ps

module mealy101_gl (input x,clk,clrn,output z,output [1:0] q);
wire xn,d1; wire [1:0] qn;
not g0(xn,x);
and g1(d1,q[0],xn),gz(z,q[1],x);
dff_gl f0(.d(x),.clk(clk),.clrn(clrn),.prn(1'b1),.q(q[0]),.qn(qn[0]));
dff_gl f1(.d(d1),.clk(clk),.clrn(clrn),.prn(1'b1),.q(q[1]),.qn(qn[1]));
endmodule
