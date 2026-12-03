--
-- VHDL Architecture flappy_lib.audio_test.behav
--
-- Created:
--          by - simel521.student-liu.se (muxen2-108.ad.liu.se)
--          at - 15:23:59 11/25/26
--
-- using Siemens HDL Designer(TM) 2024.1 Built on 24 Jan 2024 at 18:06:06
--
LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY audio_test IS
-- Declarations

END audio_test ;

--
ARCHITECTURE behav OF audio_test IS
constant high : std_logic_vector(19 downto 0) := std_logic_vector(to_signed(500000,20));
constant low : std_logic_vector(19 downto 0) := std_logic_vector(to_signed(-500000, 20));
BEGIN
  
process(c0)
variable counter : unsigned(14 downto 0);
variable amplitude : std_logic_vector (19 DOWNTO 0);
variable hl : std_logic;
begin
if(locked = '0') then
  counter := to_unsigned(32500,15);
  DAC_amp <= (others => '0');
  hl := '0';
elsif rising_edge(c0) then
  counter := counter - 1;
  if counter = 0 then
    DAC_chan <= '0';
    DAC_amp <= high when hl = '1' else low;
    counter := to_unsigned(32500,15);
    hl := not hl;
  elsif counter = 16000 then
    DAC_chan <= '1';
    DAC_amp <= high when hl = '1' else low;
  end if;
  
        
end if;

end process;
  
END ARCHITECTURE behav;

