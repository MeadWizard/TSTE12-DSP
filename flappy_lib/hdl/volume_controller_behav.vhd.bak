--
-- VHDL Architecture flappy_lib.volume_controller.behav
--
-- Created:
--          by - sorho210.student-liu.se (muxen2-108.ad.liu.se)
--          at - 11:37:18 11/25/26
--
-- using Siemens HDL Designer(TM) 2024.1 Built on 24 Jan 2024 at 18:06:06
--
LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY volume_controller IS
   PORT( 
      ADC_amplitude_in  : IN     std_logic_vector (19 DOWNTO 0);
      ADC_channel_in    : IN     std_logic;
      clk               : IN     std_logic;
      reset             : IN     std_logic;
      settings_vector   : IN     std_logic_vector (3 DOWNTO 0);
      ADC_amplitude_out : OUT    std_logic_vector (19 DOWNTO 0);
      ADC_channel_out   : OUT    std_logic;
      balance_out       : OUT    std_logic_vector (3 DOWNTO 0);
      volume_out        : OUT    std_logic_vector (3 DOWNTO 0)
   );



-- Declarations

  alias volume_increase : std_logic is settings_vector(0);
  alias volume_decrease : std_logic is settings_vector(1);
  alias balance_increase : std_logic is settings_vector(2);
  alias balance_decrease : std_logic is settings_vector(3);
   
  signal volume_increase_2 : std_logic;
  signal volume_decrease_2 : std_logic;
  signal balance_increase_2 : std_logic;
  signal balance_decrease_2 : std_logic; 
  
  signal volume_increase_1p : std_logic;
  signal volume_decrease_1p : std_logic;
  signal balance_increase_1p : std_logic;
  signal balance_decrease_1p : std_logic; 
  
  

  signal balance_level : integer range 0 to 10 := 5;
  signal volume_level  : integer range 0 to 10 := 5;
  signal left_gain     : integer range 0 to 100;
  signal right_gain    : integer range 0 to 100;
  signal scaled_amplitude : integer range -2**21 to 2**21-1;


END volume_controller ;

--
  ARCHITECTURE behav OF volume_controller IS
    
    
    
BEGIN
  
    -- Calculate individual channel gains
  left_gain  <= volume_level * balance_level;
  right_gain <= volume_level * (10 - balance_level);
  
  -- Apply gain depending on the active audio channel
  scaled_amplitude <= (to_integer(signed(ADC_amplitude_in)) * left_gain)/25 when ADC_channel_in = '0' -- / 25 
     else (to_integer(signed(ADC_amplitude_in)) * right_gain)/25; -- /25
  
  volume_out  <= std_logic_vector(to_unsigned(volume_level, 4));
  balance_out <= std_logic_vector(to_unsigned(balance_level, 4));
  
  ADC_channel_out <= ADC_channel_in;
  
  --ADC_amplitude_out <= ADC_amplitude_in;
  
  
  ADC_amplitude_out <= std_logic_vector(to_signed(2**19-1, 20)) when scaled_amplitude > 2**19-1 else
    std_logic_vector(to_signed(-2**19, 20)) when scaled_amplitude < -2**19 
    else std_logic_vector(to_signed(scaled_amplitude, 20));
  

  volume_increase_1p  <= volume_increase and not volume_increase_2;
  volume_decrease_1p  <= volume_decrease and not volume_decrease_2;
  balance_increase_1p <= balance_increase and not balance_increase_2;
  balance_decrease_1p <= balance_decrease and not balance_decrease_2;
  

  
    
  
  process(clk, reset) begin
    if reset = '0' then 
      volume_increase_2 <= '0';
      volume_decrease_2 <= '0';
      balance_increase_2 <= '0';
      balance_decrease_2 <= '0';
      
    elsif rising_edge(clk) then 
      volume_increase_2 <= volume_increase;
      volume_decrease_2 <= volume_decrease;
      balance_increase_2 <= balance_increase;
      balance_decrease_2 <= balance_decrease;
    end if;
  end process;
  
  process(clk, reset) begin
      if reset = '0' then
          volume_level  <= 5;
          balance_level <= 5;
  
      elsif rising_edge(clk) then
  
          -- Volume control
          if volume_increase_1p = '1' and volume_level < 10 then
              volume_level <= volume_level + 1;
  
          elsif volume_decrease_1p = '1' and volume_level > 0 then
              volume_level <= volume_level - 1;
          end if;
  
          -- Balance control
          if balance_increase_1p = '1' and balance_level < 10 then
              balance_level <= balance_level + 1;
  
          elsif balance_decrease_1p = '1' and balance_level > 0 then
              balance_level <= balance_level - 1;
          end if;
  
      end if;
  end process; 
  
    
  
  
END ARCHITECTURE behav;

