// half_adder_DF.v — DSD Lab 1 (Student: Trần Thị Tâm Đoan | ID: EEEEIU22089)
`timescale 1ns/1ps

module half_adder_DF (
    input  wire a, b,
    output wire s, Cout
);
    assign s    = a ^ b;
    assign Cout = a & b;
endmodule
