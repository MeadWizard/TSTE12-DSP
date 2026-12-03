--
-- VHDL Architecture flappy_lib.pixel_reg.behav
--
-- Created:
--          by - simel521.student-liu.se (muxen1-113.ad.liu.se)
--          at - 09:36:59 11/26/26
--
-- using Siemens HDL Designer(TM) 2024.1 Built on 24 Jan 2024 at 18:06:06
--
LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY pixel_reg IS
   PORT( 
      clk65M  : IN     std_logic;
      reset_n : IN     std_logic
   );

-- Declarations

END pixel_reg ;

--
ARCHITECTURE behav OF pixel_reg IS
BEGIN
PROCESS(clk65M, reset_n)
BEGIN
if(reset_n = '0') then
  sram_data_s <= (others => '0');
elsif(rising_edge(clk65M)) then
  sram_data_s <= sram_data;
end if;
END PROCESS;
END ARCHITECTURE behav;
