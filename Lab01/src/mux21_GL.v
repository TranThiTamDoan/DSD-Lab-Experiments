// mux21_GL.v — DSD Lab 1 (Student: Trần Thị Tâm Đoan | ID: EEEEIU22089)
`timescale 1ns/1ps

module mux21_GL (
    input  wire i0, i1, sel,
    output wire y
);
    wire net1, net2, net3;
    not g1 (net1, sel);
    and g2 (net2, i1, sel);
    and g3 (net3, i0, net1);
    or  g4 (y,    net3, net2);
endmodule
