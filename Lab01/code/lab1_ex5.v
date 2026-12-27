// lab1_ex5.v — DSD Lab 1 (Student: Trần Thị Tâm Đoan | ID: EEEEIU22089)
`timescale 1ns/1ps

module lab1_ex5 (
    input  wire [17:0] SW,
    output wire [17:0] LEDR,
    output wire [7:0]  LEDG
);
    assign LEDR      = SW;
    assign LEDG[7:1] = 7'b0000000;

    mux21_DF DUT (
        .i0  (SW[0]),
        .i1  (SW[1]),
        .sel (SW[2]),
        .y   (LEDG[0])
    );
endmodule
