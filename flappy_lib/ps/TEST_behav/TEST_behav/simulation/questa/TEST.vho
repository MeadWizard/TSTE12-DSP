-- Copyright (C) 2023  Intel Corporation. All rights reserved.
-- Your use of Intel Corporation's design tools, logic functions 
-- and other software and tools, and any partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Intel Program License 
-- Subscription Agreement, the Intel Quartus Prime License Agreement,
-- the Intel FPGA IP License Agreement, or other applicable license
-- agreement, including, without limitation, that your use is for
-- the sole purpose of programming logic devices manufactured by
-- Intel and sold by Intel or its authorized distributors.  Please
-- refer to the applicable agreement for further details, at
-- https://fpgasoftware.intel.com/eula.

-- VENDOR "Altera"
-- PROGRAM "Quartus Prime"
-- VERSION "Version 23.1std.0 Build 991 11/28/2023 Patches 0.02std SC Standard Edition"

-- DATE "11/26/2026 12:05:23"

-- 
-- Device: Altera EP4CE115F29C7 Package FBGA780
-- 

-- 
-- This VHDL file should be used for QuestaSim (VHDL) only
-- 

LIBRARY CYCLONEIVE;
LIBRARY IEEE;
USE CYCLONEIVE.CYCLONEIVE_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	hard_block IS
    PORT (
	devoe : IN std_logic;
	devclrn : IN std_logic;
	devpor : IN std_logic
	);
END hard_block;

-- Design Ports Information
-- ~ALTERA_ASDO_DATA1~	=>  Location: PIN_F4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ~ALTERA_FLASH_nCE_nCSO~	=>  Location: PIN_E2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ~ALTERA_DCLK~	=>  Location: PIN_P3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ~ALTERA_DATA0~	=>  Location: PIN_N7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ~ALTERA_nCEO~	=>  Location: PIN_P28,	 I/O Standard: 2.5 V,	 Current Strength: 8mA


ARCHITECTURE structure OF hard_block IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL \~ALTERA_ASDO_DATA1~~padout\ : std_logic;
SIGNAL \~ALTERA_FLASH_nCE_nCSO~~padout\ : std_logic;
SIGNAL \~ALTERA_DATA0~~padout\ : std_logic;
SIGNAL \~ALTERA_ASDO_DATA1~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_FLASH_nCE_nCSO~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_DATA0~~ibuf_o\ : std_logic;

BEGIN

ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;
END structure;


LIBRARY CYCLONEIVE;
LIBRARY IEEE;
USE CYCLONEIVE.CYCLONEIVE_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	TEST IS
    PORT (
	average_volume_left : OUT std_logic_vector(9 DOWNTO 0);
	average_volume_right : OUT std_logic_vector(9 DOWNTO 0)
	);
END TEST;

-- Design Ports Information
-- average_volume_left[0]	=>  Location: PIN_U2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_left[1]	=>  Location: PIN_AG21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_left[2]	=>  Location: PIN_A10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_left[3]	=>  Location: PIN_G13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_left[4]	=>  Location: PIN_R3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_left[5]	=>  Location: PIN_AE6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_left[6]	=>  Location: PIN_AE7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_left[7]	=>  Location: PIN_G15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_left[8]	=>  Location: PIN_AG4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_left[9]	=>  Location: PIN_G10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_right[0]	=>  Location: PIN_Y16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_right[1]	=>  Location: PIN_A8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_right[2]	=>  Location: PIN_Y7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_right[3]	=>  Location: PIN_AC15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_right[4]	=>  Location: PIN_B7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_right[5]	=>  Location: PIN_V21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_right[6]	=>  Location: PIN_C13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_right[7]	=>  Location: PIN_M26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_right[8]	=>  Location: PIN_AE20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_right[9]	=>  Location: PIN_G14,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF TEST IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_average_volume_left : std_logic_vector(9 DOWNTO 0);
SIGNAL ww_average_volume_right : std_logic_vector(9 DOWNTO 0);
SIGNAL \average_volume_left_obuf_9_~o\ : std_logic;
SIGNAL \average_volume_left_obuf_8_~o\ : std_logic;
SIGNAL \average_volume_left_obuf_7_~o\ : std_logic;
SIGNAL \average_volume_left_obuf_6_~o\ : std_logic;
SIGNAL \average_volume_left_obuf_5_~o\ : std_logic;
SIGNAL \average_volume_left_obuf_4_~o\ : std_logic;
SIGNAL \average_volume_left_obuf_3_~o\ : std_logic;
SIGNAL \average_volume_left_obuf_2_~o\ : std_logic;
SIGNAL \average_volume_left_obuf_1_~o\ : std_logic;
SIGNAL \average_volume_left_obuf_0_~o\ : std_logic;
SIGNAL \average_volume_right_obuf_9_~o\ : std_logic;
SIGNAL \average_volume_right_obuf_8_~o\ : std_logic;
SIGNAL \average_volume_right_obuf_7_~o\ : std_logic;
SIGNAL \average_volume_right_obuf_6_~o\ : std_logic;
SIGNAL \average_volume_right_obuf_5_~o\ : std_logic;
SIGNAL \average_volume_right_obuf_4_~o\ : std_logic;
SIGNAL \average_volume_right_obuf_3_~o\ : std_logic;
SIGNAL \average_volume_right_obuf_2_~o\ : std_logic;
SIGNAL \average_volume_right_obuf_1_~o\ : std_logic;
SIGNAL \average_volume_right_obuf_0_~o\ : std_logic;

COMPONENT hard_block
    PORT (
	devoe : IN std_logic;
	devclrn : IN std_logic;
	devpor : IN std_logic);
END COMPONENT;

BEGIN

average_volume_left <= ww_average_volume_left;
average_volume_right <= ww_average_volume_right;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;
auto_generated_inst : hard_block
PORT MAP (
	devoe => ww_devoe,
	devclrn => ww_devclrn,
	devpor => ww_devpor);

-- Location: IOOBUF_X20_Y73_N9
\average_volume_left_obuf_9_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \average_volume_left_obuf_9_~o\);

-- Location: IOOBUF_X9_Y0_N23
\average_volume_left_obuf_8_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => \average_volume_left_obuf_8_~o\);

-- Location: IOOBUF_X65_Y73_N9
\average_volume_left_obuf_7_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => \average_volume_left_obuf_7_~o\);

-- Location: IOOBUF_X20_Y0_N16
\average_volume_left_obuf_6_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \average_volume_left_obuf_6_~o\);

-- Location: IOOBUF_X1_Y0_N16
\average_volume_left_obuf_5_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \average_volume_left_obuf_5_~o\);

-- Location: IOOBUF_X0_Y34_N23
\average_volume_left_obuf_4_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => \average_volume_left_obuf_4_~o\);

-- Location: IOOBUF_X38_Y73_N16
\average_volume_left_obuf_3_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => \average_volume_left_obuf_3_~o\);

-- Location: IOOBUF_X38_Y73_N2
\average_volume_left_obuf_2_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \average_volume_left_obuf_2_~o\);

-- Location: IOOBUF_X74_Y0_N9
\average_volume_left_obuf_1_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => \average_volume_left_obuf_1_~o\);

-- Location: IOOBUF_X0_Y30_N2
\average_volume_left_obuf_0_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \average_volume_left_obuf_0_~o\);

-- Location: IOOBUF_X47_Y73_N16
\average_volume_right_obuf_9_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \average_volume_right_obuf_9_~o\);

-- Location: IOOBUF_X85_Y0_N23
\average_volume_right_obuf_8_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => \average_volume_right_obuf_8_~o\);

-- Location: IOOBUF_X115_Y46_N2
\average_volume_right_obuf_7_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \average_volume_right_obuf_7_~o\);

-- Location: IOOBUF_X54_Y73_N2
\average_volume_right_obuf_6_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \average_volume_right_obuf_6_~o\);

-- Location: IOOBUF_X115_Y25_N16
\average_volume_right_obuf_5_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => \average_volume_right_obuf_5_~o\);

-- Location: IOOBUF_X29_Y73_N9
\average_volume_right_obuf_4_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \average_volume_right_obuf_4_~o\);

-- Location: IOOBUF_X60_Y0_N23
\average_volume_right_obuf_3_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => \average_volume_right_obuf_3_~o\);

-- Location: IOOBUF_X0_Y11_N23
\average_volume_right_obuf_2_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => \average_volume_right_obuf_2_~o\);

-- Location: IOOBUF_X18_Y73_N23
\average_volume_right_obuf_1_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \average_volume_right_obuf_1_~o\);

-- Location: IOOBUF_X96_Y0_N16
\average_volume_right_obuf_0_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \average_volume_right_obuf_0_~o\);

ww_average_volume_left(0) <= \average_volume_left_obuf_0_~o\;

ww_average_volume_left(1) <= \average_volume_left_obuf_1_~o\;

ww_average_volume_left(2) <= \average_volume_left_obuf_2_~o\;

ww_average_volume_left(3) <= \average_volume_left_obuf_3_~o\;

ww_average_volume_left(4) <= \average_volume_left_obuf_4_~o\;

ww_average_volume_left(5) <= \average_volume_left_obuf_5_~o\;

ww_average_volume_left(6) <= \average_volume_left_obuf_6_~o\;

ww_average_volume_left(7) <= \average_volume_left_obuf_7_~o\;

ww_average_volume_left(8) <= \average_volume_left_obuf_8_~o\;

ww_average_volume_left(9) <= \average_volume_left_obuf_9_~o\;

ww_average_volume_right(0) <= \average_volume_right_obuf_0_~o\;

ww_average_volume_right(1) <= \average_volume_right_obuf_1_~o\;

ww_average_volume_right(2) <= \average_volume_right_obuf_2_~o\;

ww_average_volume_right(3) <= \average_volume_right_obuf_3_~o\;

ww_average_volume_right(4) <= \average_volume_right_obuf_4_~o\;

ww_average_volume_right(5) <= \average_volume_right_obuf_5_~o\;

ww_average_volume_right(6) <= \average_volume_right_obuf_6_~o\;

ww_average_volume_right(7) <= \average_volume_right_obuf_7_~o\;

ww_average_volume_right(8) <= \average_volume_right_obuf_8_~o\;

ww_average_volume_right(9) <= \average_volume_right_obuf_9_~o\;
END structure;


