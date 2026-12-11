--
-- VHDL Architecture flappy_lib.analyzer_generate.behav
--
-- Created:
--          by - jesan804.student-liu.se (muxen1-101.ad.liu.se)
--          at - 16:01:47 12/01/26
--
-- using Siemens HDL Designer(TM) 2024.1 Built on 24 Jan 2024 at 18:06:06
--
LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY analyzer_generate IS
   PORT( 
      Modifed_Amplitude_in : OUT    std_logic_vector (19 DOWNTO 0);
      Modified_Channel_in  : OUT    std_logic;
      fpga_clk             : OUT    std_logic;
      reset                : OUT    std_logic
   );

-- Declarations

END analyzer_generate ;

--
ARCHITECTURE behav OF analyzer_generate IS
BEGIN
  
  -- do /courses/TSTE12/proj/projgrp02/flappy/questa_do_macros/analyzer_TB.do
  
  ---- Klockgenerator för systemklocka ----
	clk_proc : process
	begin
		while true loop
			fpga_clk <= '0';
			wait for 1 ns;
			fpga_clk <= '1';
			wait for 1 ns;
		end loop;
	end process;





	---- Stimuli process ----
	stim_proc : process
	  
	  -- Hjälpfunktion
    procedure send_packet(constant left_pkt : in std_logic_vector(19 downto 0);
                          constant right_pkt : in std_logic_vector(19 downto 0)) is
    begin
      
      for i in 255 downto 0 loop
        
        -- SEND LEFT '1'
        Modified_Channel_in <= '1';
        Modifed_Amplitude_in <= left_pkt;
        wait for 2 ns; -- 
        
        -- SEND RIGHT '0'
        Modified_Channel_in <= '0';
        Modifed_Amplitude_in <= right_pkt;
        wait for 2 ns;
                
      end loop;
    end procedure;
	
	begin
	  
	 
		-- Reset av systemet
		reset <= '1';
		wait for 4 ns; 
		reset <= '0';
		wait for 2 ns;



		----- Test 1 -----
		-- Genomsnitt ska ges som: left=80 och right=75
		-- Peek: left=150 och right=100
		send_packet(std_logic_vector(to_unsigned(10,20)), std_logic_vector(to_unsigned(100,20)));
		send_packet(std_logic_vector(to_unsigned(150,20)), std_logic_vector(to_unsigned(50,20)));
	
	
		
		----- Test 2 -----
  	 -- Genomsnitt ska ges som: left=1080 och right=1075
		-- Peek: left=1150 och right=1100
		send_packet(std_logic_vector(to_unsigned(1150,20)), std_logic_vector(to_unsigned(1050,20)));
		send_packet(std_logic_vector(to_unsigned(1010,20)), std_logic_vector(to_unsigned(1100,20)));
		
		Modified_Channel_in <= '1';
    Modifed_Amplitude_in <= x"FFFFF";
    wait for 2 ns; -- 
        
        -- SEND RIGHT '0'
    Modified_Channel_in <= '0';
    Modifed_Amplitude_in <= x"FFFFF";
		
		wait;
	end process;
  
END ARCHITECTURE behav;

