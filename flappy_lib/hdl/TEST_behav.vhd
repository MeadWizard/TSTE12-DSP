--
-- VHDL Architecture flappy_lib.TEST.behav
--
-- Created:
--          by - simel521.student-liu.se (muxen1-113.ad.liu.se)
--          at - 11:20:30 11/26/26
--
-- using Siemens HDL Designer(TM) 2024.1 Built on 24 Jan 2024 at 18:06:06
--
LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY TEST IS
   PORT( 
      average_volume_left  : OUT    std_logic_vector (9 DOWNTO 0);
      average_volume_right : OUT    std_logic_vector (9 DOWNTO 0)
   );

-- Declarations

END TEST ;

--
ARCHITECTURE behav OF TEST IS
BEGIN
average_volume_left <= std_logic_vector(to_unsigned(410, 10));
average_volume_right <= std_logic_vector(to_unsigned(300, 10));
END ARCHITECTURE behav;
