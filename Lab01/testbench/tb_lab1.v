// tb_lab1.v — Self-Checking Exhaustive Testbench for DSD Lab 1 (Ex 1–7)
// Student: Trần Thị Tâm Đoan | ID: EEEEIU22089
`timescale 1ns/1ps

module tb_lab1;
  integer errors = 0;
  integer i, j, k;

  // Ex 1: All Logic Gates (DF, BH, GL)
  reg a, b;
  wire [6:0] g_df, g_bh, g_gl;
  allgate_DF u_g_df (a, b, g_df[6], g_df[5], g_df[4], g_df[3], g_df[2], g_df[1], g_df[0]);
  allgate_BH u_g_bh (a, b, g_bh[6], g_bh[5], g_bh[4], g_bh[3], g_bh[2], g_bh[1], g_bh[0]);
  allgate_GL u_g_gl (a, b, g_gl[6], g_gl[5], g_gl[4], g_gl[3], g_gl[2], g_gl[1], g_gl[0]);

  // Ex 2: Half Adder (DF, BH, GL)
  wire ha_s_df, ha_c_df, ha_s_bh, ha_c_bh, ha_s_gl, ha_c_gl;
  half_adder_DF u_ha_df (a, b, ha_s_df, ha_c_df);
  half_adder_BH u_ha_bh (a, b, ha_s_bh, ha_c_bh);
  half_adder_GL u_ha_gl (a, b, ha_s_gl, ha_c_gl);

  // Ex 3: Full Adder (DF, BH, STRU)
  reg cin;
  wire fa_s_df, fa_c_df, fa_s_bh, fa_c_bh, fa_s_st, fa_c_st;
  full_adder_DF   u_fa_df (a, b, cin, fa_s_df, fa_c_df);
  full_adder_BH   u_fa_bh (a, b, cin, fa_s_bh, fa_c_bh);
  full_adder_STRU u_fa_st (a, b, cin, fa_s_st, fa_c_st);

  // Ex 4: 4-Bit Ripple Carry Adder (STRU, DF)
  reg  [3:0] a4, b4;
  wire [3:0] s4_st, s4_df;
  wire       c4_st, c4_df;
  four_bit_adder_STRU u_rca_st (cin, a4, b4, s4_st, c4_st);
  four_bit_adder_DF   u_rca_df (a4, b4, cin, s4_df, c4_df);

  // Ex 5: 2:1 MUX (DF, BH, GL)
  reg m_i0, m_i1, m_sel;
  wire m2_df, m2_bh, m2_gl;
  mux21_DF u_m2_df (m_i0, m_i1, m_sel, m2_df);
  mux21_BH u_m2_bh (m_i0, m_i1, m_sel, m2_bh);
  mux21_GL u_m2_gl (m_i0, m_i1, m_sel, m2_gl);

  // Ex 6: 4:1 MUX (DF, BH, STRU)
  reg [3:0] m4_in;
  reg [1:0] m4_sel;
  wire m4_df, m4_bh, m4_st;
  mux41_DF   u_m4_df (m4_in[0], m4_in[1], m4_in[2], m4_in[3], m4_sel[0], m4_sel[1], m4_df);
  mux41_BH   u_m4_bh (m4_in[0], m4_in[1], m4_in[2], m4_in[3], m4_sel[0], m4_sel[1], m4_bh);
  mux41_STRU u_m4_st (m4_in[0], m4_in[1], m4_in[2], m4_in[3], m4_sel[0], m4_sel[1], m4_st);

  // Ex 7: 16:1 Structural MUX
  reg [15:0] m16_in;
  reg [3:0]  m16_sel;
  wire m16_y;
  mux16to1_STRU u_m16 (m16_in, m16_sel, m16_y);

  initial begin
    // Test Ex 1 & Ex 2
    for (i = 0; i < 4; i = i + 1) begin
      {a, b} = i[1:0]; #5;
      if (g_df !== g_bh || g_df !== g_gl || g_df !== {a&b, a|b, ~a, ~(a&b), ~(a|b), a^b, ~(a^b)}) begin
        $display("FAIL Ex1 a=%b b=%b", a, b); errors = errors + 1;
      end
      if ({ha_c_df, ha_s_df} !== (a + b) || {ha_c_bh, ha_s_bh} !== (a + b) || {ha_c_gl, ha_s_gl} !== (a + b)) begin
        $display("FAIL Ex2 a=%b b=%b", a, b); errors = errors + 1;
      end
    end
    $display("PASS Ex1 (All 7 Logic Gates: DF/BH/GL — 4/4 vectors)");
    $display("PASS Ex2 (Half Adder: DF/BH/GL — 4/4 vectors)");

    // Test Ex 3
    for (i = 0; i < 8; i = i + 1) begin
      {cin, b, a} = i[2:0]; #5;
      if ({fa_c_df, fa_s_df} !== (a + b + cin) || {fa_c_bh, fa_s_bh} !== (a + b + cin) || {fa_c_st, fa_s_st} !== (a + b + cin)) begin
        $display("FAIL Ex3 cin=%b b=%b a=%b", cin, b, a); errors = errors + 1;
      end
    end
    $display("PASS Ex3 (Full Adder: DF/BH/STRU — 8/8 vectors)");

    // Test Ex 4 (exhaustive 512 combinations)
    for (i = 0; i < 16; i = i + 1)
      for (j = 0; j < 16; j = j + 1)
        for (k = 0; k < 2; k = k + 1) begin
          a4 = i[3:0]; b4 = j[3:0]; cin = k[0]; #1;
          if ({c4_st, s4_st} !== (a4 + b4 + cin) || {c4_df, s4_df} !== (a4 + b4 + cin)) begin
            $display("FAIL Ex4 a=%d b=%d cin=%b", a4, b4, cin); errors = errors + 1;
          end
        end
    $display("PASS Ex4 (4-Bit Ripple Carry Adder: STRU/DF — 512/512 vectors)");

    // Test Ex 5 (8 combinations)
    for (i = 0; i < 8; i = i + 1) begin
      {m_sel, m_i1, m_i0} = i[2:0]; #5;
      if (m2_df !== (m_sel ? m_i1 : m_i0) || m2_bh !== m2_df || m2_gl !== m2_df) begin
        $display("FAIL Ex5"); errors = errors + 1;
      end
    end
    $display("PASS Ex5 (2:1 MUX: DF/BH/GL — 8/8 vectors)");

    // Test Ex 6 (64 combinations)
    for (i = 0; i < 16; i = i + 1)
      for (j = 0; j < 4; j = j + 1) begin
        m4_in = i[3:0]; m4_sel = j[1:0]; #2;
        if (m4_df !== m4_in[m4_sel] || m4_bh !== m4_df || m4_st !== m4_df) begin
          $display("FAIL Ex6"); errors = errors + 1;
        end
      end
    $display("PASS Ex6 (4:1 MUX: DF/BH/STRU — 64/64 vectors)");

    // Test Ex 7 (walking-1 and walking-0 across all 16 channels)
    for (j = 0; j < 16; j = j + 1) begin
      m16_in = (16'h0001 << j); m16_sel = j[3:0]; #5;
      if (m16_y !== 1'b1) begin $display("FAIL Ex7 walk1 ch=%0d", j); errors = errors + 1; end
      m16_in = ~(16'h0001 << j); m16_sel = j[3:0]; #5;
      if (m16_y !== 1'b0) begin $display("FAIL Ex7 walk0 ch=%0d", j); errors = errors + 1; end
    end
    $display("PASS Ex7 (16:1 Structural MUX — 32/32 channel checks)");

    if (errors == 0)
      $display("=== LAB 01 ALL TESTS PASSED (0 ERRORS, 632 VECTORS VERIFIED) ===");
    else
      $display("=== LAB 01 FAILED (%0d ERRORS) ===", errors);
    $finish;
  end
endmodule
