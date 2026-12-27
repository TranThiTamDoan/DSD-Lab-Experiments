// Lab 3 adaptation to Terasic DE10-Standard. Active-low KEY and HEX.
module hex7seg(input [3:0] hex, output reg [6:0] seg);
always @* case(hex)
0:seg=7'h40; 1:seg=7'h79; 2:seg=7'h24; 3:seg=7'h30;
4:seg=7'h19; 5:seg=7'h12; 6:seg=7'h02; 7:seg=7'h78;
8:seg=7'h00; 9:seg=7'h10; 10:seg=7'h08; 11:seg=7'h03;
12:seg=7'h46; 13:seg=7'h21; 14:seg=7'h06; 15:seg=7'h0e;
endcase
endmodule

module tick_gen #(parameter integer N=50000000)(input clk,rst_n,output tick);
localparam W=(N<=1)?1:$clog2(N);
reg [W-1:0] cnt;
always @(posedge clk or negedge rst_n)
 if(!rst_n) cnt<=0; else if(tick) cnt<=0; else cnt<=cnt+1'b1;
assign tick=(cnt==N-1);
endmodule

module sync_bits #(parameter W=1)(input clk,rst_n,input [W-1:0] din,output reg [W-1:0] q);
(* async_reg="true" *) reg [W-1:0] s1;
always @(posedge clk or negedge rst_n)
 if(!rst_n) begin s1<=0;q<=0;end else begin s1<=din;q<=s1;end
endmodule

module key_pulse(input clk,rst_n,key_n,output pulse,pressed);
(* async_reg="true" *) reg s1,s2;
reg s3;
always @(posedge clk or negedge rst_n)
 if(!rst_n) begin s1<=1;s2<=1;s3<=1;end
 else begin s1<=key_n;s2<=s1;s3<=s2;end
assign pulse=s3 & ~s2;
assign pressed=~s2;
endmodule

module lab3_ex1_de10(input CLOCK_50,input [3:0] KEY,input [9:0] SW,
 output [9:0] LEDR,output [6:0] HEX0,HEX1,HEX2,HEX3,HEX4,HEX5);
wire p,c,held,u;
reg [7:0] presses;reg [31:0] level_cnt;
key_pulse k1(CLOCK_50,KEY[3],KEY[1],p,held);
key_pulse k0(CLOCK_50,KEY[3],KEY[0],c,u);
always @(posedge CLOCK_50 or negedge KEY[3])
 if(!KEY[3]) begin presses<=0;level_cnt<=0;end
 else if(c) begin presses<=0;level_cnt<=0;end
 else begin
  if(p) presses<=presses+1'b1;
  if(held) level_cnt<=level_cnt+1'b1;
 end
assign LEDR={8'b0,held,p};
hex7seg h0(presses[3:0],HEX0),h1(presses[7:4],HEX1),
h2(level_cnt[19:16],HEX2),h3(level_cnt[23:20],HEX3),
h4(level_cnt[27:24],HEX4),h5(level_cnt[31:28],HEX5);
endmodule

module seq1011_moore(input clk,rst_n,en,x,output z,output [2:0] state);
localparam S0=0,S1=1,S2=2,S3=3,S4=4;
reg [2:0] st,nx;
always @(posedge clk or negedge rst_n)
 if(!rst_n) st<=S0;else if(en) st<=nx;
always @* begin
 nx=S0;
 case(st)
 S0:nx=x?S1:S0;S1:nx=x?S1:S2;S2:nx=x?S3:S0;
 S3:nx=x?S4:S2;S4:nx=x?S1:S2;
 endcase
end
assign z=(st==S4);assign state=st;
endmodule
module seq1011_mealy(input clk,rst_n,en,x,output z,output [1:0] state);
localparam S0=0,S1=1,S2=2,S3=3;
reg [1:0] st,nx;
always @(posedge clk or negedge rst_n)
 if(!rst_n) st<=S0;else if(en) st<=nx;
always @* begin
 nx=S0;
 case(st)
 S0:nx=x?S1:S0;S1:nx=x?S1:S2;S2:nx=x?S3:S0;S3:nx=x?S1:S2;
 endcase
end
assign z=(st==S3)&&x;assign state=st;
endmodule
module lab3_ex2_de10(input CLOCK_50,input [3:0] KEY,input [9:0] SW,
 output [9:0] LEDR,output [6:0] HEX0,HEX1,HEX2,HEX3,HEX4,HEX5);
wire step,held,zm,zy;wire [2:0] sm;wire [1:0] sy;
wire [0:0] x;
reg [7:0] history,hits;
sync_bits #(1) sx(CLOCK_50,KEY[3],SW[0],x);
key_pulse k1(CLOCK_50,KEY[3],KEY[1],step,held);
`ifdef USE_VHDL_MOORE
seq1011_moore_vhd fm(CLOCK_50,KEY[3],step,x[0],zm,sm);
`else
seq1011_moore fm(CLOCK_50,KEY[3],step,x[0],zm,sm);
`endif
seq1011_mealy fy(CLOCK_50,KEY[3],step,x[0],zy,sy);
always @(posedge CLOCK_50 or negedge KEY[3])
 if(!KEY[3]) begin history<=0;hits<=0;end
 else if(step) begin
 history<={history[6:0],x[0]};
 if(sm==3 && x[0]) hits<=hits+1'b1;
 end
assign LEDR={zy,zm,history};
hex7seg h0({1'b0,sm},HEX0),h2({2'b0,sy},HEX2),
h4(hits[3:0],HEX4),h5(hits[7:4],HEX5);
assign HEX1=7'h7f,HEX3=7'h7f;
endmodule

module tl_timer(input clk,rst_n,load,input [3:0] load_val,input dec,
 output reg [3:0] t,output last);
always @(posedge clk or negedge rst_n)
 if(!rst_n)t<=0;else if(load)t<=load_val;else if(dec && t!=0)t<=t-1'b1;
assign last=(t==1);
endmodule
module tl_fsm #(parameter [3:0] T_G=8,T_Y=2,T_R=1,T_SHORT=2)
(input clk,rst_n,tick,ped,input [3:0] t,input last,
 output reg load,output reg [3:0] load_val,output reg dec,
 output reg [2:0] ns,ew,output [2:0] state,output reg req);
localparam NS_G=0,NS_Y=1,ALL_R1=2,EW_G=3,EW_Y=4,ALL_R2=5;
reg [2:0] st,nx;reg started;
wire green=(st==NS_G)||(st==EW_G);
function [3:0] dur(input [2:0] s);
 case(s) NS_G,EW_G:dur=T_G;NS_Y,EW_Y:dur=T_Y;default:dur=T_R;endcase
endfunction
always @* case(st)
 NS_G:nx=NS_Y;NS_Y:nx=ALL_R1;ALL_R1:nx=EW_G;
 EW_G:nx=EW_Y;EW_Y:nx=ALL_R2;default:nx=NS_G;
endcase
always @* begin
 load=0;load_val=dur(st);dec=0;
 if(tick) begin
  if(!started)load=1;
  else if(last)begin load=1;load_val=dur(nx);end
  else if(green && req && t>T_SHORT)begin load=1;load_val=T_SHORT;end
  else dec=1;
 end
end
always @(posedge clk or negedge rst_n)
 if(!rst_n)begin st<=NS_G;started<=0;req<=0;end
 else begin
  if(ped)req<=1;
  if(tick)begin
   started<=1;
   if(started && last)begin
    st<=nx;
    if(nx==NS_Y || nx==EW_Y)req<=0;
   end
  end
 end
always @* begin
 ns=3'b100;ew=3'b100;
 case(st)
 NS_G:ns=3'b001;NS_Y:ns=3'b010;
 EW_G:ew=3'b001;EW_Y:ew=3'b010;
 default:begin ns=3'b100;ew=3'b100;end
 endcase
end
assign state=st;
endmodule
module lab3_ex3_de10 #(parameter integer CLK_HZ=50000000)
(input CLOCK_50,input [3:0] KEY,input [9:0] SW,
 output [9:0] LEDR,output [6:0] HEX0,HEX1,HEX2,HEX3,HEX4,HEX5);
wire t1,t10,ped,held,load,dec,last,req;wire [3:0] t,lv;
wire [2:0] ns,ew,st;wire [0:0] fast;
sync_bits #(1) sf(CLOCK_50,KEY[3],SW[9],fast);
tick_gen #(CLK_HZ) g1(CLOCK_50,KEY[3],t1);
tick_gen #(CLK_HZ/10) g10(CLOCK_50,KEY[3],t10);
key_pulse kp(CLOCK_50,KEY[3],KEY[1],ped,held);
tl_timer u_dp(CLOCK_50,KEY[3],load,lv,dec,t,last);
tl_fsm u_fsm(CLOCK_50,KEY[3],fast[0]?t10:t1,ped,t,last,load,lv,dec,ns,ew,st,req);
assign LEDR={3'b0,req,ew,ns};
hex7seg h0(t,HEX0),h4({1'b0,st},HEX4);
assign HEX1=7'h7f,HEX2=7'h7f,HEX3=7'h7f,HEX5=7'h7f;
endmodule

module msg_rom(input clk,input [4:0] addr,output reg [6:0] q);
// "HELLO dSd LAb3 - 00022089   " = 28 characters.
// Change addresses 17..24 to your own eight numeric ID digits if necessary.
always @(posedge clk)case(addr)
0:q<=7'h09;1:q<=7'h06;2:q<=7'h47;3:q<=7'h47;4:q<=7'h40;
5:q<=7'h7f;6:q<=7'h21;7:q<=7'h12;8:q<=7'h21;9:q<=7'h7f;
10:q<=7'h47;11:q<=7'h08;12:q<=7'h03;13:q<=7'h30;14:q<=7'h7f;
15:q<=7'h3f;
16:q<=7'h7f;17:q<=7'h40;18:q<=7'h40;19:q<=7'h40;20:q<=7'h24;
21:q<=7'h24;22:q<=7'h40;23:q<=7'h00;24:q<=7'h10;
default:q<=7'h7f;
endcase
endmodule
module scroller #(parameter LEN=28)
(input clk,rst_n,step,output [41:0] disp,output [4:0] addr_o);
reg [4:0] addr;reg [41:0] sh;wire [6:0] ch;
msg_rom rom(clk,addr,ch);
always @(posedge clk or negedge rst_n)
 if(!rst_n)begin addr<=0;sh<={42{1'b1}};end
 else if(step)begin sh<={sh[34:0],ch};addr<=(addr==LEN-1)?0:addr+1'b1;end
assign disp=sh;assign addr_o=addr;
endmodule
module lab3_ex4_de10 #(parameter integer CLK_HZ=50000000)
(input CLOCK_50,input [3:0] KEY,input [9:0] SW,
 output [9:0] LEDR,output [6:0] HEX0,HEX1,HEX2,HEX3,HEX4,HEX5);
wire t1,t2,t4,t8,tick;wire [2:0] cfg;wire [41:0] d;wire [4:0] a;
sync_bits #(3) scfg(CLOCK_50,KEY[3],SW[2:0],cfg);
tick_gen #(CLK_HZ) g1(CLOCK_50,KEY[3],t1);
tick_gen #(CLK_HZ/2) g2(CLOCK_50,KEY[3],t2);
tick_gen #(CLK_HZ/4) g4(CLOCK_50,KEY[3],t4);
tick_gen #(CLK_HZ/8) g8(CLOCK_50,KEY[3],t8);
assign tick=(cfg[1:0]==0)?t1:(cfg[1:0]==1)?t2:(cfg[1:0]==2)?t4:t8;
scroller u_sc(CLOCK_50,KEY[3],tick & ~cfg[2],d,a);
assign {HEX5,HEX4,HEX3,HEX2,HEX1,HEX0}=d;
assign LEDR={cfg[2],4'b0,a};
endmodule

module ram16x8(input clk,we,input [3:0] addr,input [7:0] din,output reg [7:0] dout);
// Cyclone V embedded memory type is M10K; no reset on the memory array.
(* ramstyle="M10K" *) reg [7:0] mem[0:15];
always @(posedge clk)begin if(we)mem[addr]<=din;dout<=mem[addr];end
endmodule
module recorder(input clk,rst_n,mode,store,clear,tick,
 output we,output [3:0] addr,output reg [4:0] len,output [1:0] state);
localparam REC=0,WRITE=1,PLAY=2;
reg [1:0] st;reg [3:0] play_addr;
// Recording address comes from length, so returning from PLAY appends correctly.
assign addr=(st==PLAY)?play_addr:len[3:0];
assign we=(st==WRITE)&&!clear&&rst_n;
always @(posedge clk or negedge rst_n)
 if(!rst_n)begin st<=REC;len<=0;play_addr<=0;end
 else if(clear)begin st<=REC;len<=0;play_addr<=0;end
 else case(st)
 REC:if(mode && len!=0)begin st<=PLAY;play_addr<=0;end
     else if(!mode && store && len<16)st<=WRITE;
 WRITE:begin len<=len+1'b1;st<=REC;end
 PLAY:if(!mode)st<=REC;
      else if(tick)play_addr<=(play_addr==len-1)?0:play_addr+1'b1;
 default:st<=REC;
 endcase
assign state=st;
endmodule
module lab3_ex5_de10 #(parameter integer CLK_HZ=50000000)
(input CLOCK_50,input [3:0] KEY,input [9:0] SW,
 output [9:0] LEDR,output [6:0] HEX0,HEX1,HEX2,HEX3,HEX4,HEX5);
wire tick,store,clear,held1,held0,we;wire [8:0] sw;
wire [3:0] addr;wire [4:0] len;wire [1:0] st;wire [7:0] q;
sync_bits #(9) ss(CLOCK_50,KEY[3],{SW[9],SW[7:0]},sw);
tick_gen #(CLK_HZ/2) g2(CLOCK_50,KEY[3],tick);
key_pulse k1(CLOCK_50,KEY[3],KEY[1],store,held1),k0(CLOCK_50,KEY[3],KEY[0],clear,held0);
recorder u_ctl(CLOCK_50,KEY[3],sw[8],store,clear,tick,we,addr,len,st);
ram16x8 u_ram(CLOCK_50,we,addr,sw[7:0],q);
// SW8 selects status LEDs in place of data; HEX still shows the played word.
wire [9:0] leds_data={len==16,st==2,(st==2)?q:sw[7:0]};
wire [9:0] leds_status={7'b0,len==16,st==2,st!=2};
assign LEDR=SW[8]?leds_status:leds_data;
hex7seg h0(q[3:0],HEX0),h1x(q[7:4],HEX1),h2(addr,HEX2),h3(4'd0,HEX3),
h4(len[3:0],HEX4),h5({3'b0,len[4]},HEX5);
endmodule
