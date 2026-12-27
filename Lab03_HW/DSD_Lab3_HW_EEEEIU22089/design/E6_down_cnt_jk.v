// E6 - Modulo-8 count-down counter with JK flip-flops (book Section 2.4.1, Equation 2.19)
`timescale 1ns/1ps

module down_cnt8_jk (input clk,clrn,output [2:0] q);
wire [2:0] qn; wire j1;
and g1(j1,qn[1],qn[0]);
jkff_gl f0(.j(1'b1),.k(1'b1),.clk(clk),.clrn(clrn),.q(q[0]),.qn(qn[0]));
jkff_gl f1(.j(qn[0]),.k(qn[0]),.clk(clk),.clrn(clrn),.q(q[1]),.qn(qn[1]));
jkff_gl f2(.j(j1),.k(j1),.clk(clk),.clrn(clrn),.q(q[2]),.qn(qn[2]));
endmodule
