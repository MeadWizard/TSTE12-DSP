--
-- VHDL Architecture flappy_lib.I2S_DAC.behav
--
-- Created:
--          by - axeal086.student-liu.se (muxen2-114.ad.liu.se)
--          at - 15:06:49 11/20/26
--
-- using Siemens HDL Designer(TM) 2024.1 Built on 24 Jan 2024 at 18:06:06
--
LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY I2S_DAC IS
   PORT( 
      DACLRC          : IN     std_logic;
      DAC_amplitude   : IN     std_logic_vector (19 DOWNTO 0);
      DAC_channel     : IN     std_logic;
      bclk_pulse      : IN     std_logic;
      bclk_pulse_fall : IN     std_logic;
      pll_clk         : IN     std_logic;
      reset_n         : IN     std_logic;
      DACDAT          : OUT    std_logic
   );

-- Declarations

END I2S_DAC ;

--
ARCHITECTURE behav OF I2S_DAC IS
  signal counter : unsigned(4 downto 0); -- less than 32 to count -> 5 bit
  signal reg_left : std_logic_vector (19 DOWNTO 0);
  signal reg_right : std_logic_vector (19 DOWNTO 0);
  signal output : std_logic_vector (19 DOWNTO 0);
  signal output_bit : std_logic;
BEGIN
  
  channel_saver : process(pll_clk, reset_n)
    variable DAC_channel_old : std_logic;
  begin
    if reset_n = '0' then
      DAC_channel_old := '0';
      reg_left <= (others => '0');
      reg_right <= (others => '0');
    elsif rising_edge(pll_clk) then
      if DAC_channel_old /= DAC_channel then
        if DAC_channel = '1' then
          reg_right <= DAC_amplitude;
        elsif DAC_channel = '0' then
          reg_left <= DAC_amplitude;
        end if;
      end if;
      DAC_channel_old := DAC_channel;
    end if;
  end process;
  
  
  output_setter : process(pll_clk, reset_n)
    variable DACLRC_old : std_logic;
  begin
    if reset_n = '0' then
      DACLRC_old := '0';
      output <= (others => '0');
    elsif rising_edge(pll_clk) then
      if DACLRC_old /= DACLRC then
        with DACLRC select output <=
          reg_right when '1',
          reg_left when '0',
          (others => '-') when others;
      end if;
      DACLRC_old := DACLRC;
    end if;
  end process;
  
  
  bit_counter : process(pll_clk, reset_n)
    variable DACLRC_old : std_logic;
  begin
    if reset_n = '0' then
      DACLRC_old := '0';
      counter <= to_unsigned(19, 5);
    elsif rising_edge(pll_clk) then
      if bclk_pulse_fall = '1' then
        output_bit <= output(to_integer(counter));
        if (DACLRC_old /= DACLRC) then
          counter <= to_unsigned(19, 5);
          DACLRC_old := DACLRC;
        elsif counter /= to_unsigned(0,5) then
          counter <= counter - 1;
        end if;
      end if;
    end if;
  end process;
  DACDAT <= output_bit;
END ARCHITECTURE behav;

