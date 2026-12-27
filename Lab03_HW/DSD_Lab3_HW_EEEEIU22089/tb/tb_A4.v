`timescale 1ns/1ps
module tb_A4;
  reg  x1, x2, x3, x4;
  wire z1;
  integer i, errors;
  range_detect dut (.x1(x1), .x2(x2), .x3(x3), .x4(x4), .z1(z1));

  task show; begin
    $display("%6t  %b  %b  %b  %b  |  %b", $time, x1, x2, x3, x4, z1);
  end endtask

  initial begin
    $dumpfile("tb_A4.vcd"); $dumpvars(0, tb_A4);
    $timeformat(-9, 0, " ns", 7);        
    errors = 0;
    $display("Exercise %s - student: Tran Thi Tam Doan, ID: EEEEIU22089", "A4");
    $display("  time  x1  x2  x3  x4  |  z1");
    for (i = 0; i < 16; i = i + 1) begin
      {x1, x2, x3, x4} = i; #10; show;
    end
    $finish;
  end
endmodule
