// allgate_GL.v — DSD Lab 1 (Student: Trần Thị Tâm Đoan | ID: EEEEIU22089)
`timescale 1ns/1ps

module allgate_GL (
    input  wire a, b,
    output wire yand, yor, ynot, ynand, ynor, yxor, yxnor
);
    and  G1 (yand,  a, b);
    or   G2 (yor,   a, b);
    not  G3 (ynot,  a);
    nand G4 (ynand, a, b);
    nor  G5 (ynor,  a, b);
    xor  G6 (yxor,  a, b);
    xnor G7 (yxnor, a, b);
endmodule
