--
-- VHDL Architecture flappy_lib.one_pulse.behav
--
-- Created:
--          by - axeal086.student-liu.se (muxen2-114.ad.liu.se)
--          at - 13:44:54 11/20/26
--
-- using Siemens HDL Designer(TM) 2024.1 Built on 24 Jan 2024 at 18:06:06
--
LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY one_pulse IS
   PORT( 
      BCLK            : IN     std_logic;
      pll_clk         : IN     std_logic;
      reset_n         : IN     std_logic;
      bclk_pulse      : OUT    std_logic;
      bclk_pulse_fall : OUT    std_logic
   );

-- Declarations

END one_pulse ;

--
ARCHITECTURE behav OF one_pulse IS
BEGIN
  process(pll_clk, reset_n)
    variable old_bclk : std_logic;
  begin
    if reset_n = '0' then
      old_bclk := '0';
    elsif rising_edge(pll_clk) then
      if (old_bclk = '0') and (bclk = '1') then
        bclk_pulse <= '1';
      else
        bclk_pulse <= '0';
      end if;
      if (old_bclk = '1') and (bclk = '0') then
        bclk_pulse_fall <= '1';
      else
        bclk_pulse_fall <= '0';
      end if;
      old_bclk := bclk;
    end if;
  end process;
END ARCHITECTURE behav;

