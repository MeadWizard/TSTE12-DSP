--
-- VHDL Architecture flappy_lib.led_0.behav
--
-- Created:
--          by - axeal086.student-liu.se (muxen2-108.ad.liu.se)
--          at - 15:00:14 11/24/26
--
-- using Siemens HDL Designer(TM) 2024.1 Built on 24 Jan 2024 at 18:06:06
--
LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY reset_led IS
   PORT( 
      locked : IN     STD_LOGIC;
      led0   : OUT    std_logic
   );

-- Declarations

END reset_led ;

--
ARCHITECTURE behav OF reset_led IS
BEGIN
  led0 <= '1' when locked /= '0' else '0';
END ARCHITECTURE behav;

