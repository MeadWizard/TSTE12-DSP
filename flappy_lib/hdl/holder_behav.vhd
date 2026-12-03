--
-- VHDL Architecture flappy_lib.holder.behav
--
-- Created:
--          by - sorho210.student-liu.se (muxen1-115.ad.liu.se)
--          at - 14:00:52 12/01/26
--
-- using Siemens HDL Designer(TM) 2024.1 Built on 24 Jan 2024 at 18:06:06
--
LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY holder IS
   PORT( 
      settings_vector : OUT    std_logic_vector (3 DOWNTO 0)
   );

-- Declarations

END holder ;

--
ARCHITECTURE behav OF holder IS
BEGIN
  settings_vector <= "0000";
END ARCHITECTURE behav;

