// half_adder_GL.v — DSD Lab 1 (Student: Trần Thị Tâm Đoan | ID: EEEEIU22089)
`timescale 1ns/1ps

module half_adder_GL (
    input  wire a, b,
    output wire s, Cout
);
    xor G1 (s,    a, b);
    and G2 (Cout, a, b);
endmodule
