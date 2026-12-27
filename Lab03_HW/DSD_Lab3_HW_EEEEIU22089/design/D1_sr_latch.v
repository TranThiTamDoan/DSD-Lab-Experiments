// D1 - SR latches built from cross-coupled gates (book Figure 2.27). Every gate has a 1 ns delay (#1)
`timescale 1ns/1ps

module sr_latch_nor (input s,r,output q,qn);
nor #1 g1(q,r,qn),g2(qn,s,q);
endmodule

module sr_latch_nand (input sn,rn,output q,qn);
nand #1 g1(q,sn,qn),g2(qn,rn,q);
endmodule
