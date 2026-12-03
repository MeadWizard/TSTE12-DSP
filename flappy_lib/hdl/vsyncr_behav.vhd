--
-- VHDL Architecture flappy_lib.vsyncr.behav
--
-- Created:
--          by - simel521.student-liu.se (muxen1-113.ad.liu.se)
--          at - 09:33:45 11/26/26
--
-- using Siemens HDL Designer(TM) 2024.1 Built on 24 Jan 2024 at 18:06:06
--
LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY vsyncr IS
   PORT( 
      vcnt        : IN     unsigned (11 DOWNTO 0);
      clk65M      : IN     std_logic;
      reset_n     : IN     std_logic;
      vga_vsync_n : OUT    std_logic;
      vblank      : OUT    std_logic
   );

-- Declarations

END vsyncr ;

--
ARCHITECTURE behav OF vsyncr IS
BEGIN
PROCESS(vcnt, reset_n)
  VARIABLE COUNTER : UNSIGNED(11 downto 0);
BEGIN
  
if(reset_n = '0') then
  vblank <= '1';
  vga_vsync_n <= '1';
else
  if(vcnt >= (768 + 3 + 6)) then
    vga_vsync_n <= '1';
  elsif(vcnt >= (768 + 3)) then
    vga_vsync_n <= '0';
  elsif(vcnt >= 768) then
    vblank <= '1';
  else
    vga_vsync_n <= '1';
    vblank <= '0';
  end if;
end if;

END PROCESS;
END ARCHITECTURE behav;

