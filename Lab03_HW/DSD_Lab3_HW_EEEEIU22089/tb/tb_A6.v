`timescale 1ns/1ps
module tb_A6;
  reg  a, b, c;
  wire z_gl;
  wire z_udp;
  integer i, errors;
  majority3_top dut (.a(a), .b(b), .c(c), .z_gl(z_gl), .z_udp(z_udp));

  task show; begin
    $display("%6t  %b  %b  %b  |  %b  %b", $time, a, b, c, z_gl, z_udp);
  end endtask

  initial begin
    $dumpfile("tb_A6.vcd"); $dumpvars(0, tb_A6);
    $timeformat(-9, 0, " ns", 7);        
    errors = 0;
    $display("Exercise %s - student: Tran Thi Tam Doan, ID: EEEEIU22089", "A6");
    $display("  time  a  b  c  |  z_gl  z_udp");
    for (i = 0; i < 8; i = i + 1) begin
      {a, b, c} = i; #10; show;
    end
    $finish;
  end
endmodule
