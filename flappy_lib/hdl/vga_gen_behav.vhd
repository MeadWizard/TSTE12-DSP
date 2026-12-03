--
-- VHDL Architecture flappy_lib.vga_gen.behav
--
-- Created:
--          by - simel521.student-liu.se (muxen1-113.ad.liu.se)
--          at - 09:40:26 11/26/26
--
-- using Siemens HDL Designer(TM) 2024.1 Built on 24 Jan 2024 at 18:06:06
--
LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY vga_gen IS
   PORT( 
      clk65M      : IN     std_logic;
      reset_n     : IN     std_logic;
      vga_g       : OUT    std_logic_vector (7 DOWNTO 0);
      vga_b       : OUT    std_logic_vector (7 DOWNTO 0);
      vga_r       : OUT    std_logic_vector (7 DOWNTO 0);
      vga_blank_n : IN     std_logic;
      vga_sync    : OUT    std_logic;
      vga_rgb     : IN     std_logic_vector (23 DOWNTO 0)
   );

-- Declarations

END vga_gen ;

--
ARCHITECTURE behav OF vga_gen IS
BEGIN
PROCESS(clk65M, reset_n) BEGIN
if(reset_n = '0') then
  vga_r <= (others => '0');
  vga_g <= (others => '0');
  vga_b <= (others => '0');
elsif(rising_edge(clk65M)) then
  vga_r(7 downto 0) <= vga_rgb(23 downto 16);
  vga_g(7 downto 0) <= vga_rgb(15 downto 8);
  vga_b(7 downto 0) <= vga_rgb(7 downto 0);
--  vga_r(7 downto 0) <= (others => '1');
--  vga_g(7 downto 0) <= (others => '0');
--  vga_b(7 downto 0) <= (others => '0');
end if;
END PROCESS;
vga_sync <= '0';
END ARCHITECTURE behav;

