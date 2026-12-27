// four_bit_adder_DF.v — DSD Lab 1 (Student: Trần Thị Tâm Đoan | ID: EEEEIU22089)
`timescale 1ns/1ps

module four_bit_adder_DF (
    input  wire [3:0] A, B,
    input  wire       Cin,
    output wire [3:0] Sum,
    output wire       Cout
);
    wire [4:0] temp;
    assign temp = A + B + Cin;
    assign Sum  = temp[3:0];
    assign Cout = temp[4];
endmodule
