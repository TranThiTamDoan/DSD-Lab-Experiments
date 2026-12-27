// E9 - Counter with an arbitrary sequence (book Example 3.21, Table 3.2), q = {y1, y2, y3, y4}, y4 = LSB
`timescale 1ns/1ps

module seq_cnt_gl (input clk,clrn,output [3:0] q);
wire [3:0] qn,d;
wire a1,a2,a3,c1,c2,c3,c4,e1,e2,e3,e4;
and ga1(a1,q[3],qn[2]),ga2(a2,q[3],qn[1]);
and ga3(a3,qn[3],q[2],q[1]);
or go1(d[3],a1,a2,a3);
xor go2(d[2],q[2],q[1]);
and gc1(c1,q[3],qn[1]),gc2(c2,q[2],qn[1]);
and gc3(c3,q[0],qn[1]),gc4(c4,q[3],q[2],q[0]);
or go3(d[1],c1,c2,c3,c4);
and ge1(e1,qn[3],q[0]),ge2(e2,qn[2],q[0]);
and ge3(e3,qn[1],q[0]),ge4(e4,qn[3],qn[2],qn[1]);
or go4(d[0],e1,e2,e3,e4);
dff_gl f0(.d(d[0]),.clk(clk),.clrn(clrn),.prn(1'b1),.q(q[0]),.qn(qn[0]));
dff_gl f1(.d(d[1]),.clk(clk),.clrn(clrn),.prn(1'b1),.q(q[1]),.qn(qn[1]));
dff_gl f2(.d(d[2]),.clk(clk),.clrn(clrn),.prn(1'b1),.q(q[2]),.qn(qn[2]));
dff_gl f3(.d(d[3]),.clk(clk),.clrn(clrn),.prn(1'b1),.q(q[3]),.qn(qn[3]));
endmodule
