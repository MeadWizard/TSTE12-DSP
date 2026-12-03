--
-- VHDL Architecture flappy_lib.vga_clk_gen.behav
--
-- Created:
--          by - simel521.student-liu.se (muxen1-113.ad.liu.se)
--          at - 09:37:31 11/26/26
--
-- using Siemens HDL Designer(TM) 2024.1 Built on 24 Jan 2024 at 18:06:06
--
LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY vga_clk_gen IS
   PORT( 
      clk65M  : IN     std_logic;
      reset_n : IN     std_logic;
      vga_clk : OUT    std_logic
   );

-- Declarations

END vga_clk_gen ;

--
ARCHITECTURE behav OF vga_clk_gen IS
BEGIN
vga_clk <= not clk65M;
END ARCHITECTURE behav;
