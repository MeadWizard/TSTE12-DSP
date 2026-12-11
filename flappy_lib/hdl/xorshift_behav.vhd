--
-- VHDL Architecture flappy_lib.xorshift.behav
--
-- Created:
--          by - simel521.student-liu.se (muxen2-102.ad.liu.se)
--          at - 16:11:19 12/07/26
--
-- using Siemens HDL Designer(TM) 2024.1 Built on 24 Jan 2024 at 18:06:06
--
--
--// The state must be initialized to non-zero
--uint64_t xorshift64(XorShift64State* state) {
--	uint64_t x = state->a;
--	x ^= x << 13;
--	x ^= x >> 7;
--	x ^= x << 17;
--	return state->a = x;
--}

LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY xorshift IS
   PORT( 
      clk     : IN     std_logic;
      reset_n : IN     std_logic;
      output  : OUT    std_logic_vector (63 DOWNTO 0)
   );

-- Declarations

END xorshift ;

--
ARCHITECTURE behav OF xorshift IS
  signal x : std_logic_vector(63 downto 0);
  signal x1 : std_logic_vector(63 downto 0);
  signal x2 : std_logic_vector(63 downto 0);
  signal x3 : std_logic_vector(63 downto 0);
BEGIN
  
  
  
process(clk, reset_n) begin
  if reset_n = '0' then
    x <= "1011010010110110100101101101001011010010110100110101101001011010"; --chatgpt chose this, truly random
  elsif rising_edge(clk) then
    x <= x3;
  end if;
end process;
    x1 <= x xor (x sll 13);
    x2 <= x1 xor (x1 srl 7);
    x3 <= x2 xor (x2 sll 17);
    output <= x;
  
END ARCHITECTURE behav;

