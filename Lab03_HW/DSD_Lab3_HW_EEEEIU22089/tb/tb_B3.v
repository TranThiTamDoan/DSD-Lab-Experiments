// Testbench for exercise B3 (fa_nand9)
`timescale 1ns/1ps
module tb_B3;
  reg  a, b, cin;
  wire s;
  wire cout;
  integer i, errors;
  fa_nand9 dut (.a(a), .b(b), .cin(cin), .s(s), .cout(cout));

  task show; begin
    $display("%6t  %b  %b  %b  |  %b  %b", $time, a, b, cin, s, cout);
  end endtask

  initial begin
    $dumpfile("tb_B3.vcd"); $dumpvars(0, tb_B3);
    $timeformat(-9, 0, " ns", 7);         
    errors = 0;
    $display("Exercise %s - student: Tran Thi Tam Doan, ID: EEEEIU22089", "B3");
    $display("  time  a  b  cin  |  s  cout");
    for (i = 0; i < 8; i = i + 1) begin
      {a, b, cin} = i; #10; show;
    end
    $finish;
  end
endmodule
