--
-- VHDL Architecture flappy_lib.blank_syncr.behav
--
-- Created:
--          by - simel521.student-liu.se (muxen1-113.ad.liu.se)
--          at - 09:31:20 11/26/26
--
-- using Siemens HDL Designer(TM) 2024.1 Built on 24 Jan 2024 at 18:06:06
--
LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY blank_syncr IS
   PORT( 
      clk65M      : IN     std_logic;
      reset_n     : IN     std_logic;
      vga_blank_n : OUT    std_logic;
      vblank      : IN     std_logic;
      hblank      : IN     std_logic
   );

-- Declarations

END blank_syncr ;

--
ARCHITECTURE behav OF blank_syncr IS
BEGIN
PROCESS(clk65M) BEGIN
if(rising_edge(clk65M)) then
  vga_blank_n <= not (hblank or vblank);
end if;
END PROCESS;
END ARCHITECTURE behav;

