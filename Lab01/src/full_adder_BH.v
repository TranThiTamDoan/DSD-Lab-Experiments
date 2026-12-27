// full_adder_BH.v — DSD Lab 1 (Student: Trần Thị Tâm Đoan | ID: EEEEIU22089)
`timescale 1ns/1ps

module full_adder_BH (
    input  wire a, b, c,
    output reg  sum, carry
);
    always @(a, b, c) begin
        sum   = a ^ b ^ c;
        carry = (a & b) | (b & c) | (c & a);
    end
endmodule
