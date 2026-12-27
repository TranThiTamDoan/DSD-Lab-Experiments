// full_adder_DF.v — DSD Lab 1 (Student: Trần Thị Tâm Đoan | ID: EEEEIU22089)
`timescale 1ns/1ps

module full_adder_DF (
    input  wire a, b, cin,
    output wire S, Cout
);
    assign S    = a ^ b ^ cin;
    assign Cout = (a & b) | (b & cin) | (a & cin);
endmodule
