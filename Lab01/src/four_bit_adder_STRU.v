// four_bit_adder_STRU.v — DSD Lab 1 (Student: Trần Thị Tâm Đoan | ID: EEEEIU22089)
`timescale 1ns/1ps

module full_adder_component (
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

module four_bit_adder_STRU (
    input  wire       cin,
    input  wire [3:0] a,
    input  wire [3:0] b,
    output wire [3:0] s,
    output wire       cout
);
    wire [2:0] w_carry;
    full_adder_component C1 (.A(a[0]), .B(b[0]), .Cin(cin),        .Sum(s[0]), .Carry(w_carry[0]));
    full_adder_component C2 (.A(a[1]), .B(b[1]), .Cin(w_carry[0]), .Sum(s[1]), .Carry(w_carry[1]));
    full_adder_component C3 (.A(a[2]), .B(b[2]), .Cin(w_carry[1]), .Sum(s[2]), .Carry(w_carry[2]));
    full_adder_component C4 (.A(a[3]), .B(b[3]), .Cin(w_carry[2]), .Sum(s[3]), .Carry(cout));
endmodule
