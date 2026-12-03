--
-- VHDL Architecture flappy_lib.pixelcounter.behav
--
-- Created:
--          by - simel521.student-liu.se (muxen1-113.ad.liu.se)
--          at - 09:30:12 11/26/26
--
-- using Siemens HDL Designer(TM) 2024.1 Built on 24 Jan 2024 at 18:06:06
--
LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY pixelcounter IS
   PORT( 
      hcnt    : OUT    UNSIGNED (11 DOWNTO 0);
      clk65M  : IN     std_logic;
      reset_n : IN     std_logic
   );

-- Declarations

END pixelcounter ;

--
ARCHITECTURE behav OF pixelcounter IS
BEGIN
PROCESS(clk65M, reset_n)
  VARIABLE COUNTER : UNSIGNED(11 downto 0);
BEGIN
if(reset_n = '0') then
  COUNTER := (others => '0');
elsif(rising_edge(clk65M)) then
  if (COUNTER = 1344) then
    COUNTER := (others => '0');
  else
    COUNTER := COUNTER + 1;
  end if;
end if;
hcnt <= COUNTER;
END PROCESS;
END ARCHITECTURE behav;

