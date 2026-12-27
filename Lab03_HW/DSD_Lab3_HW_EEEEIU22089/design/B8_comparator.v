// B8 - 4-bit magnitude comparator (extension of book Example 3.4, Equation 3.2)
`timescale 1ns/1ps

module cmp4_gl (input [3:0] a,b,output lt,eq,gt);
wire [3:0] e,an,bn,l,g;
xnor e0(e[0],a[0],b[0]);
not na0(an[0],a[0]),nb0(bn[0],b[0]);
and l0(l[0],e[3],e[2],e[1],an[0],b[0]);
and g0(g[0],e[3],e[2],e[1],a[0],bn[0]);
xnor e1(e[1],a[1],b[1]);
not na1(an[1],a[1]),nb1(bn[1],b[1]);
and l1(l[1],e[3],e[2],an[1],b[1]);
and g1(g[1],e[3],e[2],a[1],bn[1]);
xnor e2(e[2],a[2],b[2]);
not na2(an[2],a[2]),nb2(bn[2],b[2]);
and l2(l[2],e[3],an[2],b[2]);
and g2(g[2],e[3],a[2],bn[2]);
xnor e3(e[3],a[3],b[3]);
not na3(an[3],a[3]),nb3(bn[3],b[3]);
and l3(l[3],an[3],b[3]);
and g3(g[3],a[3],bn[3]);
and ge(eq,e[3],e[2],e[1],e[0]);
or gl(lt,l[3],l[2],l[1],l[0]);
or gg(gt,g[3],g[2],g[1],g[0]);
endmodule
