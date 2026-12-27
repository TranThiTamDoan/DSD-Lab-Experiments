// allgate_BH.v — DSD Lab 1 (Student: Trần Thị Tâm Đoan | ID: EEEEIU22089)
`timescale 1ns/1ps

module allgate_BH (
    input  wire a, b,
    output reg  yand, yor, ynot, ynand, ynor, yxor, yxnor
);
    always @(*) begin
        yand  = a & b;
        yor   = a | b;
        ynot  = ~a;
        ynand = ~(a & b);
        ynor  = ~(a | b);
        yxor  = a ^ b;
        yxnor = ~(a ^ b);
    end
endmodule
