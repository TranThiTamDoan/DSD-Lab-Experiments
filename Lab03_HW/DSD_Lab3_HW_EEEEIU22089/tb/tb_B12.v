// Testbench for exercise B12 (incneg_top) 
`timescale 1ns/1ps
module tb_B12;
  reg  [3:0] a;
  wire [3:0] inc;
  wire cout;
  wire [3:0] neg;
  integer i, errors;
  incneg_top dut (.a(a), .inc(inc), .cout(cout), .neg(neg));

  task show; begin
    $display("%6t  %0d  |  %0d  %b  %0d", $time, a, inc, cout, neg);
  end endtask

  initial begin
    $dumpfile("tb_B12.vcd"); $dumpvars(0, tb_B12);
    $timeformat(-9, 0, " ns", 7);         // print times in ns
    errors = 0;
    $display("Exercise %s - student: Tran Thi Tam Doan, ID: EEEEIU22089", "B12");
    $display("  time  a  |  inc  cout  neg");
    for (i = 0; i < 16; i = i + 1) begin
      {a} = i; #10; show;
    end
    $finish;
  end
endmodule
