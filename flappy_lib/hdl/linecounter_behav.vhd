--
-- VHDL Architecture flappy_lib.linecounter.behav
--
-- Created:
--          by - simel521.student-liu.se (muxen1-113.ad.liu.se)
--          at - 09:33:02 11/26/26
--
-- using Siemens HDL Designer(TM) 2024.1 Built on 24 Jan 2024 at 18:06:06
--
LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY linecounter IS
   PORT( 
      vcnt        : OUT    unsigned (11 DOWNTO 0);
      reset_n     : IN     std_logic;
      vga_hsync_n : IN     std_logic;
      clk65M      : IN     std_logic
   );

-- Declarations

END linecounter ;

--
ARCHITECTURE behav OF linecounter IS
BEGIN
PROCESS(vga_hsync_n, reset_n)  
BEGIN
if(reset_n = '0') then
  vcnt <= (others => '0');
elsif(rising_edge(vga_hsync_n)) then
  if (vcnt = 805) then
    vcnt <= (others => '0');
  else
    vcnt <= vcnt + 1;
  end if;
end if;
END PROCESS;
END ARCHITECTURE behav;

