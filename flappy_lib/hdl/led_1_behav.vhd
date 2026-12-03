--
-- VHDL Architecture flappy_lib.led_1.behav
--
-- Created:
--          by - axeal086.student-liu.se (muxen2-108.ad.liu.se)
--          at - 14:59:02 11/24/26
--
-- using Siemens HDL Designer(TM) 2024.1 Built on 24 Jan 2024 at 18:06:06
--
LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY led_1 IS
   PORT( 
      I2C_clk : IN     std_logic;
      I2C_dat : IN     std_logic;
      c0      : IN     STD_LOGIC;
      led2    : OUT    std_logic;
      led3    : OUT    std_logic
   );

-- Declarations

END led_1 ;

--
ARCHITECTURE behav OF led_1 IS
BEGIN
  
process(c0)
  variable last_i2c_clk : std_logic;
begin
  if rising_edge(c0) then
    led2 <= '1' when I2C_clk /= '0' else '0';
    led3 <= '1' when I2C_dat /= '0' else '0';
  end if;
end process;
END ARCHITECTURE behav;

