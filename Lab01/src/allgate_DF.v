// allgate_DF.v — DSD Lab 1 (Student: Trần Thị Tâm Đoan | ID: EEEEIU22089)
`timescale 1ns/1ps

module allgate_DF (
    input  wire a, b,
    output wire yand, yor, ynot, ynand, ynor, yxor, yxnor
);
    assign yand  = a & b;      
    assign yor   = a | b;      
    assign ynot  = ~a;         
    assign ynand = ~(a & b);   
    assign ynor  = ~(a | b);   
    assign yxor  = a ^ b;     
    assign yxnor = ~(a ^ b);   
endmodule
