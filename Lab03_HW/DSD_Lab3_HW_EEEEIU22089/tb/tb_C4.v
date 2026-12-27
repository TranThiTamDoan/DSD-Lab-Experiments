// Testbench for exercise C4 (mux_func) 
`timescale 1ns/1ps
module tb_C4;
  reg  A, B, C;
  wire F;
  integer i, errors;
  mux_func dut (.A(A), .B(B), .C(C), .F(F));

  task show; begin
    $display("%6t  %b  %b  %b  |  %b", $time, A, B, C, F);
  end endtask

  initial begin
    $dumpfile("tb_C4.vcd"); $dumpvars(0, tb_C4);
    $timeformat(-9, 0, " ns", 7);      
    errors = 0;
    $display("Exercise %s - student: Tran Thi Tam Doan, ID: EEEEIU22089", "C4");
    $display("  time  A  B  C  |  F");
    for (i = 0; i < 8; i = i + 1) begin
      {A, B, C} = i; #10; show;
    end
    $finish;
  end
endmodule
