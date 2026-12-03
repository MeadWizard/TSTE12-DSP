--
-- VHDL Architecture flappy_lib.control_tb.behav
--
-- Created:
--          by - jesan804.student-liu.se (muxen1-101.ad.liu.se)
--          at - 14:05:52 11/30/26
--
-- using Siemens HDL Designer(TM) 2024.1 Built on 24 Jan 2024 at 18:06:06
--
LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY settings_verify IS
   PORT( 
      filter_enable_setting       : IN     std_logic;
      fpga_clk                    : IN     std_logic;
      frequency_setting           : IN     std_logic_vector (15 DOWNTO 0);
      peak_average_enable_setting : IN     std_logic;
      reset                       : IN     std_logic;
      volume_setting              : IN     std_logic_vector (3 DOWNTO 0)
   );

-- Declarations

END settings_verify ;

--
ARCHITECTURE behav OF settings_verify IS
  
  signal verifying : std_logic;

BEGIN
  
  -- do /courses/TSTE12/proj/projgrp02/flappy/questa_do_macros/keyboard_TB.do
  
  ---- verify process ----
	verify_proc : process
	begin
	 
	  verifying <= '0';
	 
		-- Reset-systemet
		wait for 20 ns;  -- längre reset
		wait for 20 ns;




		
		----- Test RESET -----
		if filter_enable_setting = '0' then
		  report "filter enable reset ok!";
		else 
		  report "filter enable reset failed... >:(" severity error;
		end if;
		
		if frequency_setting = X"0000" then
		  report "frequency reset ok!";
		else 
		  report "frequency reset failed... >:(" severity error;
		end if;
		
		if peak_average_enable_setting = '0' then
		  report "peak_average_enable reset ok!";
		else 
		  report "peak_average_enable reset failed... >:(" severity error;
		end if;
		
		if volume_setting = X"0" then
		  report "volume reset ok!";
		else 
		  report "volume reset failed... >:(" severity error;
		end if;
		
		
		
		
		
		----- Test 1 -----
		-- PS2-paket för scancode 1C (A-tangent)
		-- 0 startbit + 00011100 (1C) + parity 0 + stop 1
		
		-- Skicka 11 bitar
		for i in 0 to 10 loop
			wait for 20 ns;      -- ge tid för data att stabilisera
			wait for 40 ns;
			wait for 20 ns;
		end loop;

		-- Vänta lite efter ordet är skickat
    
		wait for 100 ns;
    
 	  verifying <= '1';
    
		-- Läs av svaret från din UUT
		wait until rising_edge(fpga_clk);
    
 	  verifying <= '0';

		if peak_average_enable_setting = '1' and volume_setting = X"0" then
		  report "Key1 test ok!";
		else 
		  report "Key1 test Failed... >:(" severity error;
		end if;
		
		----- Test 2 -----
		-- PS2-paket för scancode 2E (5-tangent)
		-- 0 startbit + 00101110 (2E) + parity 1 + stop 1
		
		-- Vänta lite
		wait for 1070 ns;

		verifying <= '1';
    
		-- Läs av svaret från din UUT
		wait until rising_edge(fpga_clk);
    
 	  verifying <= '0';
		
		if peak_average_enable_setting = '1' and volume_setting = X"5" then
		  report "Key2 test ok!";
		else 
		  report "Key2 test Failed... >:(" severity error;
		end if;
	
		
		
		
			
		-- Avsluta simulering (eller fortsätt med fler testfall)
		report "All tests done, stopping simulation.";
		
		wait;
	end process;
  
END ARCHITECTURE behav;

