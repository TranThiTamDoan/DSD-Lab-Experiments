// DE10-Standard physical top levels. STUDENT_ID is last FOUR digits, hex-coded decimal.
module de10_ex1 #(parameter [15:0] STUDENT_ID=16'h2289, parameter integer CLK_HZ=50_000_000)
(input CLOCK_50, input [3:0] KEY, input [9:0] SW,
output [9:0] LEDR, output [6:0] HEX0,HEX1,HEX2,HEX3,HEX4,HEX5);
wire [17:0] vs,lr; wire [8:0] lg;
wire [6:0] h0;
wire [6:0] h1;
wire [6:0] h2;
wire [6:0] h3;
wire [6:0] h4;
wire [6:0] h5;
wire [6:0] h6;
wire [6:0] h7;
assign vs={SW[9],9'b0,SW[7:0]};
lab2_ex1 #(.STUDENT_ID(STUDENT_ID)) u (.CLOCK_50(CLOCK_50),.KEY(KEY),.SW(vs),.LEDR(lr),.LEDG(lg),.HEX0(h0),.HEX1(h1),.HEX2(h2),.HEX3(h3),.HEX4(h4),.HEX5(h5),.HEX6(h6),.HEX7(h7));
assign LEDR=SW;
assign HEX0=h0;
assign HEX1=h1;
assign HEX2=h4;
assign HEX3=h5;
assign HEX4=h6;
assign HEX5=h7;
endmodule

module de10_ex2 #(parameter [15:0] STUDENT_ID=16'h2289, parameter integer CLK_HZ=50_000_000)
(input CLOCK_50, input [3:0] KEY, input [9:0] SW,
output [9:0] LEDR, output [6:0] HEX0,HEX1,HEX2,HEX3,HEX4,HEX5);
wire [17:0] vs,lr; wire [8:0] lg;
wire [6:0] h0;
wire [6:0] h1;
wire [6:0] h2;
wire [6:0] h3;
wire [6:0] h4;
wire [6:0] h5;
wire [6:0] h6;
wire [6:0] h7;
assign vs={7'b0,~KEY[2],SW[9:0]};
lab2_ex2  u (.CLOCK_50(CLOCK_50),.KEY(KEY),.SW(vs),.LEDR(lr),.LEDG(lg),.HEX0(h0),.HEX1(h1),.HEX2(h2),.HEX3(h3),.HEX4(h4),.HEX5(h5),.HEX6(h6),.HEX7(h7));
assign LEDR={lg[3:0],2'b0,SW[3:0]};
assign HEX0=h0;
assign HEX1=7'h7f;
assign HEX2=h2;
assign HEX3=h4;
assign HEX4=7'h7f;
assign HEX5=h6;
endmodule

module de10_ex3 #(parameter [15:0] STUDENT_ID=16'h2289, parameter integer CLK_HZ=50_000_000)
(input CLOCK_50, input [3:0] KEY, input [9:0] SW,
output [9:0] LEDR, output [6:0] HEX0,HEX1,HEX2,HEX3,HEX4,HEX5);
wire [17:0] vs,lr; wire [8:0] lg;
wire [6:0] h0;
wire [6:0] h1;
wire [6:0] h2;
wire [6:0] h3;
wire [6:0] h4;
wire [6:0] h5;
wire [6:0] h6;
wire [6:0] h7;
assign vs={SW[9:2],7'b0,~KEY[2],SW[1:0]};
lab2_ex3  u (.CLOCK_50(CLOCK_50),.KEY(KEY),.SW(vs),.LEDR(lr),.LEDG(lg),.HEX0(h0),.HEX1(h1),.HEX2(h2),.HEX3(h3),.HEX4(h4),.HEX5(h5),.HEX6(h6),.HEX7(h7));
assign LEDR={~KEY[0],~KEY[1],5'b0,lr[2:0]};
assign HEX0=h0;
assign HEX1=h1;
assign HEX2=7'h7f;
assign HEX3=7'h7f;
assign HEX4=7'h7f;
assign HEX5=7'h7f;
endmodule

module de10_ex4 #(parameter [15:0] STUDENT_ID=16'h2289, parameter integer CLK_HZ=50_000_000)
(input CLOCK_50, input [3:0] KEY, input [9:0] SW,
output [9:0] LEDR, output [6:0] HEX0,HEX1,HEX2,HEX3,HEX4,HEX5);
wire [17:0] vs,lr; wire [8:0] lg;
wire [6:0] h0;
wire [6:0] h1;
wire [6:0] h2;
wire [6:0] h3;
wire [6:0] h4;
wire [6:0] h5;
wire [6:0] h6;
wire [6:0] h7;
assign vs={SW[9],16'b0,SW[0]};
lab2_ex4 #(.STUDENT_ID(STUDENT_ID),.CLK_HZ(CLK_HZ)) u (.CLOCK_50(CLOCK_50),.KEY(KEY),.SW(vs),.LEDR(lr),.LEDG(lg),.HEX0(h0),.HEX1(h1),.HEX2(h2),.HEX3(h3),.HEX4(h4),.HEX5(h5),.HEX6(h6),.HEX7(h7));
assign LEDR={lg[0],8'b0,SW[0]};
assign HEX0=KEY[2] ? h0 : h4;
assign HEX1=KEY[2] ? h1 : h5;
assign HEX2=KEY[2] ? h2 : h6;
assign HEX3=KEY[2] ? h3 : h7;
assign HEX4=7'h7f;
assign HEX5=7'h7f;
endmodule

module de10_ex5 #(parameter [15:0] STUDENT_ID=16'h2289, parameter integer CLK_HZ=50_000_000)
(input CLOCK_50, input [3:0] KEY, input [9:0] SW,
output [9:0] LEDR, output [6:0] HEX0,HEX1,HEX2,HEX3,HEX4,HEX5);
wire [17:0] vs,lr; wire [8:0] lg;
wire [6:0] h0;
wire [6:0] h1;
wire [6:0] h2;
wire [6:0] h3;
wire [6:0] h4;
wire [6:0] h5;
wire [6:0] h6;
wire [6:0] h7;
assign vs={SW[9:2],7'b0,~KEY[2],SW[1:0]};
lab2_ex5 #(.CLK_HZ(CLK_HZ)) u (.CLOCK_50(CLOCK_50),.KEY(KEY),.SW(vs),.LEDR(lr),.LEDG(lg),.HEX0(h0),.HEX1(h1),.HEX2(h2),.HEX3(h3),.HEX4(h4),.HEX5(h5),.HEX6(h6),.HEX7(h7));
assign LEDR=lr[9:0];
assign HEX0=h0;
assign HEX1=h1;
assign HEX2=7'h7f;
assign HEX3=7'h7f;
assign HEX4=h4;
assign HEX5=h5;
endmodule

module de10_ex6 #(parameter [15:0] STUDENT_ID=16'h2289, parameter integer CLK_HZ=50_000_000)
(input CLOCK_50, input [3:0] KEY, input [9:0] SW,
output [9:0] LEDR, output [6:0] HEX0,HEX1,HEX2,HEX3,HEX4,HEX5);
wire [17:0] vs,lr; wire [8:0] lg;
wire [6:0] h0;
wire [6:0] h1;
wire [6:0] h2;
wire [6:0] h3;
wire [6:0] h4;
wire [6:0] h5;
wire [6:0] h6;
wire [6:0] h7;
assign vs={SW[9],16'b0,SW[0]};
lab2_ex6 #(.STUDENT_ID(STUDENT_ID),.CLK_HZ(CLK_HZ)) u (.CLOCK_50(CLOCK_50),.KEY(KEY),.SW(vs),.LEDR(lr),.LEDG(lg),.HEX0(h0),.HEX1(h1),.HEX2(h2),.HEX3(h3),.HEX4(h4),.HEX5(h5),.HEX6(h6),.HEX7(h7));
assign LEDR={lg[0],8'b0,SW[0]};
assign HEX0=KEY[2] ? h0 : h4;
assign HEX1=KEY[2] ? h1 : h5;
assign HEX2=KEY[2] ? h2 : h6;
assign HEX3=KEY[2] ? h3 : h7;
assign HEX4=7'h7f;
assign HEX5=7'h7f;
endmodule

