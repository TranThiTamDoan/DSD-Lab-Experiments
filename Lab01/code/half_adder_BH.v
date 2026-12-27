// half_adder_BH.v — DSD Lab 1 (Student: Trần Thị Tâm Đoan | ID: EEEEIU22089)
`timescale 1ns/1ps

module half_adder_BH (
    input  wire a, b,
    output reg  sum, carry
);
    always @(a, b) begin
        sum   = a ^ b;
        carry = a & b;
    end
endmodule
