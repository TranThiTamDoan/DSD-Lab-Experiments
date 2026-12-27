// mux16to1_STRU.v — DSD Lab 1 (Student: Trần Thị Tâm Đoan | ID: EEEEIU22089)
`timescale 1ns/1ps

module mux16to1_STRU (
    input  wire [15:0] in,
    input  wire [3:0]  sel,
    output wire        y
);
    wire [3:0] stage1_out;

    mux41_component MUX0 (.in(in[3:0]),   .sel(sel[1:0]), .y(stage1_out[0]));
    mux41_component MUX1 (.in(in[7:4]),   .sel(sel[1:0]), .y(stage1_out[1]));
    mux41_component MUX2 (.in(in[11:8]),  .sel(sel[1:0]), .y(stage1_out[2]));
    mux41_component MUX3 (.in(in[15:12]), .sel(sel[1:0]), .y(stage1_out[3]));

    mux41_component MUX4 (.in(stage1_out), .sel(sel[3:2]), .y(y));
endmodule
