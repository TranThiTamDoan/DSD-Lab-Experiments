// B7 - 4-bit carry-lookahead adder (book Section 4.2), two-level carry logic
`timescale 1ns/1ps

module cla4_gl (input [3:0] a,b,input c0,output [3:0] s,output c4);
wire [3:0] g,p; wire c1,c2,c3;
wire t10,t20,t21,t30,t31,t32,t40,t41,t42,t43;
and gg0(g[0],a[0],b[0]);
xor gp0(p[0],a[0],b[0]);
xor gs0(s[0],p[0],c0);
and gg1(g[1],a[1],b[1]);
xor gp1(p[1],a[1],b[1]);
xor gs1(s[1],p[1],c1);
and gg2(g[2],a[2],b[2]);
xor gp2(p[2],a[2],b[2]);
xor gs2(s[2],p[2],c2);
and gg3(g[3],a[3],b[3]);
xor gp3(p[3],a[3],b[3]);
xor gs3(s[3],p[3],c3);
and a10(t10,p[0],c0);
or o1(c1,g[0],t10);
and a20(t20,p[1],p[0],c0);
and a21(t21,p[1],g[0]);
or o2(c2,g[1],t20,t21);
and a30(t30,p[2],p[1],p[0],c0);
and a31(t31,p[2],p[1],g[0]);
and a32(t32,p[2],g[1]);
or o3(c3,g[2],t30,t31,t32);
and a40(t40,p[3],p[2],p[1],p[0],c0);
and a41(t41,p[3],p[2],p[1],g[0]);
and a42(t42,p[3],p[2],g[1]);
and a43(t43,p[3],g[2]);
or o4(c4,g[3],t40,t41,t42,t43);
endmodule
