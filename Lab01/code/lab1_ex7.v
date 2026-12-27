// lab1_ex7.v — DSD Lab 1 (Student: Trần Thị Tâm Đoan | ID: EEEEIU22089)
`timescale 1ns/1ps

module lab1_ex7 (
    input  wire [17:0] SW,
    input  wire [1:0]  KEY,
    output wire [17:0] LEDR,
    output wire [7:0]  LEDG
);
    assign LEDR = SW;

    wire [3:0] sel;
    assign sel       = {SW[17:16], ~KEY[1:0]};
    assign LEDG[3:0] = sel;    
    assign LEDG[6:4] = 3'b000;

    mux16to1_STRU DUT (
        .in  (SW[15:0]),
        .sel (sel),
        .y   (LEDG[7])
    );
endmodule
