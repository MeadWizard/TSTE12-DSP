--
-- VHDL Architecture flappy_lib.I2C_stream.behav
--
-- Created:
--          by - axeal086.student-liu.se (muxen2-108.ad.liu.se)
--          at - 12:09:45 11/24/26
--
-- using Siemens HDL Designer(TM) 2024.1 Built on 24 Jan 2024 at 18:06:06
--
LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY I2C_stream IS
   PORT( 
      ms_pulse  : IN     std_logic;
      pll_clock : IN     std_logic;
      reset_n   : IN     std_logic;
      I2C_clk   : INOUT  std_logic;
      I2C_dat   : INOUT  std_logic
   );

-- Declarations

END I2C_stream ;

--
ARCHITECTURE behav OF I2C_stream IS
  --PAGE 46 OF WM8731 DATASHEET
  --ALSO SEE COURSE DOCUMENTS PROJ/I2C
  CONSTANT WM8731_device_address : std_logic_vector(6 downto 0) := "0011010";
  
  -- SEE IMAGE IN DISCORD FOR DEFAULT CONFIG SETTINGS
  signal WM8731_register : unsigned(3 downto 0);
  CONSTANT R0_dat : std_logic_vector(7 downto 0) := x"17";
  CONSTANT R1_dat : std_logic_vector(7 downto 0) := x"17";
  CONSTANT R2_dat : std_logic_vector(7 downto 0) := x"79";
  CONSTANT R3_dat : std_logic_vector(7 downto 0) := x"79"; 
  CONSTANT R4_dat : std_logic_vector(7 downto 0) := x"10"; 
  CONSTANT R5_dat : std_logic_vector(7 downto 0) := x"00";
  CONSTANT R6_dat : std_logic_vector(7 downto 0) := x"00";
  CONSTANT R7_dat : std_logic_vector(7 downto 0) := x"46"; --Changed to 20bit audio and i2s protocol x09 -> x06, 1001 -> 0110
  CONSTANT R8_dat : std_logic_vector(7 downto 0) := x"20";
  CONSTANT R9_dat : std_logic_vector(7 downto 0) := x"01";
  CONSTANT R15_dat : std_logic_vector(7 downto 0) := x"17";

  CONSTANT R7_transmition : std_logic_vector((1+7+1+1+8+1+8+1+1) downto 0) := b"0" & WM8731_device_address & '0' & '1' & std_logic_vector(to_unsigned(7, 7)) & '0' & '1' & R7_dat & '1' & '0' & '1';
--                                                                           start    address                 w    ack   register                               B8   ack   B7-B0    ack   stop  after stop
  type states is (lm, re, hm, fe, done); --low middle, rising edge, high middle, falling edge
  signal state : states;
  
  signal tx_index : unsigned(4 downto 0);
  signal out_bool : std_logic;
  signal i2c_clk_bool : std_logic;
BEGIN
  
  state_p : process(pll_clock, ms_pulse, reset_n)
  
  begin
    if reset_n = '0' then
      state <= hm;
      tx_index <= to_unsigned(29, 5);
      i2c_clk_bool <= '1';
    elsif rising_edge(pll_clock) then
      if ms_pulse = '1' then
        case state is
          when lm =>
            i2c_clk_bool <= '1';
            state <= re;
          when re =>
            state <= hm;
          when hm =>
            if tx_index = 1 then
              state <= done;
              i2c_clk_bool <= '1';
              tx_index <= to_unsigned(0,5);
            else
              i2c_clk_bool <= '0';
              state <= fe;
            end if;
          when fe =>
              state <= lm;
              tx_index <= tx_index - 1;
          when done => 
        end case;
      end if;
    end if;
  end process;
  
  output_p : process(state, tx_index, reset_n) begin
    out_bool <= R7_transmition(to_integer(tx_index)) when reset_n /= '0' else '1';
  
--    case state is
--      when lm =>
--        I2C_clk <= '0';
--      when hm =>
--        I2C_clk <= 'Z';
--      when re =>
--        I2C_clk <= 'Z';
--      when fe =>
--        I2C_clk <= '0';
--      when done => 
--        I2C_clk <= 'Z';
--    end case;
  end process;
  I2C_dat <= 'Z' when out_bool = '1' else '0';
  I2C_clk <= 'Z' when i2c_clk_bool = '1' else '0';
  
  process(pll_clock, ms_pulse)
  
  begin
    if reset_n = '0' then
      
    elsif rising_edge(pll_clock) then
      if ms_pulse = '1' then
        
      end if;
    end if;
  end process;
END ARCHITECTURE behav;

