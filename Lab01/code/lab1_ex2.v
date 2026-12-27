// lab1_ex2.v — DSD Lab 1 (Student: Trần Thị Tâm Đoan | ID: EEEEIU22089)
`timescale 1ns/1ps

module lab1_ex2 (
    input  wire [17:0] SW,
    output wire [17:0] LEDR,
    output wire [7:0]  LEDG
);
    assign LEDR      = SW;
    assign LEDG[7:2] = 6'b000000;

    half_adder_DF DUT (
        .a    (SW[0]),
        .b    (SW[1]),
        .s    (LEDG[0]),
        .Cout (LEDG[1])
    );
endmodule
