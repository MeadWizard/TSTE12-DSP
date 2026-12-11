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

  signal verifying : std_logic;

BEGIN
  
  -- do /courses/TSTE12/proj/projgrp02/flappy/questa_do_macros/analyzer_TB.do
  
  ---- verify process ----
	verify_proc : process
	begin
	 
	  verifying <= '0';
	 
	 	report "Starting simulation.";

		-- Reset-systemet
		wait for 2 ns;  -- längre reset
		wait for 2 ns;

	
		
		
		
    ----- Test 1 -----
		-- Genomsnitt ska ges som: left=80 och right=75
		-- Peek: left=150 och right=100
		wait for 2050 ns;
    
 	  verifying <= '1';
    
		-- Läs av svaret från din UUT
		wait until rising_edge(fpga_clk);
    
 	  verifying <= '0';
    

		if Left_Average_Audio = std_logic_vector(to_unsigned(80,20)) or Left_Average_Audio = std_logic_vector(to_unsigned(79,20))then
		  report "Left_Average_Audio test1 ok!";
		else 
		  report "Left_Average_Audio test1 Failed... >:(" severity error;
		end if;
		
		if Right_Average_Audio = std_logic_vector(to_unsigned(75,20)) or Right_Average_Audio = std_logic_vector(to_unsigned(74,20)) then
		  report "Right_Average_Audio test1 ok!";
		else 
		  report "Right_Average_Audio test1 Failed... >:(" severity error;
		end if;
		
		if Left_Peak_Audio = std_logic_vector(to_unsigned(150,20)) then
		  report "Left_Peak_Audio test1 ok!";
		else 
		  report "Left_Peak_Audio test1 Failed... >:(" severity error;
		end if;
		
		if Right_Peak_Audio = std_logic_vector(to_unsigned(100,20)) then
		  report "Right_Peak_Audio test1 ok!";
		else 
		  report "Right_Peak_Audio test1 Failed... >:(" severity error;
		end if;
		
		
		
		
		
		----- Test 2 -----
  	 -- Genomsnitt ska ges som: left=1080 och right=1075
		-- Peek: left=1150 och right=1100
		wait for 2050 ns;
    
 	  verifying <= '1';
    
		-- Läs av svaret från din UUT
		wait until rising_edge(fpga_clk);
    
 	  verifying <= '0';

		if Left_Average_Audio = std_logic_vector(to_unsigned(1080,20)) or Left_Average_Audio = std_logic_vector(to_unsigned(1079,20)) or Left_Average_Audio = std_logic_vector(to_unsigned(1078,20)) then
		  report "Left_Average_Audio test2 ok!";
		else 
		  report "Left_Average_Audio test2 Failed... >:(" severity error;
		end if;
		
		if Right_Average_Audio = std_logic_vector(to_unsigned(1075,20)) or Right_Average_Audio = std_logic_vector(to_unsigned(1074,20)) or Right_Average_Audio = std_logic_vector(to_unsigned(1073,20)) then
		  report "Right_Average_Audio test2 ok!";
		else 
		  report "Right_Average_Audio test2 Failed... >:(" severity error;
		end if;
		
		if Left_Peak_Audio = std_logic_vector(to_unsigned(1150,20)) then
		  report "Left_Peak_Audio test2 ok!";
		else 
		  report "Left_Peak_Audio test2 Failed... >:(" severity error;
		end if;
		
		if Right_Peak_Audio = std_logic_vector(to_unsigned(1100,20)) then
		  report "Right_Peak_Audio test2 ok!";
		else 
		  report "Right_Peak_Audio test2 Failed... >:(" severity error;
		end if;
		
		
		
		
		
		-- Avsluta simulering (eller fortsätt med fler testfall)
		report "All tests done, stopping simulation.";
		
		wait;
	end process;
  
END ARCHITECTURE behav;

