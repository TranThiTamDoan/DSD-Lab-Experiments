// F1 - Moore sequence detector for "101" (overlapping), gate level with D flip-flops
`timescale 1ns/1ps

module moore101_gl (input x,clk,clrn,output z,output [1:0] q);
wire xn,t1,t2,d1; wire [1:0] qn;
not g0(xn,x);
and g1(t1,q[0],xn),g2(t2,q[1],qn[0],x);
or g3(d1,t1,t2);
and gz(z,q[1],q[0]);
dff_gl f0(.d(x),.clk(clk),.clrn(clrn),.prn(1'b1),.q(q[0]),.qn(qn[0]));
dff_gl f1(.d(d1),.clk(clk),.clrn(clrn),.prn(1'b1),.q(q[1]),.qn(qn[1]));
endmodule
