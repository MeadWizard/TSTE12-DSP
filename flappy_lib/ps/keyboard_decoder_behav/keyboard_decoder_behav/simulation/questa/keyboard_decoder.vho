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

-- DATE "12/01/2026 13:46:26"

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

ENTITY 	keyboard_decoder IS
    PORT (
	fpga_clk : IN std_logic;
	kb_clk : IN std_logic;
	kb_data : IN std_logic;
	reset : IN std_logic;
	scancode : OUT std_logic_vector(7 DOWNTO 0);
	scancode_enable : OUT std_logic
	);
END keyboard_decoder;

-- Design Ports Information
-- scancode[0]	=>  Location: PIN_L8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- scancode[1]	=>  Location: PIN_L6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- scancode[2]	=>  Location: PIN_K8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- scancode[3]	=>  Location: PIN_N4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- scancode[4]	=>  Location: PIN_L7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- scancode[5]	=>  Location: PIN_J6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- scancode[6]	=>  Location: PIN_M8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- scancode[7]	=>  Location: PIN_M5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- scancode_enable	=>  Location: PIN_N3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- fpga_clk	=>  Location: PIN_J1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- kb_clk	=>  Location: PIN_M7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- kb_data	=>  Location: PIN_M1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- reset	=>  Location: PIN_Y2,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF keyboard_decoder IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_fpga_clk : std_logic;
SIGNAL ww_kb_clk : std_logic;
SIGNAL ww_kb_data : std_logic;
SIGNAL ww_reset : std_logic;
SIGNAL ww_scancode : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_scancode_enable : std_logic;
SIGNAL \reset_int~clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \fpga_clk_int~clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \scancode_obuf_7_~o\ : std_logic;
SIGNAL \scancode_obuf_6_~o\ : std_logic;
SIGNAL \scancode_obuf_5_~o\ : std_logic;
SIGNAL \scancode_obuf_4_~o\ : std_logic;
SIGNAL \scancode_obuf_3_~o\ : std_logic;
SIGNAL \scancode_obuf_2_~o\ : std_logic;
SIGNAL \scancode_obuf_1_~o\ : std_logic;
SIGNAL \scancode_obuf_0_~o\ : std_logic;
SIGNAL \scancode_enable_obuf~o\ : std_logic;
SIGNAL fpga_clk_int : std_logic;
SIGNAL \fpga_clk_int~clkctrl_outclk\ : std_logic;
SIGNAL kb_data_int : std_logic;
SIGNAL \reg_KB_Data_Sync~q\ : std_logic;
SIGNAL kb_clk_int : std_logic;
SIGNAL \reg_KB_Clk_Sync~q\ : std_logic;
SIGNAL \reg_KB_Clk_Q1~q\ : std_logic;
SIGNAL \reg_KB_Clk_Q2~0_combout\ : std_logic;
SIGNAL \reg_KB_Clk_Q2~q\ : std_logic;
SIGNAL reset_int : std_logic;
SIGNAL nx63965z1 : std_logic;
SIGNAL \keyboard_decoder_sr_tap_0_keyboard_decoder_sr_tap_0_shiftregister_with_taps_1_3_1_sr_tap_0_reg_shift_data_9_~q\ : std_logic;
SIGNAL \keyboard_decoder_sr_tap_0_keyboard_decoder_sr_tap_0_shiftregister_with_taps_1_3_1_sr_tap_0_reg_shift_data_8_~feeder_combout\ : std_logic;
SIGNAL \keyboard_decoder_sr_tap_0_keyboard_decoder_sr_tap_0_shiftregister_with_taps_1_3_1_sr_tap_0_reg_shift_data_8_~q\ : std_logic;
SIGNAL \keyboard_decoder_sr_tap_0_keyboard_decoder_sr_tap_0_shiftregister_with_taps_1_3_1_sr_tap_0_reg_shift_data_7_~feeder_combout\ : std_logic;
SIGNAL \keyboard_decoder_sr_tap_0_keyboard_decoder_sr_tap_0_shiftregister_with_taps_1_3_1_sr_tap_0_reg_shift_data_7_~q\ : std_logic;
SIGNAL \reg_shift_data_6_~feeder_combout\ : std_logic;
SIGNAL \reg_shift_data_6_~q\ : std_logic;
SIGNAL \reg_shift_data_5_~feeder_combout\ : std_logic;
SIGNAL \reg_shift_data_5_~q\ : std_logic;
SIGNAL \reg_shift_data_4_~q\ : std_logic;
SIGNAL \reg_shift_data_3_~feeder_combout\ : std_logic;
SIGNAL \reg_shift_data_3_~q\ : std_logic;
SIGNAL \reg_shift_data_2_~feeder_combout\ : std_logic;
SIGNAL \reg_shift_data_2_~q\ : std_logic;
SIGNAL \reg_shift_data_1_~q\ : std_logic;
SIGNAL \reg_shift_data_0_~feeder_combout\ : std_logic;
SIGNAL \reg_shift_data_0_~q\ : std_logic;
SIGNAL \modgen_counter_counter_reg_q_0_~0_combout\ : std_logic;
SIGNAL \reset_int~clkctrl_outclk\ : std_logic;
SIGNAL nx20602z2 : std_logic;
SIGNAL \modgen_counter_counter_reg_q_0_~q\ : std_logic;
SIGNAL nx19605z1 : std_logic;
SIGNAL \modgen_counter_counter_reg_q_1_~q\ : std_logic;
SIGNAL nx17611z1 : std_logic;
SIGNAL \modgen_counter_counter_reg_q_3_~q\ : std_logic;
SIGNAL nx18608z1 : std_logic;
SIGNAL \modgen_counter_counter_reg_q_2_~q\ : std_logic;
SIGNAL nx27743z1 : std_logic;
SIGNAL \reg_scancode_enable~q\ : std_logic;
SIGNAL \ALT_INV_reset_int~clkctrl_outclk\ : std_logic;
SIGNAL ALT_INV_reset_int : std_logic;

COMPONENT hard_block
    PORT (
	devoe : IN std_logic;
	devclrn : IN std_logic;
	devpor : IN std_logic);
END COMPONENT;

BEGIN

ww_fpga_clk <= fpga_clk;
ww_kb_clk <= kb_clk;
ww_kb_data <= kb_data;
ww_reset <= reset;
scancode <= ww_scancode;
scancode_enable <= ww_scancode_enable;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\reset_int~clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & reset_int);

\fpga_clk_int~clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & fpga_clk_int);
\ALT_INV_reset_int~clkctrl_outclk\ <= NOT \reset_int~clkctrl_outclk\;
ALT_INV_reset_int <= NOT reset_int;
auto_generated_inst : hard_block
PORT MAP (
	devoe => ww_devoe,
	devclrn => ww_devclrn,
	devpor => ww_devpor);

-- Location: IOOBUF_X0_Y47_N2
\scancode_obuf_7_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \keyboard_decoder_sr_tap_0_keyboard_decoder_sr_tap_0_shiftregister_with_taps_1_3_1_sr_tap_0_reg_shift_data_7_~q\,
	devoe => ww_devoe,
	o => \scancode_obuf_7_~o\);

-- Location: IOOBUF_X0_Y45_N16
\scancode_obuf_6_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \reg_shift_data_6_~q\,
	devoe => ww_devoe,
	o => \scancode_obuf_6_~o\);

-- Location: IOOBUF_X0_Y50_N16
\scancode_obuf_5_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \reg_shift_data_5_~q\,
	devoe => ww_devoe,
	o => \scancode_obuf_5_~o\);

-- Location: IOOBUF_X0_Y47_N16
\scancode_obuf_4_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \reg_shift_data_4_~q\,
	devoe => ww_devoe,
	o => \scancode_obuf_4_~o\);

-- Location: IOOBUF_X0_Y46_N16
\scancode_obuf_3_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \reg_shift_data_3_~q\,
	devoe => ww_devoe,
	o => \scancode_obuf_3_~o\);

-- Location: IOOBUF_X0_Y48_N2
\scancode_obuf_2_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \reg_shift_data_2_~q\,
	devoe => ww_devoe,
	o => \scancode_obuf_2_~o\);

-- Location: IOOBUF_X0_Y47_N23
\scancode_obuf_1_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \reg_shift_data_1_~q\,
	devoe => ww_devoe,
	o => \scancode_obuf_1_~o\);

-- Location: IOOBUF_X0_Y48_N9
\scancode_obuf_0_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \reg_shift_data_0_~q\,
	devoe => ww_devoe,
	o => \scancode_obuf_0_~o\);

-- Location: IOOBUF_X0_Y46_N23
scancode_enable_obuf : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \reg_scancode_enable~q\,
	devoe => ww_devoe,
	o => \scancode_enable_obuf~o\);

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

-- Location: IOIBUF_X0_Y44_N22
kb_data_ibuf : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_kb_data,
	o => kb_data_int);

-- Location: FF_X1_Y47_N23
reg_KB_Data_Sync : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \fpga_clk_int~clkctrl_outclk\,
	asdata => kb_data_int,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_KB_Data_Sync~q\);

-- Location: IOIBUF_X0_Y45_N22
kb_clk_ibuf : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_kb_clk,
	o => kb_clk_int);

-- Location: FF_X1_Y47_N5
reg_KB_Clk_Sync : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \fpga_clk_int~clkctrl_outclk\,
	asdata => kb_clk_int,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_KB_Clk_Sync~q\);

-- Location: FF_X1_Y47_N25
reg_KB_Clk_Q1 : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \fpga_clk_int~clkctrl_outclk\,
	asdata => \reg_KB_Clk_Sync~q\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_KB_Clk_Q1~q\);

-- Location: LCCOMB_X1_Y47_N30
\reg_KB_Clk_Q2~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \reg_KB_Clk_Q2~0_combout\ = !\reg_KB_Clk_Q1~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \reg_KB_Clk_Q1~q\,
	combout => \reg_KB_Clk_Q2~0_combout\);

-- Location: FF_X1_Y47_N31
reg_KB_Clk_Q2 : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \fpga_clk_int~clkctrl_outclk\,
	d => \reg_KB_Clk_Q2~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_KB_Clk_Q2~q\);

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

-- Location: LCCOMB_X1_Y47_N0
ix63965z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx63965z1 = (!\reg_KB_Clk_Q2~q\ & (!\reg_KB_Clk_Q1~q\ & !reset_int))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_KB_Clk_Q2~q\,
	datab => \reg_KB_Clk_Q1~q\,
	datac => reset_int,
	combout => nx63965z1);

-- Location: FF_X1_Y47_N3
\keyboard_decoder_sr_tap_0_keyboard_decoder_sr_tap_0_shiftregister_with_taps_1_3_1_sr_tap_0_reg_shift_data_9_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \fpga_clk_int~clkctrl_outclk\,
	asdata => \reg_KB_Data_Sync~q\,
	sload => VCC,
	ena => nx63965z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \keyboard_decoder_sr_tap_0_keyboard_decoder_sr_tap_0_shiftregister_with_taps_1_3_1_sr_tap_0_reg_shift_data_9_~q\);

-- Location: LCCOMB_X1_Y47_N12
\keyboard_decoder_sr_tap_0_keyboard_decoder_sr_tap_0_shiftregister_with_taps_1_3_1_sr_tap_0_reg_shift_data_8_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \keyboard_decoder_sr_tap_0_keyboard_decoder_sr_tap_0_shiftregister_with_taps_1_3_1_sr_tap_0_reg_shift_data_8_~feeder_combout\ = \keyboard_decoder_sr_tap_0_keyboard_decoder_sr_tap_0_shiftregister_with_taps_1_3_1_sr_tap_0_reg_shift_data_9_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \keyboard_decoder_sr_tap_0_keyboard_decoder_sr_tap_0_shiftregister_with_taps_1_3_1_sr_tap_0_reg_shift_data_9_~q\,
	combout => \keyboard_decoder_sr_tap_0_keyboard_decoder_sr_tap_0_shiftregister_with_taps_1_3_1_sr_tap_0_reg_shift_data_8_~feeder_combout\);

-- Location: FF_X1_Y47_N13
\keyboard_decoder_sr_tap_0_keyboard_decoder_sr_tap_0_shiftregister_with_taps_1_3_1_sr_tap_0_reg_shift_data_8_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \fpga_clk_int~clkctrl_outclk\,
	d => \keyboard_decoder_sr_tap_0_keyboard_decoder_sr_tap_0_shiftregister_with_taps_1_3_1_sr_tap_0_reg_shift_data_8_~feeder_combout\,
	ena => nx63965z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \keyboard_decoder_sr_tap_0_keyboard_decoder_sr_tap_0_shiftregister_with_taps_1_3_1_sr_tap_0_reg_shift_data_8_~q\);

-- Location: LCCOMB_X1_Y47_N20
\keyboard_decoder_sr_tap_0_keyboard_decoder_sr_tap_0_shiftregister_with_taps_1_3_1_sr_tap_0_reg_shift_data_7_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \keyboard_decoder_sr_tap_0_keyboard_decoder_sr_tap_0_shiftregister_with_taps_1_3_1_sr_tap_0_reg_shift_data_7_~feeder_combout\ = \keyboard_decoder_sr_tap_0_keyboard_decoder_sr_tap_0_shiftregister_with_taps_1_3_1_sr_tap_0_reg_shift_data_8_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \keyboard_decoder_sr_tap_0_keyboard_decoder_sr_tap_0_shiftregister_with_taps_1_3_1_sr_tap_0_reg_shift_data_8_~q\,
	combout => \keyboard_decoder_sr_tap_0_keyboard_decoder_sr_tap_0_shiftregister_with_taps_1_3_1_sr_tap_0_reg_shift_data_7_~feeder_combout\);

-- Location: FF_X1_Y47_N21
\keyboard_decoder_sr_tap_0_keyboard_decoder_sr_tap_0_shiftregister_with_taps_1_3_1_sr_tap_0_reg_shift_data_7_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \fpga_clk_int~clkctrl_outclk\,
	d => \keyboard_decoder_sr_tap_0_keyboard_decoder_sr_tap_0_shiftregister_with_taps_1_3_1_sr_tap_0_reg_shift_data_7_~feeder_combout\,
	ena => nx63965z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \keyboard_decoder_sr_tap_0_keyboard_decoder_sr_tap_0_shiftregister_with_taps_1_3_1_sr_tap_0_reg_shift_data_7_~q\);

-- Location: LCCOMB_X1_Y47_N6
\reg_shift_data_6_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \reg_shift_data_6_~feeder_combout\ = \keyboard_decoder_sr_tap_0_keyboard_decoder_sr_tap_0_shiftregister_with_taps_1_3_1_sr_tap_0_reg_shift_data_7_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \keyboard_decoder_sr_tap_0_keyboard_decoder_sr_tap_0_shiftregister_with_taps_1_3_1_sr_tap_0_reg_shift_data_7_~q\,
	combout => \reg_shift_data_6_~feeder_combout\);

-- Location: FF_X1_Y47_N7
\reg_shift_data_6_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \fpga_clk_int~clkctrl_outclk\,
	d => \reg_shift_data_6_~feeder_combout\,
	ena => nx63965z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_shift_data_6_~q\);

-- Location: LCCOMB_X1_Y47_N8
\reg_shift_data_5_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \reg_shift_data_5_~feeder_combout\ = \reg_shift_data_6_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \reg_shift_data_6_~q\,
	combout => \reg_shift_data_5_~feeder_combout\);

-- Location: FF_X1_Y47_N9
\reg_shift_data_5_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \fpga_clk_int~clkctrl_outclk\,
	d => \reg_shift_data_5_~feeder_combout\,
	ena => nx63965z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_shift_data_5_~q\);

-- Location: FF_X1_Y47_N19
\reg_shift_data_4_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \fpga_clk_int~clkctrl_outclk\,
	asdata => \reg_shift_data_5_~q\,
	sload => VCC,
	ena => nx63965z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_shift_data_4_~q\);

-- Location: LCCOMB_X1_Y47_N28
\reg_shift_data_3_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \reg_shift_data_3_~feeder_combout\ = \reg_shift_data_4_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \reg_shift_data_4_~q\,
	combout => \reg_shift_data_3_~feeder_combout\);

-- Location: FF_X1_Y47_N29
\reg_shift_data_3_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \fpga_clk_int~clkctrl_outclk\,
	d => \reg_shift_data_3_~feeder_combout\,
	ena => nx63965z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_shift_data_3_~q\);

-- Location: LCCOMB_X1_Y47_N14
\reg_shift_data_2_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \reg_shift_data_2_~feeder_combout\ = \reg_shift_data_3_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \reg_shift_data_3_~q\,
	combout => \reg_shift_data_2_~feeder_combout\);

-- Location: FF_X1_Y47_N15
\reg_shift_data_2_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \fpga_clk_int~clkctrl_outclk\,
	d => \reg_shift_data_2_~feeder_combout\,
	ena => nx63965z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_shift_data_2_~q\);

-- Location: FF_X1_Y47_N17
\reg_shift_data_1_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \fpga_clk_int~clkctrl_outclk\,
	asdata => \reg_shift_data_2_~q\,
	sload => VCC,
	ena => nx63965z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_shift_data_1_~q\);

-- Location: LCCOMB_X1_Y47_N10
\reg_shift_data_0_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \reg_shift_data_0_~feeder_combout\ = \reg_shift_data_1_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \reg_shift_data_1_~q\,
	combout => \reg_shift_data_0_~feeder_combout\);

-- Location: FF_X1_Y47_N11
\reg_shift_data_0_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \fpga_clk_int~clkctrl_outclk\,
	d => \reg_shift_data_0_~feeder_combout\,
	ena => nx63965z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_shift_data_0_~q\);

-- Location: LCCOMB_X1_Y46_N24
\modgen_counter_counter_reg_q_0_~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \modgen_counter_counter_reg_q_0_~0_combout\ = !\modgen_counter_counter_reg_q_0_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \modgen_counter_counter_reg_q_0_~q\,
	combout => \modgen_counter_counter_reg_q_0_~0_combout\);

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

-- Location: LCCOMB_X1_Y47_N26
ix20602z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx20602z2 = (nx27743z1) # ((!\reg_KB_Clk_Q2~q\ & !\reg_KB_Clk_Q1~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010101111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx27743z1,
	datac => \reg_KB_Clk_Q2~q\,
	datad => \reg_KB_Clk_Q1~q\,
	combout => nx20602z2);

-- Location: FF_X1_Y46_N25
\modgen_counter_counter_reg_q_0_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \fpga_clk_int~clkctrl_outclk\,
	d => \modgen_counter_counter_reg_q_0_~0_combout\,
	clrn => \ALT_INV_reset_int~clkctrl_outclk\,
	ena => nx20602z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \modgen_counter_counter_reg_q_0_~q\);

-- Location: LCCOMB_X1_Y46_N10
ix19605z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx19605z1 = \modgen_counter_counter_reg_q_1_~q\ $ (\modgen_counter_counter_reg_q_0_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \modgen_counter_counter_reg_q_1_~q\,
	datad => \modgen_counter_counter_reg_q_0_~q\,
	combout => nx19605z1);

-- Location: FF_X1_Y46_N11
\modgen_counter_counter_reg_q_1_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \fpga_clk_int~clkctrl_outclk\,
	d => nx19605z1,
	clrn => \ALT_INV_reset_int~clkctrl_outclk\,
	ena => nx20602z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \modgen_counter_counter_reg_q_1_~q\);

-- Location: LCCOMB_X1_Y46_N6
ix17611z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx17611z1 = (\modgen_counter_counter_reg_q_0_~q\ & ((\modgen_counter_counter_reg_q_3_~q\ & ((!\modgen_counter_counter_reg_q_1_~q\))) # (!\modgen_counter_counter_reg_q_3_~q\ & (\modgen_counter_counter_reg_q_2_~q\ & \modgen_counter_counter_reg_q_1_~q\)))) # 
-- (!\modgen_counter_counter_reg_q_0_~q\ & (((\modgen_counter_counter_reg_q_3_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011100011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \modgen_counter_counter_reg_q_2_~q\,
	datab => \modgen_counter_counter_reg_q_0_~q\,
	datac => \modgen_counter_counter_reg_q_3_~q\,
	datad => \modgen_counter_counter_reg_q_1_~q\,
	combout => nx17611z1);

-- Location: FF_X1_Y46_N7
\modgen_counter_counter_reg_q_3_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \fpga_clk_int~clkctrl_outclk\,
	d => nx17611z1,
	clrn => \ALT_INV_reset_int~clkctrl_outclk\,
	ena => nx20602z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \modgen_counter_counter_reg_q_3_~q\);

-- Location: LCCOMB_X1_Y46_N12
ix18608z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx18608z1 = (\modgen_counter_counter_reg_q_0_~q\ & ((\modgen_counter_counter_reg_q_2_~q\ & ((!\modgen_counter_counter_reg_q_1_~q\))) # (!\modgen_counter_counter_reg_q_2_~q\ & (!\modgen_counter_counter_reg_q_3_~q\ & \modgen_counter_counter_reg_q_1_~q\)))) 
-- # (!\modgen_counter_counter_reg_q_0_~q\ & (((\modgen_counter_counter_reg_q_2_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011010011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \modgen_counter_counter_reg_q_3_~q\,
	datab => \modgen_counter_counter_reg_q_0_~q\,
	datac => \modgen_counter_counter_reg_q_2_~q\,
	datad => \modgen_counter_counter_reg_q_1_~q\,
	combout => nx18608z1);

-- Location: FF_X1_Y46_N13
\modgen_counter_counter_reg_q_2_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \fpga_clk_int~clkctrl_outclk\,
	d => nx18608z1,
	clrn => \ALT_INV_reset_int~clkctrl_outclk\,
	ena => nx20602z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \modgen_counter_counter_reg_q_2_~q\);

-- Location: LCCOMB_X1_Y46_N16
ix27743z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx27743z1 = (!\modgen_counter_counter_reg_q_2_~q\ & (\modgen_counter_counter_reg_q_0_~q\ & (\modgen_counter_counter_reg_q_3_~q\ & \modgen_counter_counter_reg_q_1_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \modgen_counter_counter_reg_q_2_~q\,
	datab => \modgen_counter_counter_reg_q_0_~q\,
	datac => \modgen_counter_counter_reg_q_3_~q\,
	datad => \modgen_counter_counter_reg_q_1_~q\,
	combout => nx27743z1);

-- Location: FF_X1_Y46_N17
reg_scancode_enable : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \fpga_clk_int~clkctrl_outclk\,
	d => nx27743z1,
	ena => ALT_INV_reset_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_scancode_enable~q\);

ww_scancode(0) <= \scancode_obuf_0_~o\;

ww_scancode(1) <= \scancode_obuf_1_~o\;

ww_scancode(2) <= \scancode_obuf_2_~o\;

ww_scancode(3) <= \scancode_obuf_3_~o\;

ww_scancode(4) <= \scancode_obuf_4_~o\;

ww_scancode(5) <= \scancode_obuf_5_~o\;

ww_scancode(6) <= \scancode_obuf_6_~o\;

ww_scancode(7) <= \scancode_obuf_7_~o\;

ww_scancode_enable <= \scancode_enable_obuf~o\;
END structure;


