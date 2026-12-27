// E10 - 3-bit Gray-code counter: 000 001 011 010 110 111 101 100 000 ... (one bit changes per clock)
`timescale 1ns/1ps

module gray_cnt3_gl (input clk,clrn,output [2:0] q);
wire [2:0] qn,d; wire a1,a2,b1,b2;
and ga1(a1,q[1],qn[0]),ga2(a2,q[2],q[0]);
or go2(d[2],a1,a2);
and gb1(b1,qn[2],q[0]),gb2(b2,q[1],qn[0]);
or go1(d[1],b1,b2);
xnor gx(d[0],q[2],q[1]);
dff_gl f0(.d(d[0]),.clk(clk),.clrn(clrn),.prn(1'b1),.q(q[0]),.qn(qn[0]));
dff_gl f1(.d(d[1]),.clk(clk),.clrn(clrn),.prn(1'b1),.q(q[1]),.qn(qn[1]));
dff_gl f2(.d(d[2]),.clk(clk),.clrn(clrn),.prn(1'b1),.q(q[2]),.qn(qn[2]));
endmodule
