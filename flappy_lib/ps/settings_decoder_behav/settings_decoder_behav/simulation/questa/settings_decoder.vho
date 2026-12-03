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

-- DATE "12/01/2026 13:53:26"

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


LIBRARY ALTERA;
LIBRARY CYCLONEIVE;
LIBRARY IEEE;
USE ALTERA.ALTERA_PRIMITIVES_COMPONENTS.ALL;
USE CYCLONEIVE.CYCLONEIVE_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	settings_decoder IS
    PORT (
	scancode : IN std_logic_vector(7 DOWNTO 0);
	scancode_enable : IN std_logic;
	filter_enable_setting : OUT std_logic;
	frequency_setting : OUT std_logic_vector(15 DOWNTO 0);
	peak_average_enable_setting : OUT std_logic;
	volume_setting : OUT std_logic_vector(3 DOWNTO 0);
	fpga_clk : IN std_logic;
	reset : IN std_logic
	);
END settings_decoder;

-- Design Ports Information
-- filter_enable_setting	=>  Location: PIN_AA10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- frequency_setting[0]	=>  Location: PIN_B11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- frequency_setting[1]	=>  Location: PIN_Y22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- frequency_setting[2]	=>  Location: PIN_H10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- frequency_setting[3]	=>  Location: PIN_AB4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- frequency_setting[4]	=>  Location: PIN_AB17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- frequency_setting[5]	=>  Location: PIN_AC8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- frequency_setting[6]	=>  Location: PIN_AF13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- frequency_setting[7]	=>  Location: PIN_D4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- frequency_setting[8]	=>  Location: PIN_AB21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- frequency_setting[9]	=>  Location: PIN_F12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- frequency_setting[10]	=>  Location: PIN_AE17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- frequency_setting[11]	=>  Location: PIN_AB10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- frequency_setting[12]	=>  Location: PIN_R5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- frequency_setting[13]	=>  Location: PIN_AG10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- frequency_setting[14]	=>  Location: PIN_A11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- frequency_setting[15]	=>  Location: PIN_H7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- peak_average_enable_setting	=>  Location: PIN_R23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- volume_setting[0]	=>  Location: PIN_M25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- volume_setting[1]	=>  Location: PIN_P26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- volume_setting[2]	=>  Location: PIN_L28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- volume_setting[3]	=>  Location: PIN_M27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- scancode[7]	=>  Location: PIN_N25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- scancode[6]	=>  Location: PIN_N21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- scancode[5]	=>  Location: PIN_P25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- scancode[4]	=>  Location: PIN_M23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- scancode[3]	=>  Location: PIN_M24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- scancode[2]	=>  Location: PIN_M28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- scancode[1]	=>  Location: PIN_P27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- scancode[0]	=>  Location: PIN_M26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- scancode_enable	=>  Location: PIN_N26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- fpga_clk	=>  Location: PIN_J1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- reset	=>  Location: PIN_Y2,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF settings_decoder IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_scancode : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_scancode_enable : std_logic;
SIGNAL ww_filter_enable_setting : std_logic;
SIGNAL ww_frequency_setting : std_logic_vector(15 DOWNTO 0);
SIGNAL ww_peak_average_enable_setting : std_logic;
SIGNAL ww_volume_setting : std_logic_vector(3 DOWNTO 0);
SIGNAL ww_fpga_clk : std_logic;
SIGNAL ww_reset : std_logic;
SIGNAL \reset_int~clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \fpga_clk_int~clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \filter_enable_setting_obuf~o\ : std_logic;
SIGNAL \frequency_setting_obuf_15_~o\ : std_logic;
SIGNAL \frequency_setting_obuf_14_~o\ : std_logic;
SIGNAL \frequency_setting_obuf_13_~o\ : std_logic;
SIGNAL \frequency_setting_obuf_12_~o\ : std_logic;
SIGNAL \frequency_setting_obuf_11_~o\ : std_logic;
SIGNAL \frequency_setting_obuf_10_~o\ : std_logic;
SIGNAL \frequency_setting_obuf_9_~o\ : std_logic;
SIGNAL \frequency_setting_obuf_8_~o\ : std_logic;
SIGNAL \frequency_setting_obuf_7_~o\ : std_logic;
SIGNAL \frequency_setting_obuf_6_~o\ : std_logic;
SIGNAL \frequency_setting_obuf_5_~o\ : std_logic;
SIGNAL \frequency_setting_obuf_4_~o\ : std_logic;
SIGNAL \frequency_setting_obuf_3_~o\ : std_logic;
SIGNAL \frequency_setting_obuf_2_~o\ : std_logic;
SIGNAL \frequency_setting_obuf_1_~o\ : std_logic;
SIGNAL \frequency_setting_obuf_0_~o\ : std_logic;
SIGNAL \peak_average_enable_setting_obuf~o\ : std_logic;
SIGNAL \volume_setting_obuf_3_~o\ : std_logic;
SIGNAL \volume_setting_obuf_2_~o\ : std_logic;
SIGNAL \volume_setting_obuf_1_~o\ : std_logic;
SIGNAL \volume_setting_obuf_0_~o\ : std_logic;
SIGNAL fpga_clk_int : std_logic;
SIGNAL \fpga_clk_int~clkctrl_outclk\ : std_logic;
SIGNAL nx46816z4 : std_logic;
SIGNAL nx46816z19 : std_logic;
SIGNAL nx46816z18 : std_logic;
SIGNAL nx46816z11 : std_logic;
SIGNAL nx46816z10 : std_logic;
SIGNAL nx46816z9 : std_logic;
SIGNAL nx46816z3 : std_logic;
SIGNAL nx46816z7 : std_logic;
SIGNAL nx46816z8 : std_logic;
SIGNAL nx46816z6 : std_logic;
SIGNAL nx46816z5 : std_logic;
SIGNAL nx46816z2 : std_logic;
SIGNAL nx46816z13 : std_logic;
SIGNAL nx46816z16 : std_logic;
SIGNAL nx46816z15 : std_logic;
SIGNAL nx46816z14 : std_logic;
SIGNAL nx46816z17 : std_logic;
SIGNAL nx46816z12 : std_logic;
SIGNAL nx46816z1 : std_logic;
SIGNAL reset_int : std_logic;
SIGNAL \reset_int~clkctrl_outclk\ : std_logic;
SIGNAL nx46816z24 : std_logic;
SIGNAL nx46816z23 : std_logic;
SIGNAL nx46816z25 : std_logic;
SIGNAL nx46816z22 : std_logic;
SIGNAL scancode_enable_int : std_logic;
SIGNAL nx46816z21 : std_logic;
SIGNAL nx46816z20 : std_logic;
SIGNAL \reg_peak_average~q\ : std_logic;
SIGNAL nx33342z2 : std_logic;
SIGNAL nx33342z1 : std_logic;
SIGNAL nx33342z4 : std_logic;
SIGNAL nx33342z5 : std_logic;
SIGNAL nx33342z3 : std_logic;
SIGNAL \reg_volume_setting_3_~q\ : std_logic;
SIGNAL nx34339z2 : std_logic;
SIGNAL nx34339z1 : std_logic;
SIGNAL \reg_volume_setting_2_~q\ : std_logic;
SIGNAL nx35336z2 : std_logic;
SIGNAL nx35336z4 : std_logic;
SIGNAL nx35336z3 : std_logic;
SIGNAL nx35336z1 : std_logic;
SIGNAL \reg_volume_setting_1_~q\ : std_logic;
SIGNAL nx36333z2 : std_logic;
SIGNAL nx36333z1 : std_logic;
SIGNAL \reg_volume_setting_0_~q\ : std_logic;
SIGNAL scancode_int : std_logic_vector(7 DOWNTO 0);
SIGNAL \ALT_INV_reset_int~clkctrl_outclk\ : std_logic;

COMPONENT hard_block
    PORT (
	devoe : IN std_logic;
	devclrn : IN std_logic;
	devpor : IN std_logic);
END COMPONENT;

BEGIN

ww_scancode <= scancode;
ww_scancode_enable <= scancode_enable;
filter_enable_setting <= ww_filter_enable_setting;
frequency_setting <= ww_frequency_setting;
peak_average_enable_setting <= ww_peak_average_enable_setting;
volume_setting <= ww_volume_setting;
ww_fpga_clk <= fpga_clk;
ww_reset <= reset;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\reset_int~clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & reset_int);

\fpga_clk_int~clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & fpga_clk_int);
\ALT_INV_reset_int~clkctrl_outclk\ <= NOT \reset_int~clkctrl_outclk\;
auto_generated_inst : hard_block
PORT MAP (
	devoe => ww_devoe,
	devclrn => ww_devclrn,
	devpor => ww_devpor);

-- Location: IOOBUF_X18_Y0_N9
filter_enable_setting_obuf : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \filter_enable_setting_obuf~o\);

-- Location: IOOBUF_X0_Y68_N16
\frequency_setting_obuf_15_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \frequency_setting_obuf_15_~o\);

-- Location: IOOBUF_X42_Y73_N2
\frequency_setting_obuf_14_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \frequency_setting_obuf_14_~o\);

-- Location: IOOBUF_X31_Y0_N9
\frequency_setting_obuf_13_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \frequency_setting_obuf_13_~o\);

-- Location: IOOBUF_X0_Y32_N23
\frequency_setting_obuf_12_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \frequency_setting_obuf_12_~o\);

-- Location: IOOBUF_X38_Y0_N9
\frequency_setting_obuf_11_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \frequency_setting_obuf_11_~o\);

-- Location: IOOBUF_X67_Y0_N9
\frequency_setting_obuf_10_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \frequency_setting_obuf_10_~o\);

-- Location: IOOBUF_X33_Y73_N9
\frequency_setting_obuf_9_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \frequency_setting_obuf_9_~o\);

-- Location: IOOBUF_X109_Y0_N9
\frequency_setting_obuf_8_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \frequency_setting_obuf_8_~o\);

-- Location: IOOBUF_X1_Y73_N2
\frequency_setting_obuf_7_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \frequency_setting_obuf_7_~o\);

-- Location: IOOBUF_X42_Y0_N16
\frequency_setting_obuf_6_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \frequency_setting_obuf_6_~o\);

-- Location: IOOBUF_X18_Y0_N23
\frequency_setting_obuf_5_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \frequency_setting_obuf_5_~o\);

-- Location: IOOBUF_X89_Y0_N16
\frequency_setting_obuf_4_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \frequency_setting_obuf_4_~o\);

-- Location: IOOBUF_X0_Y8_N23
\frequency_setting_obuf_3_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \frequency_setting_obuf_3_~o\);

-- Location: IOOBUF_X20_Y73_N16
\frequency_setting_obuf_2_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \frequency_setting_obuf_2_~o\);

-- Location: IOOBUF_X115_Y30_N9
\frequency_setting_obuf_1_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \frequency_setting_obuf_1_~o\);

-- Location: IOOBUF_X42_Y73_N9
\frequency_setting_obuf_0_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \frequency_setting_obuf_0_~o\);

-- Location: IOOBUF_X115_Y35_N16
peak_average_enable_setting_obuf : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \reg_peak_average~q\,
	devoe => ww_devoe,
	o => \peak_average_enable_setting_obuf~o\);

-- Location: IOOBUF_X115_Y46_N9
\volume_setting_obuf_3_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \reg_volume_setting_3_~q\,
	devoe => ww_devoe,
	o => \volume_setting_obuf_3_~o\);

-- Location: IOOBUF_X115_Y47_N16
\volume_setting_obuf_2_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \reg_volume_setting_2_~q\,
	devoe => ww_devoe,
	o => \volume_setting_obuf_2_~o\);

-- Location: IOOBUF_X115_Y40_N2
\volume_setting_obuf_1_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \reg_volume_setting_1_~q\,
	devoe => ww_devoe,
	o => \volume_setting_obuf_1_~o\);

-- Location: IOOBUF_X115_Y47_N23
\volume_setting_obuf_0_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \reg_volume_setting_0_~q\,
	devoe => ww_devoe,
	o => \volume_setting_obuf_0_~o\);

-- Location: IOIBUF_X0_Y36_N8
fpga_clk_ibuf : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_fpga_clk,
	o => fpga_clk_int);

-- Location: CLKCTRL_G2
\fpga_clk_int~clkctrl\ : cycloneive_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \fpga_clk_int~clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \fpga_clk_int~clkctrl_outclk\);

-- Location: IOIBUF_X115_Y46_N1
\scancode_ibuf_0_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_scancode(0),
	o => scancode_int(0));

-- Location: IOIBUF_X115_Y45_N22
\scancode_ibuf_7_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_scancode(7),
	o => scancode_int(7));

-- Location: IOIBUF_X115_Y45_N15
\scancode_ibuf_2_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_scancode(2),
	o => scancode_int(2));

-- Location: IOIBUF_X115_Y42_N15
\scancode_ibuf_6_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_scancode(6),
	o => scancode_int(6));

-- Location: LCCOMB_X112_Y42_N8
ix46816z49272 : cycloneive_lcell_comb
-- Equation(s):
-- nx46816z4 = (!scancode_int(0) & (!scancode_int(7) & (scancode_int(2) & !scancode_int(6))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => scancode_int(0),
	datab => scancode_int(7),
	datac => scancode_int(2),
	datad => scancode_int(6),
	combout => nx46816z4);

-- Location: IOIBUF_X115_Y41_N1
\scancode_ibuf_3_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_scancode(3),
	o => scancode_int(3));

-- Location: IOIBUF_X115_Y41_N8
\scancode_ibuf_5_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_scancode(5),
	o => scancode_int(5));

-- Location: LCCOMB_X114_Y42_N18
ix46816z49287 : cycloneive_lcell_comb
-- Equation(s):
-- nx46816z19 = (scancode_int(3) & !scancode_int(5))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => scancode_int(3),
	datad => scancode_int(5),
	combout => nx46816z19);

-- Location: IOIBUF_X115_Y44_N8
\scancode_ibuf_1_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_scancode(1),
	o => scancode_int(1));

-- Location: IOIBUF_X115_Y40_N8
\scancode_ibuf_4_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_scancode(4),
	o => scancode_int(4));

-- Location: LCCOMB_X113_Y42_N22
ix46816z49286 : cycloneive_lcell_comb
-- Equation(s):
-- nx46816z18 = (nx46816z4 & (nx46816z19 & (!scancode_int(1) & scancode_int(4))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx46816z4,
	datab => nx46816z19,
	datac => scancode_int(1),
	datad => scancode_int(4),
	combout => nx46816z18);

-- Location: LCCOMB_X112_Y42_N12
ix46816z49279 : cycloneive_lcell_comb
-- Equation(s):
-- nx46816z11 = (!scancode_int(0) & (!scancode_int(7) & scancode_int(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => scancode_int(0),
	datab => scancode_int(7),
	datac => scancode_int(2),
	combout => nx46816z11);

-- Location: LCCOMB_X114_Y42_N22
ix46816z49278 : cycloneive_lcell_comb
-- Equation(s):
-- nx46816z10 = (!scancode_int(5) & (scancode_int(6) & scancode_int(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => scancode_int(5),
	datab => scancode_int(6),
	datac => scancode_int(1),
	combout => nx46816z10);

-- Location: LCCOMB_X113_Y42_N10
ix46816z49277 : cycloneive_lcell_comb
-- Equation(s):
-- nx46816z9 = (nx46816z11 & (nx46816z10 & (!scancode_int(3) & !scancode_int(4))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx46816z11,
	datab => nx46816z10,
	datac => scancode_int(3),
	datad => scancode_int(4),
	combout => nx46816z9);

-- Location: LCCOMB_X113_Y42_N24
ix46816z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx46816z3 = (nx46816z4 & (scancode_int(1) & scancode_int(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx46816z4,
	datac => scancode_int(1),
	datad => scancode_int(5),
	combout => nx46816z3);

-- Location: LCCOMB_X114_Y42_N10
ix46816z49275 : cycloneive_lcell_comb
-- Equation(s):
-- nx46816z7 = (!scancode_int(1) & !scancode_int(4))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010100000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => scancode_int(1),
	datac => scancode_int(4),
	combout => nx46816z7);

-- Location: LCCOMB_X112_Y42_N10
ix46816z49276 : cycloneive_lcell_comb
-- Equation(s):
-- nx46816z8 = (scancode_int(0) & (!scancode_int(7) & scancode_int(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => scancode_int(0),
	datab => scancode_int(7),
	datac => scancode_int(2),
	combout => nx46816z8);

-- Location: LCCOMB_X114_Y42_N8
ix46816z49274 : cycloneive_lcell_comb
-- Equation(s):
-- nx46816z6 = (scancode_int(6) & !scancode_int(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => scancode_int(6),
	datac => scancode_int(1),
	combout => nx46816z6);

-- Location: LCCOMB_X114_Y42_N4
ix46816z49273 : cycloneive_lcell_comb
-- Equation(s):
-- nx46816z5 = (nx46816z7 & (nx46816z8 & (nx46816z6 & !scancode_int(5))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx46816z7,
	datab => nx46816z8,
	datac => nx46816z6,
	datad => scancode_int(5),
	combout => nx46816z5);

-- Location: LCCOMB_X113_Y42_N28
ix46816z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx46816z2 = (!nx46816z9 & (!\reg_peak_average~q\ & (!nx46816z3 & !nx46816z5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx46816z9,
	datab => \reg_peak_average~q\,
	datac => nx46816z3,
	datad => nx46816z5,
	combout => nx46816z2);

-- Location: LCCOMB_X112_Y42_N14
ix46816z49281 : cycloneive_lcell_comb
-- Equation(s):
-- nx46816z13 = (scancode_int(2) & (!scancode_int(7) & (scancode_int(0) & scancode_int(5))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => scancode_int(2),
	datab => scancode_int(7),
	datac => scancode_int(0),
	datad => scancode_int(5),
	combout => nx46816z13);

-- Location: LCCOMB_X113_Y42_N0
ix46816z49284 : cycloneive_lcell_comb
-- Equation(s):
-- nx46816z16 = (nx46816z4 & (scancode_int(1) & scancode_int(4)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx46816z4,
	datac => scancode_int(1),
	datad => scancode_int(4),
	combout => nx46816z16);

-- Location: LCCOMB_X114_Y42_N24
ix46816z49283 : cycloneive_lcell_comb
-- Equation(s):
-- nx46816z15 = (!scancode_int(3) & (!scancode_int(4) & (!scancode_int(1) & scancode_int(5))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => scancode_int(3),
	datab => scancode_int(4),
	datac => scancode_int(1),
	datad => scancode_int(5),
	combout => nx46816z15);

-- Location: LCCOMB_X113_Y42_N30
ix46816z49282 : cycloneive_lcell_comb
-- Equation(s):
-- nx46816z14 = (!scancode_int(6) & (nx46816z15 & (!scancode_int(1) & nx46816z8)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => scancode_int(6),
	datab => nx46816z15,
	datac => scancode_int(1),
	datad => nx46816z8,
	combout => nx46816z14);

-- Location: LCCOMB_X113_Y42_N2
ix46816z49285 : cycloneive_lcell_comb
-- Equation(s):
-- nx46816z17 = (!scancode_int(6) & (scancode_int(3) & (!scancode_int(1) & scancode_int(4))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => scancode_int(6),
	datab => scancode_int(3),
	datac => scancode_int(1),
	datad => scancode_int(4),
	combout => nx46816z17);

-- Location: LCCOMB_X113_Y42_N4
ix46816z49280 : cycloneive_lcell_comb
-- Equation(s):
-- nx46816z12 = (nx46816z16) # ((nx46816z14) # ((nx46816z13 & nx46816z17)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx46816z13,
	datab => nx46816z16,
	datac => nx46816z14,
	datad => nx46816z17,
	combout => nx46816z12);

-- Location: LCCOMB_X113_Y42_N16
ix46816z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx46816z1 = (nx46816z18) # ((nx46816z2 & !nx46816z12))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111010101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx46816z18,
	datab => nx46816z2,
	datac => nx46816z12,
	combout => nx46816z1);

-- Location: IOIBUF_X0_Y36_N15
reset_ibuf : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_reset,
	o => reset_int);

-- Location: CLKCTRL_G4
\reset_int~clkctrl\ : cycloneive_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \reset_int~clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \reset_int~clkctrl_outclk\);

-- Location: LCCOMB_X112_Y42_N24
ix46816z49292 : cycloneive_lcell_comb
-- Equation(s):
-- nx46816z24 = (!scancode_int(7) & scancode_int(2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => scancode_int(7),
	datac => scancode_int(2),
	combout => nx46816z24);

-- Location: LCCOMB_X112_Y42_N2
ix46816z49291 : cycloneive_lcell_comb
-- Equation(s):
-- nx46816z23 = (nx46816z17 & (scancode_int(5) & (scancode_int(0) & nx46816z24)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx46816z17,
	datab => scancode_int(5),
	datac => scancode_int(0),
	datad => nx46816z24,
	combout => nx46816z23);

-- Location: LCCOMB_X113_Y42_N12
ix46816z49293 : cycloneive_lcell_comb
-- Equation(s):
-- nx46816z25 = (!scancode_int(6) & !scancode_int(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010100000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => scancode_int(6),
	datac => scancode_int(1),
	combout => nx46816z25);

-- Location: LCCOMB_X113_Y42_N14
ix46816z49290 : cycloneive_lcell_comb
-- Equation(s):
-- nx46816z22 = (nx46816z23) # ((nx46816z8 & (nx46816z15 & nx46816z25)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx46816z8,
	datab => nx46816z15,
	datac => nx46816z23,
	datad => nx46816z25,
	combout => nx46816z22);

-- Location: IOIBUF_X115_Y44_N1
scancode_enable_ibuf : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_scancode_enable,
	o => scancode_enable_int);

-- Location: LCCOMB_X113_Y42_N18
ix46816z49289 : cycloneive_lcell_comb
-- Equation(s):
-- nx46816z21 = (!nx46816z16 & (scancode_enable_int & ((scancode_int(3)) # (!nx46816z5))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx46816z5,
	datab => nx46816z16,
	datac => scancode_int(3),
	datad => scancode_enable_int,
	combout => nx46816z21);

-- Location: LCCOMB_X113_Y42_N8
ix46816z49288 : cycloneive_lcell_comb
-- Equation(s):
-- nx46816z20 = (!nx46816z9 & (!nx46816z3 & (!nx46816z22 & nx46816z21)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx46816z9,
	datab => nx46816z3,
	datac => nx46816z22,
	datad => nx46816z21,
	combout => nx46816z20);

-- Location: FF_X113_Y42_N17
reg_peak_average : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \fpga_clk_int~clkctrl_outclk\,
	d => nx46816z1,
	clrn => \ALT_INV_reset_int~clkctrl_outclk\,
	ena => nx46816z20,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_peak_average~q\);

-- Location: LCCOMB_X114_Y42_N28
ix33342z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx33342z2 = (scancode_int(3) & (scancode_int(4) & scancode_int(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => scancode_int(3),
	datab => scancode_int(4),
	datac => scancode_int(1),
	combout => nx33342z2);

-- Location: LCCOMB_X114_Y42_N14
ix33342z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx33342z1 = (scancode_int(5) & ((nx33342z2) # ((scancode_int(1) & scancode_int(6))))) # (!scancode_int(5) & (((scancode_int(1) & scancode_int(6)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => scancode_int(5),
	datab => nx33342z2,
	datac => scancode_int(1),
	datad => scancode_int(6),
	combout => nx33342z1);

-- Location: LCCOMB_X113_Y42_N26
ix33342z49272 : cycloneive_lcell_comb
-- Equation(s):
-- nx33342z4 = (nx46816z5) # ((nx46816z4 & (scancode_int(1) & scancode_int(5))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx46816z5,
	datab => nx46816z4,
	datac => scancode_int(1),
	datad => scancode_int(5),
	combout => nx33342z4);

-- Location: LCCOMB_X113_Y42_N20
ix33342z49273 : cycloneive_lcell_comb
-- Equation(s):
-- nx33342z5 = (!nx46816z18 & (scancode_enable_int & ((!scancode_int(3)) # (!nx46816z5))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000011100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx46816z5,
	datab => scancode_int(3),
	datac => nx46816z18,
	datad => scancode_enable_int,
	combout => nx33342z5);

-- Location: LCCOMB_X113_Y42_N6
ix33342z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx33342z3 = (nx33342z5 & ((nx46816z9) # ((nx46816z12) # (nx33342z4))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx46816z9,
	datab => nx46816z12,
	datac => nx33342z4,
	datad => nx33342z5,
	combout => nx33342z3);

-- Location: FF_X114_Y42_N15
\reg_volume_setting_3_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \fpga_clk_int~clkctrl_outclk\,
	d => nx33342z1,
	clrn => \ALT_INV_reset_int~clkctrl_outclk\,
	ena => nx33342z3,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_volume_setting_3_~q\);

-- Location: LCCOMB_X114_Y42_N0
ix34339z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx34339z2 = (scancode_int(3) & (!scancode_int(4))) # (!scancode_int(3) & (scancode_int(4) & scancode_int(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => scancode_int(3),
	datac => scancode_int(4),
	datad => scancode_int(5),
	combout => nx34339z2);

-- Location: LCCOMB_X114_Y42_N2
ix34339z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx34339z1 = (nx34339z2) # ((!scancode_int(1) & ((scancode_int(4)) # (!scancode_int(6)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110011011101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => scancode_int(1),
	datab => nx34339z2,
	datac => scancode_int(4),
	datad => scancode_int(6),
	combout => nx34339z1);

-- Location: FF_X114_Y42_N3
\reg_volume_setting_2_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \fpga_clk_int~clkctrl_outclk\,
	d => nx34339z1,
	clrn => \ALT_INV_reset_int~clkctrl_outclk\,
	ena => nx33342z3,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_volume_setting_2_~q\);

-- Location: LCCOMB_X114_Y42_N12
ix35336z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx35336z2 = (!scancode_int(3) & (!scancode_int(4) & (scancode_int(1) & !scancode_int(6))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => scancode_int(3),
	datab => scancode_int(4),
	datac => scancode_int(1),
	datad => scancode_int(6),
	combout => nx35336z2);

-- Location: LCCOMB_X114_Y42_N16
ix35336z49272 : cycloneive_lcell_comb
-- Equation(s):
-- nx35336z4 = (!scancode_int(1) & scancode_int(4))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => scancode_int(1),
	datac => scancode_int(4),
	combout => nx35336z4);

-- Location: LCCOMB_X114_Y42_N30
ix35336z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx35336z3 = (!scancode_int(3) & (scancode_int(4) & scancode_int(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => scancode_int(3),
	datac => scancode_int(4),
	datad => scancode_int(5),
	combout => nx35336z3);

-- Location: LCCOMB_X114_Y42_N26
ix35336z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx35336z1 = (nx35336z2) # ((nx35336z4) # ((nx35336z3) # (nx46816z19)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx35336z2,
	datab => nx35336z4,
	datac => nx35336z3,
	datad => nx46816z19,
	combout => nx35336z1);

-- Location: FF_X114_Y42_N27
\reg_volume_setting_1_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \fpga_clk_int~clkctrl_outclk\,
	d => nx35336z1,
	clrn => \ALT_INV_reset_int~clkctrl_outclk\,
	ena => nx33342z3,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_volume_setting_1_~q\);

-- Location: LCCOMB_X114_Y42_N20
ix36333z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx36333z2 = (scancode_int(5) & (((scancode_int(3) & !scancode_int(1))) # (!scancode_int(4)))) # (!scancode_int(5) & (!scancode_int(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011101101010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => scancode_int(3),
	datab => scancode_int(4),
	datac => scancode_int(1),
	datad => scancode_int(5),
	combout => nx36333z2);

-- Location: LCCOMB_X114_Y42_N6
ix36333z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx36333z1 = (nx36333z2 & ((scancode_int(1)) # ((scancode_int(4) & !scancode_int(6)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100011001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => scancode_int(1),
	datab => nx36333z2,
	datac => scancode_int(4),
	datad => scancode_int(6),
	combout => nx36333z1);

-- Location: FF_X114_Y42_N7
\reg_volume_setting_0_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \fpga_clk_int~clkctrl_outclk\,
	d => nx36333z1,
	clrn => \ALT_INV_reset_int~clkctrl_outclk\,
	ena => nx33342z3,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_volume_setting_0_~q\);

ww_filter_enable_setting <= \filter_enable_setting_obuf~o\;

ww_frequency_setting(0) <= \frequency_setting_obuf_0_~o\;

ww_frequency_setting(1) <= \frequency_setting_obuf_1_~o\;

ww_frequency_setting(2) <= \frequency_setting_obuf_2_~o\;

ww_frequency_setting(3) <= \frequency_setting_obuf_3_~o\;

ww_frequency_setting(4) <= \frequency_setting_obuf_4_~o\;

ww_frequency_setting(5) <= \frequency_setting_obuf_5_~o\;

ww_frequency_setting(6) <= \frequency_setting_obuf_6_~o\;

ww_frequency_setting(7) <= \frequency_setting_obuf_7_~o\;

ww_frequency_setting(8) <= \frequency_setting_obuf_8_~o\;

ww_frequency_setting(9) <= \frequency_setting_obuf_9_~o\;

ww_frequency_setting(10) <= \frequency_setting_obuf_10_~o\;

ww_frequency_setting(11) <= \frequency_setting_obuf_11_~o\;

ww_frequency_setting(12) <= \frequency_setting_obuf_12_~o\;

ww_frequency_setting(13) <= \frequency_setting_obuf_13_~o\;

ww_frequency_setting(14) <= \frequency_setting_obuf_14_~o\;

ww_frequency_setting(15) <= \frequency_setting_obuf_15_~o\;

ww_peak_average_enable_setting <= \peak_average_enable_setting_obuf~o\;

ww_volume_setting(0) <= \volume_setting_obuf_0_~o\;

ww_volume_setting(1) <= \volume_setting_obuf_1_~o\;

ww_volume_setting(2) <= \volume_setting_obuf_2_~o\;

ww_volume_setting(3) <= \volume_setting_obuf_3_~o\;
END structure;


