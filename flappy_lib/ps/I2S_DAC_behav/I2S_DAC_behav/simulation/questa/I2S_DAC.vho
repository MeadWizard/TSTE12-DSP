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

-- DATE "12/07/2026 17:40:50"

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

ENTITY 	I2S_DAC IS
    PORT (
	DACLRC : IN std_logic;
	DAC_amplitude : IN std_logic_vector(19 DOWNTO 0);
	DAC_channel : IN std_logic;
	bclk_pulse : IN std_logic;
	bclk_pulse_fall : IN std_logic;
	pll_clk : IN std_logic;
	reset_n : IN std_logic;
	DACDAT : OUT std_logic
	);
END I2S_DAC;

-- Design Ports Information
-- bclk_pulse	=>  Location: PIN_E15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- DACDAT	=>  Location: PIN_Y12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- DACLRC	=>  Location: PIN_AB12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- DAC_amplitude[19]	=>  Location: PIN_AA12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- DAC_amplitude[18]	=>  Location: PIN_AC14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- DAC_amplitude[17]	=>  Location: PIN_AD14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- DAC_amplitude[16]	=>  Location: PIN_Y14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- DAC_amplitude[15]	=>  Location: PIN_AD11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- DAC_amplitude[14]	=>  Location: PIN_AG12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- DAC_amplitude[13]	=>  Location: PIN_AE14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- DAC_amplitude[12]	=>  Location: PIN_AH12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- DAC_amplitude[11]	=>  Location: PIN_AA14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- DAC_amplitude[10]	=>  Location: PIN_Y13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- DAC_amplitude[9]	=>  Location: PIN_AB14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- DAC_amplitude[8]	=>  Location: PIN_Y15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- DAC_amplitude[7]	=>  Location: PIN_AA13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- DAC_amplitude[6]	=>  Location: PIN_AD12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- DAC_amplitude[5]	=>  Location: PIN_AG11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- DAC_amplitude[4]	=>  Location: PIN_AE13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- DAC_amplitude[3]	=>  Location: PIN_AB13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- DAC_amplitude[2]	=>  Location: PIN_AH11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- DAC_amplitude[1]	=>  Location: PIN_AC12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- DAC_amplitude[0]	=>  Location: PIN_AF13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- DAC_channel	=>  Location: PIN_AC11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- bclk_pulse_fall	=>  Location: PIN_AF14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- pll_clk	=>  Location: PIN_J1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- reset_n	=>  Location: PIN_Y2,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF I2S_DAC IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_DACLRC : std_logic;
SIGNAL ww_DAC_amplitude : std_logic_vector(19 DOWNTO 0);
SIGNAL ww_DAC_channel : std_logic;
SIGNAL ww_bclk_pulse : std_logic;
SIGNAL ww_bclk_pulse_fall : std_logic;
SIGNAL ww_pll_clk : std_logic;
SIGNAL ww_reset_n : std_logic;
SIGNAL ww_DACDAT : std_logic;
SIGNAL \reset_n_int~clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \pll_clk_int~clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \bclk_pulse~input_o\ : std_logic;
SIGNAL \DACDAT_obuf~o\ : std_logic;
SIGNAL pll_clk_int : std_logic;
SIGNAL \pll_clk_int~clkctrl_outclk\ : std_logic;
SIGNAL DACLRC_int : std_logic;
SIGNAL bclk_pulse_fall_int : std_logic;
SIGNAL nx15881z1 : std_logic;
SIGNAL reset_n_int : std_logic;
SIGNAL \reset_n_int~clkctrl_outclk\ : std_logic;
SIGNAL \reg_DACLRC_old_bit_counter~q\ : std_logic;
SIGNAL nx32210z1 : std_logic;
SIGNAL nx34204z2 : std_logic;
SIGNAL nx34204z1 : std_logic;
SIGNAL \reg_counter_2_~q\ : std_logic;
SIGNAL nx35201z1 : std_logic;
SIGNAL \reg_counter_3_~q\ : std_logic;
SIGNAL nx32210z3 : std_logic;
SIGNAL nx32210z2 : std_logic;
SIGNAL \reg_counter_0_~q\ : std_logic;
SIGNAL nx33207z1 : std_logic;
SIGNAL \reg_counter_1_~q\ : std_logic;
SIGNAL nx35201z2 : std_logic;
SIGNAL \a_2_\ : std_logic;
SIGNAL \a_3_\ : std_logic;
SIGNAL \a_4_\ : std_logic;
SIGNAL nx36198z1 : std_logic;
SIGNAL \reg_counter_4_~q\ : std_logic;
SIGNAL DAC_channel_int : std_logic;
SIGNAL \reg_DAC_channel_old~q\ : std_logic;
SIGNAL nx48422z1 : std_logic;
SIGNAL \reg_reg_left_15_~q\ : std_logic;
SIGNAL nx46211z1 : std_logic;
SIGNAL \reg_reg_right_15_~q\ : std_logic;
SIGNAL \reg_DACLRC_old~q\ : std_logic;
SIGNAL nx27205z1 : std_logic;
SIGNAL \reg_output_15_~q\ : std_logic;
SIGNAL \reg_reg_left_13_~feeder_combout\ : std_logic;
SIGNAL \reg_reg_left_13_~q\ : std_logic;
SIGNAL \reg_reg_right_13_~q\ : std_logic;
SIGNAL \reg_output_13_~q\ : std_logic;
SIGNAL \reg_reg_right_12_~q\ : std_logic;
SIGNAL \reg_reg_left_12_~q\ : std_logic;
SIGNAL \reg_output_12_~q\ : std_logic;
SIGNAL nx26776z12 : std_logic;
SIGNAL \reg_reg_right_14_~feeder_combout\ : std_logic;
SIGNAL \reg_reg_right_14_~q\ : std_logic;
SIGNAL \reg_reg_left_14_~feeder_combout\ : std_logic;
SIGNAL \reg_reg_left_14_~q\ : std_logic;
SIGNAL \reg_output_14_~q\ : std_logic;
SIGNAL nx26776z11 : std_logic;
SIGNAL \reg_reg_left_2_~feeder_combout\ : std_logic;
SIGNAL \reg_reg_left_2_~q\ : std_logic;
SIGNAL \reg_reg_right_2_~feeder_combout\ : std_logic;
SIGNAL \reg_reg_right_2_~q\ : std_logic;
SIGNAL \reg_output_2_~q\ : std_logic;
SIGNAL \reg_reg_left_3_~feeder_combout\ : std_logic;
SIGNAL \reg_reg_left_3_~q\ : std_logic;
SIGNAL \reg_reg_right_3_~feeder_combout\ : std_logic;
SIGNAL \reg_reg_right_3_~q\ : std_logic;
SIGNAL \reg_output_3_~q\ : std_logic;
SIGNAL \reg_reg_right_0_~q\ : std_logic;
SIGNAL \reg_reg_left_0_~q\ : std_logic;
SIGNAL \reg_output_0_~q\ : std_logic;
SIGNAL \reg_reg_right_1_~q\ : std_logic;
SIGNAL \reg_reg_left_1_~feeder_combout\ : std_logic;
SIGNAL \reg_reg_left_1_~q\ : std_logic;
SIGNAL \reg_output_1_~q\ : std_logic;
SIGNAL nx26776z5 : std_logic;
SIGNAL nx26776z4 : std_logic;
SIGNAL \reg_reg_right_7_~feeder_combout\ : std_logic;
SIGNAL \reg_reg_right_7_~q\ : std_logic;
SIGNAL \reg_reg_left_7_~feeder_combout\ : std_logic;
SIGNAL \reg_reg_left_7_~q\ : std_logic;
SIGNAL \reg_output_7_~q\ : std_logic;
SIGNAL \reg_reg_left_6_~q\ : std_logic;
SIGNAL \reg_reg_right_6_~q\ : std_logic;
SIGNAL \reg_output_6_~q\ : std_logic;
SIGNAL \reg_reg_right_4_~q\ : std_logic;
SIGNAL \reg_reg_left_4_~q\ : std_logic;
SIGNAL \reg_output_4_~q\ : std_logic;
SIGNAL \reg_reg_right_5_~q\ : std_logic;
SIGNAL \reg_reg_left_5_~feeder_combout\ : std_logic;
SIGNAL \reg_reg_left_5_~q\ : std_logic;
SIGNAL \reg_output_5_~q\ : std_logic;
SIGNAL nx26776z8 : std_logic;
SIGNAL nx26776z7 : std_logic;
SIGNAL nx26776z3 : std_logic;
SIGNAL \reg_reg_left_9_~q\ : std_logic;
SIGNAL \reg_reg_right_9_~q\ : std_logic;
SIGNAL \reg_output_9_~q\ : std_logic;
SIGNAL \reg_reg_left_8_~feeder_combout\ : std_logic;
SIGNAL \reg_reg_left_8_~q\ : std_logic;
SIGNAL \reg_reg_right_8_~feeder_combout\ : std_logic;
SIGNAL \reg_reg_right_8_~q\ : std_logic;
SIGNAL \reg_output_8_~q\ : std_logic;
SIGNAL nx26776z10 : std_logic;
SIGNAL \reg_reg_left_11_~feeder_combout\ : std_logic;
SIGNAL \reg_reg_left_11_~q\ : std_logic;
SIGNAL \reg_reg_right_11_~feeder_combout\ : std_logic;
SIGNAL \reg_reg_right_11_~q\ : std_logic;
SIGNAL \reg_output_11_~q\ : std_logic;
SIGNAL \reg_reg_left_10_~feeder_combout\ : std_logic;
SIGNAL \reg_reg_left_10_~q\ : std_logic;
SIGNAL \reg_reg_right_10_~feeder_combout\ : std_logic;
SIGNAL \reg_reg_right_10_~q\ : std_logic;
SIGNAL \reg_output_10_~q\ : std_logic;
SIGNAL nx26776z9 : std_logic;
SIGNAL nx26776z2 : std_logic;
SIGNAL \reg_reg_right_16_~feeder_combout\ : std_logic;
SIGNAL \reg_reg_right_16_~q\ : std_logic;
SIGNAL \reg_reg_left_16_~feeder_combout\ : std_logic;
SIGNAL \reg_reg_left_16_~q\ : std_logic;
SIGNAL \reg_output_16_~q\ : std_logic;
SIGNAL \reg_reg_right_17_~q\ : std_logic;
SIGNAL \reg_reg_left_17_~q\ : std_logic;
SIGNAL \reg_output_17_~q\ : std_logic;
SIGNAL nx26776z15 : std_logic;
SIGNAL \reg_reg_left_19_~feeder_combout\ : std_logic;
SIGNAL \reg_reg_left_19_~q\ : std_logic;
SIGNAL \reg_reg_right_19_~feeder_combout\ : std_logic;
SIGNAL \reg_reg_right_19_~q\ : std_logic;
SIGNAL \reg_output_19_~q\ : std_logic;
SIGNAL \reg_reg_left_18_~feeder_combout\ : std_logic;
SIGNAL \reg_reg_left_18_~q\ : std_logic;
SIGNAL \reg_reg_right_18_~feeder_combout\ : std_logic;
SIGNAL \reg_reg_right_18_~q\ : std_logic;
SIGNAL \reg_output_18_~q\ : std_logic;
SIGNAL nx26776z14 : std_logic;
SIGNAL nx26776z13 : std_logic;
SIGNAL output_bit_9n1s1 : std_logic;
SIGNAL nx26776z1 : std_logic;
SIGNAL \reg_output_bit~q\ : std_logic;
SIGNAL output_6n1ss1 : std_logic_vector(19 DOWNTO 0);
SIGNAL DAC_amplitude_int : std_logic_vector(19 DOWNTO 0);

COMPONENT hard_block
    PORT (
	devoe : IN std_logic;
	devclrn : IN std_logic;
	devpor : IN std_logic);
END COMPONENT;

BEGIN

ww_DACLRC <= DACLRC;
ww_DAC_amplitude <= DAC_amplitude;
ww_DAC_channel <= DAC_channel;
ww_bclk_pulse <= bclk_pulse;
ww_bclk_pulse_fall <= bclk_pulse_fall;
ww_pll_clk <= pll_clk;
ww_reset_n <= reset_n;
DACDAT <= ww_DACDAT;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\reset_n_int~clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & reset_n_int);

\pll_clk_int~clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & pll_clk_int);
auto_generated_inst : hard_block
PORT MAP (
	devoe => ww_devoe,
	devclrn => ww_devclrn,
	devpor => ww_devpor);

-- Location: IOOBUF_X52_Y0_N23
DACDAT_obuf : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \reg_output_bit~q\,
	devoe => ww_devoe,
	o => \DACDAT_obuf~o\);

-- Location: IOIBUF_X0_Y36_N8
pll_clk_ibuf : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_pll_clk,
	o => pll_clk_int);

-- Location: CLKCTRL_G2
\pll_clk_int~clkctrl\ : cycloneive_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \pll_clk_int~clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \pll_clk_int~clkctrl_outclk\);

-- Location: IOIBUF_X45_Y0_N15
DACLRC_ibuf : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_DACLRC,
	o => DACLRC_int);

-- Location: IOIBUF_X49_Y0_N15
bclk_pulse_fall_ibuf : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_bclk_pulse_fall,
	o => bclk_pulse_fall_int);

-- Location: LCCOMB_X49_Y4_N22
ix15881z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx15881z1 = (bclk_pulse_fall_int & (DACLRC_int)) # (!bclk_pulse_fall_int & ((\reg_DACLRC_old_bit_counter~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => DACLRC_int,
	datac => \reg_DACLRC_old_bit_counter~q\,
	datad => bclk_pulse_fall_int,
	combout => nx15881z1);

-- Location: IOIBUF_X0_Y36_N15
reset_n_ibuf : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_reset_n,
	o => reset_n_int);

-- Location: CLKCTRL_G4
\reset_n_int~clkctrl\ : cycloneive_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \reset_n_int~clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \reset_n_int~clkctrl_outclk\);

-- Location: FF_X49_Y4_N23
reg_DACLRC_old_bit_counter : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	d => nx15881z1,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_DACLRC_old_bit_counter~q\);

-- Location: LCCOMB_X48_Y4_N20
ix32210z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx32210z1 = (!\reg_counter_0_~q\ & (DACLRC_int $ (!\reg_DACLRC_old_bit_counter~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => DACLRC_int,
	datac => \reg_counter_0_~q\,
	datad => \reg_DACLRC_old_bit_counter~q\,
	combout => nx32210z1);

-- Location: LCCOMB_X49_Y4_N24
ix34204z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx34204z2 = DACLRC_int $ (!\reg_DACLRC_old_bit_counter~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => DACLRC_int,
	datad => \reg_DACLRC_old_bit_counter~q\,
	combout => nx34204z2);

-- Location: LCCOMB_X49_Y4_N4
ix34204z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx34204z1 = (nx34204z2 & (\reg_counter_2_~q\ $ (((\reg_counter_0_~q\ & \reg_counter_1_~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_counter_0_~q\,
	datab => \reg_counter_1_~q\,
	datac => \reg_counter_2_~q\,
	datad => nx34204z2,
	combout => nx34204z1);

-- Location: FF_X49_Y4_N5
\reg_counter_2_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	d => nx34204z1,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => nx32210z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_counter_2_~q\);

-- Location: LCCOMB_X49_Y4_N6
ix35201z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx35201z1 = (nx34204z2 & (\reg_counter_3_~q\ $ (((!nx35201z2 & !\reg_counter_2_~q\))))) # (!nx34204z2 & (!nx35201z2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000101010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx35201z2,
	datab => \reg_counter_2_~q\,
	datac => \reg_counter_3_~q\,
	datad => nx34204z2,
	combout => nx35201z1);

-- Location: FF_X49_Y4_N7
\reg_counter_3_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	d => nx35201z1,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => nx32210z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_counter_3_~q\);

-- Location: LCCOMB_X49_Y4_N30
ix32210z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx32210z3 = (\reg_counter_3_~q\) # (((\reg_counter_2_~q\) # (!\reg_counter_0_~q\)) # (!\reg_counter_1_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_counter_3_~q\,
	datab => \reg_counter_1_~q\,
	datac => \reg_counter_2_~q\,
	datad => \reg_counter_0_~q\,
	combout => nx32210z3);

-- Location: LCCOMB_X49_Y4_N18
ix32210z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx32210z2 = (bclk_pulse_fall_int & (((nx32210z3) # (!nx34204z2)) # (!\reg_counter_4_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010001010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => bclk_pulse_fall_int,
	datab => \reg_counter_4_~q\,
	datac => nx32210z3,
	datad => nx34204z2,
	combout => nx32210z2);

-- Location: FF_X48_Y4_N21
\reg_counter_0_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	d => nx32210z1,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => nx32210z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_counter_0_~q\);

-- Location: LCCOMB_X48_Y4_N6
ix33207z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx33207z1 = (DACLRC_int & (\reg_DACLRC_old_bit_counter~q\ & (\reg_counter_0_~q\ $ (\reg_counter_1_~q\)))) # (!DACLRC_int & (!\reg_DACLRC_old_bit_counter~q\ & (\reg_counter_0_~q\ $ (\reg_counter_1_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010100000010100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => DACLRC_int,
	datab => \reg_counter_0_~q\,
	datac => \reg_counter_1_~q\,
	datad => \reg_DACLRC_old_bit_counter~q\,
	combout => nx33207z1);

-- Location: FF_X48_Y4_N7
\reg_counter_1_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	d => nx33207z1,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => nx32210z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_counter_1_~q\);

-- Location: LCCOMB_X48_Y4_N12
ix35201z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx35201z2 = ((DACLRC_int $ (\reg_DACLRC_old_bit_counter~q\)) # (!\reg_counter_0_~q\)) # (!\reg_counter_1_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111111110111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_counter_1_~q\,
	datab => \reg_counter_0_~q\,
	datac => DACLRC_int,
	datad => \reg_DACLRC_old_bit_counter~q\,
	combout => nx35201z2);

-- Location: LCCOMB_X49_Y4_N2
ix36198z49271 : cycloneive_lcell_comb
-- Equation(s):
-- \a_2_\ = (\reg_counter_2_~q\ & (DACLRC_int $ (!\reg_DACLRC_old_bit_counter~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \reg_counter_2_~q\,
	datac => DACLRC_int,
	datad => \reg_DACLRC_old_bit_counter~q\,
	combout => \a_2_\);

-- Location: LCCOMB_X50_Y4_N12
ix36198z49272 : cycloneive_lcell_comb
-- Equation(s):
-- \a_3_\ = (\reg_counter_3_~q\ & (DACLRC_int $ (!\reg_DACLRC_old_bit_counter~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001000010010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => DACLRC_int,
	datab => \reg_DACLRC_old_bit_counter~q\,
	datac => \reg_counter_3_~q\,
	combout => \a_3_\);

-- Location: LCCOMB_X49_Y4_N0
ix36198z49270 : cycloneive_lcell_comb
-- Equation(s):
-- \a_4_\ = (DACLRC_int $ (\reg_DACLRC_old_bit_counter~q\)) # (!\reg_counter_4_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111111110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \reg_counter_4_~q\,
	datac => DACLRC_int,
	datad => \reg_DACLRC_old_bit_counter~q\,
	combout => \a_4_\);

-- Location: LCCOMB_X49_Y4_N20
ix36198z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx36198z1 = \a_4_\ $ (((nx35201z2) # ((\a_2_\) # (\a_3_\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx35201z2,
	datab => \a_2_\,
	datac => \a_3_\,
	datad => \a_4_\,
	combout => nx36198z1);

-- Location: FF_X49_Y4_N21
\reg_counter_4_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	d => nx36198z1,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => nx32210z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_counter_4_~q\);

-- Location: IOIBUF_X49_Y0_N1
\DAC_amplitude_ibuf_15_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_DAC_amplitude(15),
	o => DAC_amplitude_int(15));

-- Location: IOIBUF_X49_Y0_N8
DAC_channel_ibuf : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_DAC_channel,
	o => DAC_channel_int);

-- Location: FF_X48_Y3_N19
reg_DAC_channel_old : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	asdata => DAC_channel_int,
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_DAC_channel_old~q\);

-- Location: LCCOMB_X48_Y3_N18
ix48422z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx48422z1 = (!DAC_channel_int & \reg_DAC_channel_old~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => DAC_channel_int,
	datac => \reg_DAC_channel_old~q\,
	combout => nx48422z1);

-- Location: FF_X49_Y3_N27
\reg_reg_left_15_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	asdata => DAC_amplitude_int(15),
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	ena => nx48422z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_reg_left_15_~q\);

-- Location: LCCOMB_X48_Y3_N0
ix46211z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx46211z1 = (!\reg_DAC_channel_old~q\ & DAC_channel_int)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \reg_DAC_channel_old~q\,
	datac => DAC_channel_int,
	combout => nx46211z1);

-- Location: FF_X50_Y3_N17
\reg_reg_right_15_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	asdata => DAC_amplitude_int(15),
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	ena => nx46211z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_reg_right_15_~q\);

-- Location: LCCOMB_X49_Y3_N6
ix34043z49269 : cycloneive_lcell_comb
-- Equation(s):
-- output_6n1ss1(15) = (DACLRC_int & ((\reg_reg_right_15_~q\))) # (!DACLRC_int & (\reg_reg_left_15_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => DACLRC_int,
	datac => \reg_reg_left_15_~q\,
	datad => \reg_reg_right_15_~q\,
	combout => output_6n1ss1(15));

-- Location: FF_X50_Y4_N27
reg_DACLRC_old : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	asdata => DACLRC_int,
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_DACLRC_old~q\);

-- Location: LCCOMB_X50_Y4_N26
ix27205z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx27205z1 = DACLRC_int $ (\reg_DACLRC_old~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => DACLRC_int,
	datac => \reg_DACLRC_old~q\,
	combout => nx27205z1);

-- Location: FF_X49_Y3_N7
\reg_output_15_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	d => output_6n1ss1(15),
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => nx27205z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_output_15_~q\);

-- Location: IOIBUF_X49_Y0_N22
\DAC_amplitude_ibuf_13_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_DAC_amplitude(13),
	o => DAC_amplitude_int(13));

-- Location: LCCOMB_X49_Y3_N0
\reg_reg_left_13_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \reg_reg_left_13_~feeder_combout\ = DAC_amplitude_int(13)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => DAC_amplitude_int(13),
	combout => \reg_reg_left_13_~feeder_combout\);

-- Location: FF_X49_Y3_N1
\reg_reg_left_13_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	d => \reg_reg_left_13_~feeder_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => nx48422z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_reg_left_13_~q\);

-- Location: FF_X48_Y3_N13
\reg_reg_right_13_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	asdata => DAC_amplitude_int(13),
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	ena => nx46211z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_reg_right_13_~q\);

-- Location: LCCOMB_X49_Y3_N10
ix36037z49269 : cycloneive_lcell_comb
-- Equation(s):
-- output_6n1ss1(13) = (DACLRC_int & ((\reg_reg_right_13_~q\))) # (!DACLRC_int & (\reg_reg_left_13_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => DACLRC_int,
	datab => \reg_reg_left_13_~q\,
	datad => \reg_reg_right_13_~q\,
	combout => output_6n1ss1(13));

-- Location: FF_X49_Y3_N11
\reg_output_13_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	d => output_6n1ss1(13),
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => nx27205z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_output_13_~q\);

-- Location: IOIBUF_X54_Y0_N1
\DAC_amplitude_ibuf_12_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_DAC_amplitude(12),
	o => DAC_amplitude_int(12));

-- Location: FF_X50_Y3_N9
\reg_reg_right_12_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	asdata => DAC_amplitude_int(12),
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	ena => nx46211z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_reg_right_12_~q\);

-- Location: FF_X50_Y3_N11
\reg_reg_left_12_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	asdata => DAC_amplitude_int(12),
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	ena => nx48422z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_reg_left_12_~q\);

-- Location: LCCOMB_X49_Y3_N24
ix37034z49269 : cycloneive_lcell_comb
-- Equation(s):
-- output_6n1ss1(12) = (DACLRC_int & (\reg_reg_right_12_~q\)) # (!DACLRC_int & ((\reg_reg_left_12_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100011011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => DACLRC_int,
	datab => \reg_reg_right_12_~q\,
	datac => \reg_reg_left_12_~q\,
	combout => output_6n1ss1(12));

-- Location: FF_X49_Y3_N25
\reg_output_12_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	d => output_6n1ss1(12),
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => nx27205z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_output_12_~q\);

-- Location: LCCOMB_X49_Y3_N16
ix26776z49280 : cycloneive_lcell_comb
-- Equation(s):
-- nx26776z12 = (\reg_counter_0_~q\ & (((\reg_counter_1_~q\ & \reg_output_12_~q\)))) # (!\reg_counter_0_~q\ & ((\reg_output_13_~q\) # ((!\reg_counter_1_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001100100011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_output_13_~q\,
	datab => \reg_counter_0_~q\,
	datac => \reg_counter_1_~q\,
	datad => \reg_output_12_~q\,
	combout => nx26776z12);

-- Location: IOIBUF_X54_Y0_N8
\DAC_amplitude_ibuf_14_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_DAC_amplitude(14),
	o => DAC_amplitude_int(14));

-- Location: LCCOMB_X50_Y3_N12
\reg_reg_right_14_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \reg_reg_right_14_~feeder_combout\ = DAC_amplitude_int(14)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => DAC_amplitude_int(14),
	combout => \reg_reg_right_14_~feeder_combout\);

-- Location: FF_X50_Y3_N13
\reg_reg_right_14_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	d => \reg_reg_right_14_~feeder_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => nx46211z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_reg_right_14_~q\);

-- Location: LCCOMB_X50_Y3_N14
\reg_reg_left_14_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \reg_reg_left_14_~feeder_combout\ = DAC_amplitude_int(14)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => DAC_amplitude_int(14),
	combout => \reg_reg_left_14_~feeder_combout\);

-- Location: FF_X50_Y3_N15
\reg_reg_left_14_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	d => \reg_reg_left_14_~feeder_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => nx48422z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_reg_left_14_~q\);

-- Location: LCCOMB_X49_Y3_N28
ix35040z49269 : cycloneive_lcell_comb
-- Equation(s):
-- output_6n1ss1(14) = (DACLRC_int & (\reg_reg_right_14_~q\)) # (!DACLRC_int & ((\reg_reg_left_14_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100011011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => DACLRC_int,
	datab => \reg_reg_right_14_~q\,
	datac => \reg_reg_left_14_~q\,
	combout => output_6n1ss1(14));

-- Location: FF_X49_Y3_N29
\reg_output_14_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	d => output_6n1ss1(14),
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => nx27205z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_output_14_~q\);

-- Location: LCCOMB_X49_Y3_N2
ix26776z49279 : cycloneive_lcell_comb
-- Equation(s):
-- nx26776z11 = (nx26776z12 & ((\reg_output_15_~q\) # ((\reg_counter_1_~q\)))) # (!nx26776z12 & (((!\reg_counter_1_~q\ & \reg_output_14_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100101111001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_output_15_~q\,
	datab => nx26776z12,
	datac => \reg_counter_1_~q\,
	datad => \reg_output_14_~q\,
	combout => nx26776z11);

-- Location: IOIBUF_X40_Y0_N15
\DAC_amplitude_ibuf_2_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_DAC_amplitude(2),
	o => DAC_amplitude_int(2));

-- Location: LCCOMB_X47_Y4_N28
\reg_reg_left_2_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \reg_reg_left_2_~feeder_combout\ = DAC_amplitude_int(2)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => DAC_amplitude_int(2),
	combout => \reg_reg_left_2_~feeder_combout\);

-- Location: FF_X47_Y4_N29
\reg_reg_left_2_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	d => \reg_reg_left_2_~feeder_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => nx48422z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_reg_left_2_~q\);

-- Location: LCCOMB_X47_Y4_N2
\reg_reg_right_2_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \reg_reg_right_2_~feeder_combout\ = DAC_amplitude_int(2)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => DAC_amplitude_int(2),
	combout => \reg_reg_right_2_~feeder_combout\);

-- Location: FF_X47_Y4_N3
\reg_reg_right_2_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	d => \reg_reg_right_2_~feeder_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => nx46211z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_reg_right_2_~q\);

-- Location: LCCOMB_X48_Y4_N16
ix25211z49269 : cycloneive_lcell_comb
-- Equation(s):
-- output_6n1ss1(2) = (DACLRC_int & ((\reg_reg_right_2_~q\))) # (!DACLRC_int & (\reg_reg_left_2_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \reg_reg_left_2_~q\,
	datac => DACLRC_int,
	datad => \reg_reg_right_2_~q\,
	combout => output_6n1ss1(2));

-- Location: FF_X48_Y4_N17
\reg_output_2_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	d => output_6n1ss1(2),
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => nx27205z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_output_2_~q\);

-- Location: IOIBUF_X47_Y0_N8
\DAC_amplitude_ibuf_3_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_DAC_amplitude(3),
	o => DAC_amplitude_int(3));

-- Location: LCCOMB_X47_Y4_N24
\reg_reg_left_3_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \reg_reg_left_3_~feeder_combout\ = DAC_amplitude_int(3)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => DAC_amplitude_int(3),
	combout => \reg_reg_left_3_~feeder_combout\);

-- Location: FF_X47_Y4_N25
\reg_reg_left_3_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	d => \reg_reg_left_3_~feeder_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => nx48422z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_reg_left_3_~q\);

-- Location: LCCOMB_X47_Y4_N14
\reg_reg_right_3_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \reg_reg_right_3_~feeder_combout\ = DAC_amplitude_int(3)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => DAC_amplitude_int(3),
	combout => \reg_reg_right_3_~feeder_combout\);

-- Location: FF_X47_Y4_N15
\reg_reg_right_3_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	d => \reg_reg_right_3_~feeder_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => nx46211z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_reg_right_3_~q\);

-- Location: LCCOMB_X48_Y4_N26
ix24214z49269 : cycloneive_lcell_comb
-- Equation(s):
-- output_6n1ss1(3) = (DACLRC_int & ((\reg_reg_right_3_~q\))) # (!DACLRC_int & (\reg_reg_left_3_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \reg_reg_left_3_~q\,
	datac => DACLRC_int,
	datad => \reg_reg_right_3_~q\,
	combout => output_6n1ss1(3));

-- Location: FF_X48_Y4_N27
\reg_output_3_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	d => output_6n1ss1(3),
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => nx27205z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_output_3_~q\);

-- Location: IOIBUF_X42_Y0_N15
\DAC_amplitude_ibuf_0_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_DAC_amplitude(0),
	o => DAC_amplitude_int(0));

-- Location: FF_X47_Y4_N21
\reg_reg_right_0_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	asdata => DAC_amplitude_int(0),
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	ena => nx46211z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_reg_right_0_~q\);

-- Location: FF_X47_Y4_N31
\reg_reg_left_0_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	asdata => DAC_amplitude_int(0),
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	ena => nx48422z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_reg_left_0_~q\);

-- Location: LCCOMB_X48_Y4_N18
ix27205z49269 : cycloneive_lcell_comb
-- Equation(s):
-- output_6n1ss1(0) = (DACLRC_int & (\reg_reg_right_0_~q\)) # (!DACLRC_int & ((\reg_reg_left_0_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \reg_reg_right_0_~q\,
	datac => DACLRC_int,
	datad => \reg_reg_left_0_~q\,
	combout => output_6n1ss1(0));

-- Location: FF_X48_Y4_N19
\reg_output_0_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	d => output_6n1ss1(0),
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => nx27205z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_output_0_~q\);

-- Location: IOIBUF_X45_Y0_N22
\DAC_amplitude_ibuf_1_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_DAC_amplitude(1),
	o => DAC_amplitude_int(1));

-- Location: FF_X47_Y4_N17
\reg_reg_right_1_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	asdata => DAC_amplitude_int(1),
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	ena => nx46211z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_reg_right_1_~q\);

-- Location: LCCOMB_X47_Y4_N0
\reg_reg_left_1_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \reg_reg_left_1_~feeder_combout\ = DAC_amplitude_int(1)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => DAC_amplitude_int(1),
	combout => \reg_reg_left_1_~feeder_combout\);

-- Location: FF_X47_Y4_N1
\reg_reg_left_1_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	d => \reg_reg_left_1_~feeder_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => nx48422z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_reg_left_1_~q\);

-- Location: LCCOMB_X47_Y4_N16
ix26208z49269 : cycloneive_lcell_comb
-- Equation(s):
-- output_6n1ss1(1) = (DACLRC_int & (\reg_reg_right_1_~q\)) # (!DACLRC_int & ((\reg_reg_left_1_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => DACLRC_int,
	datac => \reg_reg_right_1_~q\,
	datad => \reg_reg_left_1_~q\,
	combout => output_6n1ss1(1));

-- Location: FF_X48_Y4_N25
\reg_output_1_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	asdata => output_6n1ss1(1),
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	ena => nx27205z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_output_1_~q\);

-- Location: LCCOMB_X48_Y4_N24
ix26776z49274 : cycloneive_lcell_comb
-- Equation(s):
-- nx26776z5 = (\reg_counter_1_~q\ & ((\reg_counter_0_~q\ & (\reg_output_0_~q\)) # (!\reg_counter_0_~q\ & ((\reg_output_1_~q\))))) # (!\reg_counter_1_~q\ & (((!\reg_counter_0_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100011110101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_counter_1_~q\,
	datab => \reg_output_0_~q\,
	datac => \reg_output_1_~q\,
	datad => \reg_counter_0_~q\,
	combout => nx26776z5);

-- Location: LCCOMB_X48_Y4_N2
ix26776z49273 : cycloneive_lcell_comb
-- Equation(s):
-- nx26776z4 = (\reg_counter_1_~q\ & (((nx26776z5)))) # (!\reg_counter_1_~q\ & ((nx26776z5 & ((\reg_output_3_~q\))) # (!nx26776z5 & (\reg_output_2_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_counter_1_~q\,
	datab => \reg_output_2_~q\,
	datac => \reg_output_3_~q\,
	datad => nx26776z5,
	combout => nx26776z4);

-- Location: IOIBUF_X52_Y0_N1
\DAC_amplitude_ibuf_7_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_DAC_amplitude(7),
	o => DAC_amplitude_int(7));

-- Location: LCCOMB_X52_Y4_N24
\reg_reg_right_7_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \reg_reg_right_7_~feeder_combout\ = DAC_amplitude_int(7)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => DAC_amplitude_int(7),
	combout => \reg_reg_right_7_~feeder_combout\);

-- Location: FF_X52_Y4_N25
\reg_reg_right_7_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	d => \reg_reg_right_7_~feeder_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => nx46211z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_reg_right_7_~q\);

-- Location: LCCOMB_X52_Y4_N26
\reg_reg_left_7_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \reg_reg_left_7_~feeder_combout\ = DAC_amplitude_int(7)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => DAC_amplitude_int(7),
	combout => \reg_reg_left_7_~feeder_combout\);

-- Location: FF_X52_Y4_N27
\reg_reg_left_7_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	d => \reg_reg_left_7_~feeder_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => nx48422z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_reg_left_7_~q\);

-- Location: LCCOMB_X48_Y4_N10
ix20226z49269 : cycloneive_lcell_comb
-- Equation(s):
-- output_6n1ss1(7) = (DACLRC_int & (\reg_reg_right_7_~q\)) # (!DACLRC_int & ((\reg_reg_left_7_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_reg_right_7_~q\,
	datac => DACLRC_int,
	datad => \reg_reg_left_7_~q\,
	combout => output_6n1ss1(7));

-- Location: FF_X48_Y4_N11
\reg_output_7_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	d => output_6n1ss1(7),
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => nx27205z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_output_7_~q\);

-- Location: IOIBUF_X47_Y0_N1
\DAC_amplitude_ibuf_6_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_DAC_amplitude(6),
	o => DAC_amplitude_int(6));

-- Location: FF_X47_Y4_N11
\reg_reg_left_6_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	asdata => DAC_amplitude_int(6),
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	ena => nx48422z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_reg_left_6_~q\);

-- Location: FF_X47_Y4_N9
\reg_reg_right_6_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	asdata => DAC_amplitude_int(6),
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	ena => nx46211z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_reg_right_6_~q\);

-- Location: LCCOMB_X48_Y4_N0
ix21223z49269 : cycloneive_lcell_comb
-- Equation(s):
-- output_6n1ss1(6) = (DACLRC_int & ((\reg_reg_right_6_~q\))) # (!DACLRC_int & (\reg_reg_left_6_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_reg_left_6_~q\,
	datac => DACLRC_int,
	datad => \reg_reg_right_6_~q\,
	combout => output_6n1ss1(6));

-- Location: FF_X48_Y4_N1
\reg_output_6_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	d => output_6n1ss1(6),
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => nx27205z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_output_6_~q\);

-- Location: IOIBUF_X42_Y0_N22
\DAC_amplitude_ibuf_4_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_DAC_amplitude(4),
	o => DAC_amplitude_int(4));

-- Location: FF_X47_Y4_N19
\reg_reg_right_4_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	asdata => DAC_amplitude_int(4),
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	ena => nx46211z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_reg_right_4_~q\);

-- Location: FF_X47_Y4_N13
\reg_reg_left_4_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	asdata => DAC_amplitude_int(4),
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	ena => nx48422z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_reg_left_4_~q\);

-- Location: LCCOMB_X48_Y4_N22
ix23217z49269 : cycloneive_lcell_comb
-- Equation(s):
-- output_6n1ss1(4) = (DACLRC_int & (\reg_reg_right_4_~q\)) # (!DACLRC_int & ((\reg_reg_left_4_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \reg_reg_right_4_~q\,
	datac => DACLRC_int,
	datad => \reg_reg_left_4_~q\,
	combout => output_6n1ss1(4));

-- Location: FF_X48_Y4_N23
\reg_output_4_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	d => output_6n1ss1(4),
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => nx27205z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_output_4_~q\);

-- Location: IOIBUF_X40_Y0_N22
\DAC_amplitude_ibuf_5_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_DAC_amplitude(5),
	o => DAC_amplitude_int(5));

-- Location: FF_X47_Y4_N27
\reg_reg_right_5_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	asdata => DAC_amplitude_int(5),
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	ena => nx46211z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_reg_right_5_~q\);

-- Location: LCCOMB_X47_Y4_N6
\reg_reg_left_5_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \reg_reg_left_5_~feeder_combout\ = DAC_amplitude_int(5)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => DAC_amplitude_int(5),
	combout => \reg_reg_left_5_~feeder_combout\);

-- Location: FF_X47_Y4_N7
\reg_reg_left_5_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	d => \reg_reg_left_5_~feeder_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => nx48422z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_reg_left_5_~q\);

-- Location: LCCOMB_X47_Y4_N26
ix22220z49269 : cycloneive_lcell_comb
-- Equation(s):
-- output_6n1ss1(5) = (DACLRC_int & (\reg_reg_right_5_~q\)) # (!DACLRC_int & ((\reg_reg_left_5_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => DACLRC_int,
	datac => \reg_reg_right_5_~q\,
	datad => \reg_reg_left_5_~q\,
	combout => output_6n1ss1(5));

-- Location: FF_X48_Y4_N5
\reg_output_5_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	asdata => output_6n1ss1(5),
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	ena => nx27205z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_output_5_~q\);

-- Location: LCCOMB_X48_Y4_N4
ix26776z49276 : cycloneive_lcell_comb
-- Equation(s):
-- nx26776z8 = (\reg_counter_0_~q\ & (\reg_output_4_~q\ & ((\reg_counter_1_~q\)))) # (!\reg_counter_0_~q\ & (((\reg_output_5_~q\) # (!\reg_counter_1_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100000110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_output_4_~q\,
	datab => \reg_counter_0_~q\,
	datac => \reg_output_5_~q\,
	datad => \reg_counter_1_~q\,
	combout => nx26776z8);

-- Location: LCCOMB_X48_Y4_N14
ix26776z49275 : cycloneive_lcell_comb
-- Equation(s):
-- nx26776z7 = (nx26776z8 & ((\reg_output_7_~q\) # ((\reg_counter_1_~q\)))) # (!nx26776z8 & (((\reg_output_6_~q\ & !\reg_counter_1_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_output_7_~q\,
	datab => \reg_output_6_~q\,
	datac => nx26776z8,
	datad => \reg_counter_1_~q\,
	combout => nx26776z7);

-- Location: LCCOMB_X49_Y4_N16
ix26776z49272 : cycloneive_lcell_comb
-- Equation(s):
-- nx26776z3 = (\reg_counter_2_~q\ & (((nx26776z7) # (\reg_counter_3_~q\)))) # (!\reg_counter_2_~q\ & (nx26776z4 & ((!\reg_counter_3_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx26776z4,
	datab => nx26776z7,
	datac => \reg_counter_2_~q\,
	datad => \reg_counter_3_~q\,
	combout => nx26776z3);

-- Location: IOIBUF_X54_Y0_N15
\DAC_amplitude_ibuf_9_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_DAC_amplitude(9),
	o => DAC_amplitude_int(9));

-- Location: FF_X50_Y3_N19
\reg_reg_left_9_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	asdata => DAC_amplitude_int(9),
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	ena => nx48422z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_reg_left_9_~q\);

-- Location: FF_X50_Y3_N25
\reg_reg_right_9_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	asdata => DAC_amplitude_int(9),
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	ena => nx46211z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_reg_right_9_~q\);

-- Location: LCCOMB_X49_Y3_N4
ix18232z49269 : cycloneive_lcell_comb
-- Equation(s):
-- output_6n1ss1(9) = (DACLRC_int & ((\reg_reg_right_9_~q\))) # (!DACLRC_int & (\reg_reg_left_9_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => DACLRC_int,
	datab => \reg_reg_left_9_~q\,
	datad => \reg_reg_right_9_~q\,
	combout => output_6n1ss1(9));

-- Location: FF_X49_Y3_N5
\reg_output_9_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	d => output_6n1ss1(9),
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => nx27205z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_output_9_~q\);

-- Location: IOIBUF_X56_Y0_N1
\DAC_amplitude_ibuf_8_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_DAC_amplitude(8),
	o => DAC_amplitude_int(8));

-- Location: LCCOMB_X52_Y4_N30
\reg_reg_left_8_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \reg_reg_left_8_~feeder_combout\ = DAC_amplitude_int(8)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => DAC_amplitude_int(8),
	combout => \reg_reg_left_8_~feeder_combout\);

-- Location: FF_X52_Y4_N31
\reg_reg_left_8_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	d => \reg_reg_left_8_~feeder_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => nx48422z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_reg_left_8_~q\);

-- Location: LCCOMB_X52_Y4_N20
\reg_reg_right_8_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \reg_reg_right_8_~feeder_combout\ = DAC_amplitude_int(8)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => DAC_amplitude_int(8),
	combout => \reg_reg_right_8_~feeder_combout\);

-- Location: FF_X52_Y4_N21
\reg_reg_right_8_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	d => \reg_reg_right_8_~feeder_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => nx46211z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_reg_right_8_~q\);

-- Location: LCCOMB_X50_Y4_N4
ix19229z49269 : cycloneive_lcell_comb
-- Equation(s):
-- output_6n1ss1(8) = (DACLRC_int & ((\reg_reg_right_8_~q\))) # (!DACLRC_int & (\reg_reg_left_8_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \reg_reg_left_8_~q\,
	datac => DACLRC_int,
	datad => \reg_reg_right_8_~q\,
	combout => output_6n1ss1(8));

-- Location: FF_X50_Y4_N5
\reg_output_8_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	d => output_6n1ss1(8),
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => nx27205z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_output_8_~q\);

-- Location: LCCOMB_X49_Y4_N10
ix26776z49278 : cycloneive_lcell_comb
-- Equation(s):
-- nx26776z10 = (\reg_counter_0_~q\ & (((\reg_counter_1_~q\ & \reg_output_8_~q\)))) # (!\reg_counter_0_~q\ & ((\reg_output_9_~q\) # ((!\reg_counter_1_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001100100011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_output_9_~q\,
	datab => \reg_counter_0_~q\,
	datac => \reg_counter_1_~q\,
	datad => \reg_output_8_~q\,
	combout => nx26776z10);

-- Location: IOIBUF_X54_Y0_N22
\DAC_amplitude_ibuf_11_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_DAC_amplitude(11),
	o => DAC_amplitude_int(11));

-- Location: LCCOMB_X50_Y3_N22
\reg_reg_left_11_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \reg_reg_left_11_~feeder_combout\ = DAC_amplitude_int(11)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => DAC_amplitude_int(11),
	combout => \reg_reg_left_11_~feeder_combout\);

-- Location: FF_X50_Y3_N23
\reg_reg_left_11_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	d => \reg_reg_left_11_~feeder_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => nx48422z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_reg_left_11_~q\);

-- Location: LCCOMB_X50_Y3_N4
\reg_reg_right_11_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \reg_reg_right_11_~feeder_combout\ = DAC_amplitude_int(11)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => DAC_amplitude_int(11),
	combout => \reg_reg_right_11_~feeder_combout\);

-- Location: FF_X50_Y3_N5
\reg_reg_right_11_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	d => \reg_reg_right_11_~feeder_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => nx46211z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_reg_right_11_~q\);

-- Location: LCCOMB_X49_Y3_N22
ix38031z49269 : cycloneive_lcell_comb
-- Equation(s):
-- output_6n1ss1(11) = (DACLRC_int & ((\reg_reg_right_11_~q\))) # (!DACLRC_int & (\reg_reg_left_11_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => DACLRC_int,
	datab => \reg_reg_left_11_~q\,
	datad => \reg_reg_right_11_~q\,
	combout => output_6n1ss1(11));

-- Location: FF_X49_Y3_N23
\reg_output_11_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	d => output_6n1ss1(11),
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => nx27205z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_output_11_~q\);

-- Location: IOIBUF_X52_Y0_N8
\DAC_amplitude_ibuf_10_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_DAC_amplitude(10),
	o => DAC_amplitude_int(10));

-- Location: LCCOMB_X52_Y4_N18
\reg_reg_left_10_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \reg_reg_left_10_~feeder_combout\ = DAC_amplitude_int(10)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => DAC_amplitude_int(10),
	combout => \reg_reg_left_10_~feeder_combout\);

-- Location: FF_X52_Y4_N19
\reg_reg_left_10_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	d => \reg_reg_left_10_~feeder_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => nx48422z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_reg_left_10_~q\);

-- Location: LCCOMB_X52_Y4_N8
\reg_reg_right_10_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \reg_reg_right_10_~feeder_combout\ = DAC_amplitude_int(10)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => DAC_amplitude_int(10),
	combout => \reg_reg_right_10_~feeder_combout\);

-- Location: FF_X52_Y4_N9
\reg_reg_right_10_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	d => \reg_reg_right_10_~feeder_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => nx46211z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_reg_right_10_~q\);

-- Location: LCCOMB_X50_Y4_N22
ix39028z49269 : cycloneive_lcell_comb
-- Equation(s):
-- output_6n1ss1(10) = (DACLRC_int & ((\reg_reg_right_10_~q\))) # (!DACLRC_int & (\reg_reg_left_10_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_reg_left_10_~q\,
	datac => DACLRC_int,
	datad => \reg_reg_right_10_~q\,
	combout => output_6n1ss1(10));

-- Location: FF_X50_Y4_N23
\reg_output_10_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	d => output_6n1ss1(10),
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => nx27205z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_output_10_~q\);

-- Location: LCCOMB_X49_Y4_N12
ix26776z49277 : cycloneive_lcell_comb
-- Equation(s):
-- nx26776z9 = (nx26776z10 & ((\reg_output_11_~q\) # ((\reg_counter_1_~q\)))) # (!nx26776z10 & (((!\reg_counter_1_~q\ & \reg_output_10_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx26776z10,
	datab => \reg_output_11_~q\,
	datac => \reg_counter_1_~q\,
	datad => \reg_output_10_~q\,
	combout => nx26776z9);

-- Location: LCCOMB_X50_Y4_N0
ix26776z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx26776z2 = (\reg_counter_3_~q\ & ((nx26776z3 & (nx26776z11)) # (!nx26776z3 & ((nx26776z9))))) # (!\reg_counter_3_~q\ & (((nx26776z3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011110010110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx26776z11,
	datab => \reg_counter_3_~q\,
	datac => nx26776z3,
	datad => nx26776z9,
	combout => nx26776z2);

-- Location: IOIBUF_X56_Y0_N8
\DAC_amplitude_ibuf_16_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_DAC_amplitude(16),
	o => DAC_amplitude_int(16));

-- Location: LCCOMB_X52_Y4_N4
\reg_reg_right_16_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \reg_reg_right_16_~feeder_combout\ = DAC_amplitude_int(16)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => DAC_amplitude_int(16),
	combout => \reg_reg_right_16_~feeder_combout\);

-- Location: FF_X52_Y4_N5
\reg_reg_right_16_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	d => \reg_reg_right_16_~feeder_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => nx46211z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_reg_right_16_~q\);

-- Location: LCCOMB_X52_Y4_N22
\reg_reg_left_16_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \reg_reg_left_16_~feeder_combout\ = DAC_amplitude_int(16)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => DAC_amplitude_int(16),
	combout => \reg_reg_left_16_~feeder_combout\);

-- Location: FF_X52_Y4_N23
\reg_reg_left_16_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	d => \reg_reg_left_16_~feeder_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => nx48422z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_reg_left_16_~q\);

-- Location: LCCOMB_X48_Y4_N28
ix33046z49269 : cycloneive_lcell_comb
-- Equation(s):
-- output_6n1ss1(16) = (DACLRC_int & (\reg_reg_right_16_~q\)) # (!DACLRC_int & ((\reg_reg_left_16_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_reg_right_16_~q\,
	datac => DACLRC_int,
	datad => \reg_reg_left_16_~q\,
	combout => output_6n1ss1(16));

-- Location: FF_X48_Y4_N29
\reg_output_16_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	d => output_6n1ss1(16),
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => nx27205z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_output_16_~q\);

-- Location: IOIBUF_X56_Y0_N15
\DAC_amplitude_ibuf_17_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_DAC_amplitude(17),
	o => DAC_amplitude_int(17));

-- Location: FF_X52_Y4_N1
\reg_reg_right_17_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	asdata => DAC_amplitude_int(17),
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	ena => nx46211z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_reg_right_17_~q\);

-- Location: FF_X52_Y4_N3
\reg_reg_left_17_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	asdata => DAC_amplitude_int(17),
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	ena => nx48422z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_reg_left_17_~q\);

-- Location: LCCOMB_X48_Y4_N30
ix32049z49269 : cycloneive_lcell_comb
-- Equation(s):
-- output_6n1ss1(17) = (DACLRC_int & (\reg_reg_right_17_~q\)) # (!DACLRC_int & ((\reg_reg_left_17_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_reg_right_17_~q\,
	datab => \reg_reg_left_17_~q\,
	datac => DACLRC_int,
	combout => output_6n1ss1(17));

-- Location: FF_X48_Y4_N31
\reg_output_17_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	d => output_6n1ss1(17),
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => nx27205z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_output_17_~q\);

-- Location: LCCOMB_X48_Y4_N8
ix26776z49283 : cycloneive_lcell_comb
-- Equation(s):
-- nx26776z15 = (\reg_counter_1_~q\ & ((\reg_counter_0_~q\ & (\reg_output_16_~q\)) # (!\reg_counter_0_~q\ & ((\reg_output_17_~q\))))) # (!\reg_counter_1_~q\ & (((!\reg_counter_0_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100011110101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_counter_1_~q\,
	datab => \reg_output_16_~q\,
	datac => \reg_output_17_~q\,
	datad => \reg_counter_0_~q\,
	combout => nx26776z15);

-- Location: IOIBUF_X52_Y0_N15
\DAC_amplitude_ibuf_19_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_DAC_amplitude(19),
	o => DAC_amplitude_int(19));

-- Location: LCCOMB_X52_Y4_N10
\reg_reg_left_19_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \reg_reg_left_19_~feeder_combout\ = DAC_amplitude_int(19)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => DAC_amplitude_int(19),
	combout => \reg_reg_left_19_~feeder_combout\);

-- Location: FF_X52_Y4_N11
\reg_reg_left_19_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	d => \reg_reg_left_19_~feeder_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => nx48422z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_reg_left_19_~q\);

-- Location: LCCOMB_X52_Y4_N16
\reg_reg_right_19_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \reg_reg_right_19_~feeder_combout\ = DAC_amplitude_int(19)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => DAC_amplitude_int(19),
	combout => \reg_reg_right_19_~feeder_combout\);

-- Location: FF_X52_Y4_N17
\reg_reg_right_19_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	d => \reg_reg_right_19_~feeder_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => nx46211z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_reg_right_19_~q\);

-- Location: LCCOMB_X50_Y4_N18
ix30055z49269 : cycloneive_lcell_comb
-- Equation(s):
-- output_6n1ss1(19) = (DACLRC_int & ((\reg_reg_right_19_~q\))) # (!DACLRC_int & (\reg_reg_left_19_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \reg_reg_left_19_~q\,
	datac => DACLRC_int,
	datad => \reg_reg_right_19_~q\,
	combout => output_6n1ss1(19));

-- Location: FF_X50_Y4_N19
\reg_output_19_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	d => output_6n1ss1(19),
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => nx27205z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_output_19_~q\);

-- Location: IOIBUF_X56_Y0_N22
\DAC_amplitude_ibuf_18_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_DAC_amplitude(18),
	o => DAC_amplitude_int(18));

-- Location: LCCOMB_X52_Y4_N14
\reg_reg_left_18_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \reg_reg_left_18_~feeder_combout\ = DAC_amplitude_int(18)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => DAC_amplitude_int(18),
	combout => \reg_reg_left_18_~feeder_combout\);

-- Location: FF_X52_Y4_N15
\reg_reg_left_18_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	d => \reg_reg_left_18_~feeder_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => nx48422z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_reg_left_18_~q\);

-- Location: LCCOMB_X52_Y4_N28
\reg_reg_right_18_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \reg_reg_right_18_~feeder_combout\ = DAC_amplitude_int(18)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => DAC_amplitude_int(18),
	combout => \reg_reg_right_18_~feeder_combout\);

-- Location: FF_X52_Y4_N29
\reg_reg_right_18_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	d => \reg_reg_right_18_~feeder_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => nx46211z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_reg_right_18_~q\);

-- Location: LCCOMB_X50_Y4_N24
ix31052z49269 : cycloneive_lcell_comb
-- Equation(s):
-- output_6n1ss1(18) = (DACLRC_int & ((\reg_reg_right_18_~q\))) # (!DACLRC_int & (\reg_reg_left_18_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_reg_left_18_~q\,
	datac => DACLRC_int,
	datad => \reg_reg_right_18_~q\,
	combout => output_6n1ss1(18));

-- Location: FF_X50_Y4_N25
\reg_output_18_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	d => output_6n1ss1(18),
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => nx27205z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_output_18_~q\);

-- Location: LCCOMB_X49_Y4_N14
ix26776z49282 : cycloneive_lcell_comb
-- Equation(s):
-- nx26776z14 = (nx26776z15 & ((\reg_output_19_~q\) # ((\reg_counter_1_~q\)))) # (!nx26776z15 & (((!\reg_counter_1_~q\ & \reg_output_18_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx26776z15,
	datab => \reg_output_19_~q\,
	datac => \reg_counter_1_~q\,
	datad => \reg_output_18_~q\,
	combout => nx26776z14);

-- Location: LCCOMB_X49_Y4_N8
ix26776z49281 : cycloneive_lcell_comb
-- Equation(s):
-- nx26776z13 = (\reg_counter_3_~q\ & (((\reg_output_19_~q\)))) # (!\reg_counter_3_~q\ & ((\reg_counter_2_~q\ & ((\reg_output_19_~q\))) # (!\reg_counter_2_~q\ & (nx26776z14))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_counter_3_~q\,
	datab => \reg_counter_2_~q\,
	datac => nx26776z14,
	datad => \reg_output_19_~q\,
	combout => nx26776z13);

-- Location: LCCOMB_X49_Y4_N26
ix26776z49270 : cycloneive_lcell_comb
-- Equation(s):
-- output_bit_9n1s1 = (\reg_counter_4_~q\ & (nx26776z2)) # (!\reg_counter_4_~q\ & ((nx26776z13)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \reg_counter_4_~q\,
	datac => nx26776z2,
	datad => nx26776z13,
	combout => output_bit_9n1s1);

-- Location: LCCOMB_X49_Y4_N28
ix26776z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx26776z1 = (bclk_pulse_fall_int & ((reset_n_int & (output_bit_9n1s1)) # (!reset_n_int & ((\reg_output_bit~q\))))) # (!bclk_pulse_fall_int & (((\reg_output_bit~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => output_bit_9n1s1,
	datab => bclk_pulse_fall_int,
	datac => \reg_output_bit~q\,
	datad => reset_n_int,
	combout => nx26776z1);

-- Location: FF_X49_Y4_N29
reg_output_bit : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \pll_clk_int~clkctrl_outclk\,
	d => nx26776z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_output_bit~q\);

-- Location: IOIBUF_X58_Y73_N8
\bclk_pulse~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_bclk_pulse,
	o => \bclk_pulse~input_o\);

ww_DACDAT <= \DACDAT_obuf~o\;
END structure;


