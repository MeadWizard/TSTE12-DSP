--
-- VHDL Architecture flappy_lib.hsyncr.behav
--
-- Created:
--          by - simel521.student-liu.se (muxen1-113.ad.liu.se)
--          at - 09:32:13 11/26/26
--
-- using Siemens HDL Designer(TM) 2024.1 Built on 24 Jan 2024 at 18:06:06
--
LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY hsyncr IS
   PORT( 
      hcnt        : IN     UNSIGNED (11 DOWNTO 0);
      clk65M      : IN     std_logic;
      reset_n     : IN     std_logic;
      hblank      : OUT    std_logic;
      vga_hsync_n : OUT    std_logic
   );

-- Declarations

END hsyncr ;

--
ARCHITECTURE behav OF hsyncr IS
BEGIN
PROCESS(clk65M, reset_n)
BEGIN
if(reset_n = '0') then
  hblank <= '1';
  vga_hsync_n <= '1';
elsif(rising_edge(clk65M)) then
  if(hcnt < 1024) then
    hblank <= '0';
  else
    hblank <= '1';
  end if;
  
  if(hcnt < (1024 + 24)) then
    vga_hsync_n <= '1';
  elsif(hcnt < (1024 +24 + 136)) then
    vga_hsync_n <= '0';
  elsif(hcnt >= (1024 + 24 + 136)) then
    vga_hsync_n <= '1';
  end if;
end if;
END PROCESS;
END ARCHITECTURE behav;
