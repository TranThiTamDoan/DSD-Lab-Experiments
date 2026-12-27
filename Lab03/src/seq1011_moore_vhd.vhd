library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity seq1011_moore_vhd is
 port(clk,rst_n,en,x:in std_logic;z:out std_logic;state:out std_logic_vector(2 downto 0));
end entity;
architecture rtl of seq1011_moore_vhd is
 type state_t is(S0,S1,S2,S3,S4);
 signal st,nx:state_t;
begin
 process(clk,rst_n) begin
  if rst_n='0' then st<=S0;
  elsif rising_edge(clk) then if en='1' then st<=nx;end if;end if;
 end process;
 process(st,x) begin
  nx<=S0;
  case st is
   when S0 => if x='1' then nx<=S1;else nx<=S0;end if;
   when S1 => if x='1' then nx<=S1;else nx<=S2;end if;
   when S2 => if x='1' then nx<=S3;else nx<=S0;end if;
   when S3 => if x='1' then nx<=S4;else nx<=S2;end if;
   when S4 => if x='1' then nx<=S1;else nx<=S2;end if;
  end case;
 end process;
 z<='1' when st=S4 else '0';
 with st select state <= "000" when S0,"001" when S1,"010" when S2,"011" when S3,"100" when S4;
end architecture;
