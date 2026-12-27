// lab1_ex1.v — DSD Lab 1 (Student: Trần Thị Tâm Đoan | ID: EEEEIU22089)
`timescale 1ns/1ps

module lab1_ex1 (
    input  wire [17:0] SW,
    output wire [17:0] LEDR,
    output wire [7:0]  LEDG
);
    assign LEDR    = SW;    
    assign LEDG[7] = 1'b0;  

    allgate_DF DUT (
        .a     (SW[1]),
        .b     (SW[2]),
        .yand  (LEDG[6]),
        .yor   (LEDG[5]),
        .ynot  (LEDG[4]),
        .ynand (LEDG[3]),
        .ynor  (LEDG[2]),
        .yxor  (LEDG[1]),
        .yxnor (LEDG[0])
    );
endmodule
