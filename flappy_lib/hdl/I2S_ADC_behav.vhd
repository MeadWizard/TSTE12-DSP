--
-- VHDL Architecture flappy_lib.I2S_ADC.behav
--
-- Created:
--          by - axeal086.student-liu.se (muxen2-114.ad.liu.se)
--          at - 13:55:56 11/20/26
--
-- using Siemens HDL Designer(TM) 2024.1 Built on 24 Jan 2024 at 18:06:06
--
LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY I2S_ADC IS
   PORT( 
      ADCDAT        : IN     std_logic;
      ADCLRC        : IN     std_logic;
      bclk_pulse    : IN     std_logic;
      pll_clk       : IN     std_logic;
      reset_n       : IN     std_logic;
      ADC_amplitude : OUT    std_logic_vector (19 DOWNTO 0);
      ADC_channel   : OUT    std_logic
   );

-- Declarations

END I2S_ADC ;

--
ARCHITECTURE behav OF I2S_ADC IS
  signal counter : unsigned(4 downto 0); -- less than 32 to count -> 5 bit
  signal sreg : std_logic_vector (19 DOWNTO 0);
BEGIN
  bit_counter : process(pll_clk, reset_n)
    variable ADCLRC_old : std_logic;
  begin
    if reset_n = '0' then
      ADCLRC_old := '0';
      counter <= to_unsigned(21, 5);
    elsif rising_edge(pll_clk) then
      if bclk_pulse = '1' then
        if (ADCLRC_old /= ADCLRC) then
          counter <= to_unsigned(21, 5);
        elsif counter /= to_unsigned(0, 5) then
          counter <= counter - 1;
        end if;
        ADCLRC_old := ADCLRC;
      end if;
    end if;
  end process;


  sreg_p : process(pll_clk, reset_n)
  begin
    if reset_n = '0' then
        sreg <= (others => '0');
        ADC_amplitude <= (others => '0');
        ADC_channel <= '0';
    elsif rising_edge(pll_clk) then
      if bclk_pulse = '1' then
        sreg <= sreg(18 downto 0) & ADCDAT;
        if counter = 1 then
          ADC_amplitude <= sreg;
          ADC_channel <= ADCLRC;
        end if;
      end if;
    end if;
  end process;

  
  
END ARCHITECTURE behav;

