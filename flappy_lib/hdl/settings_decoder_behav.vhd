--
-- VHDL Architecture flappy_lib.settings_decoder.behav
--
-- Created:
--          by - jesan804.student-liu.se (muxen1-101.ad.liu.se)
--          at - 13:36:38 11/30/26
--
-- using Siemens HDL Designer(TM) 2024.1 Built on 24 Jan 2024 at 18:06:06
--
LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY settings_decoder IS
   PORT( 
      scancode                    : IN     std_logic_vector (7 DOWNTO 0);
      scancode_enable             : IN     std_logic;
      filter_enable_setting       : OUT    std_logic;
      frequency_setting           : OUT    std_logic_vector (15 DOWNTO 0);
      peak_average_enable_setting : OUT    std_logic;
      settings_vector             : OUT    std_logic_vector (3 DOWNTO 0);
      fpga_clk                    : IN     std_logic;
      reset                       : IN     std_logic;
      vga_next_background         : OUT    std_logic;
      vga_background_magic        : OUT    std_logic
   );

-- Declarations
  alias volume_increase : std_logic is settings_vector(0);
  alias volume_decrease : std_logic is settings_vector(1);
  alias balance_increase : std_logic is settings_vector(2);
  alias balance_decrease : std_logic is settings_vector(3);

END settings_decoder ;

--
ARCHITECTURE behav OF settings_decoder IS
  
  signal peak_average : std_logic;
  signal is_break : std_logic;

BEGIN
    
	process(fpga_clk)
	begin
		
		if reset = '0' then 
	    settings_vector <= (others => '0');
	    peak_average <= '0';
	    is_break <= '0';
	    filter_enable_setting <= '0';
	  		
		elsif rising_edge(fpga_clk) then
		  
		  if scancode_enable = '1' then
		    if is_break = '0' then 
		    
		     case scancode is
            when "00010110" => settings_vector <= "0001";    -- Volume increase (1)
            when "00011110" => settings_vector <= "0010";    -- Volume decrease (2)
            when "00100110" => settings_vector <= "0100";    -- Balance increase(3)
            when "00100101" => settings_vector <= "1000";    -- Balance decrease(4)
            when "00101110" => filter_enable_setting <= not filter_enable_setting; -- Filter enable (5)
            when "00011100" => peak_average <= '1';         -- A for Average
            when "01001101" => peak_average <= '0';         -- P for Peak
            when "11110000" => is_break <= '1';
            when "00110001" => vga_next_background <= '1';
            when "00111010" => vga_background_magic <= '1';
              
            when others => peak_average <= not peak_average;-- Change from avarage to peak (or in reverse)
         end case;
       else 
         is_break <= '0';
       end if;
       else
         settings_vector <= "0000";
         vga_next_background <= '0';
         vga_background_magic <= '0';
      end if;
		
		end if;
		
	end process;

	
	frequency_setting <= (others => '0');
	
	peak_average_enable_setting <= peak_average;
  
END ARCHITECTURE behav;

