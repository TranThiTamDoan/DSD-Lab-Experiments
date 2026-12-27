// E5 - 4-bit synchronous up counter with enable and terminal count, built from T flip-flops (D5)
`timescale 1ns/1ps

module sync_cnt4_gl (input en,clk,clrn,output [3:0] q,output tc);
wire t1,t2,t3; wire [3:0] qn;
and g1(t1,en,q[0]),g2(t2,en,q[0],q[1]);
and g3(t3,en,q[0],q[1],q[2]);
and gt(tc,en,q[0],q[1],q[2],q[3]);
tff_gl f0(.t(en),.clk(clk),.clrn(clrn),.q(q[0]),.qn(qn[0]));
tff_gl f1(.t(t1),.clk(clk),.clrn(clrn),.q(q[1]),.qn(qn[1]));
tff_gl f2(.t(t2),.clk(clk),.clrn(clrn),.q(q[2]),.qn(qn[2]));
tff_gl f3(.t(t3),.clk(clk),.clrn(clrn),.q(q[3]),.qn(qn[3]));
endmodule
