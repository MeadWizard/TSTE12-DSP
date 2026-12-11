--
-- VHDL Architecture flappy_lib.average_analyzer.behav
--
-- Created:
--          by - jesan804.student-liu.se (muxen1-101.ad.liu.se)
--          at - 14:03:51 12/01/26
--
-- using Siemens HDL Designer(TM) 2024.1 Built on 24 Jan 2024 at 18:06:06
--
LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY analyzer IS
   PORT( 
     
      fpga_clk              : IN     std_logic;
      reset                 : IN     std_logic;
      
      Modifed_Amplitude_in  : IN     std_logic_vector (19 DOWNTO 0);
      Modified_Channel_in   : IN     std_logic;
      
      Left_Average_Audio    : OUT    std_logic_vector (19 DOWNTO 0);
      Right_Average_Audio   : OUT    std_logic_vector (19 DOWNTO 0);

      Left_Peak_Audio       : OUT    std_logic_vector (19 DOWNTO 0);
      Right_Peak_Audio      : OUT    std_logic_vector (19 DOWNTO 0)
   );

-- Declarations

END analyzer ;

--
ARCHITECTURE behav OF analyzer IS

  signal sum_register_right : unsigned(29 downto 0):= (others => '0') ;
  
  signal sum_register_left : unsigned(29 downto 0) := (others => '0');

  signal temp_right : std_logic_vector(19 downto 0):= (others => '0') ;

  signal temp_left : std_logic_vector(19 downto 0):= (others => '0') ;

  signal counter : unsigned(21 downto 0) := (others => '0');
  
  signal peak_register_left : std_logic_vector(19 downto 0) := (others => '0');

  signal peak_register_right : std_logic_vector(19 downto 0) := (others => '0');

  
BEGIN
  
  Counter_process : process (fpga_clk)
  begin
    
    /*
    
      "sample frequency" of analyzer block:
    
      1/(1024*(1/60000000)) = 58.59375 kHz
      
      58 != 44.1 !?!?!
    
    */
  
    if reset = '0' then 
    
        counter <= (others => '0');
    
    elsif rising_edge(fpga_clk) then
    
      counter <= counter + 1;
      
      
      
      -- 2048 * 1024 - 1 kräver 21 bitar dvs 20 downto 0.
      -- 2048 * 2048 - 1 kräver 22 bitar dvs 21 downto 0.
      -- 2047*1500 fungerar ej eftersom det inte blir en 
      -- 2-potens och därmed ej kan divideras genom skiftning
      
      if (counter = (2047*1500)) then
        
        counter <= (others => '0');
        
      end if;
    
    
    
    end if;
  
  end process;
  
  
  
  Average_Analyzer : process (fpga_clk)
  begin
    
    if reset = '0' then 
    
        sum_register_right <= (others => '0');
        sum_register_left <= (others => '0');
        temp_left <= (others => '0');
        temp_right <= (others => '0');
    
    elsif rising_edge(fpga_clk) then
      
      -- 2048 * 1024 - 1 kräver 21 bitar dvs 20 downto 0.
      -- 2048 * 2048 - 1 kräver 22 bitar dvs 21 downto 0.
      -- 2047*1500 fungerar ej eftersom det inte blir en 
      -- 2-potens och därmed ej kan divideras genom skiftning
      
      if (counter = (2047*1500)) then
    
        temp_right <= std_logic_vector(sum_register_right(29 downto 10)); 

        temp_left <= std_logic_vector(sum_register_left(29 downto 10)); 
        
      elsif (counter = 0) then
        sum_register_right <= (others => '0');
        
        sum_register_left <= (others => '0');
            
      elsif (Modified_Channel_in = '0') then
        
        sum_register_right <= sum_register_right + unsigned(abs(signed(Modifed_Amplitude_in)));
      
      else 
        
        sum_register_left <= sum_register_left + unsigned(abs(signed(Modifed_Amplitude_in)));
 
      end if;
    end if;
  
  end process;
    
  Right_Average_Audio <= temp_right;
  Left_Average_Audio <= temp_left;

  
  Peak_Analyzer : process (fpga_clk)
  begin
    
    if reset = '0' then 
    
        peak_register_left  <= (others => '0');
        peak_register_right <= (others => '0');
        Left_Peak_Audio     <= (others => '0');
        Right_Peak_Audio    <= (others => '0');
    
    elsif rising_edge(fpga_clk) then
      
      -- 2048 * 1024 - 1 kräver 21 bitar dvs 20 downto 0.
      -- 2048 * 2048 - 1 kräver 22 bitar dvs 21 downto 0.
      -- 2047*1500 fungerar ej eftersom det inte blir en 
      -- 2-potens och därmed ej kan divideras genom skiftning
      
      if (counter = (2047*1500)) then
        
        Left_Peak_Audio <= peak_register_left;
        
        Right_Peak_Audio <= peak_register_right;
        
      elsif (counter = 0) then
        
        peak_register_right <= (others => '0');
        
        peak_register_left <= (others => '0');
      
      elsif (Modified_Channel_in = '0' and peak_register_right <  std_logic_vector(unsigned(abs(signed(Modifed_Amplitude_in))))) then
        
        peak_register_right <= std_logic_vector(unsigned(abs(signed(Modifed_Amplitude_in))));
      
      elsif (Modified_Channel_in = '1' and peak_register_left <  std_logic_vector(unsigned(abs(signed(Modifed_Amplitude_in))))) then
        
        peak_register_left <= std_logic_vector(unsigned(abs(signed(Modifed_Amplitude_in))));
 
      end if; 
        
    end if;
  
  end process;
  
  
END ARCHITECTURE behav;

