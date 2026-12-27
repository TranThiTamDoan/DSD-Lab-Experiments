// C9 - BCD to 7-segment decoder for the DE2-115 HEX displays (segments are ACTIVE LOW: 0 = on)
`timescale 1ns/1ps

module seg7_gl (input [3:0] bcd,output [6:0] hex);
wire A,B,C,D,Bn,Cn,Dn;
wire a1,a2,b1,b2,d1,d2,d3,d4,f1,f2,f3,g1t,g2t,g3t;
buf ua(A,bcd[3]),ub(B,bcd[2]),uc(C,bcd[1]),ud(D,bcd[0]);
not nb(Bn,B),nc(Cn,C),nd(Dn,D);
and aa1(a1,B,D),aa2(a2,Bn,Dn);
nor oa(hex[0],A,C,a1,a2);
and ab1(b1,Cn,Dn),ab2(b2,C,D);
nor ob(hex[1],Bn,b1,b2);
nor oc(hex[2],B,Cn,D);
and ad1(d1,Bn,Dn),ad2(d2,Bn,C),ad3(d3,C,Dn),ad4(d4,B,Cn,D);
nor od(hex[3],A,d1,d2,d3,d4);
nor oe(hex[4],d1,d3);
and af1(f1,Cn,Dn),af2(f2,B,Cn),af3(f3,B,Dn);
nor ofg(hex[5],A,f1,f2,f3);
and ag1(g1t,Bn,C),ag2(g2t,B,Cn),ag3(g3t,C,Dn);
nor og(hex[6],A,g1t,g2t,g3t);
endmodule
