--
-- VHDL Architecture flappy_lib.audio_clock_div.behav
--
-- Created:
--          by - simel521.student-liu.se (muxen2-108.ad.liu.se)
--          at - 15:01:09 11/25/26
--
-- using Siemens HDL Designer(TM) 2024.1 Built on 24 Jan 2024 at 18:06:06
--
LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY audio_clock_div IS
   PORT( 
      XTIMCLK : OUT    std_logic;
      locked  : IN     STD_LOGIC;
      c0      : IN     STD_LOGIC
   );

-- Declarations

END audio_clock_div ;

--
ARCHITECTURE behav OF audio_clock_div IS
BEGIN
  process(c0) 
  variable counter : std_logic;
  begin
    if(locked = '0') then
      XTIMCLK <= '0';
      counter := '0';
    elsif(rising_edge(c0)) then
        if counter = '1' then
          XTIMCLK <= not XTIMCLK;
        end if;
        counter := not counter;
    end if;

end process;
  
  
END ARCHITECTURE behav;

