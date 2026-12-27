// D4 - Edge-triggered D flip-flop with six NAND gates and asynchronous active-low preset / clear
`timescale 1ns/1ps

module dff_gl (input d,clk,clrn,prn,output q,qn);
wire n1,n2,n3,n4;
nand #1 g1(n1,prn,n4,n2);
nand #1 g2(n2,clrn,n1,clk);
nand #1 g3(n3,n2,clk,n4);
nand #1 g4(n4,clrn,n3,d);
nand #1 g5(q,prn,n2,qn);
nand #1 g6(qn,clrn,n3,q);
endmodule
