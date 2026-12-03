--
-- VHDL Architecture flappy_lib.ms_pulser.behav
--
-- Created:
--          by - axeal086.student-liu.se (muxen2-108.ad.liu.se)
--          at - 12:00:12 11/24/26
--
-- using Siemens HDL Designer(TM) 2024.1 Built on 24 Jan 2024 at 18:06:06
--
LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY ms_pulser IS
   PORT( 
      pll_clock : IN     std_logic;
      reset_n   : IN     std_logic;
      ms_pulse  : out std_logic
   );

-- Declarations

END ms_pulser ;

-- Sends a pulse that is 1 cycle long after 1ms has passed
--
--
ARCHITECTURE behav OF ms_pulser IS
BEGIN
  process(pll_clock, reset_n)
    variable counter : unsigned(15 downto 0);
  begin
    if reset_n = '0' then
      counter := to_unsigned(65000, 16);
      ms_pulse <= '0';
    elsif rising_edge(pll_clock) then
      if counter = 0 then
        ms_pulse <= '1';
        counter := to_unsigned(65000, 16);
      else
        ms_pulse <= '0';
        counter := counter - 1;
      end if;
    end if;      
  end process;
END ARCHITECTURE behav;

