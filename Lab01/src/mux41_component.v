// mux41_component.v — DSD Lab 1 (Student: Trần Thị Tâm Đoan | ID: EEEEIU22089)
`timescale 1ns/1ps

module mux41_component (
    input  wire [3:0] in,
    input  wire [1:0] sel,
    output wire       y
);
    assign y = (in[0] & (~sel[1]) & (~sel[0])) |
               (in[1] & (~sel[1]) &  sel[0]  ) |
               (in[2] &  sel[1]   & (~sel[0])) |
               (in[3] &  sel[1]   &  sel[0]  );
endmodule
