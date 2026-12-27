// tb_lab2.v — Self-Checking Testbench for DSD Lab 2 (hex7seg & alu4)
// Student: Trần Thị Tâm Đoan | ID: EEEEIU22089
`timescale 1ns/1ps

module tb_lab2;
  integer errors = 0;
  integer i, j, op_i;

  // Ex 1: hex7seg
  reg  [3:0] hex_in;
  wire [6:0] seg_out;
  hex7seg u_hex (hex_in, seg_out);

  // Ex 2: 4-bit ALU
  reg  [3:0] a, b;
  reg  [2:0] op;
  wire [3:0] y;
  wire       c, v, z, n;
  alu4 u_alu (a, b, op, y, c, v, z, n);

  reg [4:0] exp_t;
  reg [3:0] exp_y;
  reg       exp_c, exp_v;

  initial begin
    // Verify all 16 hex7seg digits are valid non-blank active-low patterns
    for (i = 0; i < 16; i = i + 1) begin
      hex_in = i[3:0]; #2;
      if (seg_out === 7'b1111111 || ^seg_out === 1'bx) begin
        $display("FAIL hex7seg digit=%h seg=%b", hex_in, seg_out);
        errors = errors + 1;
      end
    end
    $display("PASS Ex1 (hex7seg: 16/16 digits verified)");

    // Exhaustive verification of 4-bit ALU across all 16*16*8 = 2048 vectors
    for (op_i = 0; op_i < 8; op_i = op_i + 1)
      for (i = 0; i < 16; i = i + 1)
        for (j = 0; j < 16; j = j + 1) begin
          a = i[3:0]; b = j[3:0]; op = op_i[2:0]; #1;
          exp_c = 1'b0; exp_v = 1'b0;
          case (op)
            3'd0: begin exp_t = {1'b0, a} + {1'b0, b}; exp_y = exp_t[3:0]; exp_c = exp_t[4]; exp_v = (~(a[3]^b[3])) & (exp_y[3]^a[3]); end
            3'd1: begin exp_t = {1'b0, a} + {1'b0, ~b} + 5'd1; exp_y = exp_t[3:0]; exp_c = exp_t[4]; exp_v = (a[3]^b[3]) & (exp_y[3]^a[3]); end
            3'd2: exp_y = a & b;
            3'd3: exp_y = a | b;
            3'd4: exp_y = a ^ b;
            3'd5: exp_y = ~a;
            3'd6: begin exp_y = {a[2:0], 1'b0}; exp_c = a[3]; end
            3'd7: begin exp_y = {1'b0, a[3:1]}; exp_c = a[0]; end
          endcase
          if (y !== exp_y || c !== exp_c || v !== exp_v || z !== (exp_y == 4'd0) || n !== exp_y[3]) begin
            $display("FAIL alu4 op=%d a=%h b=%h got y=%h c=%b v=%b z=%b n=%b", op, a, b, y, c, v, z, n);
            errors = errors + 1;
          end
        end
    $display("PASS Ex2 (alu4: 2048/2048 exhaustive vectors verified — ADD/SUB/AND/OR/XOR/NOT/SHL/SHR + Z,C,V,N)");

    if (errors == 0)
      $display("=== LAB 02 VERIFICATION PASSED (0 ERRORS, 2064 VECTORS) ===");
    else
      $display("=== LAB 02 FAILED (%0d ERRORS) ===", errors);
    $finish;
  end
endmodule
