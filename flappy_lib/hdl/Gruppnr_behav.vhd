--
-- VHDL Architecture flappy_lib.Guppnr.behav
--
-- Created:
--          by - axeal086.student-liu.se (muxen2-108.ad.liu.se)
--          at - 14:43:52 11/24/26
--
-- using Siemens HDL Designer(TM) 2024.1 Built on 24 Jan 2024 at 18:06:06
--
LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY Gruppnr IS
   PORT( 
      hex6 : OUT    std_logic_vector (6 DOWNTO 0);
      hex7 : OUT    std_logic_vector (6 DOWNTO 0)
   );

-- Declarations

END Gruppnr ;

--
ARCHITECTURE behav OF Gruppnr IS
BEGIN
  hex7 <= "1000000";
  hex6 <= "0100100";
END ARCHITECTURE behav;
