// mux21_BH.v — DSD Lab 1 (Student: Trần Thị Tâm Đoan | ID: EEEEIU22089)
`timescale 1ns/1ps

module mux21_BH (
    input  wire i0, i1, sel,
    output reg  y
);
    always @(*) begin
        if (sel == 1'b0)
            y = i0;
        else
            y = i1;
    end
endmodule
