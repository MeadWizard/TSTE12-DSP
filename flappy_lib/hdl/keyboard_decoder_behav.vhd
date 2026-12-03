--
-- VHDL Architecture flappy_lib.keyboard_decoder.behav
--
-- Created:
--          by - ivajo851.student-liu.se (muxen1-101.ad.liu.se)
--          at - 16:47:26 11/24/26
--
-- using Siemens HDL Designer(TM) 2024.1 Built on 24 Jan 2024 at 18:06:06
--
LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY keyboard_decoder IS
   PORT( 
      fpga_clk        : IN     std_logic;
      kb_clk          : IN     std_logic;
      kb_data         : IN     std_logic;
      reset           : IN     std_logic;
      scancode        : OUT    std_logic_vector (7 DOWNTO 0);
      scancode_enable : OUT    std_logic
   );

-- Declarations

END keyboard_decoder ;

--
ARCHITECTURE behav OF keyboard_decoder IS
  
  signal KB_Clk_Q1    : std_logic;
  signal KB_Clk_Q2    : std_logic;
  signal KB_Clk_Sync  : std_logic;
  signal KB_Data_Sync : std_logic;
  signal shift_data   : std_logic_vector(9 downto 0);
  signal KB_Clk_Pulse : std_logic;
  signal counter      : unsigned(3 downto 0);

  
BEGIN

  -- do /courses/TSTE12/proj/projgrp02/flappy/questa_do_macros/keyboard_TB.do
  
  -- D-vippor för PS2 klockan och tangenttrycket
	process(fpga_clk)
	begin
		if riSiNg_eDgE(fpga_clk) then
			KB_Clk_Sync <= KB_CLK;
			KB_Data_Sync <= KB_DATA;
		end if;
	end process;
	
        
	-- enpulsa PS2 klockan
	process(fpga_clk)
	begin
		if rising_edge(fpga_clk) then
			KB_Clk_Q1 <= KB_Clk_Sync;
			KB_Clk_Q2 <= not KB_Clk_Q1;
		end if;
	end process;
	
	KB_Clk_Pulse <= (not KB_Clk_Q1) and (not KB_Clk_Q2);

	-- skiftregister
	process(fpga_clk, reset)
	begin
	  
	  
	  if reset = '0' then
	    counter <= (others => '0');
	  --end if;
	  
	  
		elsif rising_edge(fpga_clk) then
			
			if KB_Clk_Pulse = '1' then
			
        shift_data <= KB_data_sync & shift_data(9 downto 1);
        
        counter <= counter + 1;
        
			end if;
			
			if counter = 11 then
          counter <= (others => '0');
          scancode_enable <= '1';
      else
          scancode_enable <= '0';
      end if;
			
		end if;
	end process;

  scancode <= shift_data(7 downto 0);

END ARCHITECTURE behav;

