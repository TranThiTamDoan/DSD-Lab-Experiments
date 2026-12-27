// lab1_ex4.v — DSD Lab 1 (Student: Trần Thị Tâm Đoan | ID: EEEEIU22089)
`timescale 1ns/1ps

module lab1_ex4 (
    input  wire [17:0] SW,
    output wire [17:0] LEDR,
    output wire [7:0]  LEDG
);
    assign LEDR      = SW;
    assign LEDG[7:5] = 3'b000;

    four_bit_adder_STRU DUT (
        .cin  (SW[8]),
        .a    (SW[3:0]),
        .b    (SW[7:4]),
        .s    (LEDG[3:0]),
        .cout (LEDG[4])
    );
endmodule
