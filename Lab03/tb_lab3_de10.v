`timescale 1ns/1ps
module tb_lab3_de10;
reg clk=0;always #5 clk=~clk;
reg [3:0] k1=15,k2=15,k3=15,k4=15,k5=15;
reg [9:0] s1=0,s2=0,s3=0,s4=0,s5=0;
wire [9:0] l1,l2,l3,l4,l5;
lab3_ex1_de10 d1(clk,k1,s1,l1);
lab3_ex2_de10 d2(clk,k2,s2,l2);
lab3_ex3_de10 #(80) d3(clk,k3,s3,l3);
lab3_ex4_de10 #(80) d4(clk,k4,s4,l4);
lab3_ex5_de10 #(80) d5(clk,k5,s5,l5);
integer n,count_hits;reg [10:0] stream=11'b10110111011;
reg [7:0] expected[0:3];
reg [2:0] prev_state;integer duration;
task clocks(input integer n);repeat(n)@(negedge clk);endtask
task enter2(input bitval);
begin s2[0]=bitval;clocks(5);k2[1]=0;clocks(7);k2[1]=1;clocks(7);end endtask
task store5(input [7:0] data);
begin s5[7:0]=data;clocks(5);k5[1]=0;clocks(7);k5[1]=1;clocks(7);end endtask
task assert_play;
begin
 // Sample at stable mid-period. Every word must match the addressed recording.
 for(n=0;n<220;n=n+1)begin
 clocks(1);
 if(d5.st==2 && d5.u_ram.dout !== expected[d5.addr]) begin
 // Allow one synchronous RAM read clock after an address change.
 clocks(2);
 if(d5.u_ram.dout !== expected[d5.addr])$fatal(1,"RAM playback mismatch");
 end
 end
end endtask
initial begin
 k1=7;k2=7;k3=7;k4=7;k5=7;clocks(5);
 k1=15;k2=15;k3=15;k4=15;k5=15;clocks(5);
 // Ex1: duration independence and clear priority.
 repeat(5)begin k1[1]=0;clocks(12);k1[1]=1;clocks(8);end
 if(d1.presses!==5)$fatal(1,"Ex1 press count");
 k1[1]=0;clocks(100);k1[1]=1;clocks(8);
 if(d1.presses!==6 || d1.level_cnt<100)$fatal(1,"Ex1 long press");
 k1[0]=0;clocks(8);k1[0]=1;clocks(8);
 if(d1.presses!==0 || d1.level_cnt!==0)$fatal(1,"Ex1 clear");
 $display("PASS Ex1 one pulse per press and clear");
 // Ex2: supplied overlapping stream and independent occurrence count.
 count_hits=0;
 for(n=10;n>=0;n=n-1)begin
 enter2(stream[n]);
 if(n<=7 && stream[n+:4]==4'b1011)count_hits=count_hits+1;
 end
 if(d2.hits!==3 || d2.history!==8'b10111011 || d2.sm!==4 || d2.sy!==1)
 $fatal(1,"Ex2 overlap/state/history");
 $display("PASS Ex2 overlapping 1011: 3 hits, history BB");
 // Ex3: phase lengths are checked in ticks after initial load.
 k3[3]=0;clocks(3);k3[3]=1;
 wait(d3.u_fsm.started);@(negedge clk);
 for(n=0;n<6;n=n+1)begin
 if(d3.st!==n)$fatal(1,"Ex3 phase order");
 duration=0;prev_state=d3.st;
 while(d3.st==prev_state)begin
 @(posedge clk);if(d3.fast[0]?d3.t10:d3.t1)duration=duration+1;
 @(negedge clk);
 if((d3.ns[0] && d3.ew[0]) || (d3.ns==0) || (d3.ew==0))$fatal(1,"Ex3 light safety");
 end
 if(duration!==((n==0 || n==3)?8:(n==1 || n==4)?2:1))$fatal(1,"Ex3 duration");
 end
 wait(d3.t==7);k3[1]=0;clocks(7);k3[1]=1;
 wait(d3.t==2);if(!d3.req)$fatal(1,"Ex3 pedestrian flag");
 wait(d3.st==1);if(d3.req)$fatal(1,"Ex3 request clear");
 $display("PASS Ex3 six phases, durations and pedestrian shortening");
 // Ex4: reset, first five letters, pause and address wrap.
 k4[3]=0;clocks(3);k4[3]=1;
 wait(d4.a==5);clocks(2);
 if(d4.d[34:0]!=={7'h09,7'h06,7'h47,7'h47,7'h40})$fatal(1,"Ex4 HELLO");
 s4[2]=1;clocks(5);
 begin:pause_check reg[41:0] saved;saved=d4.d;clocks(200);
 if(d4.d!==saved)$fatal(1,"Ex4 pause");end
 s4[2]=0;s4[1:0]=3;
 wait(d4.a==27);wait(d4.a==0);clocks(2);
 $display("PASS Ex4 HELLO, pause and 28-character wrap");
 // Ex5: record, play, append after playback, full, clear, empty mode.
 expected[0]=8'h3c;expected[1]=8'ha5;expected[2]=8'h81;expected[3]=8'h0f;
 store5(8'h3c);store5(8'ha5);store5(8'h81);
 if(d5.len!==3 || d5.addr!==3)$fatal(1,"Ex5 record length");
 s5[9]=1;clocks(12);assert_play;
 s5[9]=0;clocks(10);store5(8'h0f);
 if(d5.len!==4 || d5.u_ram.mem[3]!==8'h0f)$fatal(1,"Ex5 append");
 s5[9]=1;clocks(12);assert_play;
 s5[9]=0;clocks(10);
 repeat(12)store5(8'h55);
 store5(8'haa);
 if(d5.len!==16 || d5.u_ram.mem[0]!==8'h3c)$fatal(1,"Ex5 full protection");
 k5[0]=0;clocks(8);k5[0]=1;clocks(8);s5[9]=1;clocks(12);
 if(d5.len!==0 || d5.st!==0)$fatal(1,"Ex5 empty play protection");
 $display("PASS Ex5 record/play/append/full/clear/empty");
 $display("ALL VERILOG CHECKS PASSED");$finish;
end
initial begin #2000000;$fatal(1,"Timeout");end
endmodule
