--
-- VHDL Architecture flappy_lib.analyzer_verify.behav
--
-- Created:
--          by - jesan804.student-liu.se (muxen1-101.ad.liu.se)
--          at - 16:06:32 12/01/26
--
-- using Siemens HDL Designer(TM) 2024.1 Built on 24 Jan 2024 at 18:06:06
--
LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY analyzer_verify IS
   PORT( 
      Left_Average_Audio  : IN     std_logic_vector (19 DOWNTO 0);
      Left_Peak_Audio     : IN     std_logic_vector (19 DOWNTO 0);
      Right_Average_Audio : IN     std_logic_vector (19 DOWNTO 0);
      Right_Peak_Audio    : IN     std_logic_vector (19 DOWNTO 0);
      fpga_clk            : IN     std_logic
   );

-- Declarations

END analyzer_verify ;

--
ARCHITECTURE behav OF analyzer_verify IS
BEGIN
  
  
  
  
  
  -- OBS OBS OBS ALLT DETTA ÄR KOPIERAT FRÅN KEYBOARD TB --
  
  
  
  
  
  
  
  -- do /courses/TSTE12/proj/projgrp02/flappy/questa_do_macros/keyboard_TB.do
  
   key <= SCANCODE;
  
  ---- verify process ----
	verify_proc : process
	begin
	 
	  verifying <= '0';
	 
		-- Reset-systemet
		wait for 20 ns;  -- längre reset
		wait for 20 ns;

		
		
		
		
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
    
    -- reversed
    -- key = X"1C"
  		-- key = X"38"

		if key = X"1C" then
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
		
		-- reversed 
		-- key = X"2E"
		-- key = X"74"
		
		if key = X"2E" then
		  report "Key2 test ok!";
		else 
		  report "Key2 test Failed... >:(" severity error;
		end if;
		
		
		
		
		
		-- Avsluta simulering (eller fortsätt med fler testfall)
		report "All tests done, stopping simulation.";
		
		wait;
	end process;
  
END ARCHITECTURE behav;

