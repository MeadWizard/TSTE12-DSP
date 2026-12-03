--
-- VHDL Architecture flappy_lib.bclk_div.behav
--
-- Created:
--          by - simel521.student-liu.se (muxen2-108.ad.liu.se)
--          at - 16:00:21 11/25/26
--
-- using Siemens HDL Designer(TM) 2024.1 Built on 24 Jan 2024 at 18:06:06
--
LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY bclk_div IS
   PORT( 
      BCLK   : IN     std_logic;
      c0     : IN     STD_LOGIC;
      locked : IN     STD_LOGIC;
      led1   : OUT    std_logic
   );

-- Declarations

END bclk_div ;

--
ARCHITECTURE behav OF bclk_div IS
signal test : unsigned (20 downto 0);
BEGIN
  
    
process(c0, locked)
  variable counter : unsigned(20 downto 0);
  variable prev_bclk : std_logic;
  
  begin
    if(locked = '0') then
      counter := to_unsigned(200000,21);
      led1 <= '1';
      prev_bclk := '1';
    elsif rising_edge(c0) then
      if bclk = '1' and prev_bclk = '0' then
        counter := counter - 1;
        if counter = 0 then
          led1 <= not led1;
          counter := to_unsigned(200000,21);
        end if;
      end if;
      prev_bclk := bclk;
    end if;
    test <= counter;
  end process;
  
END ARCHITECTURE behav;

