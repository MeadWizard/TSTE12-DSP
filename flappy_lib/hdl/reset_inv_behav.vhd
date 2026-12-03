--
-- VHDL Architecture flappy_lib.reset_inv.behav
--
-- Created:
--          by - axeal086.student-liu.se (muxen2-108.ad.liu.se)
--          at - 14:41:01 11/23/26
--
-- using Siemens HDL Designer(TM) 2024.1 Built on 24 Jan 2024 at 18:06:06
--
LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY reset_inv IS
   PORT( 
      reset  : IN     std_logic;
      areset : OUT    STD_LOGIC
   );

-- Declarations

END reset_inv ;

--
ARCHITECTURE behav OF reset_inv IS
BEGIN
  areset <= not reset;
END ARCHITECTURE behav;

