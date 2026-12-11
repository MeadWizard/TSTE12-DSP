LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY filter IS
    PORT(
        clk         : IN  std_logic;
        data_in     : IN  std_logic_vector(19 DOWNTO 0);
        channel_in  : IN  std_logic;
        enable      : IN  std_logic;
        reset_n     : IN  std_logic;
        data_out    : OUT std_logic_vector(19 DOWNTO 0);
        channel_out : OUT std_logic
    );
END filter;

ARCHITECTURE behav OF filter IS
BEGIN

    data_out <= data_in(19 DOWNTO 16) & "0000000000000000"
                WHEN enable = '1' AND data_in(19) = '0' ELSE
                data_in(19 DOWNTO 16) & "1111111111111111"
                WHEN enable = '1' AND data_in(19) = '1' ELSE
                data_in;

    channel_out <= channel_in;

END ARCHITECTURE behav;