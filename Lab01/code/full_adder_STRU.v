// full_adder_STRU.v — DSD Lab 1 (Student: Trần Thị Tâm Đoan | ID: EEEEIU22089)
`timescale 1ns/1ps

module full_adder_STRU (
    input  wire A, B, Cin,
    output wire Sum, Carry
);
    wire x, y, z;
    xor g1 (x,     A, B);
    xor g2 (Sum,   x, Cin);
    and g3 (y,     x, Cin);
    and g4 (z,     A, B);
    or  g5 (Carry, y, z);
endmodule
