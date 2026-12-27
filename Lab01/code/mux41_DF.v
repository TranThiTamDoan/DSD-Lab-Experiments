// mux41_DF.v — DSD Lab 1 (Student: Trần Thị Tâm Đoan | ID: EEEEIU22089)
`timescale 1ns/1ps

module mux41_DF (
    input  wire i0, i1, i2, i3,
    input  wire s0, s1,
    output wire y
);
    assign y = (i0 & (~s1) & (~s0)) |
               (i1 & (~s1) &  s0  ) |
               (i2 &  s1   & (~s0)) |
               (i3 &  s1   &  s0  );
endmodule
