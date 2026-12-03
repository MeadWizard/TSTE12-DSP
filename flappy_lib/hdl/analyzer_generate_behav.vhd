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
  
  
  
  
  -- OBS OBS OBS ALLT DETTA ÄR KOPIERAT FRÅN KEYBOARD TB --
  
  
  
  
  -- do /courses/TSTE12/proj/projgrp02/flappy/questa_do_macros/keyboard_TB.do

  
  ---- Klockgenerator för systemklocka ----
	clk_proc : process
	begin
		while true loop
			fpga_clk <= '0';
			wait for 10 ns;
			fpga_clk <= '1';
			wait for 10 ns;
		end loop;
	end process;

	---- Stimuli process ----
	stim_proc : process
	  
	  -- Hjälpfunktion
    procedure send_packet(constant pkt : in std_logic_vector(10 downto 0)) is
    begin
      for i in 10 downto 0 loop
        kb_data <= pkt(i);
        wait for 20 ns; -- ge tid för data att stabilisera
        kb_clk <= '0';
        wait for 40 ns; -- fallande flank (data lï¿½ses in)
        kb_clk <= '1';
        wait for 20 ns; -- klocka hög igen
      end loop;
    end procedure;
	
	begin
	  
	  -- När ingen tangent är nedtryckt är båda signaler från KB höga 
	  kb_data <= '1';
    kb_clk  <= '1';
	 
		-- Reset av systemet
		reset <= '0';
		wait for 20 ns;  -- längre reset
		reset <= '1';
		wait for 20 ns;



		----- Test 1 -----
		-- PS2-paket för scancode 1C (A-tangent)
		-- 0 startbit + 0001 1100 (1C) + parity 0 + stop 1
		-- 0 startbit + 0011 1000 (38) + parity 0 + stop 1
		-- 1C eller 38 omvänt
		
		send_packet("00011100001");   -- Test 1 (1C)
		
		
		
		
    wait for 200 ns;              -- Chilla lite
		
		
		
		
		----- Test 2 -----
		-- PS2-paket för scancode 2E (5-tangent)
		-- 0 startbit + omvänd 00101110 (2E) + parity 1 + stop 1
		-- 2E eller 74 omvänt
    send_packet("00111010011");   -- Test 2 (2E)
		
		wait;
	end process;
  
END ARCHITECTURE behav;

