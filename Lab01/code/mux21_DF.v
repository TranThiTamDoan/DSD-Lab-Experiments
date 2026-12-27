// mux21_DF.v — DSD Lab 1 (Student: Trần Thị Tâm Đoan | ID: EEEEIU22089)
`timescale 1ns/1ps

module mux21_DF (
    input  wire i0, i1, sel,
    output wire y
);
    assign y = (i0 & (~sel)) | (i1 & sel);
endmodule
