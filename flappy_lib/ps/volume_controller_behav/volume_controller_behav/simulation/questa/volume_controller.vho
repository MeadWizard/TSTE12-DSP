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

-- DATE "12/01/2026 14:08:13"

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

ENTITY 	volume_controller IS
    PORT (
	ADC_amplitude_in : IN std_logic_vector(19 DOWNTO 0);
	ADC_channel_in : IN std_logic;
	clk : IN std_logic;
	reset : IN std_logic;
	settings_vector : IN std_logic_vector(3 DOWNTO 0);
	ADC_amplitude_out : OUT std_logic_vector(19 DOWNTO 0);
	ADC_channel_out : OUT std_logic;
	balance_out : OUT std_logic_vector(3 DOWNTO 0);
	volume_out : OUT std_logic_vector(3 DOWNTO 0)
	);
END volume_controller;

-- Design Ports Information
-- ADC_amplitude_out[0]	=>  Location: PIN_E17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_amplitude_out[1]	=>  Location: PIN_D12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_amplitude_out[2]	=>  Location: PIN_D13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_amplitude_out[3]	=>  Location: PIN_C18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_amplitude_out[4]	=>  Location: PIN_E15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_amplitude_out[5]	=>  Location: PIN_A17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_amplitude_out[6]	=>  Location: PIN_F15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_amplitude_out[7]	=>  Location: PIN_C12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_amplitude_out[8]	=>  Location: PIN_D16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_amplitude_out[9]	=>  Location: PIN_J15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_amplitude_out[10]	=>  Location: PIN_D15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_amplitude_out[11]	=>  Location: PIN_H16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_amplitude_out[12]	=>  Location: PIN_H15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_amplitude_out[13]	=>  Location: PIN_C15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_amplitude_out[14]	=>  Location: PIN_J16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_amplitude_out[15]	=>  Location: PIN_G15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_amplitude_out[16]	=>  Location: PIN_C16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_amplitude_out[17]	=>  Location: PIN_F17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_amplitude_out[18]	=>  Location: PIN_B17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_amplitude_out[19]	=>  Location: PIN_C13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_channel_out	=>  Location: PIN_H17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- balance_out[0]	=>  Location: PIN_E24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- balance_out[1]	=>  Location: PIN_B19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- balance_out[2]	=>  Location: PIN_D17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- balance_out[3]	=>  Location: PIN_A22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- volume_out[0]	=>  Location: PIN_G21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- volume_out[1]	=>  Location: PIN_D20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- volume_out[2]	=>  Location: PIN_A19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- volume_out[3]	=>  Location: PIN_B22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_amplitude_in[19]	=>  Location: PIN_J28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_amplitude_in[18]	=>  Location: PIN_J27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_amplitude_in[17]	=>  Location: PIN_E25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_amplitude_in[16]	=>  Location: PIN_B21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_amplitude_in[15]	=>  Location: PIN_H19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_amplitude_in[14]	=>  Location: PIN_D14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_amplitude_in[13]	=>  Location: PIN_J17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_amplitude_in[12]	=>  Location: PIN_E18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_amplitude_in[11]	=>  Location: PIN_F18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_amplitude_in[10]	=>  Location: PIN_D23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_amplitude_in[9]	=>  Location: PIN_J19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_amplitude_in[8]	=>  Location: PIN_G20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_amplitude_in[7]	=>  Location: PIN_G22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_amplitude_in[6]	=>  Location: PIN_H21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_amplitude_in[5]	=>  Location: PIN_G19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_amplitude_in[4]	=>  Location: PIN_A18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_amplitude_in[3]	=>  Location: PIN_D19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_amplitude_in[2]	=>  Location: PIN_G18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_amplitude_in[1]	=>  Location: PIN_B18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_amplitude_in[0]	=>  Location: PIN_D18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADC_channel_in	=>  Location: PIN_G16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clk	=>  Location: PIN_J1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- reset	=>  Location: PIN_Y2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- settings_vector[3]	=>  Location: PIN_C19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- settings_vector[2]	=>  Location: PIN_G17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- settings_vector[1]	=>  Location: PIN_C17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- settings_vector[0]	=>  Location: PIN_C20,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF volume_controller IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_ADC_amplitude_in : std_logic_vector(19 DOWNTO 0);
SIGNAL ww_ADC_channel_in : std_logic;
SIGNAL ww_clk : std_logic;
SIGNAL ww_reset : std_logic;
SIGNAL ww_settings_vector : std_logic_vector(3 DOWNTO 0);
SIGNAL ww_ADC_amplitude_out : std_logic_vector(19 DOWNTO 0);
SIGNAL ww_ADC_channel_out : std_logic;
SIGNAL ww_balance_out : std_logic_vector(3 DOWNTO 0);
SIGNAL ww_volume_out : std_logic_vector(3 DOWNTO 0);
SIGNAL cycloneive_mac_out_7_DATAA_bus : std_logic_vector(35 DOWNTO 0);
SIGNAL cycloneive_mac_out_7_DATAOUT_bus : std_logic_vector(35 DOWNTO 0);
SIGNAL cycloneive_mac_out_9_DATAA_bus : std_logic_vector(17 DOWNTO 0);
SIGNAL cycloneive_mac_out_9_DATAOUT_bus : std_logic_vector(17 DOWNTO 0);
SIGNAL cycloneive_mac_out_3_DATAA_bus : std_logic_vector(35 DOWNTO 0);
SIGNAL cycloneive_mac_out_3_DATAOUT_bus : std_logic_vector(35 DOWNTO 0);
SIGNAL cycloneive_mac_out_5_DATAA_bus : std_logic_vector(17 DOWNTO 0);
SIGNAL cycloneive_mac_out_5_DATAOUT_bus : std_logic_vector(17 DOWNTO 0);
SIGNAL cycloneive_mac_mult_6_DATAA_bus : std_logic_vector(17 DOWNTO 0);
SIGNAL cycloneive_mac_mult_6_DATAB_bus : std_logic_vector(17 DOWNTO 0);
SIGNAL cycloneive_mac_mult_6_DATAOUT_bus : std_logic_vector(35 DOWNTO 0);
SIGNAL cycloneive_mac_mult_8_DATAA_bus : std_logic_vector(8 DOWNTO 0);
SIGNAL cycloneive_mac_mult_8_DATAB_bus : std_logic_vector(8 DOWNTO 0);
SIGNAL cycloneive_mac_mult_8_DATAOUT_bus : std_logic_vector(17 DOWNTO 0);
SIGNAL cycloneive_mac_mult_2_DATAA_bus : std_logic_vector(17 DOWNTO 0);
SIGNAL cycloneive_mac_mult_2_DATAB_bus : std_logic_vector(17 DOWNTO 0);
SIGNAL cycloneive_mac_mult_2_DATAOUT_bus : std_logic_vector(35 DOWNTO 0);
SIGNAL cycloneive_mac_mult_4_DATAA_bus : std_logic_vector(8 DOWNTO 0);
SIGNAL cycloneive_mac_mult_4_DATAB_bus : std_logic_vector(8 DOWNTO 0);
SIGNAL cycloneive_mac_mult_4_DATAOUT_bus : std_logic_vector(17 DOWNTO 0);
SIGNAL cycloneive_mac_out_1_DATAA_bus : std_logic_vector(17 DOWNTO 0);
SIGNAL cycloneive_mac_out_1_DATAOUT_bus : std_logic_vector(17 DOWNTO 0);
SIGNAL cycloneive_mac_mult_0_DATAA_bus : std_logic_vector(8 DOWNTO 0);
SIGNAL cycloneive_mac_mult_0_DATAB_bus : std_logic_vector(8 DOWNTO 0);
SIGNAL cycloneive_mac_mult_0_DATAOUT_bus : std_logic_vector(17 DOWNTO 0);
SIGNAL \reset_int~clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \clk_int~clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \cycloneive_mac_out_7~DATAOUT28\ : std_logic;
SIGNAL \cycloneive_mac_out_7~DATAOUT29\ : std_logic;
SIGNAL \cycloneive_mac_out_7~DATAOUT30\ : std_logic;
SIGNAL \cycloneive_mac_out_7~DATAOUT31\ : std_logic;
SIGNAL \cycloneive_mac_out_7~DATAOUT32\ : std_logic;
SIGNAL \cycloneive_mac_out_7~DATAOUT33\ : std_logic;
SIGNAL \cycloneive_mac_out_7~DATAOUT34\ : std_logic;
SIGNAL \cycloneive_mac_out_7~DATAOUT35\ : std_logic;
SIGNAL \cycloneive_mac_out_9~DATAOUT10\ : std_logic;
SIGNAL \cycloneive_mac_out_9~DATAOUT11\ : std_logic;
SIGNAL \cycloneive_mac_out_9~DATAOUT12\ : std_logic;
SIGNAL \cycloneive_mac_out_9~DATAOUT13\ : std_logic;
SIGNAL \cycloneive_mac_out_9~DATAOUT14\ : std_logic;
SIGNAL \cycloneive_mac_out_9~DATAOUT15\ : std_logic;
SIGNAL \cycloneive_mac_out_9~DATAOUT16\ : std_logic;
SIGNAL \cycloneive_mac_out_9~DATAOUT17\ : std_logic;
SIGNAL \cycloneive_mac_out_3~DATAOUT28\ : std_logic;
SIGNAL \cycloneive_mac_out_3~DATAOUT29\ : std_logic;
SIGNAL \cycloneive_mac_out_3~DATAOUT30\ : std_logic;
SIGNAL \cycloneive_mac_out_3~DATAOUT31\ : std_logic;
SIGNAL \cycloneive_mac_out_3~DATAOUT32\ : std_logic;
SIGNAL \cycloneive_mac_out_3~DATAOUT33\ : std_logic;
SIGNAL \cycloneive_mac_out_3~DATAOUT34\ : std_logic;
SIGNAL \cycloneive_mac_out_3~DATAOUT35\ : std_logic;
SIGNAL \cycloneive_mac_out_5~DATAOUT10\ : std_logic;
SIGNAL \cycloneive_mac_out_5~DATAOUT11\ : std_logic;
SIGNAL \cycloneive_mac_out_5~DATAOUT12\ : std_logic;
SIGNAL \cycloneive_mac_out_5~DATAOUT13\ : std_logic;
SIGNAL \cycloneive_mac_out_5~DATAOUT14\ : std_logic;
SIGNAL \cycloneive_mac_out_5~DATAOUT15\ : std_logic;
SIGNAL \cycloneive_mac_out_5~DATAOUT16\ : std_logic;
SIGNAL \cycloneive_mac_out_5~DATAOUT17\ : std_logic;
SIGNAL \cycloneive_mac_out_1~DATAOUT7\ : std_logic;
SIGNAL \cycloneive_mac_out_1~DATAOUT8\ : std_logic;
SIGNAL \cycloneive_mac_out_1~DATAOUT9\ : std_logic;
SIGNAL \cycloneive_mac_out_1~DATAOUT10\ : std_logic;
SIGNAL \cycloneive_mac_out_1~DATAOUT11\ : std_logic;
SIGNAL \cycloneive_mac_out_1~DATAOUT12\ : std_logic;
SIGNAL \cycloneive_mac_out_1~DATAOUT13\ : std_logic;
SIGNAL \cycloneive_mac_out_1~DATAOUT14\ : std_logic;
SIGNAL \cycloneive_mac_out_1~DATAOUT15\ : std_logic;
SIGNAL \cycloneive_mac_out_1~DATAOUT16\ : std_logic;
SIGNAL \cycloneive_mac_out_1~DATAOUT17\ : std_logic;
SIGNAL \ADC_amplitude_out_obuf_19_~o\ : std_logic;
SIGNAL \ADC_amplitude_out_obuf_18_~o\ : std_logic;
SIGNAL \ADC_amplitude_out_obuf_17_~o\ : std_logic;
SIGNAL \ADC_amplitude_out_obuf_16_~o\ : std_logic;
SIGNAL \ADC_amplitude_out_obuf_15_~o\ : std_logic;
SIGNAL \ADC_amplitude_out_obuf_14_~o\ : std_logic;
SIGNAL \ADC_amplitude_out_obuf_13_~o\ : std_logic;
SIGNAL \ADC_amplitude_out_obuf_12_~o\ : std_logic;
SIGNAL \ADC_amplitude_out_obuf_11_~o\ : std_logic;
SIGNAL \ADC_amplitude_out_obuf_10_~o\ : std_logic;
SIGNAL \ADC_amplitude_out_obuf_9_~o\ : std_logic;
SIGNAL \ADC_amplitude_out_obuf_8_~o\ : std_logic;
SIGNAL \ADC_amplitude_out_obuf_7_~o\ : std_logic;
SIGNAL \ADC_amplitude_out_obuf_6_~o\ : std_logic;
SIGNAL \ADC_amplitude_out_obuf_5_~o\ : std_logic;
SIGNAL \ADC_amplitude_out_obuf_4_~o\ : std_logic;
SIGNAL \ADC_amplitude_out_obuf_3_~o\ : std_logic;
SIGNAL \ADC_amplitude_out_obuf_2_~o\ : std_logic;
SIGNAL \ADC_amplitude_out_obuf_1_~o\ : std_logic;
SIGNAL \ADC_amplitude_out_obuf_0_~o\ : std_logic;
SIGNAL \ADC_channel_out_obuf~o\ : std_logic;
SIGNAL \balance_out_obuf_3_~o\ : std_logic;
SIGNAL \balance_out_obuf_2_~o\ : std_logic;
SIGNAL \balance_out_obuf_1_~o\ : std_logic;
SIGNAL \balance_out_obuf_0_~o\ : std_logic;
SIGNAL \volume_out_obuf_3_~o\ : std_logic;
SIGNAL \volume_out_obuf_2_~o\ : std_logic;
SIGNAL \volume_out_obuf_1_~o\ : std_logic;
SIGNAL \volume_out_obuf_0_~o\ : std_logic;
SIGNAL ADC_channel_in_int : std_logic;
SIGNAL clk_int : std_logic;
SIGNAL \clk_int~clkctrl_outclk\ : std_logic;
SIGNAL \reg_pipe_cycloneive_mac_mult_0_datab_0_~0_combout\ : std_logic;
SIGNAL reset_int : std_logic;
SIGNAL \reset_int~clkctrl_outclk\ : std_logic;
SIGNAL nx4468z1 : std_logic;
SIGNAL \reg_pipe_cycloneive_mac_mult_0_datab_1_~q\ : std_logic;
SIGNAL nx3471z1 : std_logic;
SIGNAL \reg_pipe_cycloneive_mac_mult_0_datab_2_~q\ : std_logic;
SIGNAL nx30851z2 : std_logic;
SIGNAL nx30851z3 : std_logic;
SIGNAL nx30851z1 : std_logic;
SIGNAL \reg_pipe_cycloneive_mac_mult_0_datab_3_~q\ : std_logic;
SIGNAL \reg_volume_increase_2~q\ : std_logic;
SIGNAL nx4468z3 : std_logic;
SIGNAL nx4468z2 : std_logic;
SIGNAL \reg_volume_decrease_2~q\ : std_logic;
SIGNAL nx5465z3 : std_logic;
SIGNAL nx5465z2 : std_logic;
SIGNAL \reg_pipe_cycloneive_mac_mult_0_datab_0_~q\ : std_logic;
SIGNAL \reg_pipe_cycloneive_mac_mult_0_dataa_0_~0_combout\ : std_logic;
SIGNAL \reg_balance_increase_2~q\ : std_logic;
SIGNAL nx16352z1 : std_logic;
SIGNAL \reg_balance_level_1__dup~q\ : std_logic;
SIGNAL nx8565z1 : std_logic;
SIGNAL \reg_balance_level_2__dup~q\ : std_logic;
SIGNAL nx778z4 : std_logic;
SIGNAL nx778z3 : std_logic;
SIGNAL nx778z2 : std_logic;
SIGNAL nx778z1 : std_logic;
SIGNAL \reg_balance_level_3__dup~q\ : std_logic;
SIGNAL nx2954z3 : std_logic;
SIGNAL \reg_balance_decrease_2~q\ : std_logic;
SIGNAL nx2954z2 : std_logic;
SIGNAL nx2954z1 : std_logic;
SIGNAL \reg_pipe_cycloneive_mac_mult_0_dataa_0_~q\ : std_logic;
SIGNAL \left_gain_multu7_0|nx32004z1\ : std_logic;
SIGNAL \left_gain_multu7_0|nx_a2_and_b0\ : std_logic;
SIGNAL \left_gain_multu7_0|nx_a1_and_b1\ : std_logic;
SIGNAL \left_gain_multu7_0|nx856z1\ : std_logic;
SIGNAL \left_gain_multu7_0|modgen_add_28_ix29_fadd~1_cout\ : std_logic;
SIGNAL \left_gain_multu7_0|nx50101z1\ : std_logic;
SIGNAL \left_gain_multu7_0|nx_a3_and_b0\ : std_logic;
SIGNAL \left_gain_multu7_0|nx_a2_and_b1\ : std_logic;
SIGNAL \left_gain_multu7_0|nx48349z2\ : std_logic;
SIGNAL \left_gain_multu7_0|nx55141z3\ : std_logic;
SIGNAL \left_gain_multu7_0|nx_a1_and_b3\ : std_logic;
SIGNAL \left_gain_multu7_0|nx_a2_and_b2\ : std_logic;
SIGNAL \left_gain_multu7_0|nx15713z2\ : std_logic;
SIGNAL \left_gain_multu7_0|nx45097z1\ : std_logic;
SIGNAL \left_gain_multu7_0|nx61114z4\ : std_logic;
SIGNAL \left_gain_multu7_0|nx20753z3\ : std_logic;
SIGNAL \left_gain_multu7_0|nx_a3_and_b2\ : std_logic;
SIGNAL \left_gain_multu7_0|nx_a2_and_b3\ : std_logic;
SIGNAL \left_gain_multu7_0|nx618z3\ : std_logic;
SIGNAL \left_gain_multu7_0|nx61114z2\ : std_logic;
SIGNAL \left_gain_multu7_0|nx61114z5\ : std_logic;
SIGNAL \left_gain_multu7_0|nx50580z4\ : std_logic;
SIGNAL \left_gain_multu7_0|nx45540z2\ : std_logic;
SIGNAL nx60414z36 : std_logic;
SIGNAL nx60414z35 : std_logic;
SIGNAL nx60414z34 : std_logic;
SIGNAL nx60414z33 : std_logic;
SIGNAL nx60414z32 : std_logic;
SIGNAL nx60414z31 : std_logic;
SIGNAL nx60414z30 : std_logic;
SIGNAL nx60414z29 : std_logic;
SIGNAL nx60414z28 : std_logic;
SIGNAL nx60414z27 : std_logic;
SIGNAL nx60414z26 : std_logic;
SIGNAL nx60414z25 : std_logic;
SIGNAL nx60414z24 : std_logic;
SIGNAL nx60414z23 : std_logic;
SIGNAL nx60414z22 : std_logic;
SIGNAL nx60414z21 : std_logic;
SIGNAL nx60414z20 : std_logic;
SIGNAL nx60414z19 : std_logic;
SIGNAL nx60414z18 : std_logic;
SIGNAL nx60414z17 : std_logic;
SIGNAL nx60414z16 : std_logic;
SIGNAL nx60414z15 : std_logic;
SIGNAL nx60414z14 : std_logic;
SIGNAL nx60414z13 : std_logic;
SIGNAL nx60414z12 : std_logic;
SIGNAL nx60414z11 : std_logic;
SIGNAL nx60414z10 : std_logic;
SIGNAL nx60414z9 : std_logic;
SIGNAL nx60414z8 : std_logic;
SIGNAL nx60414z7 : std_logic;
SIGNAL nx60414z6 : std_logic;
SIGNAL nx60414z5 : std_logic;
SIGNAL nx60414z4 : std_logic;
SIGNAL nx60414z3 : std_logic;
SIGNAL nx60414z2 : std_logic;
SIGNAL nx60414z1 : std_logic;
SIGNAL nx40241z45 : std_logic;
SIGNAL nx60416z18 : std_logic;
SIGNAL nx60416z17 : std_logic;
SIGNAL nx60416z16 : std_logic;
SIGNAL nx60416z15 : std_logic;
SIGNAL nx60416z14 : std_logic;
SIGNAL nx60416z13 : std_logic;
SIGNAL nx60416z12 : std_logic;
SIGNAL nx60416z11 : std_logic;
SIGNAL nx60416z10 : std_logic;
SIGNAL nx60416z9 : std_logic;
SIGNAL nx60416z8 : std_logic;
SIGNAL nx60416z7 : std_logic;
SIGNAL nx60416z6 : std_logic;
SIGNAL nx60416z5 : std_logic;
SIGNAL nx60416z4 : std_logic;
SIGNAL nx60416z3 : std_logic;
SIGNAL nx60416z2 : std_logic;
SIGNAL nx60416z1 : std_logic;
SIGNAL nx40241z46 : std_logic;
SIGNAL nx40241z49 : std_logic;
SIGNAL nx40241z48 : std_logic;
SIGNAL nx40241z51 : std_logic;
SIGNAL nx40241z52 : std_logic;
SIGNAL nx40241z55 : std_logic;
SIGNAL nx40241z54 : std_logic;
SIGNAL nx40241z58 : std_logic;
SIGNAL nx40241z57 : std_logic;
SIGNAL nx40241z61 : std_logic;
SIGNAL nx40241z60 : std_logic;
SIGNAL nx40241z59 : std_logic;
SIGNAL nx40241z56 : std_logic;
SIGNAL nx40241z53 : std_logic;
SIGNAL nx40241z50 : std_logic;
SIGNAL nx40241z47 : std_logic;
SIGNAL nx60412z18 : std_logic;
SIGNAL nx60412z17 : std_logic;
SIGNAL nx60412z16 : std_logic;
SIGNAL nx60412z15 : std_logic;
SIGNAL nx60412z14 : std_logic;
SIGNAL nx60412z13 : std_logic;
SIGNAL nx60412z12 : std_logic;
SIGNAL nx60412z11 : std_logic;
SIGNAL nx60412z10 : std_logic;
SIGNAL nx60412z9 : std_logic;
SIGNAL nx60412z8 : std_logic;
SIGNAL nx60412z7 : std_logic;
SIGNAL nx60412z6 : std_logic;
SIGNAL nx60412z5 : std_logic;
SIGNAL nx60412z4 : std_logic;
SIGNAL nx60412z3 : std_logic;
SIGNAL nx60412z2 : std_logic;
SIGNAL nx60412z1 : std_logic;
SIGNAL nx60418z36 : std_logic;
SIGNAL nx60418z35 : std_logic;
SIGNAL nx60418z34 : std_logic;
SIGNAL nx60418z33 : std_logic;
SIGNAL nx60418z32 : std_logic;
SIGNAL nx60418z31 : std_logic;
SIGNAL nx60418z30 : std_logic;
SIGNAL nx60418z29 : std_logic;
SIGNAL nx60418z28 : std_logic;
SIGNAL nx60418z27 : std_logic;
SIGNAL nx60418z26 : std_logic;
SIGNAL nx60418z25 : std_logic;
SIGNAL nx60418z24 : std_logic;
SIGNAL nx60418z23 : std_logic;
SIGNAL nx60418z22 : std_logic;
SIGNAL nx60418z21 : std_logic;
SIGNAL nx60418z20 : std_logic;
SIGNAL nx60418z19 : std_logic;
SIGNAL nx60418z18 : std_logic;
SIGNAL nx60418z17 : std_logic;
SIGNAL nx60418z16 : std_logic;
SIGNAL nx60418z15 : std_logic;
SIGNAL nx60418z14 : std_logic;
SIGNAL nx60418z13 : std_logic;
SIGNAL nx60418z12 : std_logic;
SIGNAL nx60418z11 : std_logic;
SIGNAL nx60418z10 : std_logic;
SIGNAL nx60418z9 : std_logic;
SIGNAL nx60418z8 : std_logic;
SIGNAL nx60418z7 : std_logic;
SIGNAL nx60418z6 : std_logic;
SIGNAL nx60418z5 : std_logic;
SIGNAL nx60418z4 : std_logic;
SIGNAL nx60418z3 : std_logic;
SIGNAL nx60418z2 : std_logic;
SIGNAL nx60418z1 : std_logic;
SIGNAL nx40241z15 : std_logic;
SIGNAL nx60420z18 : std_logic;
SIGNAL nx60420z17 : std_logic;
SIGNAL nx60420z16 : std_logic;
SIGNAL nx60420z15 : std_logic;
SIGNAL nx60420z14 : std_logic;
SIGNAL nx60420z13 : std_logic;
SIGNAL nx60420z12 : std_logic;
SIGNAL nx60420z11 : std_logic;
SIGNAL nx60420z10 : std_logic;
SIGNAL nx60420z9 : std_logic;
SIGNAL nx60420z8 : std_logic;
SIGNAL nx60420z7 : std_logic;
SIGNAL nx60420z6 : std_logic;
SIGNAL nx60420z5 : std_logic;
SIGNAL nx60420z4 : std_logic;
SIGNAL nx60420z3 : std_logic;
SIGNAL nx60420z2 : std_logic;
SIGNAL nx60420z1 : std_logic;
SIGNAL nx40241z16 : std_logic;
SIGNAL nx40241z18 : std_logic;
SIGNAL nx40241z19 : std_logic;
SIGNAL nx40241z22 : std_logic;
SIGNAL nx40241z21 : std_logic;
SIGNAL nx40241z25 : std_logic;
SIGNAL nx40241z24 : std_logic;
SIGNAL nx40241z28 : std_logic;
SIGNAL nx40241z27 : std_logic;
SIGNAL nx40241z30 : std_logic;
SIGNAL nx40241z31 : std_logic;
SIGNAL nx40241z29 : std_logic;
SIGNAL nx40241z26 : std_logic;
SIGNAL nx40241z23 : std_logic;
SIGNAL nx40241z20 : std_logic;
SIGNAL nx40241z17 : std_logic;
SIGNAL nx40241z77 : std_logic;
SIGNAL nx40241z80 : std_logic;
SIGNAL nx40241z83 : std_logic;
SIGNAL nx40241z86 : std_logic;
SIGNAL nx40241z89 : std_logic;
SIGNAL nx40241z92 : std_logic;
SIGNAL nx40241z95 : std_logic;
SIGNAL nx40241z98 : std_logic;
SIGNAL nx40241z101 : std_logic;
SIGNAL nx40241z104 : std_logic;
SIGNAL nx40241z107 : std_logic;
SIGNAL nx40241z110 : std_logic;
SIGNAL nx40241z113 : std_logic;
SIGNAL nx40241z116 : std_logic;
SIGNAL nx40241z119 : std_logic;
SIGNAL nx40241z122 : std_logic;
SIGNAL nx40241z125 : std_logic;
SIGNAL nx40241z128 : std_logic;
SIGNAL nx40241z131 : std_logic;
SIGNAL nx40241z134 : std_logic;
SIGNAL nx40241z137 : std_logic;
SIGNAL nx40241z140 : std_logic;
SIGNAL nx40241z143 : std_logic;
SIGNAL \ix40241z36007|ix228_fadd~1_cout\ : std_logic;
SIGNAL \ix40241z36007|nx51710z2\ : std_logic;
SIGNAL \ix40241z36007|nx30157z2\ : std_logic;
SIGNAL \ix40241z36007|nx64545z2\ : std_logic;
SIGNAL \ix40241z36007|nx50196z2\ : std_logic;
SIGNAL \ix40241z36007|nx49728z2\ : std_logic;
SIGNAL \ix40241z36007|nx18580z2\ : std_logic;
SIGNAL \ix40241z36007|nx30625z2\ : std_logic;
SIGNAL \ix40241z36007|nx61773z2\ : std_logic;
SIGNAL \ix40241z36007|nx4805z2\ : std_logic;
SIGNAL \ix40241z36007|nx26343z2\ : std_logic;
SIGNAL \ix40241z36007|nx8045z2\ : std_logic;
SIGNAL \ix40241z36007|nx24376z2\ : std_logic;
SIGNAL \ix40241z36007|nx6772z2\ : std_logic;
SIGNAL \ix40241z36007|nx55977z2\ : std_logic;
SIGNAL \ix40241z36007|nx43947z2\ : std_logic;
SIGNAL \ix40241z36007|nx52737z2\ : std_logic;
SIGNAL \ix40241z36007|nx36406z2\ : std_logic;
SIGNAL \ix40241z36007|nx63518z2\ : std_logic;
SIGNAL \ix40241z36007|nx14313z2\ : std_logic;
SIGNAL \ix40241z36007|nx16835z2\ : std_logic;
SIGNAL \ix40241z36007|nx17553z2\ : std_logic;
SIGNAL \ix40241z36007|nx33884z2\ : std_logic;
SIGNAL \ix40241z36007|nx62800z2\ : std_logic;
SIGNAL nx40241z34 : std_logic;
SIGNAL nx40241z33 : std_logic;
SIGNAL nx40241z37 : std_logic;
SIGNAL nx40241z36 : std_logic;
SIGNAL nx40241z39 : std_logic;
SIGNAL nx40241z40 : std_logic;
SIGNAL nx40241z42 : std_logic;
SIGNAL nx40241z43 : std_logic;
SIGNAL nx40241z44 : std_logic;
SIGNAL nx40241z41 : std_logic;
SIGNAL nx40241z38 : std_logic;
SIGNAL nx40241z35 : std_logic;
SIGNAL nx40241z3 : std_logic;
SIGNAL nx40241z4 : std_logic;
SIGNAL nx40241z7 : std_logic;
SIGNAL nx40241z6 : std_logic;
SIGNAL nx40241z10 : std_logic;
SIGNAL nx40241z9 : std_logic;
SIGNAL nx40241z13 : std_logic;
SIGNAL nx40241z12 : std_logic;
SIGNAL nx40241z14 : std_logic;
SIGNAL nx40241z11 : std_logic;
SIGNAL nx40241z8 : std_logic;
SIGNAL nx40241z5 : std_logic;
SIGNAL nx40241z1 : std_logic;
SIGNAL nx40241z360 : std_logic;
SIGNAL nx40241z362 : std_logic;
SIGNAL nx40241z336 : std_logic;
SIGNAL nx40241z338 : std_logic;
SIGNAL nx40241z374 : std_logic;
SIGNAL nx40241z373 : std_logic;
SIGNAL nx40241z372 : std_logic;
SIGNAL nx40241z371 : std_logic;
SIGNAL nx40241z370 : std_logic;
SIGNAL nx40241z369 : std_logic;
SIGNAL nx40241z368 : std_logic;
SIGNAL nx40241z367 : std_logic;
SIGNAL nx40241z366 : std_logic;
SIGNAL nx40241z365 : std_logic;
SIGNAL nx40241z364 : std_logic;
SIGNAL nx40241z375 : std_logic;
SIGNAL nx40241z376 : std_logic;
SIGNAL nx40241z350 : std_logic;
SIGNAL nx40241z349 : std_logic;
SIGNAL nx40241z348 : std_logic;
SIGNAL nx40241z347 : std_logic;
SIGNAL nx40241z346 : std_logic;
SIGNAL nx40241z345 : std_logic;
SIGNAL nx40241z344 : std_logic;
SIGNAL nx40241z343 : std_logic;
SIGNAL nx40241z342 : std_logic;
SIGNAL nx40241z341 : std_logic;
SIGNAL nx40241z340 : std_logic;
SIGNAL nx40241z377 : std_logic;
SIGNAL nx40241z351 : std_logic;
SIGNAL nx40241z378 : std_logic;
SIGNAL nx40241z352 : std_logic;
SIGNAL nx40241z379 : std_logic;
SIGNAL nx40241z353 : std_logic;
SIGNAL nx40241z354 : std_logic;
SIGNAL nx40241z380 : std_logic;
SIGNAL nx40241z355 : std_logic;
SIGNAL nx40241z381 : std_logic;
SIGNAL nx40241z382 : std_logic;
SIGNAL nx40241z356 : std_logic;
SIGNAL nx40241z383 : std_logic;
SIGNAL nx40241z357 : std_logic;
SIGNAL nx40241z358 : std_logic;
SIGNAL nx40241z384 : std_logic;
SIGNAL nx40241z359 : std_logic;
SIGNAL \ix40241z53050|nx65215z1\ : std_logic;
SIGNAL \ix40241z53050|nx34709z1\ : std_logic;
SIGNAL \ix40241z53050|nx51040z1\ : std_logic;
SIGNAL \ix40241z53050|nx45644z1\ : std_logic;
SIGNAL \ix40241z53050|nx29313z1\ : std_logic;
SIGNAL \ix40241z53050|nx5075z1\ : std_logic;
SIGNAL \ix40241z53050|nx26073z1\ : std_logic;
SIGNAL \ix40241z53050|nx9742z1\ : std_logic;
SIGNAL \ix40241z53050|nx24646z1\ : std_logic;
SIGNAL \ix40241z53050|nx40977z1\ : std_logic;
SIGNAL \ix40241z53050|nx55707z1\ : std_logic;
SIGNAL \ix40241z53050|nx44217z1\ : std_logic;
SIGNAL \ix40241z53050|nx60548z1\ : std_logic;
SIGNAL \ix40241z53050|nx36136z1\ : std_logic;
SIGNAL \ix40241z53050|nx19805z1\ : std_logic;
SIGNAL \ix40241z53050|nx14583z2\ : std_logic;
SIGNAL \ix40241z53050|nx22635z1\ : std_logic;
SIGNAL \ix40241z53050|cout\ : std_logic;
SIGNAL nx40241z275 : std_logic;
SIGNAL nx40241z278 : std_logic;
SIGNAL nx40241z281 : std_logic;
SIGNAL nx40241z284 : std_logic;
SIGNAL nx40241z297 : std_logic;
SIGNAL nx40241z296 : std_logic;
SIGNAL nx40241z295 : std_logic;
SIGNAL nx40241z294 : std_logic;
SIGNAL nx40241z293 : std_logic;
SIGNAL nx40241z292 : std_logic;
SIGNAL nx40241z291 : std_logic;
SIGNAL nx40241z290 : std_logic;
SIGNAL nx40241z289 : std_logic;
SIGNAL nx40241z288 : std_logic;
SIGNAL nx40241z299 : std_logic;
SIGNAL nx40241z302 : std_logic;
SIGNAL nx40241z301 : std_logic;
SIGNAL nx40241z304 : std_logic;
SIGNAL nx40241z305 : std_logic;
SIGNAL nx40241z307 : std_logic;
SIGNAL nx40241z308 : std_logic;
SIGNAL nx40241z310 : std_logic;
SIGNAL nx40241z312 : std_logic;
SIGNAL nx40241z313 : std_logic;
SIGNAL nx40241z315 : std_logic;
SIGNAL nx40241z317 : std_logic;
SIGNAL nx40241z319 : std_logic;
SIGNAL nx40241z318 : std_logic;
SIGNAL nx40241z316 : std_logic;
SIGNAL nx40241z314 : std_logic;
SIGNAL nx40241z311 : std_logic;
SIGNAL nx40241z309 : std_logic;
SIGNAL nx40241z306 : std_logic;
SIGNAL nx40241z303 : std_logic;
SIGNAL nx40241z300 : std_logic;
SIGNAL nx40241z298 : std_logic;
SIGNAL nx40241z287 : std_logic;
SIGNAL nx40241z286 : std_logic;
SIGNAL nx40241z283 : std_logic;
SIGNAL nx40241z280 : std_logic;
SIGNAL nx40241z277 : std_logic;
SIGNAL nx40241z274 : std_logic;
SIGNAL nx40241z273 : std_logic;
SIGNAL nx40241z320 : std_logic;
SIGNAL nx40241z321 : std_logic;
SIGNAL nx40241z322 : std_logic;
SIGNAL nx40241z323 : std_logic;
SIGNAL nx40241z324 : std_logic;
SIGNAL nx40241z325 : std_logic;
SIGNAL nx40241z326 : std_logic;
SIGNAL nx40241z327 : std_logic;
SIGNAL nx40241z328 : std_logic;
SIGNAL nx40241z329 : std_logic;
SIGNAL nx40241z330 : std_logic;
SIGNAL nx40241z331 : std_logic;
SIGNAL nx40241z332 : std_logic;
SIGNAL nx40241z333 : std_logic;
SIGNAL nx40241z402 : std_logic;
SIGNAL nx40241z334 : std_logic;
SIGNAL \ix40241z33349|nx65215z1\ : std_logic;
SIGNAL \ix40241z33349|nx34709z1\ : std_logic;
SIGNAL \ix40241z33349|nx51040z1\ : std_logic;
SIGNAL \ix40241z33349|nx45644z1\ : std_logic;
SIGNAL \ix40241z33349|nx29313z1\ : std_logic;
SIGNAL \ix40241z33349|nx5075z1\ : std_logic;
SIGNAL \ix40241z33349|nx26073z1\ : std_logic;
SIGNAL \ix40241z33349|nx9742z1\ : std_logic;
SIGNAL \ix40241z33349|nx24646z1\ : std_logic;
SIGNAL \ix40241z33349|nx40977z1\ : std_logic;
SIGNAL \ix40241z33349|nx55707z1\ : std_logic;
SIGNAL \ix40241z33349|nx44217z1\ : std_logic;
SIGNAL \ix40241z33349|nx60548z1\ : std_logic;
SIGNAL \ix40241z33349|nx36136z1\ : std_logic;
SIGNAL \ix40241z33349|nx19805z1\ : std_logic;
SIGNAL \ix40241z33349|nx14583z1\ : std_logic;
SIGNAL \ix40241z33349|nx16565z1\ : std_logic;
SIGNAL \ix40241z33349|nx234z1\ : std_logic;
SIGNAL \ix40241z33349|nx34154z2\ : std_logic;
SIGNAL \ix40241z33349|nx7762z1\ : std_logic;
SIGNAL \ix40241z33349|cout\ : std_logic;
SIGNAL nx40241z200 : std_logic;
SIGNAL nx40241z203 : std_logic;
SIGNAL nx40241z206 : std_logic;
SIGNAL nx40241z209 : std_logic;
SIGNAL nx40241z213 : std_logic;
SIGNAL nx40241z215 : std_logic;
SIGNAL nx40241z217 : std_logic;
SIGNAL nx40241z218 : std_logic;
SIGNAL nx40241z220 : std_logic;
SIGNAL nx40241z222 : std_logic;
SIGNAL nx40241z223 : std_logic;
SIGNAL nx40241z225 : std_logic;
SIGNAL nx40241z224 : std_logic;
SIGNAL nx40241z221 : std_logic;
SIGNAL nx40241z219 : std_logic;
SIGNAL nx40241z216 : std_logic;
SIGNAL nx40241z214 : std_logic;
SIGNAL nx40241z212 : std_logic;
SIGNAL nx40241z211 : std_logic;
SIGNAL nx40241z208 : std_logic;
SIGNAL nx40241z205 : std_logic;
SIGNAL nx40241z202 : std_logic;
SIGNAL nx40241z199 : std_logic;
SIGNAL nx40241z227 : std_logic;
SIGNAL nx40241z229 : std_logic;
SIGNAL nx40241z240 : std_logic;
SIGNAL nx40241z234 : std_logic;
SIGNAL nx40241z232 : std_logic;
SIGNAL nx40241z236 : std_logic;
SIGNAL nx40241z238 : std_logic;
SIGNAL nx40241z231 : std_logic;
SIGNAL nx40241z242 : std_logic;
SIGNAL nx40241z243 : std_logic;
SIGNAL nx40241z246 : std_logic;
SIGNAL nx40241z245 : std_logic;
SIGNAL nx40241z248 : std_logic;
SIGNAL nx40241z249 : std_logic;
SIGNAL nx40241z252 : std_logic;
SIGNAL nx40241z251 : std_logic;
SIGNAL nx40241z254 : std_logic;
SIGNAL nx40241z256 : std_logic;
SIGNAL nx40241z258 : std_logic;
SIGNAL nx40241z257 : std_logic;
SIGNAL nx40241z255 : std_logic;
SIGNAL nx40241z253 : std_logic;
SIGNAL nx40241z250 : std_logic;
SIGNAL nx40241z247 : std_logic;
SIGNAL nx40241z244 : std_logic;
SIGNAL nx40241z241 : std_logic;
SIGNAL nx40241z230 : std_logic;
SIGNAL nx40241z228 : std_logic;
SIGNAL nx40241z226 : std_logic;
SIGNAL nx40241z198 : std_logic;
SIGNAL nx40241z197 : std_logic;
SIGNAL nx40241z259 : std_logic;
SIGNAL nx40241z196 : std_logic;
SIGNAL nx40241z195 : std_logic;
SIGNAL nx40241z260 : std_logic;
SIGNAL nx40241z261 : std_logic;
SIGNAL nx40241z262 : std_logic;
SIGNAL nx40241z263 : std_logic;
SIGNAL nx40241z264 : std_logic;
SIGNAL nx40241z265 : std_logic;
SIGNAL nx40241z266 : std_logic;
SIGNAL nx40241z267 : std_logic;
SIGNAL nx40241z268 : std_logic;
SIGNAL nx40241z269 : std_logic;
SIGNAL nx40241z270 : std_logic;
SIGNAL nx40241z271 : std_logic;
SIGNAL \ix40241z44271|nx12018z3\ : std_logic;
SIGNAL \ix40241z44271|nx22370z3\ : std_logic;
SIGNAL \ix40241z44271|nx56758z3\ : std_logic;
SIGNAL \ix40241z44271|nx57983z3\ : std_logic;
SIGNAL \ix40241z44271|nx41941z3\ : std_logic;
SIGNAL \ix40241z44271|nx58272z3\ : std_logic;
SIGNAL \ix40241z44271|nx38412z3\ : std_logic;
SIGNAL \ix40241z44271|nx61512z3\ : std_logic;
SIGNAL \ix40241z44271|nx62554z3\ : std_logic;
SIGNAL \ix40241z44271|nx34130z3\ : std_logic;
SIGNAL \ix40241z44271|nx47737z3\ : std_logic;
SIGNAL \ix40241z44271|nx16589z3\ : std_logic;
SIGNAL \ix40241z44271|nx14559z2\ : std_logic;
SIGNAL \ix40241z44271|nx63764z2\ : std_logic;
SIGNAL \ix40241z44271|nx36160z2\ : std_logic;
SIGNAL \ix40241z44271|nx13045z2\ : std_logic;
SIGNAL \ix40241z44271|nx44193z2\ : std_logic;
SIGNAL \ix40241z44271|nx55731z2\ : std_logic;
SIGNAL \ix40241z44271|nx59010z2\ : std_logic;
SIGNAL \ix40241z44271|nx24622z3\ : std_logic;
SIGNAL \ix40241z44271|nx51818z1\ : std_logic;
SIGNAL \ix40241z44271|cout\ : std_logic;
SIGNAL nx40241z68 : std_logic;
SIGNAL nx40241z71 : std_logic;
SIGNAL nx40241z74 : std_logic;
SIGNAL \ix40241z36007|nx46469z2\ : std_logic;
SIGNAL \ix40241z36007|nx53455z2\ : std_logic;
SIGNAL \ix40241z36007|nx43229z3\ : std_logic;
SIGNAL nx46194z1 : std_logic;
SIGNAL \ix40241z36007|nx9175z1\ : std_logic;
SIGNAL \ix40241z36007|cout\ : std_logic;
SIGNAL nx12563z3 : std_logic;
SIGNAL nx12563z1 : std_logic;
SIGNAL nx18585z1 : std_logic;
SIGNAL \ix2099z49279~1_cout\ : std_logic;
SIGNAL nx2099z11 : std_logic;
SIGNAL nx2099z10 : std_logic;
SIGNAL nx2099z9 : std_logic;
SIGNAL nx2099z8 : std_logic;
SIGNAL nx2099z7 : std_logic;
SIGNAL nx2099z6 : std_logic;
SIGNAL nx2099z5 : std_logic;
SIGNAL nx2099z4 : std_logic;
SIGNAL nx2099z3 : std_logic;
SIGNAL nx2099z2 : std_logic;
SIGNAL nx2099z1 : std_logic;
SIGNAL nx32289z1 : std_logic;
SIGNAL nx16916z12 : std_logic;
SIGNAL nx16916z11 : std_logic;
SIGNAL nx16916z10 : std_logic;
SIGNAL nx16916z9 : std_logic;
SIGNAL nx16916z8 : std_logic;
SIGNAL nx16916z7 : std_logic;
SIGNAL nx16916z6 : std_logic;
SIGNAL nx16916z5 : std_logic;
SIGNAL nx16916z4 : std_logic;
SIGNAL nx16916z3 : std_logic;
SIGNAL nx16916z2 : std_logic;
SIGNAL nx16916z1 : std_logic;
SIGNAL nx48064z2 : std_logic;
SIGNAL nx48064z1 : std_logic;
SIGNAL nx51860z2 : std_logic;
SIGNAL nx51860z1 : std_logic;
SIGNAL nx2655z2 : std_logic;
SIGNAL nx2655z1 : std_logic;
SIGNAL nx28493z2 : std_logic;
SIGNAL nx28493z1 : std_logic;
SIGNAL nx53374z1 : std_logic;
SIGNAL nx53374z2 : std_logic;
SIGNAL nx22226z2 : std_logic;
SIGNAL nx22226z1 : std_logic;
SIGNAL nx8922z2 : std_logic;
SIGNAL nx8922z1 : std_logic;
SIGNAL nx7409z2 : std_logic;
SIGNAL nx7409z1 : std_logic;
SIGNAL nx41797z1 : std_logic;
SIGNAL nx7409z3 : std_logic;
SIGNAL nx8922z3 : std_logic;
SIGNAL nx22226z3 : std_logic;
SIGNAL nx53374z3 : std_logic;
SIGNAL nx28493z3 : std_logic;
SIGNAL nx2655z3 : std_logic;
SIGNAL nx51860z3 : std_logic;
SIGNAL nx48064z3 : std_logic;
SIGNAL nx16916z13 : std_logic;
SIGNAL nx32289z2 : std_logic;
SIGNAL nx2099z12 : std_logic;
SIGNAL nx49733z1 : std_logic;
SIGNAL nx18585z3 : std_logic;
SIGNAL nx12563z5 : std_logic;
SIGNAL nx46194z3 : std_logic;
SIGNAL nx40241z148 : std_logic;
SIGNAL nx40241z149 : std_logic;
SIGNAL nx40241z150 : std_logic;
SIGNAL nx40241z151 : std_logic;
SIGNAL nx40241z152 : std_logic;
SIGNAL nx40241z153 : std_logic;
SIGNAL nx40241z154 : std_logic;
SIGNAL nx40241z155 : std_logic;
SIGNAL nx40241z156 : std_logic;
SIGNAL nx40241z157 : std_logic;
SIGNAL nx40241z158 : std_logic;
SIGNAL nx40241z159 : std_logic;
SIGNAL nx40241z160 : std_logic;
SIGNAL nx40241z161 : std_logic;
SIGNAL nx40241z162 : std_logic;
SIGNAL nx40241z163 : std_logic;
SIGNAL nx40241z164 : std_logic;
SIGNAL nx40241z165 : std_logic;
SIGNAL nx40241z169 : std_logic;
SIGNAL nx40241z166 : std_logic;
SIGNAL nx40241z167 : std_logic;
SIGNAL nx40241z171 : std_logic;
SIGNAL nx40241z168 : std_logic;
SIGNAL nx40241z66 : std_logic;
SIGNAL \ix40241z55207|ix59_fadd~1_cout\ : std_logic;
SIGNAL \ix40241z55207|nx60548z3\ : std_logic;
SIGNAL \ix40241z55207|nx36136z3\ : std_logic;
SIGNAL \ix40241z55207|nx19805z2\ : std_logic;
SIGNAL \ix40241z55207|nx14583z2\ : std_logic;
SIGNAL \ix40241z55207|nx16565z2\ : std_logic;
SIGNAL \ix40241z55207|nx234z2\ : std_logic;
SIGNAL \ix40241z55207|nx34154z2\ : std_logic;
SIGNAL \ix40241z55207|nx50485z2\ : std_logic;
SIGNAL \ix40241z55207|nx46199z2\ : std_logic;
SIGNAL \ix40241z55207|nx53725z2\ : std_logic;
SIGNAL \ix40241z55207|nx10769z2\ : std_logic;
SIGNAL \ix40241z55207|nx41917z2\ : std_logic;
SIGNAL \ix40241z55207|nx39950z2\ : std_logic;
SIGNAL \ix40241z55207|nx8802z2\ : std_logic;
SIGNAL \ix40241z55207|nx22346z2\ : std_logic;
SIGNAL \ix40241z55207|nx59521z2\ : std_logic;
SIGNAL \ix40241z55207|nx28373z2\ : std_logic;
SIGNAL \ix40241z55207|nx20832z2\ : std_logic;
SIGNAL \ix40241z55207|nx51980z2\ : std_logic;
SIGNAL \ix40241z55207|nx47944z2\ : std_logic;
SIGNAL \ix40241z55207|nx14313z3\ : std_logic;
SIGNAL \ix40241z55205|nx57983z3\ : std_logic;
SIGNAL \ix40241z55205|nx41941z3\ : std_logic;
SIGNAL \ix40241z55205|nx58272z3\ : std_logic;
SIGNAL \ix40241z55205|nx38412z3\ : std_logic;
SIGNAL \ix40241z55205|nx61512z3\ : std_logic;
SIGNAL \ix40241z55205|nx62554z3\ : std_logic;
SIGNAL \ix40241z55205|nx34130z3\ : std_logic;
SIGNAL \ix40241z55205|nx47737z3\ : std_logic;
SIGNAL \ix40241z55205|nx16589z3\ : std_logic;
SIGNAL \ix40241z55205|nx14559z3\ : std_logic;
SIGNAL \ix40241z55205|nx63764z3\ : std_logic;
SIGNAL \ix40241z55205|nx36160z3\ : std_logic;
SIGNAL \ix40241z55205|nx13045z3\ : std_logic;
SIGNAL \ix40241z55205|nx44193z3\ : std_logic;
SIGNAL \ix40241z55205|nx55731z3\ : std_logic;
SIGNAL \ix40241z55205|nx59010z3\ : std_logic;
SIGNAL \ix40241z55205|nx24622z3\ : std_logic;
SIGNAL \ix40241z55205|nx57245z3\ : std_logic;
SIGNAL \ix40241z55205|nx26097z3\ : std_logic;
SIGNAL \ix40241z55205|nx5051z3\ : std_logic;
SIGNAL \ix40241z55205|nx38682z4\ : std_logic;
SIGNAL nx40241z475 : std_logic;
SIGNAL \ix40241z49449~1_cout\ : std_logic;
SIGNAL nx40241z476 : std_logic;
SIGNAL nx40241z504 : std_logic;
SIGNAL nx40241z492 : std_logic;
SIGNAL nx40241z485 : std_logic;
SIGNAL nx40241z486 : std_logic;
SIGNAL nx40241z494 : std_logic;
SIGNAL nx40241z498 : std_logic;
SIGNAL nx40241z496 : std_logic;
SIGNAL nx40241z499 : std_logic;
SIGNAL nx40241z495 : std_logic;
SIGNAL nx40241z505 : std_logic;
SIGNAL nx40241z508 : std_logic;
SIGNAL nx40241z507 : std_logic;
SIGNAL nx40241z506 : std_logic;
SIGNAL nx40241z560 : std_logic;
SIGNAL nx40241z534 : std_logic;
SIGNAL nx40241z538 : std_logic;
SIGNAL nx40241z540 : std_logic;
SIGNAL nx40241z539 : std_logic;
SIGNAL nx40241z544 : std_logic;
SIGNAL nx40241z546 : std_logic;
SIGNAL nx40241z545 : std_logic;
SIGNAL nx40241z552 : std_logic;
SIGNAL nx40241z524 : std_logic;
SIGNAL nx40241z519 : std_logic;
SIGNAL nx40241z525 : std_logic;
SIGNAL nx40241z527 : std_logic;
SIGNAL nx40241z526 : std_logic;
SIGNAL nx40241z551 : std_logic;
SIGNAL nx40241z555 : std_logic;
SIGNAL nx40241z554 : std_logic;
SIGNAL nx40241z553 : std_logic;
SIGNAL nx40241z561 : std_logic;
SIGNAL nx40241z564 : std_logic;
SIGNAL nx40241z563 : std_logic;
SIGNAL nx40241z562 : std_logic;
SIGNAL nx40241z651 : std_logic;
SIGNAL nx40241z514 : std_logic;
SIGNAL nx40241z515 : std_logic;
SIGNAL nx40241z521 : std_logic;
SIGNAL nx40241z518 : std_logic;
SIGNAL nx40241z522 : std_logic;
SIGNAL nx40241z523 : std_logic;
SIGNAL nx40241z548 : std_logic;
SIGNAL nx40241z533 : std_logic;
SIGNAL nx40241z536 : std_logic;
SIGNAL nx40241z537 : std_logic;
SIGNAL nx40241z542 : std_logic;
SIGNAL nx40241z543 : std_logic;
SIGNAL nx40241z549 : std_logic;
SIGNAL nx40241z550 : std_logic;
SIGNAL nx40241z558 : std_logic;
SIGNAL nx40241z488 : std_logic;
SIGNAL nx40241z483 : std_logic;
SIGNAL nx40241z484 : std_logic;
SIGNAL nx40241z490 : std_logic;
SIGNAL nx40241z491 : std_logic;
SIGNAL nx40241z502 : std_logic;
SIGNAL nx40241z473 : std_logic;
SIGNAL nx40241z474 : std_logic;
SIGNAL nx40241z501 : std_logic;
SIGNAL nx40241z503 : std_logic;
SIGNAL nx40241z557 : std_logic;
SIGNAL nx40241z559 : std_logic;
SIGNAL nx40241z652 : std_logic;
SIGNAL nx40241z589 : std_logic;
SIGNAL nx40241z588 : std_logic;
SIGNAL nx40241z512 : std_logic;
SIGNAL nx40241z513 : std_logic;
SIGNAL nx40241z590 : std_logic;
SIGNAL nx40241z587 : std_logic;
SIGNAL nx40241z586 : std_logic;
SIGNAL nx40241z585 : std_logic;
SIGNAL nx40241z517 : std_logic;
SIGNAL nx40241z593 : std_logic;
SIGNAL nx40241z592 : std_logic;
SIGNAL nx40241z591 : std_logic;
SIGNAL nx40241z595 : std_logic;
SIGNAL nx40241z596 : std_logic;
SIGNAL nx40241z511 : std_logic;
SIGNAL nx40241z516 : std_logic;
SIGNAL nx40241z520 : std_logic;
SIGNAL nx40241z597 : std_logic;
SIGNAL nx40241z594 : std_logic;
SIGNAL nx40241z584 : std_logic;
SIGNAL nx40241z532 : std_logic;
SIGNAL nx40241z603 : std_logic;
SIGNAL nx40241z602 : std_logic;
SIGNAL nx40241z531 : std_logic;
SIGNAL nx40241z530 : std_logic;
SIGNAL nx40241z535 : std_logic;
SIGNAL nx40241z604 : std_logic;
SIGNAL nx40241z601 : std_logic;
SIGNAL nx40241z600 : std_logic;
SIGNAL nx40241z605 : std_logic;
SIGNAL nx40241z599 : std_logic;
SIGNAL nx40241z607 : std_logic;
SIGNAL nx40241z529 : std_logic;
SIGNAL nx40241z541 : std_logic;
SIGNAL nx40241z608 : std_logic;
SIGNAL nx40241z606 : std_logic;
SIGNAL nx40241z598 : std_logic;
SIGNAL nx40241z610 : std_logic;
SIGNAL nx40241z611 : std_logic;
SIGNAL nx40241z510 : std_logic;
SIGNAL nx40241z528 : std_logic;
SIGNAL nx40241z547 : std_logic;
SIGNAL nx40241z612 : std_logic;
SIGNAL nx40241z609 : std_logic;
SIGNAL nx40241z583 : std_logic;
SIGNAL nx40241z574 : std_logic;
SIGNAL nx40241z481 : std_logic;
SIGNAL nx40241z482 : std_logic;
SIGNAL nx40241z576 : std_logic;
SIGNAL nx40241z573 : std_logic;
SIGNAL nx40241z480 : std_logic;
SIGNAL nx40241z478 : std_logic;
SIGNAL nx40241z487 : std_logic;
SIGNAL nx40241z577 : std_logic;
SIGNAL nx40241z572 : std_logic;
SIGNAL nx40241z571 : std_logic;
SIGNAL nx40241z578 : std_logic;
SIGNAL nx40241z570 : std_logic;
SIGNAL nx40241z471 : std_logic;
SIGNAL nx40241z472 : std_logic;
SIGNAL nx40241z569 : std_logic;
SIGNAL nx40241z568 : std_logic;
SIGNAL nx40241z567 : std_logic;
SIGNAL nx40241z581 : std_logic;
SIGNAL nx40241z580 : std_logic;
SIGNAL nx40241z470 : std_logic;
SIGNAL nx40241z477 : std_logic;
SIGNAL nx40241z500 : std_logic;
SIGNAL nx40241z582 : std_logic;
SIGNAL nx40241z579 : std_logic;
SIGNAL nx40241z566 : std_logic;
SIGNAL nx40241z615 : std_logic;
SIGNAL nx40241z614 : std_logic;
SIGNAL nx40241z509 : std_logic;
SIGNAL nx40241z469 : std_logic;
SIGNAL nx40241z556 : std_logic;
SIGNAL nx40241z616 : std_logic;
SIGNAL nx40241z613 : std_logic;
SIGNAL nx40241z565 : std_logic;
SIGNAL nx40241z468 : std_logic;
SIGNAL nx40241z650 : std_logic;
SIGNAL nx40241z621 : std_logic;
SIGNAL nx40241z620 : std_logic;
SIGNAL nx40241z622 : std_logic;
SIGNAL nx40241z619 : std_logic;
SIGNAL nx40241z631 : std_logic;
SIGNAL nx40241z630 : std_logic;
SIGNAL nx40241z632 : std_logic;
SIGNAL nx40241z629 : std_logic;
SIGNAL nx40241z627 : std_logic;
SIGNAL nx40241z626 : std_logic;
SIGNAL nx40241z625 : std_logic;
SIGNAL nx40241z628 : std_logic;
SIGNAL nx40241z624 : std_logic;
SIGNAL nx40241z633 : std_logic;
SIGNAL nx40241z623 : std_logic;
SIGNAL nx40241z634 : std_logic;
SIGNAL nx40241z618 : std_logic;
SIGNAL nx40241z617 : std_logic;
SIGNAL nx40241z637 : std_logic;
SIGNAL nx40241z636 : std_logic;
SIGNAL nx40241z640 : std_logic;
SIGNAL nx40241z639 : std_logic;
SIGNAL nx40241z642 : std_logic;
SIGNAL nx40241z641 : std_logic;
SIGNAL nx40241z643 : std_logic;
SIGNAL nx40241z638 : std_logic;
SIGNAL nx40241z644 : std_logic;
SIGNAL nx40241z635 : std_logic;
SIGNAL nx40241z649 : std_logic;
SIGNAL nx40241z647 : std_logic;
SIGNAL nx40241z646 : std_logic;
SIGNAL nx40241z648 : std_logic;
SIGNAL nx40241z645 : std_logic;
SIGNAL nx40241z467 : std_logic;
SIGNAL nx40241z466 : std_logic;
SIGNAL nx40241z653 : std_logic;
SIGNAL \NOT_rtlc1n0_divs_1i3_rtlcm_0_r_1521_\ : std_logic;
SIGNAL nx40241z659 : std_logic;
SIGNAL nx40241z658 : std_logic;
SIGNAL nx40241z657 : std_logic;
SIGNAL nx40241z656 : std_logic;
SIGNAL nx40241z655 : std_logic;
SIGNAL nx40241z662 : std_logic;
SIGNAL nx40241z663 : std_logic;
SIGNAL nx40241z661 : std_logic;
SIGNAL nx40241z666 : std_logic;
SIGNAL nx40241z667 : std_logic;
SIGNAL nx40241z665 : std_logic;
SIGNAL nx40241z672 : std_logic;
SIGNAL nx40241z671 : std_logic;
SIGNAL nx40241z669 : std_logic;
SIGNAL nx40241z670 : std_logic;
SIGNAL nx40241z668 : std_logic;
SIGNAL nx40241z664 : std_logic;
SIGNAL nx40241z678 : std_logic;
SIGNAL nx40241z677 : std_logic;
SIGNAL nx40241z676 : std_logic;
SIGNAL nx40241z675 : std_logic;
SIGNAL nx40241z674 : std_logic;
SIGNAL nx40241z682 : std_logic;
SIGNAL nx40241z681 : std_logic;
SIGNAL nx40241z684 : std_logic;
SIGNAL nx40241z683 : std_logic;
SIGNAL nx40241z680 : std_logic;
SIGNAL nx40241z687 : std_logic;
SIGNAL nx40241z686 : std_logic;
SIGNAL nx40241z688 : std_logic;
SIGNAL nx40241z685 : std_logic;
SIGNAL nx40241z692 : std_logic;
SIGNAL nx40241z693 : std_logic;
SIGNAL nx40241z691 : std_logic;
SIGNAL nx40241z690 : std_logic;
SIGNAL nx40241z694 : std_logic;
SIGNAL nx40241z689 : std_logic;
SIGNAL nx40241z679 : std_logic;
SIGNAL \ix40241z55203|nx52761z3\ : std_logic;
SIGNAL \ix40241z55203|nx43923z3\ : std_logic;
SIGNAL \ix40241z55203|nx37944z3\ : std_logic;
SIGNAL \ix40241z55203|nx6796z2\ : std_logic;
SIGNAL \ix40241z55203|nx42409z2\ : std_logic;
SIGNAL \ix40241z55203|nx8021z2\ : std_logic;
SIGNAL \ix40241z55203|nx26367z2\ : std_logic;
SIGNAL \ix40241z55203|nx22838z2\ : std_logic;
SIGNAL \ix40241z55203|nx53986z2\ : std_logic;
SIGNAL \ix40241z55203|nx12592z2\ : std_logic;
SIGNAL \ix40241z55203|nx18556z2\ : std_logic;
SIGNAL \ix40241z55203|nx49704z2\ : std_logic;
SIGNAL \ix40241z55203|nx32163z2\ : std_logic;
SIGNAL \ix40241z55203|nx64521z2\ : std_logic;
SIGNAL \ix40241z55203|nx48190z2\ : std_logic;
SIGNAL \ix40241z55203|nx51734z2\ : std_logic;
SIGNAL \ix40241z55203|nx20586z2\ : std_logic;
SIGNAL \ix40241z55203|nx28619z2\ : std_logic;
SIGNAL \ix40241z55203|nx5769z2\ : std_logic;
SIGNAL \ix40241z55203|nx22100z2\ : std_logic;
SIGNAL \ix40241z55203|nx59010z3\ : std_logic;
SIGNAL \ix40241z25289|nx15253z1\ : std_logic;
SIGNAL \ix40241z25289|nx1078z1\ : std_logic;
SIGNAL \ix40241z25289|nx35466z1\ : std_logic;
SIGNAL \ix40241z25289|nx61218z1\ : std_logic;
SIGNAL \ix40241z25289|nx20649z1\ : std_logic;
SIGNAL \ix40241z25289|nx55037z1\ : std_logic;
SIGNAL \ix40241z25289|nx59704z1\ : std_logic;
SIGNAL \ix40241z25289|nx25316z1\ : std_logic;
SIGNAL \ix40241z25289|nx9072z1\ : std_logic;
SIGNAL \ix40241z25289|nx40133z1\ : std_logic;
SIGNAL \ix40241z25289|nx5745z1\ : std_logic;
SIGNAL \ix40241z25289|nx10586z1\ : std_logic;
SIGNAL \ix40241z25289|nx20562z1\ : std_logic;
SIGNAL \ix40241z25289|nx51710z1\ : std_logic;
SIGNAL \ix40241z25289|nx30157z1\ : std_logic;
SIGNAL \ix40241z25289|nx64545z1\ : std_logic;
SIGNAL \ix40241z25289|nx50196z1\ : std_logic;
SIGNAL \ix40241z25289|nx49728z1\ : std_logic;
SIGNAL \ix40241z25289|nx18580z1\ : std_logic;
SIGNAL \ix40241z25289|nx30625z1\ : std_logic;
SIGNAL \ix40241z25289|nx46199z2\ : std_logic;
SIGNAL \ADC_amplitude_out_dup_0_18_\ : std_logic;
SIGNAL \ADC_amplitude_out_dup_0_17_\ : std_logic;
SIGNAL \ADC_amplitude_out_dup_0_16_\ : std_logic;
SIGNAL \ADC_amplitude_out_dup_0_15_\ : std_logic;
SIGNAL \ADC_amplitude_out_dup_0_14_\ : std_logic;
SIGNAL \ADC_amplitude_out_dup_0_13_\ : std_logic;
SIGNAL \ADC_amplitude_out_dup_0_12_\ : std_logic;
SIGNAL \ADC_amplitude_out_dup_0_11_\ : std_logic;
SIGNAL \ADC_amplitude_out_dup_0_10_\ : std_logic;
SIGNAL \ADC_amplitude_out_dup_0_9_\ : std_logic;
SIGNAL \ADC_amplitude_out_dup_0_8_\ : std_logic;
SIGNAL \ADC_amplitude_out_dup_0_7_\ : std_logic;
SIGNAL \ADC_amplitude_out_dup_0_6_\ : std_logic;
SIGNAL \ADC_amplitude_out_dup_0_5_\ : std_logic;
SIGNAL \ADC_amplitude_out_dup_0_4_\ : std_logic;
SIGNAL \ADC_amplitude_out_dup_0_3_\ : std_logic;
SIGNAL \ADC_amplitude_out_dup_0_2_\ : std_logic;
SIGNAL \ADC_amplitude_out_dup_0_1_\ : std_logic;
SIGNAL \ADC_amplitude_out_dup_0_0_\ : std_logic;
SIGNAL right_gain_0n0s2 : std_logic_vector(4 DOWNTO 1);
SIGNAL \left_gain_multu7_0|rx24\ : std_logic_vector(4 DOWNTO 1);
SIGNAL \left_gain_multu7_0|rx25\ : std_logic_vector(4 DOWNTO 1);
SIGNAL rtlc1n0_divs_1i3_rtlcm_0_out_27_f1 : std_logic_vector(21 DOWNTO 0);
SIGNAL \ix40241z25289|d\ : std_logic_vector(21 DOWNTO 0);
SIGNAL \ix40241z55203|d\ : std_logic_vector(21 DOWNTO 0);
SIGNAL rtlc1n0_1n1s3 : std_logic_vector(27 DOWNTO 0);
SIGNAL \ix40241z36007|d\ : std_logic_vector(26 DOWNTO 0);
SIGNAL \ix40241z44271|d\ : std_logic_vector(20 DOWNTO 0);
SIGNAL rtlc1n0_1n1s5 : std_logic_vector(27 DOWNTO 0);
SIGNAL ADC_amplitude_in_int : std_logic_vector(19 DOWNTO 0);
SIGNAL \ix40241z33349|d\ : std_logic_vector(19 DOWNTO 0);
SIGNAL settings_vector_int : std_logic_vector(3 DOWNTO 0);
SIGNAL right_gain : std_logic_vector(6 DOWNTO 0);
SIGNAL \ix40241z55207|d\ : std_logic_vector(21 DOWNTO 0);
SIGNAL \left_gain_multu7_0|d\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \ix40241z53050|d\ : std_logic_vector(16 DOWNTO 0);
SIGNAL \ix40241z55205|d\ : std_logic_vector(21 DOWNTO 0);
SIGNAL rtlc1n0_divs_1i3_rtlcm_0_i : std_logic_vector(3 DOWNTO 0);
SIGNAL \ALT_INV_reset_int~clkctrl_outclk\ : std_logic;
SIGNAL \ALT_INV_reg_pipe_cycloneive_mac_mult_0_datab_0_~q\ : std_logic;
SIGNAL \ALT_INV_reg_pipe_cycloneive_mac_mult_0_dataa_0_~q\ : std_logic;
SIGNAL \ALT_INV_reg_balance_level_2__dup~q\ : std_logic;

COMPONENT hard_block
    PORT (
	devoe : IN std_logic;
	devclrn : IN std_logic;
	devpor : IN std_logic);
END COMPONENT;

BEGIN

ww_ADC_amplitude_in <= ADC_amplitude_in;
ww_ADC_channel_in <= ADC_channel_in;
ww_clk <= clk;
ww_reset <= reset;
ww_settings_vector <= settings_vector;
ADC_amplitude_out <= ww_ADC_amplitude_out;
ADC_channel_out <= ww_ADC_channel_out;
balance_out <= ww_balance_out;
volume_out <= ww_volume_out;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

cycloneive_mac_out_7_DATAA_bus <= (nx60418z1 & nx60418z2 & nx60418z3 & nx60418z4 & nx60418z5 & nx60418z6 & nx60418z7 & nx60418z8 & nx60418z9 & nx60418z10 & nx60418z11 & nx60418z12 & nx60418z13 & nx60418z14 & nx60418z15 & nx60418z16 & nx60418z17 & 
nx60418z18 & nx60418z19 & nx60418z20 & nx60418z21 & nx60418z22 & nx60418z23 & nx60418z24 & nx60418z25 & nx60418z26 & nx60418z27 & nx60418z28 & nx60418z29 & nx60418z30 & nx60418z31 & nx60418z32 & nx60418z33 & nx60418z34 & nx60418z35 & nx60418z36);

rtlc1n0_1n1s5(0) <= cycloneive_mac_out_7_DATAOUT_bus(0);
rtlc1n0_1n1s5(1) <= cycloneive_mac_out_7_DATAOUT_bus(1);
rtlc1n0_1n1s5(2) <= cycloneive_mac_out_7_DATAOUT_bus(2);
rtlc1n0_1n1s5(3) <= cycloneive_mac_out_7_DATAOUT_bus(3);
rtlc1n0_1n1s5(4) <= cycloneive_mac_out_7_DATAOUT_bus(4);
rtlc1n0_1n1s5(5) <= cycloneive_mac_out_7_DATAOUT_bus(5);
rtlc1n0_1n1s5(6) <= cycloneive_mac_out_7_DATAOUT_bus(6);
rtlc1n0_1n1s5(7) <= cycloneive_mac_out_7_DATAOUT_bus(7);
rtlc1n0_1n1s5(8) <= cycloneive_mac_out_7_DATAOUT_bus(8);
rtlc1n0_1n1s5(9) <= cycloneive_mac_out_7_DATAOUT_bus(9);
rtlc1n0_1n1s5(10) <= cycloneive_mac_out_7_DATAOUT_bus(10);
rtlc1n0_1n1s5(11) <= cycloneive_mac_out_7_DATAOUT_bus(11);
rtlc1n0_1n1s5(12) <= cycloneive_mac_out_7_DATAOUT_bus(12);
rtlc1n0_1n1s5(13) <= cycloneive_mac_out_7_DATAOUT_bus(13);
rtlc1n0_1n1s5(14) <= cycloneive_mac_out_7_DATAOUT_bus(14);
rtlc1n0_1n1s5(15) <= cycloneive_mac_out_7_DATAOUT_bus(15);
rtlc1n0_1n1s5(16) <= cycloneive_mac_out_7_DATAOUT_bus(16);
rtlc1n0_1n1s5(17) <= cycloneive_mac_out_7_DATAOUT_bus(17);
nx40241z30 <= cycloneive_mac_out_7_DATAOUT_bus(18);
nx40241z27 <= cycloneive_mac_out_7_DATAOUT_bus(19);
nx40241z24 <= cycloneive_mac_out_7_DATAOUT_bus(20);
nx40241z21 <= cycloneive_mac_out_7_DATAOUT_bus(21);
nx40241z18 <= cycloneive_mac_out_7_DATAOUT_bus(22);
nx40241z15 <= cycloneive_mac_out_7_DATAOUT_bus(23);
nx40241z12 <= cycloneive_mac_out_7_DATAOUT_bus(24);
nx40241z9 <= cycloneive_mac_out_7_DATAOUT_bus(25);
nx40241z6 <= cycloneive_mac_out_7_DATAOUT_bus(26);
nx40241z3 <= cycloneive_mac_out_7_DATAOUT_bus(27);
\cycloneive_mac_out_7~DATAOUT28\ <= cycloneive_mac_out_7_DATAOUT_bus(28);
\cycloneive_mac_out_7~DATAOUT29\ <= cycloneive_mac_out_7_DATAOUT_bus(29);
\cycloneive_mac_out_7~DATAOUT30\ <= cycloneive_mac_out_7_DATAOUT_bus(30);
\cycloneive_mac_out_7~DATAOUT31\ <= cycloneive_mac_out_7_DATAOUT_bus(31);
\cycloneive_mac_out_7~DATAOUT32\ <= cycloneive_mac_out_7_DATAOUT_bus(32);
\cycloneive_mac_out_7~DATAOUT33\ <= cycloneive_mac_out_7_DATAOUT_bus(33);
\cycloneive_mac_out_7~DATAOUT34\ <= cycloneive_mac_out_7_DATAOUT_bus(34);
\cycloneive_mac_out_7~DATAOUT35\ <= cycloneive_mac_out_7_DATAOUT_bus(35);

cycloneive_mac_out_9_DATAA_bus <= (nx60420z1 & nx60420z2 & nx60420z3 & nx60420z4 & nx60420z5 & nx60420z6 & nx60420z7 & nx60420z8 & nx60420z9 & nx60420z10 & nx60420z11 & nx60420z12 & nx60420z13 & nx60420z14 & nx60420z15 & nx60420z16 & nx60420z17 & 
nx60420z18);

nx40241z31 <= cycloneive_mac_out_9_DATAOUT_bus(0);
nx40241z28 <= cycloneive_mac_out_9_DATAOUT_bus(1);
nx40241z25 <= cycloneive_mac_out_9_DATAOUT_bus(2);
nx40241z22 <= cycloneive_mac_out_9_DATAOUT_bus(3);
nx40241z19 <= cycloneive_mac_out_9_DATAOUT_bus(4);
nx40241z16 <= cycloneive_mac_out_9_DATAOUT_bus(5);
nx40241z13 <= cycloneive_mac_out_9_DATAOUT_bus(6);
nx40241z10 <= cycloneive_mac_out_9_DATAOUT_bus(7);
nx40241z7 <= cycloneive_mac_out_9_DATAOUT_bus(8);
nx40241z4 <= cycloneive_mac_out_9_DATAOUT_bus(9);
\cycloneive_mac_out_9~DATAOUT10\ <= cycloneive_mac_out_9_DATAOUT_bus(10);
\cycloneive_mac_out_9~DATAOUT11\ <= cycloneive_mac_out_9_DATAOUT_bus(11);
\cycloneive_mac_out_9~DATAOUT12\ <= cycloneive_mac_out_9_DATAOUT_bus(12);
\cycloneive_mac_out_9~DATAOUT13\ <= cycloneive_mac_out_9_DATAOUT_bus(13);
\cycloneive_mac_out_9~DATAOUT14\ <= cycloneive_mac_out_9_DATAOUT_bus(14);
\cycloneive_mac_out_9~DATAOUT15\ <= cycloneive_mac_out_9_DATAOUT_bus(15);
\cycloneive_mac_out_9~DATAOUT16\ <= cycloneive_mac_out_9_DATAOUT_bus(16);
\cycloneive_mac_out_9~DATAOUT17\ <= cycloneive_mac_out_9_DATAOUT_bus(17);

cycloneive_mac_out_3_DATAA_bus <= (nx60414z1 & nx60414z2 & nx60414z3 & nx60414z4 & nx60414z5 & nx60414z6 & nx60414z7 & nx60414z8 & nx60414z9 & nx60414z10 & nx60414z11 & nx60414z12 & nx60414z13 & nx60414z14 & nx60414z15 & nx60414z16 & nx60414z17 & 
nx60414z18 & nx60414z19 & nx60414z20 & nx60414z21 & nx60414z22 & nx60414z23 & nx60414z24 & nx60414z25 & nx60414z26 & nx60414z27 & nx60414z28 & nx60414z29 & nx60414z30 & nx60414z31 & nx60414z32 & nx60414z33 & nx60414z34 & nx60414z35 & nx60414z36);

rtlc1n0_1n1s3(0) <= cycloneive_mac_out_3_DATAOUT_bus(0);
rtlc1n0_1n1s3(1) <= cycloneive_mac_out_3_DATAOUT_bus(1);
rtlc1n0_1n1s3(2) <= cycloneive_mac_out_3_DATAOUT_bus(2);
rtlc1n0_1n1s3(3) <= cycloneive_mac_out_3_DATAOUT_bus(3);
rtlc1n0_1n1s3(4) <= cycloneive_mac_out_3_DATAOUT_bus(4);
rtlc1n0_1n1s3(5) <= cycloneive_mac_out_3_DATAOUT_bus(5);
rtlc1n0_1n1s3(6) <= cycloneive_mac_out_3_DATAOUT_bus(6);
rtlc1n0_1n1s3(7) <= cycloneive_mac_out_3_DATAOUT_bus(7);
rtlc1n0_1n1s3(8) <= cycloneive_mac_out_3_DATAOUT_bus(8);
rtlc1n0_1n1s3(9) <= cycloneive_mac_out_3_DATAOUT_bus(9);
rtlc1n0_1n1s3(10) <= cycloneive_mac_out_3_DATAOUT_bus(10);
rtlc1n0_1n1s3(11) <= cycloneive_mac_out_3_DATAOUT_bus(11);
rtlc1n0_1n1s3(12) <= cycloneive_mac_out_3_DATAOUT_bus(12);
rtlc1n0_1n1s3(13) <= cycloneive_mac_out_3_DATAOUT_bus(13);
rtlc1n0_1n1s3(14) <= cycloneive_mac_out_3_DATAOUT_bus(14);
rtlc1n0_1n1s3(15) <= cycloneive_mac_out_3_DATAOUT_bus(15);
rtlc1n0_1n1s3(16) <= cycloneive_mac_out_3_DATAOUT_bus(16);
rtlc1n0_1n1s3(17) <= cycloneive_mac_out_3_DATAOUT_bus(17);
nx40241z60 <= cycloneive_mac_out_3_DATAOUT_bus(18);
nx40241z57 <= cycloneive_mac_out_3_DATAOUT_bus(19);
nx40241z54 <= cycloneive_mac_out_3_DATAOUT_bus(20);
nx40241z51 <= cycloneive_mac_out_3_DATAOUT_bus(21);
nx40241z48 <= cycloneive_mac_out_3_DATAOUT_bus(22);
nx40241z45 <= cycloneive_mac_out_3_DATAOUT_bus(23);
nx40241z42 <= cycloneive_mac_out_3_DATAOUT_bus(24);
nx40241z39 <= cycloneive_mac_out_3_DATAOUT_bus(25);
nx40241z36 <= cycloneive_mac_out_3_DATAOUT_bus(26);
nx40241z33 <= cycloneive_mac_out_3_DATAOUT_bus(27);
\cycloneive_mac_out_3~DATAOUT28\ <= cycloneive_mac_out_3_DATAOUT_bus(28);
\cycloneive_mac_out_3~DATAOUT29\ <= cycloneive_mac_out_3_DATAOUT_bus(29);
\cycloneive_mac_out_3~DATAOUT30\ <= cycloneive_mac_out_3_DATAOUT_bus(30);
\cycloneive_mac_out_3~DATAOUT31\ <= cycloneive_mac_out_3_DATAOUT_bus(31);
\cycloneive_mac_out_3~DATAOUT32\ <= cycloneive_mac_out_3_DATAOUT_bus(32);
\cycloneive_mac_out_3~DATAOUT33\ <= cycloneive_mac_out_3_DATAOUT_bus(33);
\cycloneive_mac_out_3~DATAOUT34\ <= cycloneive_mac_out_3_DATAOUT_bus(34);
\cycloneive_mac_out_3~DATAOUT35\ <= cycloneive_mac_out_3_DATAOUT_bus(35);

cycloneive_mac_out_5_DATAA_bus <= (nx60416z1 & nx60416z2 & nx60416z3 & nx60416z4 & nx60416z5 & nx60416z6 & nx60416z7 & nx60416z8 & nx60416z9 & nx60416z10 & nx60416z11 & nx60416z12 & nx60416z13 & nx60416z14 & nx60416z15 & nx60416z16 & nx60416z17 & 
nx60416z18);

nx40241z61 <= cycloneive_mac_out_5_DATAOUT_bus(0);
nx40241z58 <= cycloneive_mac_out_5_DATAOUT_bus(1);
nx40241z55 <= cycloneive_mac_out_5_DATAOUT_bus(2);
nx40241z52 <= cycloneive_mac_out_5_DATAOUT_bus(3);
nx40241z49 <= cycloneive_mac_out_5_DATAOUT_bus(4);
nx40241z46 <= cycloneive_mac_out_5_DATAOUT_bus(5);
nx40241z43 <= cycloneive_mac_out_5_DATAOUT_bus(6);
nx40241z40 <= cycloneive_mac_out_5_DATAOUT_bus(7);
nx40241z37 <= cycloneive_mac_out_5_DATAOUT_bus(8);
nx40241z34 <= cycloneive_mac_out_5_DATAOUT_bus(9);
\cycloneive_mac_out_5~DATAOUT10\ <= cycloneive_mac_out_5_DATAOUT_bus(10);
\cycloneive_mac_out_5~DATAOUT11\ <= cycloneive_mac_out_5_DATAOUT_bus(11);
\cycloneive_mac_out_5~DATAOUT12\ <= cycloneive_mac_out_5_DATAOUT_bus(12);
\cycloneive_mac_out_5~DATAOUT13\ <= cycloneive_mac_out_5_DATAOUT_bus(13);
\cycloneive_mac_out_5~DATAOUT14\ <= cycloneive_mac_out_5_DATAOUT_bus(14);
\cycloneive_mac_out_5~DATAOUT15\ <= cycloneive_mac_out_5_DATAOUT_bus(15);
\cycloneive_mac_out_5~DATAOUT16\ <= cycloneive_mac_out_5_DATAOUT_bus(16);
\cycloneive_mac_out_5~DATAOUT17\ <= cycloneive_mac_out_5_DATAOUT_bus(17);

cycloneive_mac_mult_6_DATAA_bus <= (ADC_amplitude_in_int(17) & ADC_amplitude_in_int(16) & ADC_amplitude_in_int(15) & ADC_amplitude_in_int(14) & ADC_amplitude_in_int(13) & ADC_amplitude_in_int(12) & ADC_amplitude_in_int(11) & 
ADC_amplitude_in_int(10) & ADC_amplitude_in_int(9) & ADC_amplitude_in_int(8) & ADC_amplitude_in_int(7) & ADC_amplitude_in_int(6) & ADC_amplitude_in_int(5) & ADC_amplitude_in_int(4) & ADC_amplitude_in_int(3) & ADC_amplitude_in_int(2) & 
ADC_amplitude_in_int(1) & ADC_amplitude_in_int(0));

cycloneive_mac_mult_6_DATAB_bus <= (gnd & gnd & gnd & gnd & gnd & gnd & gnd & gnd & gnd & gnd & gnd & right_gain(6) & right_gain(5) & right_gain(4) & right_gain(3) & right_gain(2) & right_gain(1) & right_gain(0));

nx60418z36 <= cycloneive_mac_mult_6_DATAOUT_bus(0);
nx60418z35 <= cycloneive_mac_mult_6_DATAOUT_bus(1);
nx60418z34 <= cycloneive_mac_mult_6_DATAOUT_bus(2);
nx60418z33 <= cycloneive_mac_mult_6_DATAOUT_bus(3);
nx60418z32 <= cycloneive_mac_mult_6_DATAOUT_bus(4);
nx60418z31 <= cycloneive_mac_mult_6_DATAOUT_bus(5);
nx60418z30 <= cycloneive_mac_mult_6_DATAOUT_bus(6);
nx60418z29 <= cycloneive_mac_mult_6_DATAOUT_bus(7);
nx60418z28 <= cycloneive_mac_mult_6_DATAOUT_bus(8);
nx60418z27 <= cycloneive_mac_mult_6_DATAOUT_bus(9);
nx60418z26 <= cycloneive_mac_mult_6_DATAOUT_bus(10);
nx60418z25 <= cycloneive_mac_mult_6_DATAOUT_bus(11);
nx60418z24 <= cycloneive_mac_mult_6_DATAOUT_bus(12);
nx60418z23 <= cycloneive_mac_mult_6_DATAOUT_bus(13);
nx60418z22 <= cycloneive_mac_mult_6_DATAOUT_bus(14);
nx60418z21 <= cycloneive_mac_mult_6_DATAOUT_bus(15);
nx60418z20 <= cycloneive_mac_mult_6_DATAOUT_bus(16);
nx60418z19 <= cycloneive_mac_mult_6_DATAOUT_bus(17);
nx60418z18 <= cycloneive_mac_mult_6_DATAOUT_bus(18);
nx60418z17 <= cycloneive_mac_mult_6_DATAOUT_bus(19);
nx60418z16 <= cycloneive_mac_mult_6_DATAOUT_bus(20);
nx60418z15 <= cycloneive_mac_mult_6_DATAOUT_bus(21);
nx60418z14 <= cycloneive_mac_mult_6_DATAOUT_bus(22);
nx60418z13 <= cycloneive_mac_mult_6_DATAOUT_bus(23);
nx60418z12 <= cycloneive_mac_mult_6_DATAOUT_bus(24);
nx60418z11 <= cycloneive_mac_mult_6_DATAOUT_bus(25);
nx60418z10 <= cycloneive_mac_mult_6_DATAOUT_bus(26);
nx60418z9 <= cycloneive_mac_mult_6_DATAOUT_bus(27);
nx60418z8 <= cycloneive_mac_mult_6_DATAOUT_bus(28);
nx60418z7 <= cycloneive_mac_mult_6_DATAOUT_bus(29);
nx60418z6 <= cycloneive_mac_mult_6_DATAOUT_bus(30);
nx60418z5 <= cycloneive_mac_mult_6_DATAOUT_bus(31);
nx60418z4 <= cycloneive_mac_mult_6_DATAOUT_bus(32);
nx60418z3 <= cycloneive_mac_mult_6_DATAOUT_bus(33);
nx60418z2 <= cycloneive_mac_mult_6_DATAOUT_bus(34);
nx60418z1 <= cycloneive_mac_mult_6_DATAOUT_bus(35);

cycloneive_mac_mult_8_DATAA_bus <= (ADC_amplitude_in_int(19) & ADC_amplitude_in_int(19) & ADC_amplitude_in_int(19) & ADC_amplitude_in_int(19) & ADC_amplitude_in_int(19) & ADC_amplitude_in_int(19) & ADC_amplitude_in_int(19) & 
ADC_amplitude_in_int(19) & ADC_amplitude_in_int(18));

cycloneive_mac_mult_8_DATAB_bus <= (gnd & gnd & right_gain(6) & right_gain(5) & right_gain(4) & right_gain(3) & right_gain(2) & right_gain(1) & right_gain(0));

nx60420z18 <= cycloneive_mac_mult_8_DATAOUT_bus(0);
nx60420z17 <= cycloneive_mac_mult_8_DATAOUT_bus(1);
nx60420z16 <= cycloneive_mac_mult_8_DATAOUT_bus(2);
nx60420z15 <= cycloneive_mac_mult_8_DATAOUT_bus(3);
nx60420z14 <= cycloneive_mac_mult_8_DATAOUT_bus(4);
nx60420z13 <= cycloneive_mac_mult_8_DATAOUT_bus(5);
nx60420z12 <= cycloneive_mac_mult_8_DATAOUT_bus(6);
nx60420z11 <= cycloneive_mac_mult_8_DATAOUT_bus(7);
nx60420z10 <= cycloneive_mac_mult_8_DATAOUT_bus(8);
nx60420z9 <= cycloneive_mac_mult_8_DATAOUT_bus(9);
nx60420z8 <= cycloneive_mac_mult_8_DATAOUT_bus(10);
nx60420z7 <= cycloneive_mac_mult_8_DATAOUT_bus(11);
nx60420z6 <= cycloneive_mac_mult_8_DATAOUT_bus(12);
nx60420z5 <= cycloneive_mac_mult_8_DATAOUT_bus(13);
nx60420z4 <= cycloneive_mac_mult_8_DATAOUT_bus(14);
nx60420z3 <= cycloneive_mac_mult_8_DATAOUT_bus(15);
nx60420z2 <= cycloneive_mac_mult_8_DATAOUT_bus(16);
nx60420z1 <= cycloneive_mac_mult_8_DATAOUT_bus(17);

cycloneive_mac_mult_2_DATAA_bus <= (ADC_amplitude_in_int(17) & ADC_amplitude_in_int(16) & ADC_amplitude_in_int(15) & ADC_amplitude_in_int(14) & ADC_amplitude_in_int(13) & ADC_amplitude_in_int(12) & ADC_amplitude_in_int(11) & 
ADC_amplitude_in_int(10) & ADC_amplitude_in_int(9) & ADC_amplitude_in_int(8) & ADC_amplitude_in_int(7) & ADC_amplitude_in_int(6) & ADC_amplitude_in_int(5) & ADC_amplitude_in_int(4) & ADC_amplitude_in_int(3) & ADC_amplitude_in_int(2) & 
ADC_amplitude_in_int(1) & ADC_amplitude_in_int(0));

cycloneive_mac_mult_2_DATAB_bus <= (gnd & gnd & gnd & gnd & gnd & gnd & gnd & gnd & gnd & gnd & gnd & \left_gain_multu7_0|d\(6) & \left_gain_multu7_0|d\(5) & \left_gain_multu7_0|d\(4) & \left_gain_multu7_0|d\(3) & \left_gain_multu7_0|d\(2) & 
\left_gain_multu7_0|d\(1) & \left_gain_multu7_0|d\(0));

nx60414z36 <= cycloneive_mac_mult_2_DATAOUT_bus(0);
nx60414z35 <= cycloneive_mac_mult_2_DATAOUT_bus(1);
nx60414z34 <= cycloneive_mac_mult_2_DATAOUT_bus(2);
nx60414z33 <= cycloneive_mac_mult_2_DATAOUT_bus(3);
nx60414z32 <= cycloneive_mac_mult_2_DATAOUT_bus(4);
nx60414z31 <= cycloneive_mac_mult_2_DATAOUT_bus(5);
nx60414z30 <= cycloneive_mac_mult_2_DATAOUT_bus(6);
nx60414z29 <= cycloneive_mac_mult_2_DATAOUT_bus(7);
nx60414z28 <= cycloneive_mac_mult_2_DATAOUT_bus(8);
nx60414z27 <= cycloneive_mac_mult_2_DATAOUT_bus(9);
nx60414z26 <= cycloneive_mac_mult_2_DATAOUT_bus(10);
nx60414z25 <= cycloneive_mac_mult_2_DATAOUT_bus(11);
nx60414z24 <= cycloneive_mac_mult_2_DATAOUT_bus(12);
nx60414z23 <= cycloneive_mac_mult_2_DATAOUT_bus(13);
nx60414z22 <= cycloneive_mac_mult_2_DATAOUT_bus(14);
nx60414z21 <= cycloneive_mac_mult_2_DATAOUT_bus(15);
nx60414z20 <= cycloneive_mac_mult_2_DATAOUT_bus(16);
nx60414z19 <= cycloneive_mac_mult_2_DATAOUT_bus(17);
nx60414z18 <= cycloneive_mac_mult_2_DATAOUT_bus(18);
nx60414z17 <= cycloneive_mac_mult_2_DATAOUT_bus(19);
nx60414z16 <= cycloneive_mac_mult_2_DATAOUT_bus(20);
nx60414z15 <= cycloneive_mac_mult_2_DATAOUT_bus(21);
nx60414z14 <= cycloneive_mac_mult_2_DATAOUT_bus(22);
nx60414z13 <= cycloneive_mac_mult_2_DATAOUT_bus(23);
nx60414z12 <= cycloneive_mac_mult_2_DATAOUT_bus(24);
nx60414z11 <= cycloneive_mac_mult_2_DATAOUT_bus(25);
nx60414z10 <= cycloneive_mac_mult_2_DATAOUT_bus(26);
nx60414z9 <= cycloneive_mac_mult_2_DATAOUT_bus(27);
nx60414z8 <= cycloneive_mac_mult_2_DATAOUT_bus(28);
nx60414z7 <= cycloneive_mac_mult_2_DATAOUT_bus(29);
nx60414z6 <= cycloneive_mac_mult_2_DATAOUT_bus(30);
nx60414z5 <= cycloneive_mac_mult_2_DATAOUT_bus(31);
nx60414z4 <= cycloneive_mac_mult_2_DATAOUT_bus(32);
nx60414z3 <= cycloneive_mac_mult_2_DATAOUT_bus(33);
nx60414z2 <= cycloneive_mac_mult_2_DATAOUT_bus(34);
nx60414z1 <= cycloneive_mac_mult_2_DATAOUT_bus(35);

cycloneive_mac_mult_4_DATAA_bus <= (ADC_amplitude_in_int(19) & ADC_amplitude_in_int(19) & ADC_amplitude_in_int(19) & ADC_amplitude_in_int(19) & ADC_amplitude_in_int(19) & ADC_amplitude_in_int(19) & ADC_amplitude_in_int(19) & 
ADC_amplitude_in_int(19) & ADC_amplitude_in_int(18));

cycloneive_mac_mult_4_DATAB_bus <= (gnd & gnd & \left_gain_multu7_0|d\(6) & \left_gain_multu7_0|d\(5) & \left_gain_multu7_0|d\(4) & \left_gain_multu7_0|d\(3) & \left_gain_multu7_0|d\(2) & \left_gain_multu7_0|d\(1) & \left_gain_multu7_0|d\(0)
);

nx60416z18 <= cycloneive_mac_mult_4_DATAOUT_bus(0);
nx60416z17 <= cycloneive_mac_mult_4_DATAOUT_bus(1);
nx60416z16 <= cycloneive_mac_mult_4_DATAOUT_bus(2);
nx60416z15 <= cycloneive_mac_mult_4_DATAOUT_bus(3);
nx60416z14 <= cycloneive_mac_mult_4_DATAOUT_bus(4);
nx60416z13 <= cycloneive_mac_mult_4_DATAOUT_bus(5);
nx60416z12 <= cycloneive_mac_mult_4_DATAOUT_bus(6);
nx60416z11 <= cycloneive_mac_mult_4_DATAOUT_bus(7);
nx60416z10 <= cycloneive_mac_mult_4_DATAOUT_bus(8);
nx60416z9 <= cycloneive_mac_mult_4_DATAOUT_bus(9);
nx60416z8 <= cycloneive_mac_mult_4_DATAOUT_bus(10);
nx60416z7 <= cycloneive_mac_mult_4_DATAOUT_bus(11);
nx60416z6 <= cycloneive_mac_mult_4_DATAOUT_bus(12);
nx60416z5 <= cycloneive_mac_mult_4_DATAOUT_bus(13);
nx60416z4 <= cycloneive_mac_mult_4_DATAOUT_bus(14);
nx60416z3 <= cycloneive_mac_mult_4_DATAOUT_bus(15);
nx60416z2 <= cycloneive_mac_mult_4_DATAOUT_bus(16);
nx60416z1 <= cycloneive_mac_mult_4_DATAOUT_bus(17);

cycloneive_mac_out_1_DATAA_bus <= (nx60412z1 & nx60412z2 & nx60412z3 & nx60412z4 & nx60412z5 & nx60412z6 & nx60412z7 & nx60412z8 & nx60412z9 & nx60412z10 & nx60412z11 & nx60412z12 & nx60412z13 & nx60412z14 & nx60412z15 & nx60412z16 & nx60412z17 & 
nx60412z18);

right_gain(0) <= cycloneive_mac_out_1_DATAOUT_bus(0);
right_gain(1) <= cycloneive_mac_out_1_DATAOUT_bus(1);
right_gain(2) <= cycloneive_mac_out_1_DATAOUT_bus(2);
right_gain(3) <= cycloneive_mac_out_1_DATAOUT_bus(3);
right_gain(4) <= cycloneive_mac_out_1_DATAOUT_bus(4);
right_gain(5) <= cycloneive_mac_out_1_DATAOUT_bus(5);
right_gain(6) <= cycloneive_mac_out_1_DATAOUT_bus(6);
\cycloneive_mac_out_1~DATAOUT7\ <= cycloneive_mac_out_1_DATAOUT_bus(7);
\cycloneive_mac_out_1~DATAOUT8\ <= cycloneive_mac_out_1_DATAOUT_bus(8);
\cycloneive_mac_out_1~DATAOUT9\ <= cycloneive_mac_out_1_DATAOUT_bus(9);
\cycloneive_mac_out_1~DATAOUT10\ <= cycloneive_mac_out_1_DATAOUT_bus(10);
\cycloneive_mac_out_1~DATAOUT11\ <= cycloneive_mac_out_1_DATAOUT_bus(11);
\cycloneive_mac_out_1~DATAOUT12\ <= cycloneive_mac_out_1_DATAOUT_bus(12);
\cycloneive_mac_out_1~DATAOUT13\ <= cycloneive_mac_out_1_DATAOUT_bus(13);
\cycloneive_mac_out_1~DATAOUT14\ <= cycloneive_mac_out_1_DATAOUT_bus(14);
\cycloneive_mac_out_1~DATAOUT15\ <= cycloneive_mac_out_1_DATAOUT_bus(15);
\cycloneive_mac_out_1~DATAOUT16\ <= cycloneive_mac_out_1_DATAOUT_bus(16);
\cycloneive_mac_out_1~DATAOUT17\ <= cycloneive_mac_out_1_DATAOUT_bus(17);

cycloneive_mac_mult_0_DATAA_bus <= (right_gain_0n0s2(4) & right_gain_0n0s2(4) & right_gain_0n0s2(4) & right_gain_0n0s2(4) & right_gain_0n0s2(4) & right_gain_0n0s2(3) & right_gain_0n0s2(2) & right_gain_0n0s2(1) & NOT 
\reg_pipe_cycloneive_mac_mult_0_dataa_0_~q\);

cycloneive_mac_mult_0_DATAB_bus <= (gnd & gnd & gnd & gnd & gnd & nx30851z1 & nx3471z1 & nx4468z1 & NOT \reg_pipe_cycloneive_mac_mult_0_datab_0_~q\);

nx60412z18 <= cycloneive_mac_mult_0_DATAOUT_bus(0);
nx60412z17 <= cycloneive_mac_mult_0_DATAOUT_bus(1);
nx60412z16 <= cycloneive_mac_mult_0_DATAOUT_bus(2);
nx60412z15 <= cycloneive_mac_mult_0_DATAOUT_bus(3);
nx60412z14 <= cycloneive_mac_mult_0_DATAOUT_bus(4);
nx60412z13 <= cycloneive_mac_mult_0_DATAOUT_bus(5);
nx60412z12 <= cycloneive_mac_mult_0_DATAOUT_bus(6);
nx60412z11 <= cycloneive_mac_mult_0_DATAOUT_bus(7);
nx60412z10 <= cycloneive_mac_mult_0_DATAOUT_bus(8);
nx60412z9 <= cycloneive_mac_mult_0_DATAOUT_bus(9);
nx60412z8 <= cycloneive_mac_mult_0_DATAOUT_bus(10);
nx60412z7 <= cycloneive_mac_mult_0_DATAOUT_bus(11);
nx60412z6 <= cycloneive_mac_mult_0_DATAOUT_bus(12);
nx60412z5 <= cycloneive_mac_mult_0_DATAOUT_bus(13);
nx60412z4 <= cycloneive_mac_mult_0_DATAOUT_bus(14);
nx60412z3 <= cycloneive_mac_mult_0_DATAOUT_bus(15);
nx60412z2 <= cycloneive_mac_mult_0_DATAOUT_bus(16);
nx60412z1 <= cycloneive_mac_mult_0_DATAOUT_bus(17);

\reset_int~clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & reset_int);

\clk_int~clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & clk_int);
\ALT_INV_reset_int~clkctrl_outclk\ <= NOT \reset_int~clkctrl_outclk\;
\ALT_INV_reg_pipe_cycloneive_mac_mult_0_datab_0_~q\ <= NOT \reg_pipe_cycloneive_mac_mult_0_datab_0_~q\;
\ALT_INV_reg_pipe_cycloneive_mac_mult_0_dataa_0_~q\ <= NOT \reg_pipe_cycloneive_mac_mult_0_dataa_0_~q\;
\ALT_INV_reg_balance_level_2__dup~q\ <= NOT \reg_balance_level_2__dup~q\;
auto_generated_inst : hard_block
PORT MAP (
	devoe => ww_devoe,
	devclrn => ww_devclrn,
	devpor => ww_devpor);

-- Location: IOOBUF_X54_Y73_N2
\ADC_amplitude_out_obuf_19_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ix40241z25289|d\(21),
	devoe => ww_devoe,
	o => \ADC_amplitude_out_obuf_19_~o\);

-- Location: IOOBUF_X60_Y73_N9
\ADC_amplitude_out_obuf_18_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ADC_amplitude_out_dup_0_18_\,
	devoe => ww_devoe,
	o => \ADC_amplitude_out_obuf_18_~o\);

-- Location: IOOBUF_X67_Y73_N16
\ADC_amplitude_out_obuf_17_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ADC_amplitude_out_dup_0_17_\,
	devoe => ww_devoe,
	o => \ADC_amplitude_out_obuf_17_~o\);

-- Location: IOOBUF_X62_Y73_N16
\ADC_amplitude_out_obuf_16_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ADC_amplitude_out_dup_0_16_\,
	devoe => ww_devoe,
	o => \ADC_amplitude_out_obuf_16_~o\);

-- Location: IOOBUF_X65_Y73_N9
\ADC_amplitude_out_obuf_15_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ADC_amplitude_out_dup_0_15_\,
	devoe => ww_devoe,
	o => \ADC_amplitude_out_obuf_15_~o\);

-- Location: IOOBUF_X65_Y73_N16
\ADC_amplitude_out_obuf_14_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ADC_amplitude_out_dup_0_14_\,
	devoe => ww_devoe,
	o => \ADC_amplitude_out_obuf_14_~o\);

-- Location: IOOBUF_X58_Y73_N16
\ADC_amplitude_out_obuf_13_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ADC_amplitude_out_dup_0_13_\,
	devoe => ww_devoe,
	o => \ADC_amplitude_out_obuf_13_~o\);

-- Location: IOOBUF_X60_Y73_N16
\ADC_amplitude_out_obuf_12_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ADC_amplitude_out_dup_0_12_\,
	devoe => ww_devoe,
	o => \ADC_amplitude_out_obuf_12_~o\);

-- Location: IOOBUF_X65_Y73_N23
\ADC_amplitude_out_obuf_11_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ADC_amplitude_out_dup_0_11_\,
	devoe => ww_devoe,
	o => \ADC_amplitude_out_obuf_11_~o\);

-- Location: IOOBUF_X58_Y73_N23
\ADC_amplitude_out_obuf_10_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ADC_amplitude_out_dup_0_10_\,
	devoe => ww_devoe,
	o => \ADC_amplitude_out_obuf_10_~o\);

-- Location: IOOBUF_X60_Y73_N23
\ADC_amplitude_out_obuf_9_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ADC_amplitude_out_dup_0_9_\,
	devoe => ww_devoe,
	o => \ADC_amplitude_out_obuf_9_~o\);

-- Location: IOOBUF_X62_Y73_N23
\ADC_amplitude_out_obuf_8_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ADC_amplitude_out_dup_0_8_\,
	devoe => ww_devoe,
	o => \ADC_amplitude_out_obuf_8_~o\);

-- Location: IOOBUF_X52_Y73_N16
\ADC_amplitude_out_obuf_7_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ADC_amplitude_out_dup_0_7_\,
	devoe => ww_devoe,
	o => \ADC_amplitude_out_obuf_7_~o\);

-- Location: IOOBUF_X58_Y73_N2
\ADC_amplitude_out_obuf_6_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ADC_amplitude_out_dup_0_6_\,
	devoe => ww_devoe,
	o => \ADC_amplitude_out_obuf_6_~o\);

-- Location: IOOBUF_X60_Y73_N2
\ADC_amplitude_out_obuf_5_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ADC_amplitude_out_dup_0_5_\,
	devoe => ww_devoe,
	o => \ADC_amplitude_out_obuf_5_~o\);

-- Location: IOOBUF_X58_Y73_N9
\ADC_amplitude_out_obuf_4_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ADC_amplitude_out_dup_0_4_\,
	devoe => ww_devoe,
	o => \ADC_amplitude_out_obuf_4_~o\);

-- Location: IOOBUF_X87_Y73_N23
\ADC_amplitude_out_obuf_3_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ADC_amplitude_out_dup_0_3_\,
	devoe => ww_devoe,
	o => \ADC_amplitude_out_obuf_3_~o\);

-- Location: IOOBUF_X54_Y73_N9
\ADC_amplitude_out_obuf_2_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ADC_amplitude_out_dup_0_2_\,
	devoe => ww_devoe,
	o => \ADC_amplitude_out_obuf_2_~o\);

-- Location: IOOBUF_X52_Y73_N23
\ADC_amplitude_out_obuf_1_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ADC_amplitude_out_dup_0_1_\,
	devoe => ww_devoe,
	o => \ADC_amplitude_out_obuf_1_~o\);

-- Location: IOOBUF_X67_Y73_N23
\ADC_amplitude_out_obuf_0_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ADC_amplitude_out_dup_0_0_\,
	devoe => ww_devoe,
	o => \ADC_amplitude_out_obuf_0_~o\);

-- Location: IOOBUF_X67_Y73_N9
ADC_channel_out_obuf : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => ADC_channel_in_int,
	devoe => ww_devoe,
	o => \ADC_channel_out_obuf~o\);

-- Location: IOOBUF_X89_Y73_N9
\balance_out_obuf_3_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \reg_balance_level_3__dup~q\,
	devoe => ww_devoe,
	o => \balance_out_obuf_3_~o\);

-- Location: IOOBUF_X81_Y73_N9
\balance_out_obuf_2_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALT_INV_reg_balance_level_2__dup~q\,
	devoe => ww_devoe,
	o => \balance_out_obuf_2_~o\);

-- Location: IOOBUF_X81_Y73_N23
\balance_out_obuf_1_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \reg_balance_level_1__dup~q\,
	devoe => ww_devoe,
	o => \balance_out_obuf_1_~o\);

-- Location: IOOBUF_X85_Y73_N23
\balance_out_obuf_0_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALT_INV_reg_pipe_cycloneive_mac_mult_0_dataa_0_~q\,
	devoe => ww_devoe,
	o => \balance_out_obuf_0_~o\);

-- Location: IOOBUF_X89_Y73_N16
\volume_out_obuf_3_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \reg_pipe_cycloneive_mac_mult_0_datab_3_~q\,
	devoe => ww_devoe,
	o => \volume_out_obuf_3_~o\);

-- Location: IOOBUF_X81_Y73_N16
\volume_out_obuf_2_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \reg_pipe_cycloneive_mac_mult_0_datab_2_~q\,
	devoe => ww_devoe,
	o => \volume_out_obuf_2_~o\);

-- Location: IOOBUF_X85_Y73_N16
\volume_out_obuf_1_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \reg_pipe_cycloneive_mac_mult_0_datab_1_~q\,
	devoe => ww_devoe,
	o => \volume_out_obuf_1_~o\);

-- Location: IOOBUF_X74_Y73_N23
\volume_out_obuf_0_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \reg_pipe_cycloneive_mac_mult_0_datab_0_~q\,
	devoe => ww_devoe,
	o => \volume_out_obuf_0_~o\);

-- Location: IOIBUF_X67_Y73_N1
ADC_channel_in_ibuf : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ADC_channel_in,
	o => ADC_channel_in_int);

-- Location: IOIBUF_X85_Y73_N1
\ADC_amplitude_in_ibuf_0_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ADC_amplitude_in(0),
	o => ADC_amplitude_in_int(0));

-- Location: IOIBUF_X79_Y73_N8
\ADC_amplitude_in_ibuf_1_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ADC_amplitude_in(1),
	o => ADC_amplitude_in_int(1));

-- Location: IOIBUF_X69_Y73_N22
\ADC_amplitude_in_ibuf_2_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ADC_amplitude_in(2),
	o => ADC_amplitude_in_int(2));

-- Location: IOIBUF_X83_Y73_N15
\ADC_amplitude_in_ibuf_3_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ADC_amplitude_in(3),
	o => ADC_amplitude_in_int(3));

-- Location: IOIBUF_X79_Y73_N1
\ADC_amplitude_in_ibuf_4_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ADC_amplitude_in(4),
	o => ADC_amplitude_in_int(4));

-- Location: IOIBUF_X69_Y73_N15
\ADC_amplitude_in_ibuf_5_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ADC_amplitude_in(5),
	o => ADC_amplitude_in_int(5));

-- Location: IOIBUF_X72_Y73_N15
\ADC_amplitude_in_ibuf_6_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ADC_amplitude_in(6),
	o => ADC_amplitude_in_int(6));

-- Location: IOIBUF_X72_Y73_N22
\ADC_amplitude_in_ibuf_7_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ADC_amplitude_in(7),
	o => ADC_amplitude_in_int(7));

-- Location: IOIBUF_X74_Y73_N15
\ADC_amplitude_in_ibuf_8_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ADC_amplitude_in(8),
	o => ADC_amplitude_in_int(8));

-- Location: IOIBUF_X72_Y73_N8
\ADC_amplitude_in_ibuf_9_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ADC_amplitude_in(9),
	o => ADC_amplitude_in_int(9));

-- Location: IOIBUF_X100_Y73_N15
\ADC_amplitude_in_ibuf_10_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ADC_amplitude_in(10),
	o => ADC_amplitude_in_int(10));

-- Location: IOIBUF_X87_Y73_N15
\ADC_amplitude_in_ibuf_11_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ADC_amplitude_in(11),
	o => ADC_amplitude_in_int(11));

-- Location: IOIBUF_X87_Y73_N8
\ADC_amplitude_in_ibuf_12_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ADC_amplitude_in(12),
	o => ADC_amplitude_in_int(12));

-- Location: IOIBUF_X69_Y73_N1
\ADC_amplitude_in_ibuf_13_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ADC_amplitude_in(13),
	o => ADC_amplitude_in_int(13));

-- Location: IOIBUF_X52_Y73_N8
\ADC_amplitude_in_ibuf_14_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ADC_amplitude_in(14),
	o => ADC_amplitude_in_int(14));

-- Location: IOIBUF_X72_Y73_N1
\ADC_amplitude_in_ibuf_15_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ADC_amplitude_in(15),
	o => ADC_amplitude_in_int(15));

-- Location: IOIBUF_X87_Y73_N1
\ADC_amplitude_in_ibuf_16_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ADC_amplitude_in(16),
	o => ADC_amplitude_in_int(16));

-- Location: IOIBUF_X83_Y73_N1
\ADC_amplitude_in_ibuf_17_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ADC_amplitude_in(17),
	o => ADC_amplitude_in_int(17));

-- Location: IOIBUF_X0_Y36_N8
clk_ibuf : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_clk,
	o => clk_int);

-- Location: CLKCTRL_G2
\clk_int~clkctrl\ : cycloneive_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \clk_int~clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \clk_int~clkctrl_outclk\);

-- Location: LCCOMB_X74_Y60_N6
\reg_pipe_cycloneive_mac_mult_0_datab_0_~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \reg_pipe_cycloneive_mac_mult_0_datab_0_~0_combout\ = !\reg_pipe_cycloneive_mac_mult_0_datab_0_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \reg_pipe_cycloneive_mac_mult_0_datab_0_~q\,
	combout => \reg_pipe_cycloneive_mac_mult_0_datab_0_~0_combout\);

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

-- Location: LCCOMB_X74_Y60_N26
ix4468z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx4468z1 = nx4468z2 $ (\reg_pipe_cycloneive_mac_mult_0_datab_1_~q\ $ (!\reg_pipe_cycloneive_mac_mult_0_datab_0_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010100101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx4468z2,
	datac => \reg_pipe_cycloneive_mac_mult_0_datab_1_~q\,
	datad => \reg_pipe_cycloneive_mac_mult_0_datab_0_~q\,
	combout => nx4468z1);

-- Location: FF_X74_Y60_N27
\reg_pipe_cycloneive_mac_mult_0_datab_1_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_int~clkctrl_outclk\,
	d => nx4468z1,
	clrn => \ALT_INV_reset_int~clkctrl_outclk\,
	ena => nx5465z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_pipe_cycloneive_mac_mult_0_datab_1_~q\);

-- Location: LCCOMB_X74_Y60_N24
ix3471z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx3471z1 = \reg_pipe_cycloneive_mac_mult_0_datab_2_~q\ $ (((\reg_pipe_cycloneive_mac_mult_0_datab_1_~q\ & (nx4468z2 & \reg_pipe_cycloneive_mac_mult_0_datab_0_~q\)) # (!\reg_pipe_cycloneive_mac_mult_0_datab_1_~q\ & (!nx4468z2 & 
-- !\reg_pipe_cycloneive_mac_mult_0_datab_0_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111100011100001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_pipe_cycloneive_mac_mult_0_datab_1_~q\,
	datab => nx4468z2,
	datac => \reg_pipe_cycloneive_mac_mult_0_datab_2_~q\,
	datad => \reg_pipe_cycloneive_mac_mult_0_datab_0_~q\,
	combout => nx3471z1);

-- Location: FF_X74_Y60_N25
\reg_pipe_cycloneive_mac_mult_0_datab_2_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_int~clkctrl_outclk\,
	d => nx3471z1,
	clrn => \ALT_INV_reset_int~clkctrl_outclk\,
	ena => nx5465z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_pipe_cycloneive_mac_mult_0_datab_2_~q\);

-- Location: LCCOMB_X74_Y60_N0
ix30851z49275 : cycloneive_lcell_comb
-- Equation(s):
-- nx30851z2 = (\reg_pipe_cycloneive_mac_mult_0_datab_0_~q\) # ((\reg_pipe_cycloneive_mac_mult_0_datab_2_~q\) # (\reg_pipe_cycloneive_mac_mult_0_datab_1_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_pipe_cycloneive_mac_mult_0_datab_0_~q\,
	datab => \reg_pipe_cycloneive_mac_mult_0_datab_2_~q\,
	datac => \reg_pipe_cycloneive_mac_mult_0_datab_1_~q\,
	combout => nx30851z2);

-- Location: LCCOMB_X74_Y60_N2
ix30851z49276 : cycloneive_lcell_comb
-- Equation(s):
-- nx30851z3 = (\reg_pipe_cycloneive_mac_mult_0_datab_0_~q\ & (\reg_pipe_cycloneive_mac_mult_0_datab_2_~q\ & \reg_pipe_cycloneive_mac_mult_0_datab_1_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_pipe_cycloneive_mac_mult_0_datab_0_~q\,
	datab => \reg_pipe_cycloneive_mac_mult_0_datab_2_~q\,
	datac => \reg_pipe_cycloneive_mac_mult_0_datab_1_~q\,
	combout => nx30851z3);

-- Location: LCCOMB_X74_Y60_N8
ix30851z49274 : cycloneive_lcell_comb
-- Equation(s):
-- nx30851z1 = \reg_pipe_cycloneive_mac_mult_0_datab_3_~q\ $ (((nx4468z2 & ((nx30851z3))) # (!nx4468z2 & (!nx30851z2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100101111100001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx4468z2,
	datab => nx30851z2,
	datac => \reg_pipe_cycloneive_mac_mult_0_datab_3_~q\,
	datad => nx30851z3,
	combout => nx30851z1);

-- Location: FF_X74_Y60_N9
\reg_pipe_cycloneive_mac_mult_0_datab_3_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_int~clkctrl_outclk\,
	d => nx30851z1,
	clrn => \ALT_INV_reset_int~clkctrl_outclk\,
	ena => nx5465z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_pipe_cycloneive_mac_mult_0_datab_3_~q\);

-- Location: IOIBUF_X85_Y73_N8
\settings_vector_ibuf_0_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_settings_vector(0),
	o => settings_vector_int(0));

-- Location: FF_X74_Y60_N5
reg_volume_increase_2 : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_int~clkctrl_outclk\,
	asdata => settings_vector_int(0),
	clrn => \reset_int~clkctrl_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_volume_increase_2~q\);

-- Location: LCCOMB_X74_Y60_N4
ix4468z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx4468z3 = (!\reg_pipe_cycloneive_mac_mult_0_datab_1_~q\ & (settings_vector_int(0) & (!\reg_volume_increase_2~q\ & !\reg_pipe_cycloneive_mac_mult_0_datab_2_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_pipe_cycloneive_mac_mult_0_datab_1_~q\,
	datab => settings_vector_int(0),
	datac => \reg_volume_increase_2~q\,
	datad => \reg_pipe_cycloneive_mac_mult_0_datab_2_~q\,
	combout => nx4468z3);

-- Location: LCCOMB_X74_Y60_N22
ix4468z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx4468z2 = (nx4468z3) # ((!\reg_pipe_cycloneive_mac_mult_0_datab_3_~q\ & (settings_vector_int(0) & !\reg_volume_increase_2~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_pipe_cycloneive_mac_mult_0_datab_3_~q\,
	datab => nx4468z3,
	datac => settings_vector_int(0),
	datad => \reg_volume_increase_2~q\,
	combout => nx4468z2);

-- Location: IOIBUF_X81_Y73_N1
\settings_vector_ibuf_1_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_settings_vector(1),
	o => settings_vector_int(1));

-- Location: FF_X74_Y60_N31
reg_volume_decrease_2 : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_int~clkctrl_outclk\,
	asdata => settings_vector_int(1),
	clrn => \reset_int~clkctrl_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_volume_decrease_2~q\);

-- Location: LCCOMB_X74_Y60_N20
ix5465z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx5465z3 = (\reg_pipe_cycloneive_mac_mult_0_datab_0_~q\) # ((\reg_pipe_cycloneive_mac_mult_0_datab_2_~q\) # ((\reg_pipe_cycloneive_mac_mult_0_datab_1_~q\) # (\reg_pipe_cycloneive_mac_mult_0_datab_3_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_pipe_cycloneive_mac_mult_0_datab_0_~q\,
	datab => \reg_pipe_cycloneive_mac_mult_0_datab_2_~q\,
	datac => \reg_pipe_cycloneive_mac_mult_0_datab_1_~q\,
	datad => \reg_pipe_cycloneive_mac_mult_0_datab_3_~q\,
	combout => nx5465z3);

-- Location: LCCOMB_X74_Y60_N30
ix5465z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx5465z2 = (nx4468z2) # ((settings_vector_int(1) & (!\reg_volume_decrease_2~q\ & nx5465z3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx4468z2,
	datab => settings_vector_int(1),
	datac => \reg_volume_decrease_2~q\,
	datad => nx5465z3,
	combout => nx5465z2);

-- Location: FF_X74_Y60_N7
\reg_pipe_cycloneive_mac_mult_0_datab_0_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_int~clkctrl_outclk\,
	d => \reg_pipe_cycloneive_mac_mult_0_datab_0_~0_combout\,
	clrn => \ALT_INV_reset_int~clkctrl_outclk\,
	ena => nx5465z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_pipe_cycloneive_mac_mult_0_datab_0_~q\);

-- Location: LCCOMB_X79_Y61_N8
\reg_pipe_cycloneive_mac_mult_0_dataa_0_~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \reg_pipe_cycloneive_mac_mult_0_dataa_0_~0_combout\ = !\reg_pipe_cycloneive_mac_mult_0_dataa_0_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \reg_pipe_cycloneive_mac_mult_0_dataa_0_~q\,
	combout => \reg_pipe_cycloneive_mac_mult_0_dataa_0_~0_combout\);

-- Location: IOIBUF_X83_Y73_N8
\settings_vector_ibuf_3_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_settings_vector(3),
	o => settings_vector_int(3));

-- Location: IOIBUF_X83_Y73_N22
\settings_vector_ibuf_2_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_settings_vector(2),
	o => settings_vector_int(2));

-- Location: FF_X75_Y60_N19
reg_balance_increase_2 : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_int~clkctrl_outclk\,
	asdata => settings_vector_int(2),
	clrn => \reset_int~clkctrl_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_balance_increase_2~q\);

-- Location: LCCOMB_X75_Y60_N0
ix16352z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx16352z1 = nx2954z3 $ (\reg_balance_level_1__dup~q\ $ (\reg_pipe_cycloneive_mac_mult_0_dataa_0_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx2954z3,
	datac => \reg_balance_level_1__dup~q\,
	datad => \reg_pipe_cycloneive_mac_mult_0_dataa_0_~q\,
	combout => nx16352z1);

-- Location: FF_X75_Y60_N1
\reg_balance_level_1__dup\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_int~clkctrl_outclk\,
	d => nx16352z1,
	clrn => \ALT_INV_reset_int~clkctrl_outclk\,
	ena => nx2954z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_balance_level_1__dup~q\);

-- Location: LCCOMB_X75_Y60_N30
ix8565z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx8565z1 = \reg_balance_level_2__dup~q\ $ (((nx2954z3 & (!\reg_pipe_cycloneive_mac_mult_0_dataa_0_~q\ & \reg_balance_level_1__dup~q\)) # (!nx2954z3 & (\reg_pipe_cycloneive_mac_mult_0_dataa_0_~q\ & !\reg_balance_level_1__dup~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101001010110100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx2954z3,
	datab => \reg_pipe_cycloneive_mac_mult_0_dataa_0_~q\,
	datac => \reg_balance_level_2__dup~q\,
	datad => \reg_balance_level_1__dup~q\,
	combout => nx8565z1);

-- Location: FF_X75_Y60_N31
\reg_balance_level_2__dup\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_int~clkctrl_outclk\,
	d => nx8565z1,
	clrn => \ALT_INV_reset_int~clkctrl_outclk\,
	ena => nx2954z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_balance_level_2__dup~q\);

-- Location: LCCOMB_X75_Y60_N18
ix778z49272 : cycloneive_lcell_comb
-- Equation(s):
-- nx778z4 = (settings_vector_int(2) & (!\reg_balance_level_1__dup~q\ & (!\reg_balance_increase_2~q\ & \reg_balance_level_2__dup~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => settings_vector_int(2),
	datab => \reg_balance_level_1__dup~q\,
	datac => \reg_balance_increase_2~q\,
	datad => \reg_balance_level_2__dup~q\,
	combout => nx778z4);

-- Location: LCCOMB_X75_Y60_N16
ix778z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx778z3 = (!\reg_balance_increase_2~q\ & (settings_vector_int(2) & !\reg_balance_level_3__dup~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \reg_balance_increase_2~q\,
	datac => settings_vector_int(2),
	datad => \reg_balance_level_3__dup~q\,
	combout => nx778z3);

-- Location: LCCOMB_X75_Y60_N12
ix778z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx778z2 = (\reg_pipe_cycloneive_mac_mult_0_dataa_0_~q\ & (!nx778z3 & (!nx778z4 & \reg_balance_level_1__dup~q\))) # (!\reg_pipe_cycloneive_mac_mult_0_dataa_0_~q\ & ((\reg_balance_level_1__dup~q\) # ((!nx778z3 & !nx778z4))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001111100000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx778z3,
	datab => nx778z4,
	datac => \reg_pipe_cycloneive_mac_mult_0_dataa_0_~q\,
	datad => \reg_balance_level_1__dup~q\,
	combout => nx778z2);

-- Location: LCCOMB_X75_Y60_N24
ix778z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx778z1 = \reg_balance_level_3__dup~q\ $ (((\reg_balance_level_2__dup~q\ & (!nx2954z3 & !nx778z2)) # (!\reg_balance_level_2__dup~q\ & (nx2954z3 & nx778z2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011010011010010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_balance_level_2__dup~q\,
	datab => nx2954z3,
	datac => \reg_balance_level_3__dup~q\,
	datad => nx778z2,
	combout => nx778z1);

-- Location: FF_X75_Y60_N25
\reg_balance_level_3__dup\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_int~clkctrl_outclk\,
	d => nx778z1,
	clrn => \ALT_INV_reset_int~clkctrl_outclk\,
	ena => nx2954z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_balance_level_3__dup~q\);

-- Location: LCCOMB_X75_Y60_N14
ix2954z49272 : cycloneive_lcell_comb
-- Equation(s):
-- nx2954z3 = (nx778z4) # ((!\reg_balance_increase_2~q\ & (settings_vector_int(2) & !\reg_balance_level_3__dup~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_balance_increase_2~q\,
	datab => nx778z4,
	datac => settings_vector_int(2),
	datad => \reg_balance_level_3__dup~q\,
	combout => nx2954z3);

-- Location: FF_X75_Y60_N5
reg_balance_decrease_2 : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_int~clkctrl_outclk\,
	asdata => settings_vector_int(3),
	clrn => \reset_int~clkctrl_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_balance_decrease_2~q\);

-- Location: LCCOMB_X75_Y60_N10
ix2954z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx2954z2 = ((\reg_balance_level_1__dup~q\) # ((\reg_balance_level_3__dup~q\) # (!\reg_pipe_cycloneive_mac_mult_0_dataa_0_~q\))) # (!\reg_balance_level_2__dup~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111011111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_balance_level_2__dup~q\,
	datab => \reg_balance_level_1__dup~q\,
	datac => \reg_pipe_cycloneive_mac_mult_0_dataa_0_~q\,
	datad => \reg_balance_level_3__dup~q\,
	combout => nx2954z2);

-- Location: LCCOMB_X75_Y60_N4
ix2954z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx2954z1 = (nx2954z3) # ((settings_vector_int(3) & (!\reg_balance_decrease_2~q\ & nx2954z2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => settings_vector_int(3),
	datab => nx2954z3,
	datac => \reg_balance_decrease_2~q\,
	datad => nx2954z2,
	combout => nx2954z1);

-- Location: FF_X75_Y60_N3
\reg_pipe_cycloneive_mac_mult_0_dataa_0_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_int~clkctrl_outclk\,
	asdata => \reg_pipe_cycloneive_mac_mult_0_dataa_0_~0_combout\,
	clrn => \ALT_INV_reset_int~clkctrl_outclk\,
	sload => VCC,
	ena => nx2954z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_pipe_cycloneive_mac_mult_0_dataa_0_~q\);

-- Location: LCCOMB_X73_Y59_N8
\left_gain_multu7_0|ix37973z49269\ : cycloneive_lcell_comb
-- Equation(s):
-- \left_gain_multu7_0|d\(0) = (\reg_pipe_cycloneive_mac_mult_0_datab_0_~q\ & !\reg_pipe_cycloneive_mac_mult_0_dataa_0_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \reg_pipe_cycloneive_mac_mult_0_datab_0_~q\,
	datad => \reg_pipe_cycloneive_mac_mult_0_dataa_0_~q\,
	combout => \left_gain_multu7_0|d\(0));

-- Location: LCCOMB_X74_Y59_N2
\left_gain_multu7_0|ix101_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \left_gain_multu7_0|nx32004z1\ = CARRY((\reg_pipe_cycloneive_mac_mult_0_datab_0_~q\ & \reg_balance_level_1__dup~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_pipe_cycloneive_mac_mult_0_datab_0_~q\,
	datab => \reg_balance_level_1__dup~q\,
	datad => VCC,
	cout => \left_gain_multu7_0|nx32004z1\);

-- Location: LCCOMB_X74_Y59_N4
\left_gain_multu7_0|modgen_add_27_ix22_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \left_gain_multu7_0|d\(1) = (\left_gain_multu7_0|nx32004z1\ & ((\reg_pipe_cycloneive_mac_mult_0_dataa_0_~q\) # ((!\reg_pipe_cycloneive_mac_mult_0_datab_1_~q\)))) # (!\left_gain_multu7_0|nx32004z1\ & (((!\reg_pipe_cycloneive_mac_mult_0_dataa_0_~q\ & 
-- \reg_pipe_cycloneive_mac_mult_0_datab_1_~q\)) # (GND)))
-- \left_gain_multu7_0|nx856z1\ = CARRY((\reg_pipe_cycloneive_mac_mult_0_dataa_0_~q\) # ((!\left_gain_multu7_0|nx32004z1\) # (!\reg_pipe_cycloneive_mac_mult_0_datab_1_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011010010111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_pipe_cycloneive_mac_mult_0_dataa_0_~q\,
	datab => \reg_pipe_cycloneive_mac_mult_0_datab_1_~q\,
	datad => VCC,
	cin => \left_gain_multu7_0|nx32004z1\,
	combout => \left_gain_multu7_0|d\(1),
	cout => \left_gain_multu7_0|nx856z1\);

-- Location: LCCOMB_X73_Y59_N2
\left_gain_multu7_0|ix856z49270\ : cycloneive_lcell_comb
-- Equation(s):
-- \left_gain_multu7_0|nx_a2_and_b0\ = (\reg_pipe_cycloneive_mac_mult_0_datab_2_~q\ & !\reg_pipe_cycloneive_mac_mult_0_dataa_0_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \reg_pipe_cycloneive_mac_mult_0_datab_2_~q\,
	datad => \reg_pipe_cycloneive_mac_mult_0_dataa_0_~q\,
	combout => \left_gain_multu7_0|nx_a2_and_b0\);

-- Location: LCCOMB_X74_Y59_N0
\left_gain_multu7_0|ix856z49269\ : cycloneive_lcell_comb
-- Equation(s):
-- \left_gain_multu7_0|nx_a1_and_b1\ = (\reg_pipe_cycloneive_mac_mult_0_datab_1_~q\ & \reg_balance_level_1__dup~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \reg_pipe_cycloneive_mac_mult_0_datab_1_~q\,
	datad => \reg_balance_level_1__dup~q\,
	combout => \left_gain_multu7_0|nx_a1_and_b1\);

-- Location: LCCOMB_X74_Y59_N6
\left_gain_multu7_0|modgen_add_27_ix26_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \left_gain_multu7_0|rx25\(2) = ((\left_gain_multu7_0|nx_a2_and_b0\ $ (\left_gain_multu7_0|nx_a1_and_b1\ $ (!\left_gain_multu7_0|nx856z1\)))) # (GND)
-- \left_gain_multu7_0|nx48349z2\ = CARRY((\left_gain_multu7_0|nx_a2_and_b0\ & ((\left_gain_multu7_0|nx_a1_and_b1\) # (!\left_gain_multu7_0|nx856z1\))) # (!\left_gain_multu7_0|nx_a2_and_b0\ & (\left_gain_multu7_0|nx_a1_and_b1\ & 
-- !\left_gain_multu7_0|nx856z1\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \left_gain_multu7_0|nx_a2_and_b0\,
	datab => \left_gain_multu7_0|nx_a1_and_b1\,
	datad => VCC,
	cin => \left_gain_multu7_0|nx856z1\,
	combout => \left_gain_multu7_0|rx25\(2),
	cout => \left_gain_multu7_0|nx48349z2\);

-- Location: LCCOMB_X74_Y59_N14
\left_gain_multu7_0|modgen_add_28_ix29_fadd~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \left_gain_multu7_0|modgen_add_28_ix29_fadd~1_cout\ = CARRY(\left_gain_multu7_0|rx25\(2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \left_gain_multu7_0|rx25\(2),
	datad => VCC,
	cout => \left_gain_multu7_0|modgen_add_28_ix29_fadd~1_cout\);

-- Location: LCCOMB_X74_Y59_N16
\left_gain_multu7_0|modgen_add_28_ix29_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \left_gain_multu7_0|d\(2) = (\left_gain_multu7_0|modgen_add_28_ix29_fadd~1_cout\ & (((\reg_balance_level_2__dup~q\)) # (!\reg_pipe_cycloneive_mac_mult_0_datab_0_~q\))) # (!\left_gain_multu7_0|modgen_add_28_ix29_fadd~1_cout\ & 
-- (((\reg_pipe_cycloneive_mac_mult_0_datab_0_~q\ & !\reg_balance_level_2__dup~q\)) # (GND)))
-- \left_gain_multu7_0|nx55141z3\ = CARRY(((\reg_balance_level_2__dup~q\) # (!\left_gain_multu7_0|modgen_add_28_ix29_fadd~1_cout\)) # (!\reg_pipe_cycloneive_mac_mult_0_datab_0_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101001011011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_pipe_cycloneive_mac_mult_0_datab_0_~q\,
	datab => \reg_balance_level_2__dup~q\,
	datad => VCC,
	cin => \left_gain_multu7_0|modgen_add_28_ix29_fadd~1_cout\,
	combout => \left_gain_multu7_0|d\(2),
	cout => \left_gain_multu7_0|nx55141z3\);

-- Location: LCCOMB_X74_Y60_N10
\left_gain_multu7_0|ix99_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \left_gain_multu7_0|nx50101z1\ = CARRY((\reg_pipe_cycloneive_mac_mult_0_datab_0_~q\ & \reg_balance_level_3__dup~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_pipe_cycloneive_mac_mult_0_datab_0_~q\,
	datab => \reg_balance_level_3__dup~q\,
	datad => VCC,
	cout => \left_gain_multu7_0|nx50101z1\);

-- Location: LCCOMB_X74_Y60_N12
\left_gain_multu7_0|modgen_add_26_ix22_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \left_gain_multu7_0|rx24\(1) = (\left_gain_multu7_0|nx50101z1\ & ((\reg_balance_level_2__dup~q\) # ((!\reg_pipe_cycloneive_mac_mult_0_datab_1_~q\)))) # (!\left_gain_multu7_0|nx50101z1\ & (((!\reg_balance_level_2__dup~q\ & 
-- \reg_pipe_cycloneive_mac_mult_0_datab_1_~q\)) # (GND)))
-- \left_gain_multu7_0|nx15713z2\ = CARRY((\reg_balance_level_2__dup~q\) # ((!\left_gain_multu7_0|nx50101z1\) # (!\reg_pipe_cycloneive_mac_mult_0_datab_1_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011010010111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_balance_level_2__dup~q\,
	datab => \reg_pipe_cycloneive_mac_mult_0_datab_1_~q\,
	datad => VCC,
	cin => \left_gain_multu7_0|nx50101z1\,
	combout => \left_gain_multu7_0|rx24\(1),
	cout => \left_gain_multu7_0|nx15713z2\);

-- Location: LCCOMB_X74_Y59_N26
\left_gain_multu7_0|ix48349z49270\ : cycloneive_lcell_comb
-- Equation(s):
-- \left_gain_multu7_0|nx_a3_and_b0\ = (!\reg_pipe_cycloneive_mac_mult_0_dataa_0_~q\ & \reg_pipe_cycloneive_mac_mult_0_datab_3_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_pipe_cycloneive_mac_mult_0_dataa_0_~q\,
	datac => \reg_pipe_cycloneive_mac_mult_0_datab_3_~q\,
	combout => \left_gain_multu7_0|nx_a3_and_b0\);

-- Location: LCCOMB_X74_Y59_N28
\left_gain_multu7_0|ix48349z49269\ : cycloneive_lcell_comb
-- Equation(s):
-- \left_gain_multu7_0|nx_a2_and_b1\ = (\reg_pipe_cycloneive_mac_mult_0_datab_2_~q\ & \reg_balance_level_1__dup~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \reg_pipe_cycloneive_mac_mult_0_datab_2_~q\,
	datad => \reg_balance_level_1__dup~q\,
	combout => \left_gain_multu7_0|nx_a2_and_b1\);

-- Location: LCCOMB_X74_Y59_N8
\left_gain_multu7_0|modgen_add_27_ix30_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \left_gain_multu7_0|rx25\(3) = (\left_gain_multu7_0|nx_a3_and_b0\ & ((\left_gain_multu7_0|nx_a2_and_b1\ & (\left_gain_multu7_0|nx48349z2\ & VCC)) # (!\left_gain_multu7_0|nx_a2_and_b1\ & (!\left_gain_multu7_0|nx48349z2\)))) # 
-- (!\left_gain_multu7_0|nx_a3_and_b0\ & ((\left_gain_multu7_0|nx_a2_and_b1\ & (!\left_gain_multu7_0|nx48349z2\)) # (!\left_gain_multu7_0|nx_a2_and_b1\ & ((\left_gain_multu7_0|nx48349z2\) # (GND)))))
-- \left_gain_multu7_0|nx45097z1\ = CARRY((\left_gain_multu7_0|nx_a3_and_b0\ & (!\left_gain_multu7_0|nx_a2_and_b1\ & !\left_gain_multu7_0|nx48349z2\)) # (!\left_gain_multu7_0|nx_a3_and_b0\ & ((!\left_gain_multu7_0|nx48349z2\) # 
-- (!\left_gain_multu7_0|nx_a2_and_b1\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \left_gain_multu7_0|nx_a3_and_b0\,
	datab => \left_gain_multu7_0|nx_a2_and_b1\,
	datad => VCC,
	cin => \left_gain_multu7_0|nx48349z2\,
	combout => \left_gain_multu7_0|rx25\(3),
	cout => \left_gain_multu7_0|nx45097z1\);

-- Location: LCCOMB_X74_Y59_N18
\left_gain_multu7_0|modgen_add_28_ix33_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \left_gain_multu7_0|d\(3) = ((\left_gain_multu7_0|rx24\(1) $ (\left_gain_multu7_0|rx25\(3) $ (!\left_gain_multu7_0|nx55141z3\)))) # (GND)
-- \left_gain_multu7_0|nx20753z3\ = CARRY((\left_gain_multu7_0|rx24\(1) & ((\left_gain_multu7_0|rx25\(3)) # (!\left_gain_multu7_0|nx55141z3\))) # (!\left_gain_multu7_0|rx24\(1) & (\left_gain_multu7_0|rx25\(3) & !\left_gain_multu7_0|nx55141z3\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \left_gain_multu7_0|rx24\(1),
	datab => \left_gain_multu7_0|rx25\(3),
	datad => VCC,
	cin => \left_gain_multu7_0|nx55141z3\,
	combout => \left_gain_multu7_0|d\(3),
	cout => \left_gain_multu7_0|nx20753z3\);

-- Location: LCCOMB_X75_Y60_N2
\left_gain_multu7_0|ix15713z49269\ : cycloneive_lcell_comb
-- Equation(s):
-- \left_gain_multu7_0|nx_a1_and_b3\ = (\reg_pipe_cycloneive_mac_mult_0_datab_1_~q\ & \reg_balance_level_3__dup~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_pipe_cycloneive_mac_mult_0_datab_1_~q\,
	datad => \reg_balance_level_3__dup~q\,
	combout => \left_gain_multu7_0|nx_a1_and_b3\);

-- Location: LCCOMB_X75_Y60_N20
\left_gain_multu7_0|ix15713z49270\ : cycloneive_lcell_comb
-- Equation(s):
-- \left_gain_multu7_0|nx_a2_and_b2\ = (\reg_pipe_cycloneive_mac_mult_0_datab_2_~q\ & !\reg_balance_level_2__dup~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \reg_pipe_cycloneive_mac_mult_0_datab_2_~q\,
	datac => \reg_balance_level_2__dup~q\,
	combout => \left_gain_multu7_0|nx_a2_and_b2\);

-- Location: LCCOMB_X74_Y60_N14
\left_gain_multu7_0|modgen_add_26_ix26_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \left_gain_multu7_0|rx24\(2) = ((\left_gain_multu7_0|nx_a1_and_b3\ $ (\left_gain_multu7_0|nx_a2_and_b2\ $ (!\left_gain_multu7_0|nx15713z2\)))) # (GND)
-- \left_gain_multu7_0|nx618z3\ = CARRY((\left_gain_multu7_0|nx_a1_and_b3\ & ((\left_gain_multu7_0|nx_a2_and_b2\) # (!\left_gain_multu7_0|nx15713z2\))) # (!\left_gain_multu7_0|nx_a1_and_b3\ & (\left_gain_multu7_0|nx_a2_and_b2\ & 
-- !\left_gain_multu7_0|nx15713z2\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \left_gain_multu7_0|nx_a1_and_b3\,
	datab => \left_gain_multu7_0|nx_a2_and_b2\,
	datad => VCC,
	cin => \left_gain_multu7_0|nx15713z2\,
	combout => \left_gain_multu7_0|rx24\(2),
	cout => \left_gain_multu7_0|nx618z3\);

-- Location: LCCOMB_X74_Y59_N10
\left_gain_multu7_0|modgen_add_27_ix30_fadd_buf\ : cycloneive_lcell_comb
-- Equation(s):
-- \left_gain_multu7_0|nx61114z4\ = !\left_gain_multu7_0|nx45097z1\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \left_gain_multu7_0|nx45097z1\,
	combout => \left_gain_multu7_0|nx61114z4\);

-- Location: LCCOMB_X74_Y59_N12
\left_gain_multu7_0|modgen_add_27_ix20753z49269\ : cycloneive_lcell_comb
-- Equation(s):
-- \left_gain_multu7_0|rx25\(4) = \left_gain_multu7_0|nx61114z4\ $ (((\reg_pipe_cycloneive_mac_mult_0_datab_3_~q\ & \reg_balance_level_1__dup~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \left_gain_multu7_0|nx61114z4\,
	datac => \reg_pipe_cycloneive_mac_mult_0_datab_3_~q\,
	datad => \reg_balance_level_1__dup~q\,
	combout => \left_gain_multu7_0|rx25\(4));

-- Location: LCCOMB_X74_Y59_N20
\left_gain_multu7_0|modgen_add_28_ix37_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \left_gain_multu7_0|d\(4) = (\left_gain_multu7_0|rx24\(2) & ((\left_gain_multu7_0|rx25\(4) & (\left_gain_multu7_0|nx20753z3\ & VCC)) # (!\left_gain_multu7_0|rx25\(4) & (!\left_gain_multu7_0|nx20753z3\)))) # (!\left_gain_multu7_0|rx24\(2) & 
-- ((\left_gain_multu7_0|rx25\(4) & (!\left_gain_multu7_0|nx20753z3\)) # (!\left_gain_multu7_0|rx25\(4) & ((\left_gain_multu7_0|nx20753z3\) # (GND)))))
-- \left_gain_multu7_0|nx61114z5\ = CARRY((\left_gain_multu7_0|rx24\(2) & (!\left_gain_multu7_0|rx25\(4) & !\left_gain_multu7_0|nx20753z3\)) # (!\left_gain_multu7_0|rx24\(2) & ((!\left_gain_multu7_0|nx20753z3\) # (!\left_gain_multu7_0|rx25\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \left_gain_multu7_0|rx24\(2),
	datab => \left_gain_multu7_0|rx25\(4),
	datad => VCC,
	cin => \left_gain_multu7_0|nx20753z3\,
	combout => \left_gain_multu7_0|d\(4),
	cout => \left_gain_multu7_0|nx61114z5\);

-- Location: LCCOMB_X74_Y60_N28
\left_gain_multu7_0|ix618z49270\ : cycloneive_lcell_comb
-- Equation(s):
-- \left_gain_multu7_0|nx_a3_and_b2\ = (!\reg_balance_level_2__dup~q\ & \reg_pipe_cycloneive_mac_mult_0_datab_3_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_balance_level_2__dup~q\,
	datac => \reg_pipe_cycloneive_mac_mult_0_datab_3_~q\,
	combout => \left_gain_multu7_0|nx_a3_and_b2\);

-- Location: LCCOMB_X75_Y60_N22
\left_gain_multu7_0|ix618z49269\ : cycloneive_lcell_comb
-- Equation(s):
-- \left_gain_multu7_0|nx_a2_and_b3\ = (\reg_pipe_cycloneive_mac_mult_0_datab_2_~q\ & \reg_balance_level_3__dup~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \reg_pipe_cycloneive_mac_mult_0_datab_2_~q\,
	datad => \reg_balance_level_3__dup~q\,
	combout => \left_gain_multu7_0|nx_a2_and_b3\);

-- Location: LCCOMB_X74_Y60_N16
\left_gain_multu7_0|modgen_add_26_ix30_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \left_gain_multu7_0|rx24\(3) = (\left_gain_multu7_0|nx_a3_and_b2\ & ((\left_gain_multu7_0|nx_a2_and_b3\ & (\left_gain_multu7_0|nx618z3\ & VCC)) # (!\left_gain_multu7_0|nx_a2_and_b3\ & (!\left_gain_multu7_0|nx618z3\)))) # 
-- (!\left_gain_multu7_0|nx_a3_and_b2\ & ((\left_gain_multu7_0|nx_a2_and_b3\ & (!\left_gain_multu7_0|nx618z3\)) # (!\left_gain_multu7_0|nx_a2_and_b3\ & ((\left_gain_multu7_0|nx618z3\) # (GND)))))
-- \left_gain_multu7_0|nx50580z4\ = CARRY((\left_gain_multu7_0|nx_a3_and_b2\ & (!\left_gain_multu7_0|nx_a2_and_b3\ & !\left_gain_multu7_0|nx618z3\)) # (!\left_gain_multu7_0|nx_a3_and_b2\ & ((!\left_gain_multu7_0|nx618z3\) # 
-- (!\left_gain_multu7_0|nx_a2_and_b3\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \left_gain_multu7_0|nx_a3_and_b2\,
	datab => \left_gain_multu7_0|nx_a2_and_b3\,
	datad => VCC,
	cin => \left_gain_multu7_0|nx618z3\,
	combout => \left_gain_multu7_0|rx24\(3),
	cout => \left_gain_multu7_0|nx50580z4\);

-- Location: LCCOMB_X74_Y59_N30
\left_gain_multu7_0|modgen_add_27_ix61114z49269\ : cycloneive_lcell_comb
-- Equation(s):
-- \left_gain_multu7_0|nx61114z2\ = (\left_gain_multu7_0|nx61114z4\ & (\reg_pipe_cycloneive_mac_mult_0_datab_3_~q\ & \reg_balance_level_1__dup~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \left_gain_multu7_0|nx61114z4\,
	datac => \reg_pipe_cycloneive_mac_mult_0_datab_3_~q\,
	datad => \reg_balance_level_1__dup~q\,
	combout => \left_gain_multu7_0|nx61114z2\);

-- Location: LCCOMB_X74_Y59_N22
\left_gain_multu7_0|modgen_add_28_ix41_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \left_gain_multu7_0|d\(5) = ((\left_gain_multu7_0|rx24\(3) $ (\left_gain_multu7_0|nx61114z2\ $ (!\left_gain_multu7_0|nx61114z5\)))) # (GND)
-- \left_gain_multu7_0|nx45540z2\ = CARRY((\left_gain_multu7_0|rx24\(3) & ((\left_gain_multu7_0|nx61114z2\) # (!\left_gain_multu7_0|nx61114z5\))) # (!\left_gain_multu7_0|rx24\(3) & (\left_gain_multu7_0|nx61114z2\ & !\left_gain_multu7_0|nx61114z5\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \left_gain_multu7_0|rx24\(3),
	datab => \left_gain_multu7_0|nx61114z2\,
	datad => VCC,
	cin => \left_gain_multu7_0|nx61114z5\,
	combout => \left_gain_multu7_0|d\(5),
	cout => \left_gain_multu7_0|nx45540z2\);

-- Location: LCCOMB_X74_Y60_N18
\left_gain_multu7_0|modgen_add_26_ix32_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \left_gain_multu7_0|rx24\(4) = \left_gain_multu7_0|nx50580z4\ $ (((!\reg_balance_level_3__dup~q\) # (!\reg_pipe_cycloneive_mac_mult_0_datab_3_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reg_pipe_cycloneive_mac_mult_0_datab_3_~q\,
	datad => \reg_balance_level_3__dup~q\,
	cin => \left_gain_multu7_0|nx50580z4\,
	combout => \left_gain_multu7_0|rx24\(4));

-- Location: LCCOMB_X74_Y59_N24
\left_gain_multu7_0|modgen_add_28_ix43_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \left_gain_multu7_0|d\(6) = \left_gain_multu7_0|rx24\(4) $ (\left_gain_multu7_0|nx45540z2\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \left_gain_multu7_0|rx24\(4),
	cin => \left_gain_multu7_0|nx45540z2\,
	combout => \left_gain_multu7_0|d\(6));

-- Location: DSPMULT_X71_Y58_N0
cycloneive_mac_mult_2 : cycloneive_mac_mult
-- pragma translate_off
GENERIC MAP (
	dataa_clock => "none",
	dataa_width => 18,
	datab_clock => "none",
	datab_width => 18,
	signa_clock => "none",
	signb_clock => "none")
-- pragma translate_on
PORT MAP (
	signa => GND,
	signb => VCC,
	dataa => cycloneive_mac_mult_2_DATAA_bus,
	datab => cycloneive_mac_mult_2_DATAB_bus,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	dataout => cycloneive_mac_mult_2_DATAOUT_bus);

-- Location: DSPOUT_X71_Y58_N2
cycloneive_mac_out_3 : cycloneive_mac_out
-- pragma translate_off
GENERIC MAP (
	dataa_width => 36,
	output_clock => "none")
-- pragma translate_on
PORT MAP (
	dataa => cycloneive_mac_out_3_DATAA_bus,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	dataout => cycloneive_mac_out_3_DATAOUT_bus);

-- Location: IOIBUF_X115_Y37_N1
\ADC_amplitude_in_ibuf_18_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ADC_amplitude_in(18),
	o => ADC_amplitude_in_int(18));

-- Location: IOIBUF_X115_Y37_N8
\ADC_amplitude_in_ibuf_19_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ADC_amplitude_in(19),
	o => ADC_amplitude_in_int(19));

-- Location: DSPMULT_X71_Y59_N0
cycloneive_mac_mult_4 : cycloneive_mac_mult
-- pragma translate_off
GENERIC MAP (
	dataa_clock => "none",
	dataa_width => 9,
	datab_clock => "none",
	datab_width => 9,
	signa_clock => "none",
	signb_clock => "none")
-- pragma translate_on
PORT MAP (
	signa => VCC,
	signb => VCC,
	dataa => cycloneive_mac_mult_4_DATAA_bus,
	datab => cycloneive_mac_mult_4_DATAB_bus,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	dataout => cycloneive_mac_mult_4_DATAOUT_bus);

-- Location: DSPOUT_X71_Y59_N2
cycloneive_mac_out_5 : cycloneive_mac_out
-- pragma translate_off
GENERIC MAP (
	dataa_width => 18,
	output_clock => "none")
-- pragma translate_on
PORT MAP (
	dataa => cycloneive_mac_out_5_DATAA_bus,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	dataout => cycloneive_mac_out_5_DATAOUT_bus);

-- Location: LCCOMB_X72_Y58_N6
ix40241z49290 : cycloneive_lcell_comb
-- Equation(s):
-- rtlc1n0_1n1s3(18) = (nx40241z61 & (nx40241z60 $ (VCC))) # (!nx40241z61 & (nx40241z60 & VCC))
-- nx40241z59 = CARRY((nx40241z61 & nx40241z60))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z61,
	datab => nx40241z60,
	datad => VCC,
	combout => rtlc1n0_1n1s3(18),
	cout => nx40241z59);

-- Location: LCCOMB_X72_Y58_N8
ix40241z49289 : cycloneive_lcell_comb
-- Equation(s):
-- rtlc1n0_1n1s3(19) = (nx40241z58 & ((nx40241z57 & (nx40241z59 & VCC)) # (!nx40241z57 & (!nx40241z59)))) # (!nx40241z58 & ((nx40241z57 & (!nx40241z59)) # (!nx40241z57 & ((nx40241z59) # (GND)))))
-- nx40241z56 = CARRY((nx40241z58 & (!nx40241z57 & !nx40241z59)) # (!nx40241z58 & ((!nx40241z59) # (!nx40241z57))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z58,
	datab => nx40241z57,
	datad => VCC,
	cin => nx40241z59,
	combout => rtlc1n0_1n1s3(19),
	cout => nx40241z56);

-- Location: LCCOMB_X72_Y58_N10
ix40241z49288 : cycloneive_lcell_comb
-- Equation(s):
-- rtlc1n0_1n1s3(20) = ((nx40241z55 $ (nx40241z54 $ (!nx40241z56)))) # (GND)
-- nx40241z53 = CARRY((nx40241z55 & ((nx40241z54) # (!nx40241z56))) # (!nx40241z55 & (nx40241z54 & !nx40241z56)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z55,
	datab => nx40241z54,
	datad => VCC,
	cin => nx40241z56,
	combout => rtlc1n0_1n1s3(20),
	cout => nx40241z53);

-- Location: LCCOMB_X72_Y58_N12
ix40241z49287 : cycloneive_lcell_comb
-- Equation(s):
-- rtlc1n0_1n1s3(21) = (nx40241z51 & ((nx40241z52 & (nx40241z53 & VCC)) # (!nx40241z52 & (!nx40241z53)))) # (!nx40241z51 & ((nx40241z52 & (!nx40241z53)) # (!nx40241z52 & ((nx40241z53) # (GND)))))
-- nx40241z50 = CARRY((nx40241z51 & (!nx40241z52 & !nx40241z53)) # (!nx40241z51 & ((!nx40241z53) # (!nx40241z52))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z51,
	datab => nx40241z52,
	datad => VCC,
	cin => nx40241z53,
	combout => rtlc1n0_1n1s3(21),
	cout => nx40241z50);

-- Location: LCCOMB_X72_Y58_N14
ix40241z49286 : cycloneive_lcell_comb
-- Equation(s):
-- rtlc1n0_1n1s3(22) = ((nx40241z49 $ (nx40241z48 $ (!nx40241z50)))) # (GND)
-- nx40241z47 = CARRY((nx40241z49 & ((nx40241z48) # (!nx40241z50))) # (!nx40241z49 & (nx40241z48 & !nx40241z50)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z49,
	datab => nx40241z48,
	datad => VCC,
	cin => nx40241z50,
	combout => rtlc1n0_1n1s3(22),
	cout => nx40241z47);

-- Location: LCCOMB_X72_Y58_N16
ix40241z49285 : cycloneive_lcell_comb
-- Equation(s):
-- rtlc1n0_1n1s3(23) = (nx40241z45 & ((nx40241z46 & (nx40241z47 & VCC)) # (!nx40241z46 & (!nx40241z47)))) # (!nx40241z45 & ((nx40241z46 & (!nx40241z47)) # (!nx40241z46 & ((nx40241z47) # (GND)))))
-- nx40241z44 = CARRY((nx40241z45 & (!nx40241z46 & !nx40241z47)) # (!nx40241z45 & ((!nx40241z47) # (!nx40241z46))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z45,
	datab => nx40241z46,
	datad => VCC,
	cin => nx40241z47,
	combout => rtlc1n0_1n1s3(23),
	cout => nx40241z44);

-- Location: LCCOMB_X75_Y60_N8
ix30851z49272 : cycloneive_lcell_comb
-- Equation(s):
-- right_gain_0n0s2(1) = \reg_pipe_cycloneive_mac_mult_0_dataa_0_~q\ $ (\reg_balance_level_1__dup~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \reg_pipe_cycloneive_mac_mult_0_dataa_0_~q\,
	datad => \reg_balance_level_1__dup~q\,
	combout => right_gain_0n0s2(1));

-- Location: LCCOMB_X75_Y60_N26
ix30851z49271 : cycloneive_lcell_comb
-- Equation(s):
-- right_gain_0n0s2(2) = \reg_balance_level_2__dup~q\ $ (((\reg_pipe_cycloneive_mac_mult_0_dataa_0_~q\) # (!\reg_balance_level_1__dup~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \reg_pipe_cycloneive_mac_mult_0_dataa_0_~q\,
	datac => \reg_balance_level_2__dup~q\,
	datad => \reg_balance_level_1__dup~q\,
	combout => right_gain_0n0s2(2));

-- Location: LCCOMB_X75_Y60_N28
ix30851z49270 : cycloneive_lcell_comb
-- Equation(s):
-- right_gain_0n0s2(3) = \reg_balance_level_3__dup~q\ $ (((\reg_balance_level_2__dup~q\ & ((\reg_pipe_cycloneive_mac_mult_0_dataa_0_~q\) # (!\reg_balance_level_1__dup~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101110110100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_balance_level_2__dup~q\,
	datab => \reg_balance_level_1__dup~q\,
	datac => \reg_pipe_cycloneive_mac_mult_0_dataa_0_~q\,
	datad => \reg_balance_level_3__dup~q\,
	combout => right_gain_0n0s2(3));

-- Location: LCCOMB_X75_Y60_N6
ix30851z49269 : cycloneive_lcell_comb
-- Equation(s):
-- right_gain_0n0s2(4) = (\reg_balance_level_3__dup~q\ & (((\reg_balance_level_1__dup~q\ & !\reg_pipe_cycloneive_mac_mult_0_dataa_0_~q\)) # (!\reg_balance_level_2__dup~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101110100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_balance_level_2__dup~q\,
	datab => \reg_balance_level_1__dup~q\,
	datac => \reg_pipe_cycloneive_mac_mult_0_dataa_0_~q\,
	datad => \reg_balance_level_3__dup~q\,
	combout => right_gain_0n0s2(4));

-- Location: DSPMULT_X71_Y60_N1
cycloneive_mac_mult_0 : cycloneive_mac_mult
-- pragma translate_off
GENERIC MAP (
	dataa_clock => "none",
	dataa_width => 9,
	datab_clock => "0",
	datab_width => 9,
	signa_clock => "none",
	signb_clock => "none")
-- pragma translate_on
PORT MAP (
	signa => VCC,
	signb => VCC,
	clk => \clk_int~clkctrl_outclk\,
	aclr => \reset_int~clkctrl_outclk\,
	ena => nx5465z2,
	dataa => cycloneive_mac_mult_0_DATAA_bus,
	datab => cycloneive_mac_mult_0_DATAB_bus,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	dataout => cycloneive_mac_mult_0_DATAOUT_bus);

-- Location: DSPOUT_X71_Y60_N3
cycloneive_mac_out_1 : cycloneive_mac_out
-- pragma translate_off
GENERIC MAP (
	dataa_width => 18,
	output_clock => "none")
-- pragma translate_on
PORT MAP (
	dataa => cycloneive_mac_out_1_DATAA_bus,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	dataout => cycloneive_mac_out_1_DATAOUT_bus);

-- Location: DSPMULT_X71_Y57_N0
cycloneive_mac_mult_6 : cycloneive_mac_mult
-- pragma translate_off
GENERIC MAP (
	dataa_clock => "none",
	dataa_width => 18,
	datab_clock => "none",
	datab_width => 18,
	signa_clock => "none",
	signb_clock => "none")
-- pragma translate_on
PORT MAP (
	signa => GND,
	signb => VCC,
	dataa => cycloneive_mac_mult_6_DATAA_bus,
	datab => cycloneive_mac_mult_6_DATAB_bus,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	dataout => cycloneive_mac_mult_6_DATAOUT_bus);

-- Location: DSPOUT_X71_Y57_N2
cycloneive_mac_out_7 : cycloneive_mac_out
-- pragma translate_off
GENERIC MAP (
	dataa_width => 36,
	output_clock => "none")
-- pragma translate_on
PORT MAP (
	dataa => cycloneive_mac_out_7_DATAA_bus,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	dataout => cycloneive_mac_out_7_DATAOUT_bus);

-- Location: DSPMULT_X71_Y60_N0
cycloneive_mac_mult_8 : cycloneive_mac_mult
-- pragma translate_off
GENERIC MAP (
	dataa_clock => "none",
	dataa_width => 9,
	datab_clock => "none",
	datab_width => 9,
	signa_clock => "none",
	signb_clock => "none")
-- pragma translate_on
PORT MAP (
	signa => VCC,
	signb => VCC,
	dataa => cycloneive_mac_mult_8_DATAA_bus,
	datab => cycloneive_mac_mult_8_DATAB_bus,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	dataout => cycloneive_mac_mult_8_DATAOUT_bus);

-- Location: DSPOUT_X71_Y60_N2
cycloneive_mac_out_9 : cycloneive_mac_out
-- pragma translate_off
GENERIC MAP (
	dataa_width => 18,
	output_clock => "none")
-- pragma translate_on
PORT MAP (
	dataa => cycloneive_mac_out_9_DATAA_bus,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	dataout => cycloneive_mac_out_9_DATAOUT_bus);

-- Location: LCCOMB_X72_Y60_N10
ix40241z49280 : cycloneive_lcell_comb
-- Equation(s):
-- rtlc1n0_1n1s5(18) = (nx40241z30 & (nx40241z31 $ (VCC))) # (!nx40241z30 & (nx40241z31 & VCC))
-- nx40241z29 = CARRY((nx40241z30 & nx40241z31))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z30,
	datab => nx40241z31,
	datad => VCC,
	combout => rtlc1n0_1n1s5(18),
	cout => nx40241z29);

-- Location: LCCOMB_X72_Y60_N12
ix40241z49279 : cycloneive_lcell_comb
-- Equation(s):
-- rtlc1n0_1n1s5(19) = (nx40241z28 & ((nx40241z27 & (nx40241z29 & VCC)) # (!nx40241z27 & (!nx40241z29)))) # (!nx40241z28 & ((nx40241z27 & (!nx40241z29)) # (!nx40241z27 & ((nx40241z29) # (GND)))))
-- nx40241z26 = CARRY((nx40241z28 & (!nx40241z27 & !nx40241z29)) # (!nx40241z28 & ((!nx40241z29) # (!nx40241z27))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z28,
	datab => nx40241z27,
	datad => VCC,
	cin => nx40241z29,
	combout => rtlc1n0_1n1s5(19),
	cout => nx40241z26);

-- Location: LCCOMB_X72_Y60_N14
ix40241z49278 : cycloneive_lcell_comb
-- Equation(s):
-- rtlc1n0_1n1s5(20) = ((nx40241z25 $ (nx40241z24 $ (!nx40241z26)))) # (GND)
-- nx40241z23 = CARRY((nx40241z25 & ((nx40241z24) # (!nx40241z26))) # (!nx40241z25 & (nx40241z24 & !nx40241z26)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z25,
	datab => nx40241z24,
	datad => VCC,
	cin => nx40241z26,
	combout => rtlc1n0_1n1s5(20),
	cout => nx40241z23);

-- Location: LCCOMB_X72_Y60_N16
ix40241z49277 : cycloneive_lcell_comb
-- Equation(s):
-- rtlc1n0_1n1s5(21) = (nx40241z22 & ((nx40241z21 & (nx40241z23 & VCC)) # (!nx40241z21 & (!nx40241z23)))) # (!nx40241z22 & ((nx40241z21 & (!nx40241z23)) # (!nx40241z21 & ((nx40241z23) # (GND)))))
-- nx40241z20 = CARRY((nx40241z22 & (!nx40241z21 & !nx40241z23)) # (!nx40241z22 & ((!nx40241z23) # (!nx40241z21))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z22,
	datab => nx40241z21,
	datad => VCC,
	cin => nx40241z23,
	combout => rtlc1n0_1n1s5(21),
	cout => nx40241z20);

-- Location: LCCOMB_X72_Y60_N18
ix40241z49276 : cycloneive_lcell_comb
-- Equation(s):
-- rtlc1n0_1n1s5(22) = ((nx40241z18 $ (nx40241z19 $ (!nx40241z20)))) # (GND)
-- nx40241z17 = CARRY((nx40241z18 & ((nx40241z19) # (!nx40241z20))) # (!nx40241z18 & (nx40241z19 & !nx40241z20)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z18,
	datab => nx40241z19,
	datad => VCC,
	cin => nx40241z20,
	combout => rtlc1n0_1n1s5(22),
	cout => nx40241z17);

-- Location: LCCOMB_X72_Y60_N20
ix40241z49275 : cycloneive_lcell_comb
-- Equation(s):
-- rtlc1n0_1n1s5(23) = (nx40241z15 & ((nx40241z16 & (nx40241z17 & VCC)) # (!nx40241z16 & (!nx40241z17)))) # (!nx40241z15 & ((nx40241z16 & (!nx40241z17)) # (!nx40241z16 & ((nx40241z17) # (GND)))))
-- nx40241z14 = CARRY((nx40241z15 & (!nx40241z16 & !nx40241z17)) # (!nx40241z15 & ((!nx40241z17) # (!nx40241z16))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z15,
	datab => nx40241z16,
	datad => VCC,
	cin => nx40241z17,
	combout => rtlc1n0_1n1s5(23),
	cout => nx40241z14);

-- Location: LCCOMB_X72_Y60_N8
ix40241z49300 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z77 = (ADC_channel_in_int & ((!rtlc1n0_1n1s5(23)))) # (!ADC_channel_in_int & (!rtlc1n0_1n1s3(23)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000111011101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => rtlc1n0_1n1s3(23),
	datab => ADC_channel_in_int,
	datad => rtlc1n0_1n1s5(23),
	combout => nx40241z77);

-- Location: LCCOMB_X72_Y60_N2
ix40241z49301 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z80 = (ADC_channel_in_int & ((!rtlc1n0_1n1s5(22)))) # (!ADC_channel_in_int & (!rtlc1n0_1n1s3(22)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000111011101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => rtlc1n0_1n1s3(22),
	datab => ADC_channel_in_int,
	datad => rtlc1n0_1n1s5(22),
	combout => nx40241z80);

-- Location: LCCOMB_X72_Y58_N2
ix40241z49302 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z83 = (ADC_channel_in_int & (!rtlc1n0_1n1s5(21))) # (!ADC_channel_in_int & ((!rtlc1n0_1n1s3(21))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => ADC_channel_in_int,
	datac => rtlc1n0_1n1s5(21),
	datad => rtlc1n0_1n1s3(21),
	combout => nx40241z83);

-- Location: LCCOMB_X72_Y60_N4
ix40241z49303 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z86 = (ADC_channel_in_int & (!rtlc1n0_1n1s5(20))) # (!ADC_channel_in_int & ((!rtlc1n0_1n1s3(20))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => ADC_channel_in_int,
	datac => rtlc1n0_1n1s5(20),
	datad => rtlc1n0_1n1s3(20),
	combout => nx40241z86);

-- Location: LCCOMB_X72_Y60_N30
ix40241z49304 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z89 = (ADC_channel_in_int & ((!rtlc1n0_1n1s5(19)))) # (!ADC_channel_in_int & (!rtlc1n0_1n1s3(19)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000111011101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => rtlc1n0_1n1s3(19),
	datab => ADC_channel_in_int,
	datad => rtlc1n0_1n1s5(19),
	combout => nx40241z89);

-- Location: LCCOMB_X72_Y60_N0
ix40241z49305 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z92 = (ADC_channel_in_int & (!rtlc1n0_1n1s5(18))) # (!ADC_channel_in_int & ((!rtlc1n0_1n1s3(18))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010001110111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => rtlc1n0_1n1s5(18),
	datab => ADC_channel_in_int,
	datad => rtlc1n0_1n1s3(18),
	combout => nx40241z92);

-- Location: LCCOMB_X70_Y57_N8
ix40241z49306 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z95 = (ADC_channel_in_int & (!rtlc1n0_1n1s5(17))) # (!ADC_channel_in_int & ((!rtlc1n0_1n1s3(17))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000001011111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => rtlc1n0_1n1s5(17),
	datac => ADC_channel_in_int,
	datad => rtlc1n0_1n1s3(17),
	combout => nx40241z95);

-- Location: LCCOMB_X67_Y57_N8
ix40241z49307 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z98 = (ADC_channel_in_int & ((!rtlc1n0_1n1s5(16)))) # (!ADC_channel_in_int & (!rtlc1n0_1n1s3(16)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010110101111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ADC_channel_in_int,
	datac => rtlc1n0_1n1s3(16),
	datad => rtlc1n0_1n1s5(16),
	combout => nx40241z98);

-- Location: LCCOMB_X70_Y57_N2
ix40241z49308 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z101 = (ADC_channel_in_int & ((!rtlc1n0_1n1s5(15)))) # (!ADC_channel_in_int & (!rtlc1n0_1n1s3(15)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010110101111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ADC_channel_in_int,
	datac => rtlc1n0_1n1s3(15),
	datad => rtlc1n0_1n1s5(15),
	combout => nx40241z101);

-- Location: LCCOMB_X67_Y58_N8
ix40241z49309 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z104 = (ADC_channel_in_int & ((!rtlc1n0_1n1s5(14)))) # (!ADC_channel_in_int & (!rtlc1n0_1n1s3(14)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001101100011011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ADC_channel_in_int,
	datab => rtlc1n0_1n1s3(14),
	datac => rtlc1n0_1n1s5(14),
	combout => nx40241z104);

-- Location: LCCOMB_X70_Y57_N4
ix40241z49310 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z107 = (ADC_channel_in_int & (!rtlc1n0_1n1s5(13))) # (!ADC_channel_in_int & ((!rtlc1n0_1n1s3(13))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010100110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => rtlc1n0_1n1s5(13),
	datab => rtlc1n0_1n1s3(13),
	datad => ADC_channel_in_int,
	combout => nx40241z107);

-- Location: LCCOMB_X70_Y57_N22
ix40241z49311 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z110 = (ADC_channel_in_int & (!rtlc1n0_1n1s5(12))) # (!ADC_channel_in_int & ((!rtlc1n0_1n1s3(12))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010100110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => rtlc1n0_1n1s5(12),
	datab => rtlc1n0_1n1s3(12),
	datad => ADC_channel_in_int,
	combout => nx40241z110);

-- Location: LCCOMB_X70_Y57_N24
ix40241z49312 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z113 = (ADC_channel_in_int & ((!rtlc1n0_1n1s5(11)))) # (!ADC_channel_in_int & (!rtlc1n0_1n1s3(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001101010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => rtlc1n0_1n1s3(11),
	datab => rtlc1n0_1n1s5(11),
	datad => ADC_channel_in_int,
	combout => nx40241z113);

-- Location: LCCOMB_X66_Y57_N30
ix40241z49313 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z116 = (ADC_channel_in_int & (!rtlc1n0_1n1s5(10))) # (!ADC_channel_in_int & ((!rtlc1n0_1n1s3(10))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101001011111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ADC_channel_in_int,
	datac => rtlc1n0_1n1s5(10),
	datad => rtlc1n0_1n1s3(10),
	combout => nx40241z116);

-- Location: LCCOMB_X70_Y57_N26
ix40241z49314 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z119 = (ADC_channel_in_int & (!rtlc1n0_1n1s5(9))) # (!ADC_channel_in_int & ((!rtlc1n0_1n1s3(9))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010100110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => rtlc1n0_1n1s5(9),
	datab => rtlc1n0_1n1s3(9),
	datad => ADC_channel_in_int,
	combout => nx40241z119);

-- Location: LCCOMB_X70_Y57_N12
ix40241z49315 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z122 = (ADC_channel_in_int & (!rtlc1n0_1n1s5(8))) # (!ADC_channel_in_int & ((!rtlc1n0_1n1s3(8))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010001001110111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ADC_channel_in_int,
	datab => rtlc1n0_1n1s5(8),
	datad => rtlc1n0_1n1s3(8),
	combout => nx40241z122);

-- Location: LCCOMB_X70_Y57_N30
ix40241z49316 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z125 = (ADC_channel_in_int & ((!rtlc1n0_1n1s5(7)))) # (!ADC_channel_in_int & (!rtlc1n0_1n1s3(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010110101111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ADC_channel_in_int,
	datac => rtlc1n0_1n1s3(7),
	datad => rtlc1n0_1n1s5(7),
	combout => nx40241z125);

-- Location: LCCOMB_X70_Y58_N24
ix40241z49317 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z128 = (ADC_channel_in_int & (!rtlc1n0_1n1s5(6))) # (!ADC_channel_in_int & ((!rtlc1n0_1n1s3(6))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => rtlc1n0_1n1s5(6),
	datac => rtlc1n0_1n1s3(6),
	datad => ADC_channel_in_int,
	combout => nx40241z128);

-- Location: LCCOMB_X67_Y58_N10
ix40241z49318 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z131 = (ADC_channel_in_int & (!rtlc1n0_1n1s5(5))) # (!ADC_channel_in_int & ((!rtlc1n0_1n1s3(5))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000001011111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => rtlc1n0_1n1s5(5),
	datac => ADC_channel_in_int,
	datad => rtlc1n0_1n1s3(5),
	combout => nx40241z131);

-- Location: LCCOMB_X70_Y57_N0
ix40241z49319 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z134 = (ADC_channel_in_int & ((!rtlc1n0_1n1s5(4)))) # (!ADC_channel_in_int & (!rtlc1n0_1n1s3(4)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000110111011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ADC_channel_in_int,
	datab => rtlc1n0_1n1s3(4),
	datad => rtlc1n0_1n1s5(4),
	combout => nx40241z134);

-- Location: LCCOMB_X72_Y58_N4
ix40241z49320 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z137 = (ADC_channel_in_int & (!rtlc1n0_1n1s5(3))) # (!ADC_channel_in_int & ((!rtlc1n0_1n1s3(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => ADC_channel_in_int,
	datac => rtlc1n0_1n1s5(3),
	datad => rtlc1n0_1n1s3(3),
	combout => nx40241z137);

-- Location: LCCOMB_X67_Y57_N26
ix40241z49321 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z140 = (ADC_channel_in_int & ((!rtlc1n0_1n1s5(2)))) # (!ADC_channel_in_int & (!rtlc1n0_1n1s3(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000110111011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ADC_channel_in_int,
	datab => rtlc1n0_1n1s3(2),
	datad => rtlc1n0_1n1s5(2),
	combout => nx40241z140);

-- Location: LCCOMB_X70_Y57_N10
ix40241z49322 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z143 = (ADC_channel_in_int & (!rtlc1n0_1n1s5(1))) # (!ADC_channel_in_int & ((!rtlc1n0_1n1s3(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101001011111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ADC_channel_in_int,
	datac => rtlc1n0_1n1s5(1),
	datad => rtlc1n0_1n1s3(1),
	combout => nx40241z143);

-- Location: LCCOMB_X68_Y57_N4
\ix40241z36007|ix228_fadd~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z36007|ix228_fadd~1_cout\ = CARRY(rtlc1n0_1n1s3(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => rtlc1n0_1n1s3(0),
	datad => VCC,
	cout => \ix40241z36007|ix228_fadd~1_cout\);

-- Location: LCCOMB_X68_Y57_N6
\ix40241z36007|ix228_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z36007|d\(0) = (((ADC_channel_in_int & (!rtlc1n0_1n1s5(0))) # (!ADC_channel_in_int & ((!\ix40241z36007|ix228_fadd~1_cout\)))))
-- \ix40241z36007|nx51710z2\ = CARRY((ADC_channel_in_int & (!rtlc1n0_1n1s5(0))) # (!ADC_channel_in_int & ((!\ix40241z36007|ix228_fadd~1_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100001000111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => rtlc1n0_1n1s5(0),
	datab => ADC_channel_in_int,
	datad => VCC,
	cin => \ix40241z36007|ix228_fadd~1_cout\,
	combout => \ix40241z36007|d\(0),
	cout => \ix40241z36007|nx51710z2\);

-- Location: LCCOMB_X68_Y57_N8
\ix40241z36007|ix69_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z36007|d\(1) = (nx40241z143 & (!\ix40241z36007|nx51710z2\)) # (!nx40241z143 & ((\ix40241z36007|nx51710z2\) # (GND)))
-- \ix40241z36007|nx30157z2\ = CARRY((!\ix40241z36007|nx51710z2\) # (!nx40241z143))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z143,
	datad => VCC,
	cin => \ix40241z36007|nx51710z2\,
	combout => \ix40241z36007|d\(1),
	cout => \ix40241z36007|nx30157z2\);

-- Location: LCCOMB_X68_Y57_N10
\ix40241z36007|ix73_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z36007|d\(2) = (nx40241z140 & (\ix40241z36007|nx30157z2\ $ (GND))) # (!nx40241z140 & (!\ix40241z36007|nx30157z2\ & VCC))
-- \ix40241z36007|nx64545z2\ = CARRY((nx40241z140 & !\ix40241z36007|nx30157z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z140,
	datad => VCC,
	cin => \ix40241z36007|nx30157z2\,
	combout => \ix40241z36007|d\(2),
	cout => \ix40241z36007|nx64545z2\);

-- Location: LCCOMB_X68_Y57_N12
\ix40241z36007|ix77_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z36007|d\(3) = (nx40241z137 & (!\ix40241z36007|nx64545z2\)) # (!nx40241z137 & ((\ix40241z36007|nx64545z2\) # (GND)))
-- \ix40241z36007|nx50196z2\ = CARRY((!\ix40241z36007|nx64545z2\) # (!nx40241z137))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z137,
	datad => VCC,
	cin => \ix40241z36007|nx64545z2\,
	combout => \ix40241z36007|d\(3),
	cout => \ix40241z36007|nx50196z2\);

-- Location: LCCOMB_X68_Y57_N14
\ix40241z36007|ix81_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z36007|d\(4) = (nx40241z134 & (\ix40241z36007|nx50196z2\ $ (GND))) # (!nx40241z134 & (!\ix40241z36007|nx50196z2\ & VCC))
-- \ix40241z36007|nx49728z2\ = CARRY((nx40241z134 & !\ix40241z36007|nx50196z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z134,
	datad => VCC,
	cin => \ix40241z36007|nx50196z2\,
	combout => \ix40241z36007|d\(4),
	cout => \ix40241z36007|nx49728z2\);

-- Location: LCCOMB_X68_Y57_N16
\ix40241z36007|ix85_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z36007|d\(5) = (nx40241z131 & (!\ix40241z36007|nx49728z2\)) # (!nx40241z131 & ((\ix40241z36007|nx49728z2\) # (GND)))
-- \ix40241z36007|nx18580z2\ = CARRY((!\ix40241z36007|nx49728z2\) # (!nx40241z131))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z131,
	datad => VCC,
	cin => \ix40241z36007|nx49728z2\,
	combout => \ix40241z36007|d\(5),
	cout => \ix40241z36007|nx18580z2\);

-- Location: LCCOMB_X68_Y57_N18
\ix40241z36007|ix89_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z36007|d\(6) = (nx40241z128 & (\ix40241z36007|nx18580z2\ $ (GND))) # (!nx40241z128 & (!\ix40241z36007|nx18580z2\ & VCC))
-- \ix40241z36007|nx30625z2\ = CARRY((nx40241z128 & !\ix40241z36007|nx18580z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z128,
	datad => VCC,
	cin => \ix40241z36007|nx18580z2\,
	combout => \ix40241z36007|d\(6),
	cout => \ix40241z36007|nx30625z2\);

-- Location: LCCOMB_X68_Y57_N20
\ix40241z36007|ix93_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z36007|d\(7) = (nx40241z125 & (!\ix40241z36007|nx30625z2\)) # (!nx40241z125 & ((\ix40241z36007|nx30625z2\) # (GND)))
-- \ix40241z36007|nx61773z2\ = CARRY((!\ix40241z36007|nx30625z2\) # (!nx40241z125))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z125,
	datad => VCC,
	cin => \ix40241z36007|nx30625z2\,
	combout => \ix40241z36007|d\(7),
	cout => \ix40241z36007|nx61773z2\);

-- Location: LCCOMB_X68_Y57_N22
\ix40241z36007|ix97_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z36007|d\(8) = (nx40241z122 & (\ix40241z36007|nx61773z2\ $ (GND))) # (!nx40241z122 & (!\ix40241z36007|nx61773z2\ & VCC))
-- \ix40241z36007|nx4805z2\ = CARRY((nx40241z122 & !\ix40241z36007|nx61773z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z122,
	datad => VCC,
	cin => \ix40241z36007|nx61773z2\,
	combout => \ix40241z36007|d\(8),
	cout => \ix40241z36007|nx4805z2\);

-- Location: LCCOMB_X68_Y57_N24
\ix40241z36007|ix101_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z36007|d\(9) = (nx40241z119 & (!\ix40241z36007|nx4805z2\)) # (!nx40241z119 & ((\ix40241z36007|nx4805z2\) # (GND)))
-- \ix40241z36007|nx26343z2\ = CARRY((!\ix40241z36007|nx4805z2\) # (!nx40241z119))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z119,
	datad => VCC,
	cin => \ix40241z36007|nx4805z2\,
	combout => \ix40241z36007|d\(9),
	cout => \ix40241z36007|nx26343z2\);

-- Location: LCCOMB_X68_Y57_N26
\ix40241z36007|ix105_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z36007|d\(10) = (nx40241z116 & (\ix40241z36007|nx26343z2\ $ (GND))) # (!nx40241z116 & (!\ix40241z36007|nx26343z2\ & VCC))
-- \ix40241z36007|nx8045z2\ = CARRY((nx40241z116 & !\ix40241z36007|nx26343z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z116,
	datad => VCC,
	cin => \ix40241z36007|nx26343z2\,
	combout => \ix40241z36007|d\(10),
	cout => \ix40241z36007|nx8045z2\);

-- Location: LCCOMB_X68_Y57_N28
\ix40241z36007|ix109_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z36007|d\(11) = (nx40241z113 & (!\ix40241z36007|nx8045z2\)) # (!nx40241z113 & ((\ix40241z36007|nx8045z2\) # (GND)))
-- \ix40241z36007|nx24376z2\ = CARRY((!\ix40241z36007|nx8045z2\) # (!nx40241z113))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z113,
	datad => VCC,
	cin => \ix40241z36007|nx8045z2\,
	combout => \ix40241z36007|d\(11),
	cout => \ix40241z36007|nx24376z2\);

-- Location: LCCOMB_X68_Y57_N30
\ix40241z36007|ix113_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z36007|d\(12) = (nx40241z110 & (\ix40241z36007|nx24376z2\ $ (GND))) # (!nx40241z110 & (!\ix40241z36007|nx24376z2\ & VCC))
-- \ix40241z36007|nx6772z2\ = CARRY((nx40241z110 & !\ix40241z36007|nx24376z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z110,
	datad => VCC,
	cin => \ix40241z36007|nx24376z2\,
	combout => \ix40241z36007|d\(12),
	cout => \ix40241z36007|nx6772z2\);

-- Location: LCCOMB_X68_Y56_N0
\ix40241z36007|ix117_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z36007|d\(13) = (nx40241z107 & (!\ix40241z36007|nx6772z2\)) # (!nx40241z107 & ((\ix40241z36007|nx6772z2\) # (GND)))
-- \ix40241z36007|nx55977z2\ = CARRY((!\ix40241z36007|nx6772z2\) # (!nx40241z107))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z107,
	datad => VCC,
	cin => \ix40241z36007|nx6772z2\,
	combout => \ix40241z36007|d\(13),
	cout => \ix40241z36007|nx55977z2\);

-- Location: LCCOMB_X68_Y56_N2
\ix40241z36007|ix121_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z36007|d\(14) = (nx40241z104 & (\ix40241z36007|nx55977z2\ $ (GND))) # (!nx40241z104 & (!\ix40241z36007|nx55977z2\ & VCC))
-- \ix40241z36007|nx43947z2\ = CARRY((nx40241z104 & !\ix40241z36007|nx55977z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z104,
	datad => VCC,
	cin => \ix40241z36007|nx55977z2\,
	combout => \ix40241z36007|d\(14),
	cout => \ix40241z36007|nx43947z2\);

-- Location: LCCOMB_X68_Y56_N4
\ix40241z36007|ix125_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z36007|d\(15) = (nx40241z101 & (!\ix40241z36007|nx43947z2\)) # (!nx40241z101 & ((\ix40241z36007|nx43947z2\) # (GND)))
-- \ix40241z36007|nx52737z2\ = CARRY((!\ix40241z36007|nx43947z2\) # (!nx40241z101))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z101,
	datad => VCC,
	cin => \ix40241z36007|nx43947z2\,
	combout => \ix40241z36007|d\(15),
	cout => \ix40241z36007|nx52737z2\);

-- Location: LCCOMB_X68_Y56_N6
\ix40241z36007|ix129_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z36007|d\(16) = (nx40241z98 & (\ix40241z36007|nx52737z2\ $ (GND))) # (!nx40241z98 & (!\ix40241z36007|nx52737z2\ & VCC))
-- \ix40241z36007|nx36406z2\ = CARRY((nx40241z98 & !\ix40241z36007|nx52737z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z98,
	datad => VCC,
	cin => \ix40241z36007|nx52737z2\,
	combout => \ix40241z36007|d\(16),
	cout => \ix40241z36007|nx36406z2\);

-- Location: LCCOMB_X68_Y56_N8
\ix40241z36007|ix133_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z36007|d\(17) = (nx40241z95 & (!\ix40241z36007|nx36406z2\)) # (!nx40241z95 & ((\ix40241z36007|nx36406z2\) # (GND)))
-- \ix40241z36007|nx63518z2\ = CARRY((!\ix40241z36007|nx36406z2\) # (!nx40241z95))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z95,
	datad => VCC,
	cin => \ix40241z36007|nx36406z2\,
	combout => \ix40241z36007|d\(17),
	cout => \ix40241z36007|nx63518z2\);

-- Location: LCCOMB_X68_Y56_N10
\ix40241z36007|ix137_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z36007|d\(18) = (nx40241z92 & (\ix40241z36007|nx63518z2\ $ (GND))) # (!nx40241z92 & (!\ix40241z36007|nx63518z2\ & VCC))
-- \ix40241z36007|nx14313z2\ = CARRY((nx40241z92 & !\ix40241z36007|nx63518z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z92,
	datad => VCC,
	cin => \ix40241z36007|nx63518z2\,
	combout => \ix40241z36007|d\(18),
	cout => \ix40241z36007|nx14313z2\);

-- Location: LCCOMB_X68_Y56_N12
\ix40241z36007|ix141_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z36007|d\(19) = (nx40241z89 & (!\ix40241z36007|nx14313z2\)) # (!nx40241z89 & ((\ix40241z36007|nx14313z2\) # (GND)))
-- \ix40241z36007|nx16835z2\ = CARRY((!\ix40241z36007|nx14313z2\) # (!nx40241z89))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z89,
	datad => VCC,
	cin => \ix40241z36007|nx14313z2\,
	combout => \ix40241z36007|d\(19),
	cout => \ix40241z36007|nx16835z2\);

-- Location: LCCOMB_X68_Y56_N14
\ix40241z36007|ix145_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z36007|d\(20) = (nx40241z86 & (\ix40241z36007|nx16835z2\ $ (GND))) # (!nx40241z86 & (!\ix40241z36007|nx16835z2\ & VCC))
-- \ix40241z36007|nx17553z2\ = CARRY((nx40241z86 & !\ix40241z36007|nx16835z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z86,
	datad => VCC,
	cin => \ix40241z36007|nx16835z2\,
	combout => \ix40241z36007|d\(20),
	cout => \ix40241z36007|nx17553z2\);

-- Location: LCCOMB_X68_Y56_N16
\ix40241z36007|ix149_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z36007|d\(21) = (nx40241z83 & (!\ix40241z36007|nx17553z2\)) # (!nx40241z83 & ((\ix40241z36007|nx17553z2\) # (GND)))
-- \ix40241z36007|nx33884z2\ = CARRY((!\ix40241z36007|nx17553z2\) # (!nx40241z83))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z83,
	datad => VCC,
	cin => \ix40241z36007|nx17553z2\,
	combout => \ix40241z36007|d\(21),
	cout => \ix40241z36007|nx33884z2\);

-- Location: LCCOMB_X68_Y56_N18
\ix40241z36007|ix153_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z36007|d\(22) = (nx40241z80 & (\ix40241z36007|nx33884z2\ $ (GND))) # (!nx40241z80 & (!\ix40241z36007|nx33884z2\ & VCC))
-- \ix40241z36007|nx62800z2\ = CARRY((nx40241z80 & !\ix40241z36007|nx33884z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z80,
	datad => VCC,
	cin => \ix40241z36007|nx33884z2\,
	combout => \ix40241z36007|d\(22),
	cout => \ix40241z36007|nx62800z2\);

-- Location: LCCOMB_X68_Y56_N20
\ix40241z36007|ix157_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z36007|d\(23) = (nx40241z77 & (!\ix40241z36007|nx62800z2\)) # (!nx40241z77 & ((\ix40241z36007|nx62800z2\) # (GND)))
-- \ix40241z36007|nx46469z2\ = CARRY((!\ix40241z36007|nx62800z2\) # (!nx40241z77))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z77,
	datad => VCC,
	cin => \ix40241z36007|nx62800z2\,
	combout => \ix40241z36007|d\(23),
	cout => \ix40241z36007|nx46469z2\);

-- Location: LCCOMB_X72_Y58_N18
ix40241z49284 : cycloneive_lcell_comb
-- Equation(s):
-- rtlc1n0_1n1s3(24) = ((nx40241z42 $ (nx40241z43 $ (!nx40241z44)))) # (GND)
-- nx40241z41 = CARRY((nx40241z42 & ((nx40241z43) # (!nx40241z44))) # (!nx40241z42 & (nx40241z43 & !nx40241z44)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z42,
	datab => nx40241z43,
	datad => VCC,
	cin => nx40241z44,
	combout => rtlc1n0_1n1s3(24),
	cout => nx40241z41);

-- Location: LCCOMB_X72_Y58_N20
ix40241z49283 : cycloneive_lcell_comb
-- Equation(s):
-- rtlc1n0_1n1s3(25) = (nx40241z39 & ((nx40241z40 & (nx40241z41 & VCC)) # (!nx40241z40 & (!nx40241z41)))) # (!nx40241z39 & ((nx40241z40 & (!nx40241z41)) # (!nx40241z40 & ((nx40241z41) # (GND)))))
-- nx40241z38 = CARRY((nx40241z39 & (!nx40241z40 & !nx40241z41)) # (!nx40241z39 & ((!nx40241z41) # (!nx40241z40))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z39,
	datab => nx40241z40,
	datad => VCC,
	cin => nx40241z41,
	combout => rtlc1n0_1n1s3(25),
	cout => nx40241z38);

-- Location: LCCOMB_X72_Y58_N22
ix40241z49282 : cycloneive_lcell_comb
-- Equation(s):
-- rtlc1n0_1n1s3(26) = ((nx40241z37 $ (nx40241z36 $ (!nx40241z38)))) # (GND)
-- nx40241z35 = CARRY((nx40241z37 & ((nx40241z36) # (!nx40241z38))) # (!nx40241z37 & (nx40241z36 & !nx40241z38)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z37,
	datab => nx40241z36,
	datad => VCC,
	cin => nx40241z38,
	combout => rtlc1n0_1n1s3(26),
	cout => nx40241z35);

-- Location: LCCOMB_X72_Y58_N24
ix40241z49281 : cycloneive_lcell_comb
-- Equation(s):
-- rtlc1n0_1n1s3(27) = nx40241z34 $ (nx40241z35 $ (nx40241z33))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100111100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z34,
	datad => nx40241z33,
	cin => nx40241z35,
	combout => rtlc1n0_1n1s3(27));

-- Location: LCCOMB_X72_Y60_N22
ix40241z49274 : cycloneive_lcell_comb
-- Equation(s):
-- rtlc1n0_1n1s5(24) = ((nx40241z13 $ (nx40241z12 $ (!nx40241z14)))) # (GND)
-- nx40241z11 = CARRY((nx40241z13 & ((nx40241z12) # (!nx40241z14))) # (!nx40241z13 & (nx40241z12 & !nx40241z14)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z13,
	datab => nx40241z12,
	datad => VCC,
	cin => nx40241z14,
	combout => rtlc1n0_1n1s5(24),
	cout => nx40241z11);

-- Location: LCCOMB_X72_Y60_N24
ix40241z49273 : cycloneive_lcell_comb
-- Equation(s):
-- rtlc1n0_1n1s5(25) = (nx40241z10 & ((nx40241z9 & (nx40241z11 & VCC)) # (!nx40241z9 & (!nx40241z11)))) # (!nx40241z10 & ((nx40241z9 & (!nx40241z11)) # (!nx40241z9 & ((nx40241z11) # (GND)))))
-- nx40241z8 = CARRY((nx40241z10 & (!nx40241z9 & !nx40241z11)) # (!nx40241z10 & ((!nx40241z11) # (!nx40241z9))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z10,
	datab => nx40241z9,
	datad => VCC,
	cin => nx40241z11,
	combout => rtlc1n0_1n1s5(25),
	cout => nx40241z8);

-- Location: LCCOMB_X72_Y60_N26
ix40241z49272 : cycloneive_lcell_comb
-- Equation(s):
-- rtlc1n0_1n1s5(26) = ((nx40241z7 $ (nx40241z6 $ (!nx40241z8)))) # (GND)
-- nx40241z5 = CARRY((nx40241z7 & ((nx40241z6) # (!nx40241z8))) # (!nx40241z7 & (nx40241z6 & !nx40241z8)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z7,
	datab => nx40241z6,
	datad => VCC,
	cin => nx40241z8,
	combout => rtlc1n0_1n1s5(26),
	cout => nx40241z5);

-- Location: LCCOMB_X72_Y60_N28
ix40241z49271 : cycloneive_lcell_comb
-- Equation(s):
-- rtlc1n0_1n1s5(27) = nx40241z3 $ (nx40241z5 $ (nx40241z4))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100111100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z3,
	datad => nx40241z4,
	cin => nx40241z5,
	combout => rtlc1n0_1n1s5(27));

-- Location: LCCOMB_X67_Y58_N28
ix40241z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z1 = (ADC_channel_in_int & ((rtlc1n0_1n1s5(27)))) # (!ADC_channel_in_int & (rtlc1n0_1n1s3(27)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => rtlc1n0_1n1s3(27),
	datac => ADC_channel_in_int,
	datad => rtlc1n0_1n1s5(27),
	combout => nx40241z1);

-- Location: LCCOMB_X59_Y56_N0
ix40241z49425 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z360 = (nx40241z1 & (\ix40241z36007|d\(23))) # (!nx40241z1 & ((!nx40241z77)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \ix40241z36007|d\(23),
	datac => nx40241z1,
	datad => nx40241z77,
	combout => nx40241z360);

-- Location: LCCOMB_X59_Y56_N2
ix40241z49426 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z362 = (nx40241z1 & ((\ix40241z36007|d\(22)))) # (!nx40241z1 & (!nx40241z80))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100010111000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z80,
	datab => \ix40241z36007|d\(22),
	datac => nx40241z1,
	combout => nx40241z362);

-- Location: LCCOMB_X61_Y56_N8
ix40241z49412 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z336 = (nx40241z1 & ((\ix40241z36007|d\(21)))) # (!nx40241z1 & (!nx40241z83))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101000111010001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z83,
	datab => nx40241z1,
	datac => \ix40241z36007|d\(21),
	combout => nx40241z336);

-- Location: LCCOMB_X61_Y56_N2
ix40241z49413 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z338 = (nx40241z1 & (\ix40241z36007|d\(20))) # (!nx40241z1 & ((!nx40241z86)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx40241z1,
	datac => \ix40241z36007|d\(20),
	datad => nx40241z86,
	combout => nx40241z338);

-- Location: LCCOMB_X59_Y56_N4
ix40241z49437 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z384 = (nx40241z360 & (nx40241z362 $ (VCC))) # (!nx40241z360 & (nx40241z362 & VCC))
-- nx40241z374 = CARRY((nx40241z360 & nx40241z362))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z360,
	datab => nx40241z362,
	datad => VCC,
	combout => nx40241z384,
	cout => nx40241z374);

-- Location: LCCOMB_X59_Y56_N6
ix40241z49436 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z383 = (nx40241z360 & ((nx40241z362 & (nx40241z374 & VCC)) # (!nx40241z362 & (!nx40241z374)))) # (!nx40241z360 & ((nx40241z362 & (!nx40241z374)) # (!nx40241z362 & ((nx40241z374) # (GND)))))
-- nx40241z373 = CARRY((nx40241z360 & (!nx40241z362 & !nx40241z374)) # (!nx40241z360 & ((!nx40241z374) # (!nx40241z362))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z360,
	datab => nx40241z362,
	datad => VCC,
	cin => nx40241z374,
	combout => nx40241z383,
	cout => nx40241z373);

-- Location: LCCOMB_X59_Y56_N8
ix40241z49435 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z382 = (nx40241z360 & (nx40241z373 $ (GND))) # (!nx40241z360 & (!nx40241z373 & VCC))
-- nx40241z372 = CARRY((nx40241z360 & !nx40241z373))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z360,
	datad => VCC,
	cin => nx40241z373,
	combout => nx40241z382,
	cout => nx40241z372);

-- Location: LCCOMB_X59_Y56_N10
ix40241z49434 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z381 = (nx40241z362 & (!nx40241z372)) # (!nx40241z362 & ((nx40241z372) # (GND)))
-- nx40241z371 = CARRY((!nx40241z372) # (!nx40241z362))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z362,
	datad => VCC,
	cin => nx40241z372,
	combout => nx40241z381,
	cout => nx40241z371);

-- Location: LCCOMB_X59_Y56_N12
ix40241z49433 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z380 = (nx40241z360 & (nx40241z371 $ (GND))) # (!nx40241z360 & (!nx40241z371 & VCC))
-- nx40241z370 = CARRY((nx40241z360 & !nx40241z371))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z360,
	datad => VCC,
	cin => nx40241z371,
	combout => nx40241z380,
	cout => nx40241z370);

-- Location: LCCOMB_X59_Y56_N14
ix40241z49432 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z379 = (nx40241z362 & (!nx40241z370)) # (!nx40241z362 & ((nx40241z370) # (GND)))
-- nx40241z369 = CARRY((!nx40241z370) # (!nx40241z362))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z362,
	datad => VCC,
	cin => nx40241z370,
	combout => nx40241z379,
	cout => nx40241z369);

-- Location: LCCOMB_X59_Y56_N16
ix40241z49431 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z378 = ((nx40241z360 $ (nx40241z362 $ (!nx40241z369)))) # (GND)
-- nx40241z368 = CARRY((nx40241z360 & ((nx40241z362) # (!nx40241z369))) # (!nx40241z360 & (nx40241z362 & !nx40241z369)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z360,
	datab => nx40241z362,
	datad => VCC,
	cin => nx40241z369,
	combout => nx40241z378,
	cout => nx40241z368);

-- Location: LCCOMB_X59_Y56_N18
ix40241z49430 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z377 = (nx40241z360 & ((nx40241z362 & (nx40241z368 & VCC)) # (!nx40241z362 & (!nx40241z368)))) # (!nx40241z360 & ((nx40241z362 & (!nx40241z368)) # (!nx40241z362 & ((nx40241z368) # (GND)))))
-- nx40241z367 = CARRY((nx40241z360 & (!nx40241z362 & !nx40241z368)) # (!nx40241z360 & ((!nx40241z368) # (!nx40241z362))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z360,
	datab => nx40241z362,
	datad => VCC,
	cin => nx40241z368,
	combout => nx40241z377,
	cout => nx40241z367);

-- Location: LCCOMB_X59_Y56_N20
ix40241z49429 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z376 = ((nx40241z360 $ (nx40241z362 $ (!nx40241z367)))) # (GND)
-- nx40241z366 = CARRY((nx40241z360 & ((nx40241z362) # (!nx40241z367))) # (!nx40241z360 & (nx40241z362 & !nx40241z367)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z360,
	datab => nx40241z362,
	datad => VCC,
	cin => nx40241z367,
	combout => nx40241z376,
	cout => nx40241z366);

-- Location: LCCOMB_X59_Y56_N22
ix40241z49428 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z375 = (nx40241z360 & (!nx40241z366)) # (!nx40241z360 & ((nx40241z366) # (GND)))
-- nx40241z365 = CARRY((!nx40241z366) # (!nx40241z360))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z360,
	datad => VCC,
	cin => nx40241z366,
	combout => nx40241z375,
	cout => nx40241z365);

-- Location: LCCOMB_X59_Y56_N24
ix40241z49427 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z364 = !nx40241z365

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => nx40241z365,
	combout => nx40241z364);

-- Location: LCCOMB_X61_Y56_N10
ix40241z49424 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z402 = (nx40241z338 & (nx40241z336 $ (VCC))) # (!nx40241z338 & (nx40241z336 & VCC))
-- nx40241z350 = CARRY((nx40241z338 & nx40241z336))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z338,
	datab => nx40241z336,
	datad => VCC,
	combout => nx40241z402,
	cout => nx40241z350);

-- Location: LCCOMB_X61_Y56_N12
ix40241z49423 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z359 = (nx40241z338 & ((nx40241z336 & (nx40241z350 & VCC)) # (!nx40241z336 & (!nx40241z350)))) # (!nx40241z338 & ((nx40241z336 & (!nx40241z350)) # (!nx40241z336 & ((nx40241z350) # (GND)))))
-- nx40241z349 = CARRY((nx40241z338 & (!nx40241z336 & !nx40241z350)) # (!nx40241z338 & ((!nx40241z350) # (!nx40241z336))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z338,
	datab => nx40241z336,
	datad => VCC,
	cin => nx40241z350,
	combout => nx40241z359,
	cout => nx40241z349);

-- Location: LCCOMB_X61_Y56_N14
ix40241z49422 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z358 = (nx40241z336 & (nx40241z349 $ (GND))) # (!nx40241z336 & (!nx40241z349 & VCC))
-- nx40241z348 = CARRY((nx40241z336 & !nx40241z349))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z336,
	datad => VCC,
	cin => nx40241z349,
	combout => nx40241z358,
	cout => nx40241z348);

-- Location: LCCOMB_X61_Y56_N16
ix40241z49421 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z357 = (nx40241z338 & (!nx40241z348)) # (!nx40241z338 & ((nx40241z348) # (GND)))
-- nx40241z347 = CARRY((!nx40241z348) # (!nx40241z338))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z338,
	datad => VCC,
	cin => nx40241z348,
	combout => nx40241z357,
	cout => nx40241z347);

-- Location: LCCOMB_X61_Y56_N18
ix40241z49420 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z356 = (nx40241z336 & (nx40241z347 $ (GND))) # (!nx40241z336 & (!nx40241z347 & VCC))
-- nx40241z346 = CARRY((nx40241z336 & !nx40241z347))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z336,
	datad => VCC,
	cin => nx40241z347,
	combout => nx40241z356,
	cout => nx40241z346);

-- Location: LCCOMB_X61_Y56_N20
ix40241z49419 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z355 = (nx40241z338 & (!nx40241z346)) # (!nx40241z338 & ((nx40241z346) # (GND)))
-- nx40241z345 = CARRY((!nx40241z346) # (!nx40241z338))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z338,
	datad => VCC,
	cin => nx40241z346,
	combout => nx40241z355,
	cout => nx40241z345);

-- Location: LCCOMB_X61_Y56_N22
ix40241z49418 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z354 = ((nx40241z338 $ (nx40241z336 $ (!nx40241z345)))) # (GND)
-- nx40241z344 = CARRY((nx40241z338 & ((nx40241z336) # (!nx40241z345))) # (!nx40241z338 & (nx40241z336 & !nx40241z345)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z338,
	datab => nx40241z336,
	datad => VCC,
	cin => nx40241z345,
	combout => nx40241z354,
	cout => nx40241z344);

-- Location: LCCOMB_X61_Y56_N24
ix40241z49417 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z353 = (nx40241z338 & ((nx40241z336 & (nx40241z344 & VCC)) # (!nx40241z336 & (!nx40241z344)))) # (!nx40241z338 & ((nx40241z336 & (!nx40241z344)) # (!nx40241z336 & ((nx40241z344) # (GND)))))
-- nx40241z343 = CARRY((nx40241z338 & (!nx40241z336 & !nx40241z344)) # (!nx40241z338 & ((!nx40241z344) # (!nx40241z336))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z338,
	datab => nx40241z336,
	datad => VCC,
	cin => nx40241z344,
	combout => nx40241z353,
	cout => nx40241z343);

-- Location: LCCOMB_X61_Y56_N26
ix40241z49416 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z352 = ((nx40241z338 $ (nx40241z336 $ (!nx40241z343)))) # (GND)
-- nx40241z342 = CARRY((nx40241z338 & ((nx40241z336) # (!nx40241z343))) # (!nx40241z338 & (nx40241z336 & !nx40241z343)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z338,
	datab => nx40241z336,
	datad => VCC,
	cin => nx40241z343,
	combout => nx40241z352,
	cout => nx40241z342);

-- Location: LCCOMB_X61_Y56_N28
ix40241z49415 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z351 = (nx40241z336 & (!nx40241z342)) # (!nx40241z336 & ((nx40241z342) # (GND)))
-- nx40241z341 = CARRY((!nx40241z342) # (!nx40241z336))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z336,
	datad => VCC,
	cin => nx40241z342,
	combout => nx40241z351,
	cout => nx40241z341);

-- Location: LCCOMB_X61_Y56_N30
ix40241z49414 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z340 = !nx40241z341

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => nx40241z341,
	combout => nx40241z340);

-- Location: LCCOMB_X60_Y56_N14
\ix40241z53050|ix11_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z53050|d\(0) = (nx40241z362 & (nx40241z359 $ (VCC))) # (!nx40241z362 & (nx40241z359 & VCC))
-- \ix40241z53050|nx65215z1\ = CARRY((nx40241z362 & nx40241z359))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z362,
	datab => nx40241z359,
	datad => VCC,
	combout => \ix40241z53050|d\(0),
	cout => \ix40241z53050|nx65215z1\);

-- Location: LCCOMB_X60_Y56_N16
\ix40241z53050|ix15_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z53050|d\(1) = (nx40241z358 & ((nx40241z384 & (\ix40241z53050|nx65215z1\ & VCC)) # (!nx40241z384 & (!\ix40241z53050|nx65215z1\)))) # (!nx40241z358 & ((nx40241z384 & (!\ix40241z53050|nx65215z1\)) # (!nx40241z384 & ((\ix40241z53050|nx65215z1\) # 
-- (GND)))))
-- \ix40241z53050|nx34709z1\ = CARRY((nx40241z358 & (!nx40241z384 & !\ix40241z53050|nx65215z1\)) # (!nx40241z358 & ((!\ix40241z53050|nx65215z1\) # (!nx40241z384))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z358,
	datab => nx40241z384,
	datad => VCC,
	cin => \ix40241z53050|nx65215z1\,
	combout => \ix40241z53050|d\(1),
	cout => \ix40241z53050|nx34709z1\);

-- Location: LCCOMB_X60_Y56_N18
\ix40241z53050|ix19_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z53050|d\(2) = ((nx40241z383 $ (nx40241z357 $ (!\ix40241z53050|nx34709z1\)))) # (GND)
-- \ix40241z53050|nx51040z1\ = CARRY((nx40241z383 & ((nx40241z357) # (!\ix40241z53050|nx34709z1\))) # (!nx40241z383 & (nx40241z357 & !\ix40241z53050|nx34709z1\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z383,
	datab => nx40241z357,
	datad => VCC,
	cin => \ix40241z53050|nx34709z1\,
	combout => \ix40241z53050|d\(2),
	cout => \ix40241z53050|nx51040z1\);

-- Location: LCCOMB_X60_Y56_N20
\ix40241z53050|ix23_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z53050|d\(3) = (nx40241z382 & ((nx40241z356 & (\ix40241z53050|nx51040z1\ & VCC)) # (!nx40241z356 & (!\ix40241z53050|nx51040z1\)))) # (!nx40241z382 & ((nx40241z356 & (!\ix40241z53050|nx51040z1\)) # (!nx40241z356 & ((\ix40241z53050|nx51040z1\) # 
-- (GND)))))
-- \ix40241z53050|nx45644z1\ = CARRY((nx40241z382 & (!nx40241z356 & !\ix40241z53050|nx51040z1\)) # (!nx40241z382 & ((!\ix40241z53050|nx51040z1\) # (!nx40241z356))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z382,
	datab => nx40241z356,
	datad => VCC,
	cin => \ix40241z53050|nx51040z1\,
	combout => \ix40241z53050|d\(3),
	cout => \ix40241z53050|nx45644z1\);

-- Location: LCCOMB_X60_Y56_N22
\ix40241z53050|ix27_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z53050|d\(4) = ((nx40241z355 $ (nx40241z381 $ (!\ix40241z53050|nx45644z1\)))) # (GND)
-- \ix40241z53050|nx29313z1\ = CARRY((nx40241z355 & ((nx40241z381) # (!\ix40241z53050|nx45644z1\))) # (!nx40241z355 & (nx40241z381 & !\ix40241z53050|nx45644z1\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z355,
	datab => nx40241z381,
	datad => VCC,
	cin => \ix40241z53050|nx45644z1\,
	combout => \ix40241z53050|d\(4),
	cout => \ix40241z53050|nx29313z1\);

-- Location: LCCOMB_X60_Y56_N24
\ix40241z53050|ix31_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z53050|d\(5) = (nx40241z354 & ((nx40241z380 & (\ix40241z53050|nx29313z1\ & VCC)) # (!nx40241z380 & (!\ix40241z53050|nx29313z1\)))) # (!nx40241z354 & ((nx40241z380 & (!\ix40241z53050|nx29313z1\)) # (!nx40241z380 & ((\ix40241z53050|nx29313z1\) # 
-- (GND)))))
-- \ix40241z53050|nx5075z1\ = CARRY((nx40241z354 & (!nx40241z380 & !\ix40241z53050|nx29313z1\)) # (!nx40241z354 & ((!\ix40241z53050|nx29313z1\) # (!nx40241z380))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z354,
	datab => nx40241z380,
	datad => VCC,
	cin => \ix40241z53050|nx29313z1\,
	combout => \ix40241z53050|d\(5),
	cout => \ix40241z53050|nx5075z1\);

-- Location: LCCOMB_X60_Y56_N26
\ix40241z53050|ix35_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z53050|d\(6) = ((nx40241z379 $ (nx40241z353 $ (!\ix40241z53050|nx5075z1\)))) # (GND)
-- \ix40241z53050|nx26073z1\ = CARRY((nx40241z379 & ((nx40241z353) # (!\ix40241z53050|nx5075z1\))) # (!nx40241z379 & (nx40241z353 & !\ix40241z53050|nx5075z1\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z379,
	datab => nx40241z353,
	datad => VCC,
	cin => \ix40241z53050|nx5075z1\,
	combout => \ix40241z53050|d\(6),
	cout => \ix40241z53050|nx26073z1\);

-- Location: LCCOMB_X60_Y56_N28
\ix40241z53050|ix39_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z53050|d\(7) = (nx40241z378 & ((nx40241z352 & (\ix40241z53050|nx26073z1\ & VCC)) # (!nx40241z352 & (!\ix40241z53050|nx26073z1\)))) # (!nx40241z378 & ((nx40241z352 & (!\ix40241z53050|nx26073z1\)) # (!nx40241z352 & ((\ix40241z53050|nx26073z1\) # 
-- (GND)))))
-- \ix40241z53050|nx9742z1\ = CARRY((nx40241z378 & (!nx40241z352 & !\ix40241z53050|nx26073z1\)) # (!nx40241z378 & ((!\ix40241z53050|nx26073z1\) # (!nx40241z352))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z378,
	datab => nx40241z352,
	datad => VCC,
	cin => \ix40241z53050|nx26073z1\,
	combout => \ix40241z53050|d\(7),
	cout => \ix40241z53050|nx9742z1\);

-- Location: LCCOMB_X60_Y56_N30
\ix40241z53050|ix43_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z53050|d\(8) = ((nx40241z377 $ (nx40241z351 $ (!\ix40241z53050|nx9742z1\)))) # (GND)
-- \ix40241z53050|nx24646z1\ = CARRY((nx40241z377 & ((nx40241z351) # (!\ix40241z53050|nx9742z1\))) # (!nx40241z377 & (nx40241z351 & !\ix40241z53050|nx9742z1\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z377,
	datab => nx40241z351,
	datad => VCC,
	cin => \ix40241z53050|nx9742z1\,
	combout => \ix40241z53050|d\(8),
	cout => \ix40241z53050|nx24646z1\);

-- Location: LCCOMB_X60_Y55_N0
\ix40241z53050|ix47_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z53050|d\(9) = (nx40241z376 & ((nx40241z340 & (\ix40241z53050|nx24646z1\ & VCC)) # (!nx40241z340 & (!\ix40241z53050|nx24646z1\)))) # (!nx40241z376 & ((nx40241z340 & (!\ix40241z53050|nx24646z1\)) # (!nx40241z340 & ((\ix40241z53050|nx24646z1\) # 
-- (GND)))))
-- \ix40241z53050|nx40977z1\ = CARRY((nx40241z376 & (!nx40241z340 & !\ix40241z53050|nx24646z1\)) # (!nx40241z376 & ((!\ix40241z53050|nx24646z1\) # (!nx40241z340))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z376,
	datab => nx40241z340,
	datad => VCC,
	cin => \ix40241z53050|nx24646z1\,
	combout => \ix40241z53050|d\(9),
	cout => \ix40241z53050|nx40977z1\);

-- Location: LCCOMB_X60_Y55_N2
\ix40241z53050|ix51_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z53050|d\(10) = (nx40241z375 & (\ix40241z53050|nx40977z1\ $ (GND))) # (!nx40241z375 & (!\ix40241z53050|nx40977z1\ & VCC))
-- \ix40241z53050|nx55707z1\ = CARRY((nx40241z375 & !\ix40241z53050|nx40977z1\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z375,
	datad => VCC,
	cin => \ix40241z53050|nx40977z1\,
	combout => \ix40241z53050|d\(10),
	cout => \ix40241z53050|nx55707z1\);

-- Location: LCCOMB_X60_Y55_N4
\ix40241z53050|ix55_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z53050|d\(11) = (nx40241z338 & ((nx40241z364 & (\ix40241z53050|nx55707z1\ & VCC)) # (!nx40241z364 & (!\ix40241z53050|nx55707z1\)))) # (!nx40241z338 & ((nx40241z364 & (!\ix40241z53050|nx55707z1\)) # (!nx40241z364 & ((\ix40241z53050|nx55707z1\) # 
-- (GND)))))
-- \ix40241z53050|nx44217z1\ = CARRY((nx40241z338 & (!nx40241z364 & !\ix40241z53050|nx55707z1\)) # (!nx40241z338 & ((!\ix40241z53050|nx55707z1\) # (!nx40241z364))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z338,
	datab => nx40241z364,
	datad => VCC,
	cin => \ix40241z53050|nx55707z1\,
	combout => \ix40241z53050|d\(11),
	cout => \ix40241z53050|nx44217z1\);

-- Location: LCCOMB_X60_Y55_N6
\ix40241z53050|ix59_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z53050|d\(12) = (nx40241z336 & (\ix40241z53050|nx44217z1\ $ (GND))) # (!nx40241z336 & (!\ix40241z53050|nx44217z1\ & VCC))
-- \ix40241z53050|nx60548z1\ = CARRY((nx40241z336 & !\ix40241z53050|nx44217z1\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z336,
	datad => VCC,
	cin => \ix40241z53050|nx44217z1\,
	combout => \ix40241z53050|d\(12),
	cout => \ix40241z53050|nx60548z1\);

-- Location: LCCOMB_X60_Y55_N8
\ix40241z53050|ix63_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z53050|d\(13) = (nx40241z338 & ((nx40241z362 & (\ix40241z53050|nx60548z1\ & VCC)) # (!nx40241z362 & (!\ix40241z53050|nx60548z1\)))) # (!nx40241z338 & ((nx40241z362 & (!\ix40241z53050|nx60548z1\)) # (!nx40241z362 & ((\ix40241z53050|nx60548z1\) # 
-- (GND)))))
-- \ix40241z53050|nx36136z1\ = CARRY((nx40241z338 & (!nx40241z362 & !\ix40241z53050|nx60548z1\)) # (!nx40241z338 & ((!\ix40241z53050|nx60548z1\) # (!nx40241z362))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z338,
	datab => nx40241z362,
	datad => VCC,
	cin => \ix40241z53050|nx60548z1\,
	combout => \ix40241z53050|d\(13),
	cout => \ix40241z53050|nx36136z1\);

-- Location: LCCOMB_X60_Y55_N10
\ix40241z53050|ix67_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z53050|d\(14) = ((nx40241z360 $ (nx40241z336 $ (!\ix40241z53050|nx36136z1\)))) # (GND)
-- \ix40241z53050|nx19805z1\ = CARRY((nx40241z360 & ((nx40241z336) # (!\ix40241z53050|nx36136z1\))) # (!nx40241z360 & (nx40241z336 & !\ix40241z53050|nx36136z1\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z360,
	datab => nx40241z336,
	datad => VCC,
	cin => \ix40241z53050|nx36136z1\,
	combout => \ix40241z53050|d\(14),
	cout => \ix40241z53050|nx19805z1\);

-- Location: LCCOMB_X60_Y55_N12
\ix40241z53050|ix71_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z53050|d\(15) = (nx40241z362 & (!\ix40241z53050|nx19805z1\)) # (!nx40241z362 & ((\ix40241z53050|nx19805z1\) # (GND)))
-- \ix40241z53050|nx14583z2\ = CARRY((!\ix40241z53050|nx19805z1\) # (!nx40241z362))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z362,
	datad => VCC,
	cin => \ix40241z53050|nx19805z1\,
	combout => \ix40241z53050|d\(15),
	cout => \ix40241z53050|nx14583z2\);

-- Location: LCCOMB_X60_Y55_N14
\ix40241z53050|ix75_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z53050|d\(16) = (nx40241z360 & (\ix40241z53050|nx14583z2\ $ (GND))) # (!nx40241z360 & (!\ix40241z53050|nx14583z2\ & VCC))
-- \ix40241z53050|nx22635z1\ = CARRY((nx40241z360 & !\ix40241z53050|nx14583z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z360,
	datad => VCC,
	cin => \ix40241z53050|nx14583z2\,
	combout => \ix40241z53050|d\(16),
	cout => \ix40241z53050|nx22635z1\);

-- Location: LCCOMB_X60_Y55_N16
\ix40241z53050|ix75_fadd_buf\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z53050|cout\ = \ix40241z53050|nx22635z1\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \ix40241z53050|nx22635z1\,
	combout => \ix40241z53050|cout\);

-- Location: LCCOMB_X62_Y57_N0
ix40241z49379 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z275 = (nx40241z1 & (\ix40241z36007|d\(19))) # (!nx40241z1 & ((!nx40241z89)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100010111011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z36007|d\(19),
	datab => nx40241z1,
	datad => nx40241z89,
	combout => nx40241z275);

-- Location: LCCOMB_X62_Y57_N2
ix40241z49381 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z278 = (nx40241z1 & (\ix40241z36007|d\(18))) # (!nx40241z1 & ((!nx40241z92)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx40241z1,
	datac => \ix40241z36007|d\(18),
	datad => nx40241z92,
	combout => nx40241z278);

-- Location: LCCOMB_X70_Y57_N20
ix40241z49383 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z281 = (nx40241z1 & (\ix40241z36007|d\(17))) # (!nx40241z1 & ((!nx40241z95)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \ix40241z36007|d\(17),
	datac => nx40241z95,
	datad => nx40241z1,
	combout => nx40241z281);

-- Location: LCCOMB_X67_Y57_N4
ix40241z49385 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z284 = (nx40241z1 & ((\ix40241z36007|d\(16)))) # (!nx40241z1 & (!nx40241z98))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111100000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx40241z1,
	datac => nx40241z98,
	datad => \ix40241z36007|d\(16),
	combout => nx40241z284);

-- Location: LCCOMB_X62_Y57_N8
ix40241z49397 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z319 = (nx40241z278 & (nx40241z275 $ (VCC))) # (!nx40241z278 & (nx40241z275 & VCC))
-- nx40241z297 = CARRY((nx40241z278 & nx40241z275))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z278,
	datab => nx40241z275,
	datad => VCC,
	combout => nx40241z319,
	cout => nx40241z297);

-- Location: LCCOMB_X62_Y57_N10
ix40241z49396 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z317 = (nx40241z275 & (!nx40241z297)) # (!nx40241z275 & ((nx40241z297) # (GND)))
-- nx40241z296 = CARRY((!nx40241z297) # (!nx40241z275))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z275,
	datad => VCC,
	cin => nx40241z297,
	combout => nx40241z317,
	cout => nx40241z296);

-- Location: LCCOMB_X62_Y57_N12
ix40241z49395 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z315 = (nx40241z278 & (nx40241z296 $ (GND))) # (!nx40241z278 & (!nx40241z296 & VCC))
-- nx40241z295 = CARRY((nx40241z278 & !nx40241z296))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z278,
	datad => VCC,
	cin => nx40241z296,
	combout => nx40241z315,
	cout => nx40241z295);

-- Location: LCCOMB_X62_Y57_N14
ix40241z49394 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z313 = (nx40241z275 & (!nx40241z295)) # (!nx40241z275 & ((nx40241z295) # (GND)))
-- nx40241z294 = CARRY((!nx40241z295) # (!nx40241z275))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z275,
	datad => VCC,
	cin => nx40241z295,
	combout => nx40241z313,
	cout => nx40241z294);

-- Location: LCCOMB_X62_Y57_N16
ix40241z49393 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z310 = (nx40241z278 & (nx40241z294 $ (GND))) # (!nx40241z278 & (!nx40241z294 & VCC))
-- nx40241z293 = CARRY((nx40241z278 & !nx40241z294))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z278,
	datad => VCC,
	cin => nx40241z294,
	combout => nx40241z310,
	cout => nx40241z293);

-- Location: LCCOMB_X62_Y57_N18
ix40241z49392 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z308 = (nx40241z278 & ((nx40241z275 & (nx40241z293 & VCC)) # (!nx40241z275 & (!nx40241z293)))) # (!nx40241z278 & ((nx40241z275 & (!nx40241z293)) # (!nx40241z275 & ((nx40241z293) # (GND)))))
-- nx40241z292 = CARRY((nx40241z278 & (!nx40241z275 & !nx40241z293)) # (!nx40241z278 & ((!nx40241z293) # (!nx40241z275))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z278,
	datab => nx40241z275,
	datad => VCC,
	cin => nx40241z293,
	combout => nx40241z308,
	cout => nx40241z292);

-- Location: LCCOMB_X62_Y57_N20
ix40241z49391 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z305 = ((nx40241z278 $ (nx40241z275 $ (!nx40241z292)))) # (GND)
-- nx40241z291 = CARRY((nx40241z278 & ((nx40241z275) # (!nx40241z292))) # (!nx40241z278 & (nx40241z275 & !nx40241z292)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z278,
	datab => nx40241z275,
	datad => VCC,
	cin => nx40241z292,
	combout => nx40241z305,
	cout => nx40241z291);

-- Location: LCCOMB_X62_Y57_N22
ix40241z49390 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z302 = (nx40241z278 & ((nx40241z275 & (nx40241z291 & VCC)) # (!nx40241z275 & (!nx40241z291)))) # (!nx40241z278 & ((nx40241z275 & (!nx40241z291)) # (!nx40241z275 & ((nx40241z291) # (GND)))))
-- nx40241z290 = CARRY((nx40241z278 & (!nx40241z275 & !nx40241z291)) # (!nx40241z278 & ((!nx40241z291) # (!nx40241z275))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z278,
	datab => nx40241z275,
	datad => VCC,
	cin => nx40241z291,
	combout => nx40241z302,
	cout => nx40241z290);

-- Location: LCCOMB_X62_Y57_N24
ix40241z49389 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z299 = (nx40241z275 & (nx40241z290 $ (GND))) # (!nx40241z275 & (!nx40241z290 & VCC))
-- nx40241z289 = CARRY((nx40241z275 & !nx40241z290))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z275,
	datad => VCC,
	cin => nx40241z290,
	combout => nx40241z299,
	cout => nx40241z289);

-- Location: LCCOMB_X62_Y57_N26
ix40241z49388 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z288 = nx40241z289

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => nx40241z289,
	combout => nx40241z288);

-- Location: LCCOMB_X67_Y57_N14
ix40241z49400 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z301 = (nx40241z281 & ((nx40241z1 & ((\ix40241z36007|d\(16)))) # (!nx40241z1 & (!nx40241z98))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000101000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z281,
	datab => nx40241z1,
	datac => nx40241z98,
	datad => \ix40241z36007|d\(16),
	combout => nx40241z301);

-- Location: LCCOMB_X67_Y57_N16
ix40241z49402 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z304 = (nx40241z281 & ((nx40241z1 & ((!\ix40241z36007|d\(16)))) # (!nx40241z1 & (nx40241z98))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000010101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z281,
	datab => nx40241z1,
	datac => nx40241z98,
	datad => \ix40241z36007|d\(16),
	combout => nx40241z304);

-- Location: LCCOMB_X67_Y57_N2
ix40241z49404 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z307 = (nx40241z281) # ((nx40241z1 & ((\ix40241z36007|d\(16)))) # (!nx40241z1 & (!nx40241z98)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111110101011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z281,
	datab => nx40241z1,
	datac => nx40241z98,
	datad => \ix40241z36007|d\(16),
	combout => nx40241z307);

-- Location: LCCOMB_X67_Y57_N12
ix40241z49407 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z312 = nx40241z281 $ (((nx40241z1 & ((\ix40241z36007|d\(16)))) # (!nx40241z1 & (!nx40241z98))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110010110101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z281,
	datab => nx40241z1,
	datac => nx40241z98,
	datad => \ix40241z36007|d\(16),
	combout => nx40241z312);

-- Location: LCCOMB_X61_Y57_N0
ix40241z49410 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z334 = (nx40241z319 & (nx40241z284 $ (VCC))) # (!nx40241z319 & (nx40241z284 & VCC))
-- nx40241z318 = CARRY((nx40241z319 & nx40241z284))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z319,
	datab => nx40241z284,
	datad => VCC,
	combout => nx40241z334,
	cout => nx40241z318);

-- Location: LCCOMB_X61_Y57_N2
ix40241z49409 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z333 = (nx40241z281 & ((nx40241z317 & (nx40241z318 & VCC)) # (!nx40241z317 & (!nx40241z318)))) # (!nx40241z281 & ((nx40241z317 & (!nx40241z318)) # (!nx40241z317 & ((nx40241z318) # (GND)))))
-- nx40241z316 = CARRY((nx40241z281 & (!nx40241z317 & !nx40241z318)) # (!nx40241z281 & ((!nx40241z318) # (!nx40241z317))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z281,
	datab => nx40241z317,
	datad => VCC,
	cin => nx40241z318,
	combout => nx40241z333,
	cout => nx40241z316);

-- Location: LCCOMB_X61_Y57_N4
ix40241z49408 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z332 = ((nx40241z315 $ (nx40241z284 $ (!nx40241z316)))) # (GND)
-- nx40241z314 = CARRY((nx40241z315 & ((nx40241z284) # (!nx40241z316))) # (!nx40241z315 & (nx40241z284 & !nx40241z316)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z315,
	datab => nx40241z284,
	datad => VCC,
	cin => nx40241z316,
	combout => nx40241z332,
	cout => nx40241z314);

-- Location: LCCOMB_X61_Y57_N6
ix40241z49406 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z331 = (nx40241z312 & ((nx40241z313 & (nx40241z314 & VCC)) # (!nx40241z313 & (!nx40241z314)))) # (!nx40241z312 & ((nx40241z313 & (!nx40241z314)) # (!nx40241z313 & ((nx40241z314) # (GND)))))
-- nx40241z311 = CARRY((nx40241z312 & (!nx40241z313 & !nx40241z314)) # (!nx40241z312 & ((!nx40241z314) # (!nx40241z313))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z312,
	datab => nx40241z313,
	datad => VCC,
	cin => nx40241z314,
	combout => nx40241z331,
	cout => nx40241z311);

-- Location: LCCOMB_X61_Y57_N8
ix40241z49405 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z330 = ((nx40241z307 $ (nx40241z310 $ (!nx40241z311)))) # (GND)
-- nx40241z309 = CARRY((nx40241z307 & ((nx40241z310) # (!nx40241z311))) # (!nx40241z307 & (nx40241z310 & !nx40241z311)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z307,
	datab => nx40241z310,
	datad => VCC,
	cin => nx40241z311,
	combout => nx40241z330,
	cout => nx40241z309);

-- Location: LCCOMB_X61_Y57_N10
ix40241z49403 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z329 = (nx40241z307 & ((nx40241z308 & (nx40241z309 & VCC)) # (!nx40241z308 & (!nx40241z309)))) # (!nx40241z307 & ((nx40241z308 & (!nx40241z309)) # (!nx40241z308 & ((nx40241z309) # (GND)))))
-- nx40241z306 = CARRY((nx40241z307 & (!nx40241z308 & !nx40241z309)) # (!nx40241z307 & ((!nx40241z309) # (!nx40241z308))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z307,
	datab => nx40241z308,
	datad => VCC,
	cin => nx40241z309,
	combout => nx40241z329,
	cout => nx40241z306);

-- Location: LCCOMB_X61_Y57_N12
ix40241z49401 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z328 = ((nx40241z304 $ (nx40241z305 $ (!nx40241z306)))) # (GND)
-- nx40241z303 = CARRY((nx40241z304 & ((nx40241z305) # (!nx40241z306))) # (!nx40241z304 & (nx40241z305 & !nx40241z306)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z304,
	datab => nx40241z305,
	datad => VCC,
	cin => nx40241z306,
	combout => nx40241z328,
	cout => nx40241z303);

-- Location: LCCOMB_X61_Y57_N14
ix40241z49399 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z327 = (nx40241z302 & ((nx40241z301 & (nx40241z303 & VCC)) # (!nx40241z301 & (!nx40241z303)))) # (!nx40241z302 & ((nx40241z301 & (!nx40241z303)) # (!nx40241z301 & ((nx40241z303) # (GND)))))
-- nx40241z300 = CARRY((nx40241z302 & (!nx40241z301 & !nx40241z303)) # (!nx40241z302 & ((!nx40241z303) # (!nx40241z301))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z302,
	datab => nx40241z301,
	datad => VCC,
	cin => nx40241z303,
	combout => nx40241z327,
	cout => nx40241z300);

-- Location: LCCOMB_X61_Y57_N16
ix40241z49398 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z326 = (nx40241z299 & (nx40241z300 $ (GND))) # (!nx40241z299 & (!nx40241z300 & VCC))
-- nx40241z298 = CARRY((nx40241z299 & !nx40241z300))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z299,
	datad => VCC,
	cin => nx40241z300,
	combout => nx40241z326,
	cout => nx40241z298);

-- Location: LCCOMB_X61_Y57_N18
ix40241z49387 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z325 = (nx40241z288 & ((nx40241z284 & (nx40241z298 & VCC)) # (!nx40241z284 & (!nx40241z298)))) # (!nx40241z288 & ((nx40241z284 & (!nx40241z298)) # (!nx40241z284 & ((nx40241z298) # (GND)))))
-- nx40241z287 = CARRY((nx40241z288 & (!nx40241z284 & !nx40241z298)) # (!nx40241z288 & ((!nx40241z298) # (!nx40241z284))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z288,
	datab => nx40241z284,
	datad => VCC,
	cin => nx40241z298,
	combout => nx40241z325,
	cout => nx40241z287);

-- Location: LCCOMB_X61_Y57_N20
ix40241z49386 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z324 = (nx40241z281 & (nx40241z287 $ (GND))) # (!nx40241z281 & (!nx40241z287 & VCC))
-- nx40241z286 = CARRY((nx40241z281 & !nx40241z287))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z281,
	datad => VCC,
	cin => nx40241z287,
	combout => nx40241z324,
	cout => nx40241z286);

-- Location: LCCOMB_X61_Y57_N22
ix40241z49384 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z323 = (nx40241z278 & ((nx40241z284 & (nx40241z286 & VCC)) # (!nx40241z284 & (!nx40241z286)))) # (!nx40241z278 & ((nx40241z284 & (!nx40241z286)) # (!nx40241z284 & ((nx40241z286) # (GND)))))
-- nx40241z283 = CARRY((nx40241z278 & (!nx40241z284 & !nx40241z286)) # (!nx40241z278 & ((!nx40241z286) # (!nx40241z284))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z278,
	datab => nx40241z284,
	datad => VCC,
	cin => nx40241z286,
	combout => nx40241z323,
	cout => nx40241z283);

-- Location: LCCOMB_X61_Y57_N24
ix40241z49382 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z322 = ((nx40241z281 $ (nx40241z275 $ (!nx40241z283)))) # (GND)
-- nx40241z280 = CARRY((nx40241z281 & ((nx40241z275) # (!nx40241z283))) # (!nx40241z281 & (nx40241z275 & !nx40241z283)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z281,
	datab => nx40241z275,
	datad => VCC,
	cin => nx40241z283,
	combout => nx40241z322,
	cout => nx40241z280);

-- Location: LCCOMB_X61_Y57_N26
ix40241z49380 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z321 = (nx40241z278 & (!nx40241z280)) # (!nx40241z278 & ((nx40241z280) # (GND)))
-- nx40241z277 = CARRY((!nx40241z280) # (!nx40241z278))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z278,
	datad => VCC,
	cin => nx40241z280,
	combout => nx40241z321,
	cout => nx40241z277);

-- Location: LCCOMB_X61_Y57_N28
ix40241z49378 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z320 = (nx40241z275 & (nx40241z277 $ (GND))) # (!nx40241z275 & (!nx40241z277 & VCC))
-- nx40241z274 = CARRY((nx40241z275 & !nx40241z277))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z275,
	datad => VCC,
	cin => nx40241z277,
	combout => nx40241z320,
	cout => nx40241z274);

-- Location: LCCOMB_X61_Y57_N30
ix40241z49377 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z273 = nx40241z274

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => nx40241z274,
	combout => nx40241z273);

-- Location: LCCOMB_X60_Y54_N12
\ix40241z33349|ix11_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z33349|d\(0) = (nx40241z338 & (nx40241z334 $ (VCC))) # (!nx40241z338 & (nx40241z334 & VCC))
-- \ix40241z33349|nx65215z1\ = CARRY((nx40241z338 & nx40241z334))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z338,
	datab => nx40241z334,
	datad => VCC,
	combout => \ix40241z33349|d\(0),
	cout => \ix40241z33349|nx65215z1\);

-- Location: LCCOMB_X60_Y54_N14
\ix40241z33349|ix15_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z33349|d\(1) = (nx40241z333 & ((nx40241z402 & (\ix40241z33349|nx65215z1\ & VCC)) # (!nx40241z402 & (!\ix40241z33349|nx65215z1\)))) # (!nx40241z333 & ((nx40241z402 & (!\ix40241z33349|nx65215z1\)) # (!nx40241z402 & ((\ix40241z33349|nx65215z1\) # 
-- (GND)))))
-- \ix40241z33349|nx34709z1\ = CARRY((nx40241z333 & (!nx40241z402 & !\ix40241z33349|nx65215z1\)) # (!nx40241z333 & ((!\ix40241z33349|nx65215z1\) # (!nx40241z402))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z333,
	datab => nx40241z402,
	datad => VCC,
	cin => \ix40241z33349|nx65215z1\,
	combout => \ix40241z33349|d\(1),
	cout => \ix40241z33349|nx34709z1\);

-- Location: LCCOMB_X60_Y54_N16
\ix40241z33349|ix19_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z33349|d\(2) = ((nx40241z332 $ (\ix40241z53050|d\(0) $ (!\ix40241z33349|nx34709z1\)))) # (GND)
-- \ix40241z33349|nx51040z1\ = CARRY((nx40241z332 & ((\ix40241z53050|d\(0)) # (!\ix40241z33349|nx34709z1\))) # (!nx40241z332 & (\ix40241z53050|d\(0) & !\ix40241z33349|nx34709z1\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z332,
	datab => \ix40241z53050|d\(0),
	datad => VCC,
	cin => \ix40241z33349|nx34709z1\,
	combout => \ix40241z33349|d\(2),
	cout => \ix40241z33349|nx51040z1\);

-- Location: LCCOMB_X60_Y54_N18
\ix40241z33349|ix23_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z33349|d\(3) = (nx40241z331 & ((\ix40241z53050|d\(1) & (\ix40241z33349|nx51040z1\ & VCC)) # (!\ix40241z53050|d\(1) & (!\ix40241z33349|nx51040z1\)))) # (!nx40241z331 & ((\ix40241z53050|d\(1) & (!\ix40241z33349|nx51040z1\)) # (!\ix40241z53050|d\(1) 
-- & ((\ix40241z33349|nx51040z1\) # (GND)))))
-- \ix40241z33349|nx45644z1\ = CARRY((nx40241z331 & (!\ix40241z53050|d\(1) & !\ix40241z33349|nx51040z1\)) # (!nx40241z331 & ((!\ix40241z33349|nx51040z1\) # (!\ix40241z53050|d\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z331,
	datab => \ix40241z53050|d\(1),
	datad => VCC,
	cin => \ix40241z33349|nx51040z1\,
	combout => \ix40241z33349|d\(3),
	cout => \ix40241z33349|nx45644z1\);

-- Location: LCCOMB_X60_Y54_N20
\ix40241z33349|ix27_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z33349|d\(4) = ((\ix40241z53050|d\(2) $ (nx40241z330 $ (!\ix40241z33349|nx45644z1\)))) # (GND)
-- \ix40241z33349|nx29313z1\ = CARRY((\ix40241z53050|d\(2) & ((nx40241z330) # (!\ix40241z33349|nx45644z1\))) # (!\ix40241z53050|d\(2) & (nx40241z330 & !\ix40241z33349|nx45644z1\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z53050|d\(2),
	datab => nx40241z330,
	datad => VCC,
	cin => \ix40241z33349|nx45644z1\,
	combout => \ix40241z33349|d\(4),
	cout => \ix40241z33349|nx29313z1\);

-- Location: LCCOMB_X60_Y54_N22
\ix40241z33349|ix31_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z33349|d\(5) = (\ix40241z53050|d\(3) & ((nx40241z329 & (\ix40241z33349|nx29313z1\ & VCC)) # (!nx40241z329 & (!\ix40241z33349|nx29313z1\)))) # (!\ix40241z53050|d\(3) & ((nx40241z329 & (!\ix40241z33349|nx29313z1\)) # (!nx40241z329 & 
-- ((\ix40241z33349|nx29313z1\) # (GND)))))
-- \ix40241z33349|nx5075z1\ = CARRY((\ix40241z53050|d\(3) & (!nx40241z329 & !\ix40241z33349|nx29313z1\)) # (!\ix40241z53050|d\(3) & ((!\ix40241z33349|nx29313z1\) # (!nx40241z329))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z53050|d\(3),
	datab => nx40241z329,
	datad => VCC,
	cin => \ix40241z33349|nx29313z1\,
	combout => \ix40241z33349|d\(5),
	cout => \ix40241z33349|nx5075z1\);

-- Location: LCCOMB_X60_Y54_N24
\ix40241z33349|ix35_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z33349|d\(6) = ((\ix40241z53050|d\(4) $ (nx40241z328 $ (!\ix40241z33349|nx5075z1\)))) # (GND)
-- \ix40241z33349|nx26073z1\ = CARRY((\ix40241z53050|d\(4) & ((nx40241z328) # (!\ix40241z33349|nx5075z1\))) # (!\ix40241z53050|d\(4) & (nx40241z328 & !\ix40241z33349|nx5075z1\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z53050|d\(4),
	datab => nx40241z328,
	datad => VCC,
	cin => \ix40241z33349|nx5075z1\,
	combout => \ix40241z33349|d\(6),
	cout => \ix40241z33349|nx26073z1\);

-- Location: LCCOMB_X60_Y54_N26
\ix40241z33349|ix39_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z33349|d\(7) = (\ix40241z53050|d\(5) & ((nx40241z327 & (\ix40241z33349|nx26073z1\ & VCC)) # (!nx40241z327 & (!\ix40241z33349|nx26073z1\)))) # (!\ix40241z53050|d\(5) & ((nx40241z327 & (!\ix40241z33349|nx26073z1\)) # (!nx40241z327 & 
-- ((\ix40241z33349|nx26073z1\) # (GND)))))
-- \ix40241z33349|nx9742z1\ = CARRY((\ix40241z53050|d\(5) & (!nx40241z327 & !\ix40241z33349|nx26073z1\)) # (!\ix40241z53050|d\(5) & ((!\ix40241z33349|nx26073z1\) # (!nx40241z327))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z53050|d\(5),
	datab => nx40241z327,
	datad => VCC,
	cin => \ix40241z33349|nx26073z1\,
	combout => \ix40241z33349|d\(7),
	cout => \ix40241z33349|nx9742z1\);

-- Location: LCCOMB_X60_Y54_N28
\ix40241z33349|ix43_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z33349|d\(8) = ((\ix40241z53050|d\(6) $ (nx40241z326 $ (!\ix40241z33349|nx9742z1\)))) # (GND)
-- \ix40241z33349|nx24646z1\ = CARRY((\ix40241z53050|d\(6) & ((nx40241z326) # (!\ix40241z33349|nx9742z1\))) # (!\ix40241z53050|d\(6) & (nx40241z326 & !\ix40241z33349|nx9742z1\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z53050|d\(6),
	datab => nx40241z326,
	datad => VCC,
	cin => \ix40241z33349|nx9742z1\,
	combout => \ix40241z33349|d\(8),
	cout => \ix40241z33349|nx24646z1\);

-- Location: LCCOMB_X60_Y54_N30
\ix40241z33349|ix47_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z33349|d\(9) = (\ix40241z53050|d\(7) & ((nx40241z325 & (\ix40241z33349|nx24646z1\ & VCC)) # (!nx40241z325 & (!\ix40241z33349|nx24646z1\)))) # (!\ix40241z53050|d\(7) & ((nx40241z325 & (!\ix40241z33349|nx24646z1\)) # (!nx40241z325 & 
-- ((\ix40241z33349|nx24646z1\) # (GND)))))
-- \ix40241z33349|nx40977z1\ = CARRY((\ix40241z53050|d\(7) & (!nx40241z325 & !\ix40241z33349|nx24646z1\)) # (!\ix40241z53050|d\(7) & ((!\ix40241z33349|nx24646z1\) # (!nx40241z325))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z53050|d\(7),
	datab => nx40241z325,
	datad => VCC,
	cin => \ix40241z33349|nx24646z1\,
	combout => \ix40241z33349|d\(9),
	cout => \ix40241z33349|nx40977z1\);

-- Location: LCCOMB_X60_Y53_N0
\ix40241z33349|ix51_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z33349|d\(10) = ((\ix40241z53050|d\(8) $ (nx40241z324 $ (!\ix40241z33349|nx40977z1\)))) # (GND)
-- \ix40241z33349|nx55707z1\ = CARRY((\ix40241z53050|d\(8) & ((nx40241z324) # (!\ix40241z33349|nx40977z1\))) # (!\ix40241z53050|d\(8) & (nx40241z324 & !\ix40241z33349|nx40977z1\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z53050|d\(8),
	datab => nx40241z324,
	datad => VCC,
	cin => \ix40241z33349|nx40977z1\,
	combout => \ix40241z33349|d\(10),
	cout => \ix40241z33349|nx55707z1\);

-- Location: LCCOMB_X60_Y53_N2
\ix40241z33349|ix55_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z33349|d\(11) = (nx40241z323 & ((\ix40241z53050|d\(9) & (\ix40241z33349|nx55707z1\ & VCC)) # (!\ix40241z53050|d\(9) & (!\ix40241z33349|nx55707z1\)))) # (!nx40241z323 & ((\ix40241z53050|d\(9) & (!\ix40241z33349|nx55707z1\)) # (!\ix40241z53050|d\(9) 
-- & ((\ix40241z33349|nx55707z1\) # (GND)))))
-- \ix40241z33349|nx44217z1\ = CARRY((nx40241z323 & (!\ix40241z53050|d\(9) & !\ix40241z33349|nx55707z1\)) # (!nx40241z323 & ((!\ix40241z33349|nx55707z1\) # (!\ix40241z53050|d\(9)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z323,
	datab => \ix40241z53050|d\(9),
	datad => VCC,
	cin => \ix40241z33349|nx55707z1\,
	combout => \ix40241z33349|d\(11),
	cout => \ix40241z33349|nx44217z1\);

-- Location: LCCOMB_X60_Y53_N4
\ix40241z33349|ix59_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z33349|d\(12) = ((\ix40241z53050|d\(10) $ (nx40241z322 $ (!\ix40241z33349|nx44217z1\)))) # (GND)
-- \ix40241z33349|nx60548z1\ = CARRY((\ix40241z53050|d\(10) & ((nx40241z322) # (!\ix40241z33349|nx44217z1\))) # (!\ix40241z53050|d\(10) & (nx40241z322 & !\ix40241z33349|nx44217z1\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z53050|d\(10),
	datab => nx40241z322,
	datad => VCC,
	cin => \ix40241z33349|nx44217z1\,
	combout => \ix40241z33349|d\(12),
	cout => \ix40241z33349|nx60548z1\);

-- Location: LCCOMB_X60_Y53_N6
\ix40241z33349|ix63_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z33349|d\(13) = (\ix40241z53050|d\(11) & ((nx40241z321 & (\ix40241z33349|nx60548z1\ & VCC)) # (!nx40241z321 & (!\ix40241z33349|nx60548z1\)))) # (!\ix40241z53050|d\(11) & ((nx40241z321 & (!\ix40241z33349|nx60548z1\)) # (!nx40241z321 & 
-- ((\ix40241z33349|nx60548z1\) # (GND)))))
-- \ix40241z33349|nx36136z1\ = CARRY((\ix40241z53050|d\(11) & (!nx40241z321 & !\ix40241z33349|nx60548z1\)) # (!\ix40241z53050|d\(11) & ((!\ix40241z33349|nx60548z1\) # (!nx40241z321))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z53050|d\(11),
	datab => nx40241z321,
	datad => VCC,
	cin => \ix40241z33349|nx60548z1\,
	combout => \ix40241z33349|d\(13),
	cout => \ix40241z33349|nx36136z1\);

-- Location: LCCOMB_X60_Y53_N8
\ix40241z33349|ix67_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z33349|d\(14) = ((\ix40241z53050|d\(12) $ (nx40241z320 $ (!\ix40241z33349|nx36136z1\)))) # (GND)
-- \ix40241z33349|nx19805z1\ = CARRY((\ix40241z53050|d\(12) & ((nx40241z320) # (!\ix40241z33349|nx36136z1\))) # (!\ix40241z53050|d\(12) & (nx40241z320 & !\ix40241z33349|nx36136z1\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z53050|d\(12),
	datab => nx40241z320,
	datad => VCC,
	cin => \ix40241z33349|nx36136z1\,
	combout => \ix40241z33349|d\(14),
	cout => \ix40241z33349|nx19805z1\);

-- Location: LCCOMB_X60_Y53_N10
\ix40241z33349|ix71_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z33349|d\(15) = (\ix40241z53050|d\(13) & ((nx40241z273 & (\ix40241z33349|nx19805z1\ & VCC)) # (!nx40241z273 & (!\ix40241z33349|nx19805z1\)))) # (!\ix40241z53050|d\(13) & ((nx40241z273 & (!\ix40241z33349|nx19805z1\)) # (!nx40241z273 & 
-- ((\ix40241z33349|nx19805z1\) # (GND)))))
-- \ix40241z33349|nx14583z1\ = CARRY((\ix40241z53050|d\(13) & (!nx40241z273 & !\ix40241z33349|nx19805z1\)) # (!\ix40241z53050|d\(13) & ((!\ix40241z33349|nx19805z1\) # (!nx40241z273))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z53050|d\(13),
	datab => nx40241z273,
	datad => VCC,
	cin => \ix40241z33349|nx19805z1\,
	combout => \ix40241z33349|d\(15),
	cout => \ix40241z33349|nx14583z1\);

-- Location: LCCOMB_X60_Y53_N12
\ix40241z33349|ix75_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z33349|d\(16) = (\ix40241z53050|d\(14) & (\ix40241z33349|nx14583z1\ $ (GND))) # (!\ix40241z53050|d\(14) & (!\ix40241z33349|nx14583z1\ & VCC))
-- \ix40241z33349|nx16565z1\ = CARRY((\ix40241z53050|d\(14) & !\ix40241z33349|nx14583z1\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \ix40241z53050|d\(14),
	datad => VCC,
	cin => \ix40241z33349|nx14583z1\,
	combout => \ix40241z33349|d\(16),
	cout => \ix40241z33349|nx16565z1\);

-- Location: LCCOMB_X60_Y53_N14
\ix40241z33349|ix79_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z33349|d\(17) = (\ix40241z53050|d\(15) & (!\ix40241z33349|nx16565z1\)) # (!\ix40241z53050|d\(15) & ((\ix40241z33349|nx16565z1\) # (GND)))
-- \ix40241z33349|nx234z1\ = CARRY((!\ix40241z33349|nx16565z1\) # (!\ix40241z53050|d\(15)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z53050|d\(15),
	datad => VCC,
	cin => \ix40241z33349|nx16565z1\,
	combout => \ix40241z33349|d\(17),
	cout => \ix40241z33349|nx234z1\);

-- Location: LCCOMB_X60_Y53_N16
\ix40241z33349|ix83_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z33349|d\(18) = (\ix40241z53050|d\(16) & (\ix40241z33349|nx234z1\ $ (GND))) # (!\ix40241z53050|d\(16) & (!\ix40241z33349|nx234z1\ & VCC))
-- \ix40241z33349|nx34154z2\ = CARRY((\ix40241z53050|d\(16) & !\ix40241z33349|nx234z1\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \ix40241z53050|d\(16),
	datad => VCC,
	cin => \ix40241z33349|nx234z1\,
	combout => \ix40241z33349|d\(18),
	cout => \ix40241z33349|nx34154z2\);

-- Location: LCCOMB_X60_Y53_N18
\ix40241z33349|ix87_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z33349|d\(19) = (\ix40241z53050|cout\ & (!\ix40241z33349|nx34154z2\)) # (!\ix40241z53050|cout\ & ((\ix40241z33349|nx34154z2\) # (GND)))
-- \ix40241z33349|nx7762z1\ = CARRY((!\ix40241z33349|nx34154z2\) # (!\ix40241z53050|cout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z53050|cout\,
	datad => VCC,
	cin => \ix40241z33349|nx34154z2\,
	combout => \ix40241z33349|d\(19),
	cout => \ix40241z33349|nx7762z1\);

-- Location: LCCOMB_X60_Y53_N20
\ix40241z33349|ix87_fadd_buf\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z33349|cout\ = !\ix40241z33349|nx7762z1\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \ix40241z33349|nx7762z1\,
	combout => \ix40241z33349|cout\);

-- Location: LCCOMB_X70_Y57_N14
ix40241z49335 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z200 = (nx40241z1 & (\ix40241z36007|d\(15))) # (!nx40241z1 & ((!nx40241z101)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100010111011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z36007|d\(15),
	datab => nx40241z1,
	datad => nx40241z101,
	combout => nx40241z200);

-- Location: LCCOMB_X68_Y56_N30
ix40241z49337 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z203 = (nx40241z1 & ((\ix40241z36007|d\(14)))) # (!nx40241z1 & (!nx40241z104))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010100000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z104,
	datac => nx40241z1,
	datad => \ix40241z36007|d\(14),
	combout => nx40241z203);

-- Location: LCCOMB_X63_Y55_N0
ix40241z49339 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z206 = (nx40241z1 & ((\ix40241z36007|d\(13)))) # (!nx40241z1 & (!nx40241z107))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111100000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx40241z1,
	datac => nx40241z107,
	datad => \ix40241z36007|d\(13),
	combout => nx40241z206);

-- Location: LCCOMB_X63_Y55_N2
ix40241z49341 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z209 = (nx40241z1 & ((\ix40241z36007|d\(12)))) # (!nx40241z1 & (!nx40241z110))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100010111000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z110,
	datab => \ix40241z36007|d\(12),
	datac => nx40241z1,
	combout => nx40241z209);

-- Location: LCCOMB_X70_Y57_N16
ix40241z49344 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z213 = (nx40241z203 & ((nx40241z1 & (\ix40241z36007|d\(15))) # (!nx40241z1 & ((!nx40241z101)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000010100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z203,
	datab => nx40241z1,
	datac => \ix40241z36007|d\(15),
	datad => nx40241z101,
	combout => nx40241z213);

-- Location: LCCOMB_X63_Y54_N0
ix40241z49346 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z215 = (!nx40241z203 & ((nx40241z1 & ((\ix40241z36007|d\(15)))) # (!nx40241z1 & (!nx40241z101))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011010001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z101,
	datab => nx40241z1,
	datac => \ix40241z36007|d\(15),
	datad => nx40241z203,
	combout => nx40241z215);

-- Location: LCCOMB_X63_Y55_N4
ix40241z49348 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z217 = (nx40241z209 & ((nx40241z1 & ((\ix40241z36007|d\(13)))) # (!nx40241z1 & (!nx40241z107))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100010000000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z107,
	datab => nx40241z209,
	datac => nx40241z1,
	datad => \ix40241z36007|d\(13),
	combout => nx40241z217);

-- Location: LCCOMB_X63_Y54_N2
ix40241z49349 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z218 = (nx40241z203) # ((nx40241z1 & ((\ix40241z36007|d\(15)))) # (!nx40241z1 & (!nx40241z101)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111010001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z101,
	datab => nx40241z1,
	datac => \ix40241z36007|d\(15),
	datad => nx40241z203,
	combout => nx40241z218);

-- Location: LCCOMB_X63_Y55_N26
ix40241z49351 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z220 = (!nx40241z209 & ((nx40241z1 & ((\ix40241z36007|d\(13)))) # (!nx40241z1 & (!nx40241z107))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000100000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z107,
	datab => nx40241z209,
	datac => nx40241z1,
	datad => \ix40241z36007|d\(13),
	combout => nx40241z220);

-- Location: LCCOMB_X63_Y55_N28
ix40241z49353 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z222 = (nx40241z209) # ((nx40241z1 & ((\ix40241z36007|d\(13)))) # (!nx40241z1 & (!nx40241z107)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110111001101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z107,
	datab => nx40241z209,
	datac => nx40241z1,
	datad => \ix40241z36007|d\(13),
	combout => nx40241z222);

-- Location: LCCOMB_X63_Y54_N4
ix40241z49354 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z223 = nx40241z203 $ (((nx40241z1 & ((\ix40241z36007|d\(15)))) # (!nx40241z1 & (!nx40241z101))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010111011010001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z101,
	datab => nx40241z1,
	datac => \ix40241z36007|d\(15),
	datad => nx40241z203,
	combout => nx40241z223);

-- Location: LCCOMB_X63_Y55_N30
ix40241z49356 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z225 = nx40241z209 $ (((nx40241z1 & ((\ix40241z36007|d\(13)))) # (!nx40241z1 & (!nx40241z107))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011100111001001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z107,
	datab => nx40241z209,
	datac => nx40241z1,
	datad => \ix40241z36007|d\(13),
	combout => nx40241z225);

-- Location: LCCOMB_X63_Y54_N6
ix40241z49355 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z258 = (nx40241z225 & (nx40241z203 $ (VCC))) # (!nx40241z225 & (nx40241z203 & VCC))
-- nx40241z224 = CARRY((nx40241z225 & nx40241z203))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z225,
	datab => nx40241z203,
	datad => VCC,
	combout => nx40241z258,
	cout => nx40241z224);

-- Location: LCCOMB_X63_Y54_N8
ix40241z49352 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z256 = (nx40241z222 & ((nx40241z223 & (nx40241z224 & VCC)) # (!nx40241z223 & (!nx40241z224)))) # (!nx40241z222 & ((nx40241z223 & (!nx40241z224)) # (!nx40241z223 & ((nx40241z224) # (GND)))))
-- nx40241z221 = CARRY((nx40241z222 & (!nx40241z223 & !nx40241z224)) # (!nx40241z222 & ((!nx40241z224) # (!nx40241z223))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z222,
	datab => nx40241z223,
	datad => VCC,
	cin => nx40241z224,
	combout => nx40241z256,
	cout => nx40241z221);

-- Location: LCCOMB_X63_Y54_N10
ix40241z49350 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z254 = ((nx40241z220 $ (nx40241z218 $ (!nx40241z221)))) # (GND)
-- nx40241z219 = CARRY((nx40241z220 & ((nx40241z218) # (!nx40241z221))) # (!nx40241z220 & (nx40241z218 & !nx40241z221)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z220,
	datab => nx40241z218,
	datad => VCC,
	cin => nx40241z221,
	combout => nx40241z254,
	cout => nx40241z219);

-- Location: LCCOMB_X63_Y54_N12
ix40241z49347 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z252 = (nx40241z217 & ((nx40241z218 & (nx40241z219 & VCC)) # (!nx40241z218 & (!nx40241z219)))) # (!nx40241z217 & ((nx40241z218 & (!nx40241z219)) # (!nx40241z218 & ((nx40241z219) # (GND)))))
-- nx40241z216 = CARRY((nx40241z217 & (!nx40241z218 & !nx40241z219)) # (!nx40241z217 & ((!nx40241z219) # (!nx40241z218))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z217,
	datab => nx40241z218,
	datad => VCC,
	cin => nx40241z219,
	combout => nx40241z252,
	cout => nx40241z216);

-- Location: LCCOMB_X63_Y54_N14
ix40241z49345 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z249 = (nx40241z215 & (nx40241z216 $ (GND))) # (!nx40241z215 & (!nx40241z216 & VCC))
-- nx40241z214 = CARRY((nx40241z215 & !nx40241z216))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z215,
	datad => VCC,
	cin => nx40241z216,
	combout => nx40241z249,
	cout => nx40241z214);

-- Location: LCCOMB_X63_Y54_N16
ix40241z49343 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z246 = (nx40241z213 & ((nx40241z209 & (nx40241z214 & VCC)) # (!nx40241z209 & (!nx40241z214)))) # (!nx40241z213 & ((nx40241z209 & (!nx40241z214)) # (!nx40241z209 & ((nx40241z214) # (GND)))))
-- nx40241z212 = CARRY((nx40241z213 & (!nx40241z209 & !nx40241z214)) # (!nx40241z213 & ((!nx40241z214) # (!nx40241z209))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z213,
	datab => nx40241z209,
	datad => VCC,
	cin => nx40241z214,
	combout => nx40241z246,
	cout => nx40241z212);

-- Location: LCCOMB_X63_Y54_N18
ix40241z49342 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z243 = (nx40241z206 & (nx40241z212 $ (GND))) # (!nx40241z206 & (!nx40241z212 & VCC))
-- nx40241z211 = CARRY((nx40241z206 & !nx40241z212))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z206,
	datad => VCC,
	cin => nx40241z212,
	combout => nx40241z243,
	cout => nx40241z211);

-- Location: LCCOMB_X63_Y54_N20
ix40241z49340 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z240 = (nx40241z209 & ((nx40241z203 & (nx40241z211 & VCC)) # (!nx40241z203 & (!nx40241z211)))) # (!nx40241z209 & ((nx40241z203 & (!nx40241z211)) # (!nx40241z203 & ((nx40241z211) # (GND)))))
-- nx40241z208 = CARRY((nx40241z209 & (!nx40241z203 & !nx40241z211)) # (!nx40241z209 & ((!nx40241z211) # (!nx40241z203))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z209,
	datab => nx40241z203,
	datad => VCC,
	cin => nx40241z211,
	combout => nx40241z240,
	cout => nx40241z208);

-- Location: LCCOMB_X63_Y54_N22
ix40241z49338 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z229 = ((nx40241z206 $ (nx40241z200 $ (!nx40241z208)))) # (GND)
-- nx40241z205 = CARRY((nx40241z206 & ((nx40241z200) # (!nx40241z208))) # (!nx40241z206 & (nx40241z200 & !nx40241z208)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z206,
	datab => nx40241z200,
	datad => VCC,
	cin => nx40241z208,
	combout => nx40241z229,
	cout => nx40241z205);

-- Location: LCCOMB_X63_Y54_N24
ix40241z49336 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z227 = (nx40241z203 & (!nx40241z205)) # (!nx40241z203 & ((nx40241z205) # (GND)))
-- nx40241z202 = CARRY((!nx40241z205) # (!nx40241z203))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z203,
	datad => VCC,
	cin => nx40241z205,
	combout => nx40241z227,
	cout => nx40241z202);

-- Location: LCCOMB_X63_Y54_N26
ix40241z49334 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z199 = (nx40241z200 & (nx40241z202 $ (GND))) # (!nx40241z200 & (!nx40241z202 & VCC))
-- nx40241z259 = CARRY((nx40241z200 & !nx40241z202))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z200,
	datad => VCC,
	cin => nx40241z202,
	combout => nx40241z199,
	cout => nx40241z259);

-- Location: LCCOMB_X65_Y55_N2
ix40241z49362 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z234 = (nx40241z1 & (\ix40241z36007|d\(9))) # (!nx40241z1 & ((!nx40241z119)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010101111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z36007|d\(9),
	datac => nx40241z1,
	datad => nx40241z119,
	combout => nx40241z234);

-- Location: LCCOMB_X65_Y55_N0
ix40241z49361 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z232 = (nx40241z1 & (\ix40241z36007|d\(8))) # (!nx40241z1 & ((!nx40241z122)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000011110101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z1,
	datac => \ix40241z36007|d\(8),
	datad => nx40241z122,
	combout => nx40241z232);

-- Location: LCCOMB_X68_Y57_N2
ix40241z49363 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z236 = (nx40241z1 & ((\ix40241z36007|d\(11)))) # (!nx40241z1 & (!nx40241z113))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100010111000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z113,
	datab => \ix40241z36007|d\(11),
	datac => nx40241z1,
	combout => nx40241z236);

-- Location: LCCOMB_X65_Y55_N4
ix40241z49364 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z238 = (nx40241z1 & (\ix40241z36007|d\(10))) # (!nx40241z1 & ((!nx40241z116)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000110110001101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z1,
	datab => \ix40241z36007|d\(10),
	datac => nx40241z116,
	combout => nx40241z238);

-- Location: LCCOMB_X59_Y54_N0
ix40241z49360 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z231 = (nx40241z236 & (nx40241z238 & ((nx40241z234) # (nx40241z232))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z234,
	datab => nx40241z232,
	datac => nx40241z236,
	datad => nx40241z238,
	combout => nx40241z231);

-- Location: LCCOMB_X59_Y54_N26
ix40241z49366 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z242 = (nx40241z236 & (((!nx40241z234 & !nx40241z232)) # (!nx40241z238))) # (!nx40241z236 & (nx40241z234 & (nx40241z232 & nx40241z238)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001100011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z234,
	datab => nx40241z232,
	datac => nx40241z236,
	datad => nx40241z238,
	combout => nx40241z242);

-- Location: LCCOMB_X59_Y54_N28
ix40241z49368 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z245 = (nx40241z234 & ((nx40241z236 & ((!nx40241z238))) # (!nx40241z236 & (!nx40241z232 & nx40241z238)))) # (!nx40241z234 & (nx40241z238 & ((!nx40241z236) # (!nx40241z232))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001011110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z234,
	datab => nx40241z232,
	datac => nx40241z236,
	datad => nx40241z238,
	combout => nx40241z245);

-- Location: LCCOMB_X59_Y54_N30
ix40241z49370 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z248 = nx40241z234 $ (nx40241z236 $ (((nx40241z232 & nx40241z238))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z234,
	datab => nx40241z232,
	datac => nx40241z236,
	datad => nx40241z238,
	combout => nx40241z248);

-- Location: LCCOMB_X65_Y55_N30
ix40241z49372 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z251 = nx40241z238 $ (((nx40241z1 & (\ix40241z36007|d\(8))) # (!nx40241z1 & ((!nx40241z122)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110110000111001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z1,
	datab => nx40241z238,
	datac => \ix40241z36007|d\(8),
	datad => nx40241z122,
	combout => nx40241z251);

-- Location: LCCOMB_X59_Y54_N2
ix40241z49375 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z271 = (nx40241z258 & (nx40241z236 $ (VCC))) # (!nx40241z258 & (nx40241z236 & VCC))
-- nx40241z257 = CARRY((nx40241z258 & nx40241z236))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z258,
	datab => nx40241z236,
	datad => VCC,
	combout => nx40241z271,
	cout => nx40241z257);

-- Location: LCCOMB_X59_Y54_N4
ix40241z49374 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z270 = (nx40241z256 & ((nx40241z232 & (nx40241z257 & VCC)) # (!nx40241z232 & (!nx40241z257)))) # (!nx40241z256 & ((nx40241z232 & (!nx40241z257)) # (!nx40241z232 & ((nx40241z257) # (GND)))))
-- nx40241z255 = CARRY((nx40241z256 & (!nx40241z232 & !nx40241z257)) # (!nx40241z256 & ((!nx40241z257) # (!nx40241z232))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z256,
	datab => nx40241z232,
	datad => VCC,
	cin => nx40241z257,
	combout => nx40241z270,
	cout => nx40241z255);

-- Location: LCCOMB_X59_Y54_N6
ix40241z49373 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z269 = ((nx40241z234 $ (nx40241z254 $ (!nx40241z255)))) # (GND)
-- nx40241z253 = CARRY((nx40241z234 & ((nx40241z254) # (!nx40241z255))) # (!nx40241z234 & (nx40241z254 & !nx40241z255)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z234,
	datab => nx40241z254,
	datad => VCC,
	cin => nx40241z255,
	combout => nx40241z269,
	cout => nx40241z253);

-- Location: LCCOMB_X59_Y54_N8
ix40241z49371 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z268 = (nx40241z252 & ((nx40241z251 & (nx40241z253 & VCC)) # (!nx40241z251 & (!nx40241z253)))) # (!nx40241z252 & ((nx40241z251 & (!nx40241z253)) # (!nx40241z251 & ((nx40241z253) # (GND)))))
-- nx40241z250 = CARRY((nx40241z252 & (!nx40241z251 & !nx40241z253)) # (!nx40241z252 & ((!nx40241z253) # (!nx40241z251))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z252,
	datab => nx40241z251,
	datad => VCC,
	cin => nx40241z253,
	combout => nx40241z268,
	cout => nx40241z250);

-- Location: LCCOMB_X59_Y54_N10
ix40241z49369 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z267 = ((nx40241z248 $ (nx40241z249 $ (!nx40241z250)))) # (GND)
-- nx40241z247 = CARRY((nx40241z248 & ((nx40241z249) # (!nx40241z250))) # (!nx40241z248 & (nx40241z249 & !nx40241z250)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z248,
	datab => nx40241z249,
	datad => VCC,
	cin => nx40241z250,
	combout => nx40241z267,
	cout => nx40241z247);

-- Location: LCCOMB_X59_Y54_N12
ix40241z49367 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z266 = (nx40241z246 & ((nx40241z245 & (nx40241z247 & VCC)) # (!nx40241z245 & (!nx40241z247)))) # (!nx40241z246 & ((nx40241z245 & (!nx40241z247)) # (!nx40241z245 & ((nx40241z247) # (GND)))))
-- nx40241z244 = CARRY((nx40241z246 & (!nx40241z245 & !nx40241z247)) # (!nx40241z246 & ((!nx40241z247) # (!nx40241z245))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z246,
	datab => nx40241z245,
	datad => VCC,
	cin => nx40241z247,
	combout => nx40241z266,
	cout => nx40241z244);

-- Location: LCCOMB_X59_Y54_N14
ix40241z49365 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z265 = ((nx40241z242 $ (nx40241z243 $ (!nx40241z244)))) # (GND)
-- nx40241z241 = CARRY((nx40241z242 & ((nx40241z243) # (!nx40241z244))) # (!nx40241z242 & (nx40241z243 & !nx40241z244)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z242,
	datab => nx40241z243,
	datad => VCC,
	cin => nx40241z244,
	combout => nx40241z265,
	cout => nx40241z241);

-- Location: LCCOMB_X59_Y54_N16
ix40241z49359 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z264 = (nx40241z240 & ((nx40241z231 & (nx40241z241 & VCC)) # (!nx40241z231 & (!nx40241z241)))) # (!nx40241z240 & ((nx40241z231 & (!nx40241z241)) # (!nx40241z231 & ((nx40241z241) # (GND)))))
-- nx40241z230 = CARRY((nx40241z240 & (!nx40241z231 & !nx40241z241)) # (!nx40241z240 & ((!nx40241z241) # (!nx40241z231))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z240,
	datab => nx40241z231,
	datad => VCC,
	cin => nx40241z241,
	combout => nx40241z264,
	cout => nx40241z230);

-- Location: LCCOMB_X59_Y54_N18
ix40241z49358 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z263 = (nx40241z229 & (nx40241z230 $ (GND))) # (!nx40241z229 & (!nx40241z230 & VCC))
-- nx40241z228 = CARRY((nx40241z229 & !nx40241z230))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z229,
	datad => VCC,
	cin => nx40241z230,
	combout => nx40241z263,
	cout => nx40241z228);

-- Location: LCCOMB_X59_Y54_N20
ix40241z49357 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z262 = (nx40241z227 & (!nx40241z228)) # (!nx40241z227 & ((nx40241z228) # (GND)))
-- nx40241z226 = CARRY((!nx40241z228) # (!nx40241z227))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z227,
	datad => VCC,
	cin => nx40241z228,
	combout => nx40241z262,
	cout => nx40241z226);

-- Location: LCCOMB_X59_Y54_N22
ix40241z49333 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z261 = (nx40241z199 & (nx40241z226 $ (GND))) # (!nx40241z199 & (!nx40241z226 & VCC))
-- nx40241z198 = CARRY((nx40241z199 & !nx40241z226))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z199,
	datad => VCC,
	cin => nx40241z226,
	combout => nx40241z261,
	cout => nx40241z198);

-- Location: LCCOMB_X59_Y54_N24
ix40241z49332 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z197 = nx40241z198

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => nx40241z198,
	combout => nx40241z197);

-- Location: LCCOMB_X63_Y54_N28
ix40241z49331 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z260 = (nx40241z197 & (!nx40241z259)) # (!nx40241z197 & ((nx40241z259) # (GND)))
-- nx40241z196 = CARRY((!nx40241z259) # (!nx40241z197))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z197,
	datad => VCC,
	cin => nx40241z259,
	combout => nx40241z260,
	cout => nx40241z196);

-- Location: LCCOMB_X63_Y54_N30
ix40241z49330 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z195 = !nx40241z196

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => nx40241z196,
	combout => nx40241z195);

-- Location: LCCOMB_X61_Y54_N10
\ix40241z44271|ix66_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z44271|d\(0) = (\ix40241z33349|d\(0) & (nx40241z271 $ (VCC))) # (!\ix40241z33349|d\(0) & (nx40241z271 & VCC))
-- \ix40241z44271|nx12018z3\ = CARRY((\ix40241z33349|d\(0) & nx40241z271))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z33349|d\(0),
	datab => nx40241z271,
	datad => VCC,
	combout => \ix40241z44271|d\(0),
	cout => \ix40241z44271|nx12018z3\);

-- Location: LCCOMB_X61_Y54_N12
\ix40241z44271|ix70_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z44271|d\(1) = (\ix40241z33349|d\(1) & ((nx40241z270 & (\ix40241z44271|nx12018z3\ & VCC)) # (!nx40241z270 & (!\ix40241z44271|nx12018z3\)))) # (!\ix40241z33349|d\(1) & ((nx40241z270 & (!\ix40241z44271|nx12018z3\)) # (!nx40241z270 & 
-- ((\ix40241z44271|nx12018z3\) # (GND)))))
-- \ix40241z44271|nx22370z3\ = CARRY((\ix40241z33349|d\(1) & (!nx40241z270 & !\ix40241z44271|nx12018z3\)) # (!\ix40241z33349|d\(1) & ((!\ix40241z44271|nx12018z3\) # (!nx40241z270))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z33349|d\(1),
	datab => nx40241z270,
	datad => VCC,
	cin => \ix40241z44271|nx12018z3\,
	combout => \ix40241z44271|d\(1),
	cout => \ix40241z44271|nx22370z3\);

-- Location: LCCOMB_X61_Y54_N14
\ix40241z44271|ix74_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z44271|d\(2) = ((\ix40241z33349|d\(2) $ (nx40241z269 $ (!\ix40241z44271|nx22370z3\)))) # (GND)
-- \ix40241z44271|nx56758z3\ = CARRY((\ix40241z33349|d\(2) & ((nx40241z269) # (!\ix40241z44271|nx22370z3\))) # (!\ix40241z33349|d\(2) & (nx40241z269 & !\ix40241z44271|nx22370z3\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z33349|d\(2),
	datab => nx40241z269,
	datad => VCC,
	cin => \ix40241z44271|nx22370z3\,
	combout => \ix40241z44271|d\(2),
	cout => \ix40241z44271|nx56758z3\);

-- Location: LCCOMB_X61_Y54_N16
\ix40241z44271|ix78_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z44271|d\(3) = (nx40241z268 & ((\ix40241z33349|d\(3) & (\ix40241z44271|nx56758z3\ & VCC)) # (!\ix40241z33349|d\(3) & (!\ix40241z44271|nx56758z3\)))) # (!nx40241z268 & ((\ix40241z33349|d\(3) & (!\ix40241z44271|nx56758z3\)) # (!\ix40241z33349|d\(3) 
-- & ((\ix40241z44271|nx56758z3\) # (GND)))))
-- \ix40241z44271|nx57983z3\ = CARRY((nx40241z268 & (!\ix40241z33349|d\(3) & !\ix40241z44271|nx56758z3\)) # (!nx40241z268 & ((!\ix40241z44271|nx56758z3\) # (!\ix40241z33349|d\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z268,
	datab => \ix40241z33349|d\(3),
	datad => VCC,
	cin => \ix40241z44271|nx56758z3\,
	combout => \ix40241z44271|d\(3),
	cout => \ix40241z44271|nx57983z3\);

-- Location: LCCOMB_X61_Y54_N18
\ix40241z44271|ix82_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z44271|d\(4) = ((nx40241z267 $ (\ix40241z33349|d\(4) $ (!\ix40241z44271|nx57983z3\)))) # (GND)
-- \ix40241z44271|nx41941z3\ = CARRY((nx40241z267 & ((\ix40241z33349|d\(4)) # (!\ix40241z44271|nx57983z3\))) # (!nx40241z267 & (\ix40241z33349|d\(4) & !\ix40241z44271|nx57983z3\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z267,
	datab => \ix40241z33349|d\(4),
	datad => VCC,
	cin => \ix40241z44271|nx57983z3\,
	combout => \ix40241z44271|d\(4),
	cout => \ix40241z44271|nx41941z3\);

-- Location: LCCOMB_X61_Y54_N20
\ix40241z44271|ix86_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z44271|d\(5) = (nx40241z266 & ((\ix40241z33349|d\(5) & (\ix40241z44271|nx41941z3\ & VCC)) # (!\ix40241z33349|d\(5) & (!\ix40241z44271|nx41941z3\)))) # (!nx40241z266 & ((\ix40241z33349|d\(5) & (!\ix40241z44271|nx41941z3\)) # (!\ix40241z33349|d\(5) 
-- & ((\ix40241z44271|nx41941z3\) # (GND)))))
-- \ix40241z44271|nx58272z3\ = CARRY((nx40241z266 & (!\ix40241z33349|d\(5) & !\ix40241z44271|nx41941z3\)) # (!nx40241z266 & ((!\ix40241z44271|nx41941z3\) # (!\ix40241z33349|d\(5)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z266,
	datab => \ix40241z33349|d\(5),
	datad => VCC,
	cin => \ix40241z44271|nx41941z3\,
	combout => \ix40241z44271|d\(5),
	cout => \ix40241z44271|nx58272z3\);

-- Location: LCCOMB_X61_Y54_N22
\ix40241z44271|ix90_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z44271|d\(6) = ((nx40241z265 $ (\ix40241z33349|d\(6) $ (!\ix40241z44271|nx58272z3\)))) # (GND)
-- \ix40241z44271|nx38412z3\ = CARRY((nx40241z265 & ((\ix40241z33349|d\(6)) # (!\ix40241z44271|nx58272z3\))) # (!nx40241z265 & (\ix40241z33349|d\(6) & !\ix40241z44271|nx58272z3\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z265,
	datab => \ix40241z33349|d\(6),
	datad => VCC,
	cin => \ix40241z44271|nx58272z3\,
	combout => \ix40241z44271|d\(6),
	cout => \ix40241z44271|nx38412z3\);

-- Location: LCCOMB_X61_Y54_N24
\ix40241z44271|ix94_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z44271|d\(7) = (\ix40241z33349|d\(7) & ((nx40241z264 & (\ix40241z44271|nx38412z3\ & VCC)) # (!nx40241z264 & (!\ix40241z44271|nx38412z3\)))) # (!\ix40241z33349|d\(7) & ((nx40241z264 & (!\ix40241z44271|nx38412z3\)) # (!nx40241z264 & 
-- ((\ix40241z44271|nx38412z3\) # (GND)))))
-- \ix40241z44271|nx61512z3\ = CARRY((\ix40241z33349|d\(7) & (!nx40241z264 & !\ix40241z44271|nx38412z3\)) # (!\ix40241z33349|d\(7) & ((!\ix40241z44271|nx38412z3\) # (!nx40241z264))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z33349|d\(7),
	datab => nx40241z264,
	datad => VCC,
	cin => \ix40241z44271|nx38412z3\,
	combout => \ix40241z44271|d\(7),
	cout => \ix40241z44271|nx61512z3\);

-- Location: LCCOMB_X61_Y54_N26
\ix40241z44271|ix98_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z44271|d\(8) = ((nx40241z263 $ (\ix40241z33349|d\(8) $ (!\ix40241z44271|nx61512z3\)))) # (GND)
-- \ix40241z44271|nx62554z3\ = CARRY((nx40241z263 & ((\ix40241z33349|d\(8)) # (!\ix40241z44271|nx61512z3\))) # (!nx40241z263 & (\ix40241z33349|d\(8) & !\ix40241z44271|nx61512z3\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z263,
	datab => \ix40241z33349|d\(8),
	datad => VCC,
	cin => \ix40241z44271|nx61512z3\,
	combout => \ix40241z44271|d\(8),
	cout => \ix40241z44271|nx62554z3\);

-- Location: LCCOMB_X61_Y54_N28
\ix40241z44271|ix102_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z44271|d\(9) = (nx40241z262 & ((\ix40241z33349|d\(9) & (\ix40241z44271|nx62554z3\ & VCC)) # (!\ix40241z33349|d\(9) & (!\ix40241z44271|nx62554z3\)))) # (!nx40241z262 & ((\ix40241z33349|d\(9) & (!\ix40241z44271|nx62554z3\)) # (!\ix40241z33349|d\(9) 
-- & ((\ix40241z44271|nx62554z3\) # (GND)))))
-- \ix40241z44271|nx34130z3\ = CARRY((nx40241z262 & (!\ix40241z33349|d\(9) & !\ix40241z44271|nx62554z3\)) # (!nx40241z262 & ((!\ix40241z44271|nx62554z3\) # (!\ix40241z33349|d\(9)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z262,
	datab => \ix40241z33349|d\(9),
	datad => VCC,
	cin => \ix40241z44271|nx62554z3\,
	combout => \ix40241z44271|d\(9),
	cout => \ix40241z44271|nx34130z3\);

-- Location: LCCOMB_X61_Y54_N30
\ix40241z44271|ix106_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z44271|d\(10) = ((nx40241z261 $ (\ix40241z33349|d\(10) $ (!\ix40241z44271|nx34130z3\)))) # (GND)
-- \ix40241z44271|nx47737z3\ = CARRY((nx40241z261 & ((\ix40241z33349|d\(10)) # (!\ix40241z44271|nx34130z3\))) # (!nx40241z261 & (\ix40241z33349|d\(10) & !\ix40241z44271|nx34130z3\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z261,
	datab => \ix40241z33349|d\(10),
	datad => VCC,
	cin => \ix40241z44271|nx34130z3\,
	combout => \ix40241z44271|d\(10),
	cout => \ix40241z44271|nx47737z3\);

-- Location: LCCOMB_X61_Y53_N0
\ix40241z44271|ix110_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z44271|d\(11) = (\ix40241z33349|d\(11) & ((nx40241z260 & (\ix40241z44271|nx47737z3\ & VCC)) # (!nx40241z260 & (!\ix40241z44271|nx47737z3\)))) # (!\ix40241z33349|d\(11) & ((nx40241z260 & (!\ix40241z44271|nx47737z3\)) # (!nx40241z260 & 
-- ((\ix40241z44271|nx47737z3\) # (GND)))))
-- \ix40241z44271|nx16589z3\ = CARRY((\ix40241z33349|d\(11) & (!nx40241z260 & !\ix40241z44271|nx47737z3\)) # (!\ix40241z33349|d\(11) & ((!\ix40241z44271|nx47737z3\) # (!nx40241z260))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z33349|d\(11),
	datab => nx40241z260,
	datad => VCC,
	cin => \ix40241z44271|nx47737z3\,
	combout => \ix40241z44271|d\(11),
	cout => \ix40241z44271|nx16589z3\);

-- Location: LCCOMB_X61_Y53_N2
\ix40241z44271|ix114_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z44271|d\(12) = ((nx40241z195 $ (\ix40241z33349|d\(12) $ (!\ix40241z44271|nx16589z3\)))) # (GND)
-- \ix40241z44271|nx14559z2\ = CARRY((nx40241z195 & ((\ix40241z33349|d\(12)) # (!\ix40241z44271|nx16589z3\))) # (!nx40241z195 & (\ix40241z33349|d\(12) & !\ix40241z44271|nx16589z3\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z195,
	datab => \ix40241z33349|d\(12),
	datad => VCC,
	cin => \ix40241z44271|nx16589z3\,
	combout => \ix40241z44271|d\(12),
	cout => \ix40241z44271|nx14559z2\);

-- Location: LCCOMB_X61_Y53_N4
\ix40241z44271|ix118_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z44271|d\(13) = (\ix40241z33349|d\(13) & (!\ix40241z44271|nx14559z2\)) # (!\ix40241z33349|d\(13) & ((\ix40241z44271|nx14559z2\) # (GND)))
-- \ix40241z44271|nx63764z2\ = CARRY((!\ix40241z44271|nx14559z2\) # (!\ix40241z33349|d\(13)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \ix40241z33349|d\(13),
	datad => VCC,
	cin => \ix40241z44271|nx14559z2\,
	combout => \ix40241z44271|d\(13),
	cout => \ix40241z44271|nx63764z2\);

-- Location: LCCOMB_X61_Y53_N6
\ix40241z44271|ix122_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z44271|d\(14) = (\ix40241z33349|d\(14) & (\ix40241z44271|nx63764z2\ $ (GND))) # (!\ix40241z33349|d\(14) & (!\ix40241z44271|nx63764z2\ & VCC))
-- \ix40241z44271|nx36160z2\ = CARRY((\ix40241z33349|d\(14) & !\ix40241z44271|nx63764z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z33349|d\(14),
	datad => VCC,
	cin => \ix40241z44271|nx63764z2\,
	combout => \ix40241z44271|d\(14),
	cout => \ix40241z44271|nx36160z2\);

-- Location: LCCOMB_X61_Y53_N8
\ix40241z44271|ix126_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z44271|d\(15) = (\ix40241z33349|d\(15) & (!\ix40241z44271|nx36160z2\)) # (!\ix40241z33349|d\(15) & ((\ix40241z44271|nx36160z2\) # (GND)))
-- \ix40241z44271|nx13045z2\ = CARRY((!\ix40241z44271|nx36160z2\) # (!\ix40241z33349|d\(15)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z33349|d\(15),
	datad => VCC,
	cin => \ix40241z44271|nx36160z2\,
	combout => \ix40241z44271|d\(15),
	cout => \ix40241z44271|nx13045z2\);

-- Location: LCCOMB_X61_Y53_N10
\ix40241z44271|ix130_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z44271|d\(16) = (\ix40241z33349|d\(16) & (\ix40241z44271|nx13045z2\ $ (GND))) # (!\ix40241z33349|d\(16) & (!\ix40241z44271|nx13045z2\ & VCC))
-- \ix40241z44271|nx44193z2\ = CARRY((\ix40241z33349|d\(16) & !\ix40241z44271|nx13045z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z33349|d\(16),
	datad => VCC,
	cin => \ix40241z44271|nx13045z2\,
	combout => \ix40241z44271|d\(16),
	cout => \ix40241z44271|nx44193z2\);

-- Location: LCCOMB_X61_Y53_N12
\ix40241z44271|ix134_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z44271|d\(17) = (\ix40241z33349|d\(17) & (!\ix40241z44271|nx44193z2\)) # (!\ix40241z33349|d\(17) & ((\ix40241z44271|nx44193z2\) # (GND)))
-- \ix40241z44271|nx55731z2\ = CARRY((!\ix40241z44271|nx44193z2\) # (!\ix40241z33349|d\(17)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z33349|d\(17),
	datad => VCC,
	cin => \ix40241z44271|nx44193z2\,
	combout => \ix40241z44271|d\(17),
	cout => \ix40241z44271|nx55731z2\);

-- Location: LCCOMB_X61_Y53_N14
\ix40241z44271|ix138_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z44271|d\(18) = (\ix40241z33349|d\(18) & (\ix40241z44271|nx55731z2\ $ (GND))) # (!\ix40241z33349|d\(18) & (!\ix40241z44271|nx55731z2\ & VCC))
-- \ix40241z44271|nx59010z2\ = CARRY((\ix40241z33349|d\(18) & !\ix40241z44271|nx55731z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z33349|d\(18),
	datad => VCC,
	cin => \ix40241z44271|nx55731z2\,
	combout => \ix40241z44271|d\(18),
	cout => \ix40241z44271|nx59010z2\);

-- Location: LCCOMB_X61_Y53_N16
\ix40241z44271|ix142_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z44271|d\(19) = (\ix40241z33349|d\(19) & (!\ix40241z44271|nx59010z2\)) # (!\ix40241z33349|d\(19) & ((\ix40241z44271|nx59010z2\) # (GND)))
-- \ix40241z44271|nx24622z3\ = CARRY((!\ix40241z44271|nx59010z2\) # (!\ix40241z33349|d\(19)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \ix40241z33349|d\(19),
	datad => VCC,
	cin => \ix40241z44271|nx59010z2\,
	combout => \ix40241z44271|d\(19),
	cout => \ix40241z44271|nx24622z3\);

-- Location: LCCOMB_X61_Y53_N18
\ix40241z44271|ix146_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z44271|d\(20) = (\ix40241z33349|cout\ & (\ix40241z44271|nx24622z3\ $ (GND))) # (!\ix40241z33349|cout\ & (!\ix40241z44271|nx24622z3\ & VCC))
-- \ix40241z44271|nx51818z1\ = CARRY((\ix40241z33349|cout\ & !\ix40241z44271|nx24622z3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \ix40241z33349|cout\,
	datad => VCC,
	cin => \ix40241z44271|nx24622z3\,
	combout => \ix40241z44271|d\(20),
	cout => \ix40241z44271|nx51818z1\);

-- Location: LCCOMB_X61_Y53_N20
\ix40241z44271|ix146_fadd_buf\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z44271|cout\ = \ix40241z44271|nx51818z1\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \ix40241z44271|nx51818z1\,
	combout => \ix40241z44271|cout\);

-- Location: LCCOMB_X72_Y58_N0
ix40241z49297 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z68 = (ADC_channel_in_int & (!rtlc1n0_1n1s5(26))) # (!ADC_channel_in_int & ((!rtlc1n0_1n1s3(26))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100011101000111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => rtlc1n0_1n1s5(26),
	datab => ADC_channel_in_int,
	datac => rtlc1n0_1n1s3(26),
	combout => nx40241z68);

-- Location: LCCOMB_X72_Y58_N26
ix40241z49298 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z71 = (ADC_channel_in_int & (!rtlc1n0_1n1s5(25))) # (!ADC_channel_in_int & ((!rtlc1n0_1n1s3(25))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010001110111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => rtlc1n0_1n1s5(25),
	datab => ADC_channel_in_int,
	datad => rtlc1n0_1n1s3(25),
	combout => nx40241z71);

-- Location: LCCOMB_X72_Y58_N28
ix40241z49299 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z74 = (ADC_channel_in_int & ((!rtlc1n0_1n1s5(24)))) # (!ADC_channel_in_int & (!rtlc1n0_1n1s3(24)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001111110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => rtlc1n0_1n1s3(24),
	datac => ADC_channel_in_int,
	datad => rtlc1n0_1n1s5(24),
	combout => nx40241z74);

-- Location: LCCOMB_X68_Y56_N22
\ix40241z36007|ix161_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z36007|d\(24) = (nx40241z74 & (\ix40241z36007|nx46469z2\ $ (GND))) # (!nx40241z74 & (!\ix40241z36007|nx46469z2\ & VCC))
-- \ix40241z36007|nx53455z2\ = CARRY((nx40241z74 & !\ix40241z36007|nx46469z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z74,
	datad => VCC,
	cin => \ix40241z36007|nx46469z2\,
	combout => \ix40241z36007|d\(24),
	cout => \ix40241z36007|nx53455z2\);

-- Location: LCCOMB_X68_Y56_N24
\ix40241z36007|ix165_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z36007|d\(25) = (nx40241z71 & (!\ix40241z36007|nx53455z2\)) # (!nx40241z71 & ((\ix40241z36007|nx53455z2\) # (GND)))
-- \ix40241z36007|nx43229z3\ = CARRY((!\ix40241z36007|nx53455z2\) # (!nx40241z71))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z71,
	datad => VCC,
	cin => \ix40241z36007|nx53455z2\,
	combout => \ix40241z36007|d\(25),
	cout => \ix40241z36007|nx43229z3\);

-- Location: LCCOMB_X68_Y56_N26
\ix40241z36007|ix169_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z36007|d\(26) = (nx40241z68 & (\ix40241z36007|nx43229z3\ $ (GND))) # (!nx40241z68 & (!\ix40241z36007|nx43229z3\ & VCC))
-- \ix40241z36007|nx9175z1\ = CARRY((nx40241z68 & !\ix40241z36007|nx43229z3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z68,
	datad => VCC,
	cin => \ix40241z36007|nx43229z3\,
	combout => \ix40241z36007|d\(26),
	cout => \ix40241z36007|nx9175z1\);

-- Location: LCCOMB_X67_Y56_N14
ix46194z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx46194z1 = (nx40241z1 & (\ix40241z36007|d\(26))) # (!nx40241z1 & ((!nx40241z68)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \ix40241z36007|d\(26),
	datac => nx40241z1,
	datad => nx40241z68,
	combout => nx46194z1);

-- Location: LCCOMB_X68_Y56_N28
\ix40241z36007|ix169_fadd_buf\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z36007|cout\ = \ix40241z36007|nx9175z1\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \ix40241z36007|nx9175z1\,
	combout => \ix40241z36007|cout\);

-- Location: LCCOMB_X67_Y58_N30
ix12563z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx12563z3 = (\ix40241z36007|cout\ & ((ADC_channel_in_int & ((rtlc1n0_1n1s5(27)))) # (!ADC_channel_in_int & (rtlc1n0_1n1s3(27)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => rtlc1n0_1n1s3(27),
	datab => \ix40241z36007|cout\,
	datac => ADC_channel_in_int,
	datad => rtlc1n0_1n1s5(27),
	combout => nx12563z3);

-- Location: LCCOMB_X67_Y53_N0
ix12563z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx12563z1 = (nx40241z1 & ((\ix40241z36007|d\(25)))) # (!nx40241z1 & (!nx40241z71))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100010111000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z71,
	datab => \ix40241z36007|d\(25),
	datac => nx40241z1,
	combout => nx12563z1);

-- Location: LCCOMB_X67_Y53_N2
ix18585z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx18585z1 = (nx40241z1 & (\ix40241z36007|d\(24))) # (!nx40241z1 & ((!nx40241z74)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010001110100011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z36007|d\(24),
	datab => nx40241z74,
	datac => nx40241z1,
	combout => nx18585z1);

-- Location: LCCOMB_X66_Y54_N0
\ix2099z49279~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix2099z49279~1_cout\ = CARRY(nx40241z1)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z1,
	datad => VCC,
	cout => \ix2099z49279~1_cout\);

-- Location: LCCOMB_X66_Y54_N2
ix2099z49279 : cycloneive_lcell_comb
-- Equation(s):
-- nx7409z2 = (nx46194z1 & (((!\ix2099z49279~1_cout\)) # (!\ix40241z36007|cout\))) # (!nx46194z1 & (((\ix40241z36007|cout\ & \ix2099z49279~1_cout\)) # (GND)))
-- nx2099z11 = CARRY(((!\ix2099z49279~1_cout\) # (!\ix40241z36007|cout\)) # (!nx46194z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110101001111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx46194z1,
	datab => \ix40241z36007|cout\,
	datad => VCC,
	cin => \ix2099z49279~1_cout\,
	combout => nx7409z2,
	cout => nx2099z11);

-- Location: LCCOMB_X66_Y54_N4
ix2099z49278 : cycloneive_lcell_comb
-- Equation(s):
-- nx8922z2 = ((nx46194z1 $ (nx12563z3 $ (!nx2099z11)))) # (GND)
-- nx2099z10 = CARRY((nx46194z1 & ((nx12563z3) # (!nx2099z11))) # (!nx46194z1 & (nx12563z3 & !nx2099z11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx46194z1,
	datab => nx12563z3,
	datad => VCC,
	cin => nx2099z11,
	combout => nx8922z2,
	cout => nx2099z10);

-- Location: LCCOMB_X66_Y54_N6
ix2099z49277 : cycloneive_lcell_comb
-- Equation(s):
-- nx22226z2 = (nx2099z10 & (((!\ix40241z36007|cout\)) # (!nx40241z1))) # (!nx2099z10 & (((nx40241z1 & \ix40241z36007|cout\)) # (GND)))
-- nx2099z9 = CARRY(((!nx2099z10) # (!\ix40241z36007|cout\)) # (!nx40241z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111100001111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z1,
	datab => \ix40241z36007|cout\,
	datad => VCC,
	cin => nx2099z10,
	combout => nx22226z2,
	cout => nx2099z9);

-- Location: LCCOMB_X66_Y54_N8
ix2099z49276 : cycloneive_lcell_comb
-- Equation(s):
-- nx53374z2 = (nx46194z1 & (nx2099z9 $ (GND))) # (!nx46194z1 & (!nx2099z9 & VCC))
-- nx2099z8 = CARRY((nx46194z1 & !nx2099z9))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx46194z1,
	datad => VCC,
	cin => nx2099z9,
	combout => nx53374z2,
	cout => nx2099z8);

-- Location: LCCOMB_X66_Y54_N10
ix2099z49275 : cycloneive_lcell_comb
-- Equation(s):
-- nx28493z2 = (nx2099z8 & (((!\ix40241z36007|cout\)) # (!nx40241z1))) # (!nx2099z8 & (((nx40241z1 & \ix40241z36007|cout\)) # (GND)))
-- nx2099z7 = CARRY(((!nx2099z8) # (!\ix40241z36007|cout\)) # (!nx40241z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111100001111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z1,
	datab => \ix40241z36007|cout\,
	datad => VCC,
	cin => nx2099z8,
	combout => nx28493z2,
	cout => nx2099z7);

-- Location: LCCOMB_X66_Y54_N12
ix2099z49274 : cycloneive_lcell_comb
-- Equation(s):
-- nx2655z2 = (nx46194z1 & (nx2099z7 $ (GND))) # (!nx46194z1 & (!nx2099z7 & VCC))
-- nx2099z6 = CARRY((nx46194z1 & !nx2099z7))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx46194z1,
	datad => VCC,
	cin => nx2099z7,
	combout => nx2655z2,
	cout => nx2099z6);

-- Location: LCCOMB_X66_Y54_N14
ix2099z49273 : cycloneive_lcell_comb
-- Equation(s):
-- nx51860z2 = (nx46194z1 & ((nx12563z3 & (nx2099z6 & VCC)) # (!nx12563z3 & (!nx2099z6)))) # (!nx46194z1 & ((nx12563z3 & (!nx2099z6)) # (!nx12563z3 & ((nx2099z6) # (GND)))))
-- nx2099z5 = CARRY((nx46194z1 & (!nx12563z3 & !nx2099z6)) # (!nx46194z1 & ((!nx2099z6) # (!nx12563z3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx46194z1,
	datab => nx12563z3,
	datad => VCC,
	cin => nx2099z6,
	combout => nx51860z2,
	cout => nx2099z5);

-- Location: LCCOMB_X66_Y54_N16
ix2099z49272 : cycloneive_lcell_comb
-- Equation(s):
-- nx48064z2 = ((nx46194z1 $ (nx12563z3 $ (!nx2099z5)))) # (GND)
-- nx2099z4 = CARRY((nx46194z1 & ((nx12563z3) # (!nx2099z5))) # (!nx46194z1 & (nx12563z3 & !nx2099z5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx46194z1,
	datab => nx12563z3,
	datad => VCC,
	cin => nx2099z5,
	combout => nx48064z2,
	cout => nx2099z4);

-- Location: LCCOMB_X66_Y54_N18
ix2099z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx16916z12 = (nx46194z1 & ((nx12563z3 & (nx2099z4 & VCC)) # (!nx12563z3 & (!nx2099z4)))) # (!nx46194z1 & ((nx12563z3 & (!nx2099z4)) # (!nx12563z3 & ((nx2099z4) # (GND)))))
-- nx2099z3 = CARRY((nx46194z1 & (!nx12563z3 & !nx2099z4)) # (!nx46194z1 & ((!nx2099z4) # (!nx12563z3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx46194z1,
	datab => nx12563z3,
	datad => VCC,
	cin => nx2099z4,
	combout => nx16916z12,
	cout => nx2099z3);

-- Location: LCCOMB_X66_Y54_N20
ix2099z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx2099z2 = !nx2099z3

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => nx2099z3,
	combout => nx2099z2);

-- Location: LCCOMB_X66_Y54_N30
ix2099z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx2099z1 = (nx40241z1 & (nx2099z2 & \ix40241z36007|cout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z1,
	datab => nx2099z2,
	datac => \ix40241z36007|cout\,
	combout => nx2099z1);

-- Location: LCCOMB_X66_Y54_N24
ix32289z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx32289z1 = nx2099z2 $ (((nx40241z1 & \ix40241z36007|cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110110001101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z1,
	datab => nx2099z2,
	datac => \ix40241z36007|cout\,
	combout => nx32289z1);

-- Location: LCCOMB_X67_Y53_N10
ix16916z49279 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z164 = (nx12563z1 & (nx18585z1 $ (VCC))) # (!nx12563z1 & (nx18585z1 & VCC))
-- nx16916z11 = CARRY((nx12563z1 & nx18585z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx12563z1,
	datab => nx18585z1,
	datad => VCC,
	combout => nx40241z164,
	cout => nx16916z11);

-- Location: LCCOMB_X67_Y53_N12
ix16916z49278 : cycloneive_lcell_comb
-- Equation(s):
-- nx41797z1 = (nx12563z1 & ((nx18585z1 & (nx16916z11 & VCC)) # (!nx18585z1 & (!nx16916z11)))) # (!nx12563z1 & ((nx18585z1 & (!nx16916z11)) # (!nx18585z1 & ((nx16916z11) # (GND)))))
-- nx16916z10 = CARRY((nx12563z1 & (!nx18585z1 & !nx16916z11)) # (!nx12563z1 & ((!nx16916z11) # (!nx18585z1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx12563z1,
	datab => nx18585z1,
	datad => VCC,
	cin => nx16916z11,
	combout => nx41797z1,
	cout => nx16916z10);

-- Location: LCCOMB_X67_Y53_N14
ix16916z49277 : cycloneive_lcell_comb
-- Equation(s):
-- nx7409z1 = (nx12563z1 & (nx16916z10 $ (GND))) # (!nx12563z1 & (!nx16916z10 & VCC))
-- nx16916z9 = CARRY((nx12563z1 & !nx16916z10))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx12563z1,
	datad => VCC,
	cin => nx16916z10,
	combout => nx7409z1,
	cout => nx16916z9);

-- Location: LCCOMB_X67_Y53_N16
ix16916z49276 : cycloneive_lcell_comb
-- Equation(s):
-- nx8922z1 = (nx18585z1 & (!nx16916z9)) # (!nx18585z1 & ((nx16916z9) # (GND)))
-- nx16916z8 = CARRY((!nx16916z9) # (!nx18585z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx18585z1,
	datad => VCC,
	cin => nx16916z9,
	combout => nx8922z1,
	cout => nx16916z8);

-- Location: LCCOMB_X67_Y53_N18
ix16916z49275 : cycloneive_lcell_comb
-- Equation(s):
-- nx22226z1 = (nx12563z1 & (nx16916z8 $ (GND))) # (!nx12563z1 & (!nx16916z8 & VCC))
-- nx16916z7 = CARRY((nx12563z1 & !nx16916z8))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx12563z1,
	datad => VCC,
	cin => nx16916z8,
	combout => nx22226z1,
	cout => nx16916z7);

-- Location: LCCOMB_X67_Y53_N20
ix16916z49274 : cycloneive_lcell_comb
-- Equation(s):
-- nx53374z1 = (nx18585z1 & (!nx16916z7)) # (!nx18585z1 & ((nx16916z7) # (GND)))
-- nx16916z6 = CARRY((!nx16916z7) # (!nx18585z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx18585z1,
	datad => VCC,
	cin => nx16916z7,
	combout => nx53374z1,
	cout => nx16916z6);

-- Location: LCCOMB_X67_Y53_N22
ix16916z49273 : cycloneive_lcell_comb
-- Equation(s):
-- nx28493z1 = ((nx12563z1 $ (nx18585z1 $ (!nx16916z6)))) # (GND)
-- nx16916z5 = CARRY((nx12563z1 & ((nx18585z1) # (!nx16916z6))) # (!nx12563z1 & (nx18585z1 & !nx16916z6)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx12563z1,
	datab => nx18585z1,
	datad => VCC,
	cin => nx16916z6,
	combout => nx28493z1,
	cout => nx16916z5);

-- Location: LCCOMB_X67_Y53_N24
ix16916z49272 : cycloneive_lcell_comb
-- Equation(s):
-- nx2655z1 = (nx12563z1 & ((nx18585z1 & (nx16916z5 & VCC)) # (!nx18585z1 & (!nx16916z5)))) # (!nx12563z1 & ((nx18585z1 & (!nx16916z5)) # (!nx18585z1 & ((nx16916z5) # (GND)))))
-- nx16916z4 = CARRY((nx12563z1 & (!nx18585z1 & !nx16916z5)) # (!nx12563z1 & ((!nx16916z5) # (!nx18585z1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx12563z1,
	datab => nx18585z1,
	datad => VCC,
	cin => nx16916z5,
	combout => nx2655z1,
	cout => nx16916z4);

-- Location: LCCOMB_X67_Y53_N26
ix16916z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx51860z1 = ((nx12563z1 $ (nx18585z1 $ (!nx16916z4)))) # (GND)
-- nx16916z3 = CARRY((nx12563z1 & ((nx18585z1) # (!nx16916z4))) # (!nx12563z1 & (nx18585z1 & !nx16916z4)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx12563z1,
	datab => nx18585z1,
	datad => VCC,
	cin => nx16916z4,
	combout => nx51860z1,
	cout => nx16916z3);

-- Location: LCCOMB_X67_Y53_N28
ix16916z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx48064z1 = (nx12563z1 & (!nx16916z3)) # (!nx12563z1 & ((nx16916z3) # (GND)))
-- nx16916z2 = CARRY((!nx16916z3) # (!nx12563z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx12563z1,
	datad => VCC,
	cin => nx16916z3,
	combout => nx48064z1,
	cout => nx16916z2);

-- Location: LCCOMB_X67_Y53_N30
ix16916z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx16916z1 = !nx16916z2

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => nx16916z2,
	combout => nx16916z1);

-- Location: LCCOMB_X66_Y53_N0
ix413_ix53_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z163 = (nx46194z1 & (nx41797z1 $ (VCC))) # (!nx46194z1 & (nx41797z1 & VCC))
-- nx7409z3 = CARRY((nx46194z1 & nx41797z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx46194z1,
	datab => nx41797z1,
	datad => VCC,
	combout => nx40241z163,
	cout => nx7409z3);

-- Location: LCCOMB_X66_Y53_N2
ix413_ix57_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z162 = (nx7409z2 & ((nx7409z1 & (nx7409z3 & VCC)) # (!nx7409z1 & (!nx7409z3)))) # (!nx7409z2 & ((nx7409z1 & (!nx7409z3)) # (!nx7409z1 & ((nx7409z3) # (GND)))))
-- nx8922z3 = CARRY((nx7409z2 & (!nx7409z1 & !nx7409z3)) # (!nx7409z2 & ((!nx7409z3) # (!nx7409z1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx7409z2,
	datab => nx7409z1,
	datad => VCC,
	cin => nx7409z3,
	combout => nx40241z162,
	cout => nx8922z3);

-- Location: LCCOMB_X66_Y53_N4
ix413_ix61_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z161 = ((nx8922z2 $ (nx8922z1 $ (!nx8922z3)))) # (GND)
-- nx22226z3 = CARRY((nx8922z2 & ((nx8922z1) # (!nx8922z3))) # (!nx8922z2 & (nx8922z1 & !nx8922z3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx8922z2,
	datab => nx8922z1,
	datad => VCC,
	cin => nx8922z3,
	combout => nx40241z161,
	cout => nx22226z3);

-- Location: LCCOMB_X66_Y53_N6
ix413_ix65_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z160 = (nx22226z2 & ((nx22226z1 & (nx22226z3 & VCC)) # (!nx22226z1 & (!nx22226z3)))) # (!nx22226z2 & ((nx22226z1 & (!nx22226z3)) # (!nx22226z1 & ((nx22226z3) # (GND)))))
-- nx53374z3 = CARRY((nx22226z2 & (!nx22226z1 & !nx22226z3)) # (!nx22226z2 & ((!nx22226z3) # (!nx22226z1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx22226z2,
	datab => nx22226z1,
	datad => VCC,
	cin => nx22226z3,
	combout => nx40241z160,
	cout => nx53374z3);

-- Location: LCCOMB_X66_Y53_N8
ix413_ix69_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z159 = ((nx53374z1 $ (nx53374z2 $ (!nx53374z3)))) # (GND)
-- nx28493z3 = CARRY((nx53374z1 & ((nx53374z2) # (!nx53374z3))) # (!nx53374z1 & (nx53374z2 & !nx53374z3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx53374z1,
	datab => nx53374z2,
	datad => VCC,
	cin => nx53374z3,
	combout => nx40241z159,
	cout => nx28493z3);

-- Location: LCCOMB_X66_Y53_N10
ix413_ix73_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z158 = (nx28493z2 & ((nx28493z1 & (nx28493z3 & VCC)) # (!nx28493z1 & (!nx28493z3)))) # (!nx28493z2 & ((nx28493z1 & (!nx28493z3)) # (!nx28493z1 & ((nx28493z3) # (GND)))))
-- nx2655z3 = CARRY((nx28493z2 & (!nx28493z1 & !nx28493z3)) # (!nx28493z2 & ((!nx28493z3) # (!nx28493z1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx28493z2,
	datab => nx28493z1,
	datad => VCC,
	cin => nx28493z3,
	combout => nx40241z158,
	cout => nx2655z3);

-- Location: LCCOMB_X66_Y53_N12
ix413_ix77_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z157 = ((nx2655z2 $ (nx2655z1 $ (!nx2655z3)))) # (GND)
-- nx51860z3 = CARRY((nx2655z2 & ((nx2655z1) # (!nx2655z3))) # (!nx2655z2 & (nx2655z1 & !nx2655z3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx2655z2,
	datab => nx2655z1,
	datad => VCC,
	cin => nx2655z3,
	combout => nx40241z157,
	cout => nx51860z3);

-- Location: LCCOMB_X66_Y53_N14
ix413_ix81_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z156 = (nx51860z2 & ((nx51860z1 & (nx51860z3 & VCC)) # (!nx51860z1 & (!nx51860z3)))) # (!nx51860z2 & ((nx51860z1 & (!nx51860z3)) # (!nx51860z1 & ((nx51860z3) # (GND)))))
-- nx48064z3 = CARRY((nx51860z2 & (!nx51860z1 & !nx51860z3)) # (!nx51860z2 & ((!nx51860z3) # (!nx51860z1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx51860z2,
	datab => nx51860z1,
	datad => VCC,
	cin => nx51860z3,
	combout => nx40241z156,
	cout => nx48064z3);

-- Location: LCCOMB_X66_Y53_N16
ix413_ix85_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z155 = ((nx48064z2 $ (nx48064z1 $ (!nx48064z3)))) # (GND)
-- nx16916z13 = CARRY((nx48064z2 & ((nx48064z1) # (!nx48064z3))) # (!nx48064z2 & (nx48064z1 & !nx48064z3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx48064z2,
	datab => nx48064z1,
	datad => VCC,
	cin => nx48064z3,
	combout => nx40241z155,
	cout => nx16916z13);

-- Location: LCCOMB_X66_Y53_N18
ix413_ix89_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z154 = (nx16916z12 & ((nx16916z1 & (nx16916z13 & VCC)) # (!nx16916z1 & (!nx16916z13)))) # (!nx16916z12 & ((nx16916z1 & (!nx16916z13)) # (!nx16916z1 & ((nx16916z13) # (GND)))))
-- nx32289z2 = CARRY((nx16916z12 & (!nx16916z1 & !nx16916z13)) # (!nx16916z12 & ((!nx16916z13) # (!nx16916z1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx16916z12,
	datab => nx16916z1,
	datad => VCC,
	cin => nx16916z13,
	combout => nx40241z154,
	cout => nx32289z2);

-- Location: LCCOMB_X66_Y53_N20
ix413_ix93_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z153 = (nx32289z1 & (nx32289z2 $ (GND))) # (!nx32289z1 & (!nx32289z2 & VCC))
-- nx2099z12 = CARRY((nx32289z1 & !nx32289z2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx32289z1,
	datad => VCC,
	cin => nx32289z2,
	combout => nx40241z153,
	cout => nx2099z12);

-- Location: LCCOMB_X66_Y53_N22
ix413_ix97_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z152 = (nx2099z1 & ((nx18585z1 & (nx2099z12 & VCC)) # (!nx18585z1 & (!nx2099z12)))) # (!nx2099z1 & ((nx18585z1 & (!nx2099z12)) # (!nx18585z1 & ((nx2099z12) # (GND)))))
-- nx49733z1 = CARRY((nx2099z1 & (!nx18585z1 & !nx2099z12)) # (!nx2099z1 & ((!nx2099z12) # (!nx18585z1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx2099z1,
	datab => nx18585z1,
	datad => VCC,
	cin => nx2099z12,
	combout => nx40241z152,
	cout => nx49733z1);

-- Location: LCCOMB_X66_Y53_N24
ix413_ix101_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z151 = (nx12563z1 & (nx49733z1 $ (GND))) # (!nx12563z1 & (!nx49733z1 & VCC))
-- nx18585z3 = CARRY((nx12563z1 & !nx49733z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx12563z1,
	datad => VCC,
	cin => nx49733z1,
	combout => nx40241z151,
	cout => nx18585z3);

-- Location: LCCOMB_X66_Y53_N26
ix413_ix105_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z150 = (nx46194z1 & ((nx18585z1 & (nx18585z3 & VCC)) # (!nx18585z1 & (!nx18585z3)))) # (!nx46194z1 & ((nx18585z1 & (!nx18585z3)) # (!nx18585z1 & ((nx18585z3) # (GND)))))
-- nx12563z5 = CARRY((nx46194z1 & (!nx18585z1 & !nx18585z3)) # (!nx46194z1 & ((!nx18585z3) # (!nx18585z1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx46194z1,
	datab => nx18585z1,
	datad => VCC,
	cin => nx18585z3,
	combout => nx40241z150,
	cout => nx12563z5);

-- Location: LCCOMB_X66_Y53_N28
ix413_ix109_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z149 = ((nx12563z3 $ (nx12563z1 $ (!nx12563z5)))) # (GND)
-- nx46194z3 = CARRY((nx12563z3 & ((nx12563z1) # (!nx12563z5))) # (!nx12563z3 & (nx12563z1 & !nx12563z5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx12563z3,
	datab => nx12563z1,
	datad => VCC,
	cin => nx12563z5,
	combout => nx40241z149,
	cout => nx46194z3);

-- Location: LCCOMB_X66_Y53_N30
ix413_ix111_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z148 = nx46194z3 $ (nx46194z1)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => nx46194z1,
	cin => nx46194z3,
	combout => nx40241z148);

-- Location: LCCOMB_X66_Y54_N26
ix40241z49323 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z165 = (nx40241z1 & (nx12563z1 & (\ix40241z36007|cout\ & nx46194z1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z1,
	datab => nx12563z1,
	datac => \ix40241z36007|cout\,
	datad => nx46194z1,
	combout => nx40241z165);

-- Location: LCCOMB_X68_Y57_N0
ix40241z49327 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z169 = (nx40241z1 & (\ix40241z36007|d\(7))) # (!nx40241z1 & ((!nx40241z125)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \ix40241z36007|d\(7),
	datac => nx40241z1,
	datad => nx40241z125,
	combout => nx40241z169);

-- Location: LCCOMB_X66_Y54_N28
ix40241z49324 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z166 = (nx40241z1 & (\ix40241z36007|cout\ & ((!nx46194z1) # (!nx12563z1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z1,
	datab => nx12563z1,
	datac => \ix40241z36007|cout\,
	datad => nx46194z1,
	combout => nx40241z166);

-- Location: LCCOMB_X66_Y54_N22
ix40241z49325 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z167 = nx46194z1 $ (((nx40241z1 & (nx12563z1 & \ix40241z36007|cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111110000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z1,
	datab => nx12563z1,
	datac => \ix40241z36007|cout\,
	datad => nx46194z1,
	combout => nx40241z167);

-- Location: LCCOMB_X65_Y54_N0
ix40241z49328 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z171 = (nx40241z1 & (\ix40241z36007|d\(6))) # (!nx40241z1 & ((!nx40241z128)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \ix40241z36007|d\(6),
	datac => nx40241z1,
	datad => nx40241z128,
	combout => nx40241z171);

-- Location: LCCOMB_X67_Y53_N4
ix40241z49326 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z168 = (nx40241z1 & ((\ix40241z36007|cout\ $ (\ix40241z36007|d\(25))))) # (!nx40241z1 & (!nx40241z71))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011010111000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z71,
	datab => \ix40241z36007|cout\,
	datac => nx40241z1,
	datad => \ix40241z36007|d\(25),
	combout => nx40241z168);

-- Location: LCCOMB_X65_Y54_N2
ix40241z49295 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z66 = (nx40241z1 & ((\ix40241z36007|d\(5)))) # (!nx40241z1 & (!nx40241z131))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010100000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z131,
	datac => nx40241z1,
	datad => \ix40241z36007|d\(5),
	combout => nx40241z66);

-- Location: LCCOMB_X65_Y54_N10
\ix40241z55207|ix59_fadd~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55207|ix59_fadd~1_cout\ = CARRY(nx40241z66)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx40241z66,
	datad => VCC,
	cout => \ix40241z55207|ix59_fadd~1_cout\);

-- Location: LCCOMB_X65_Y54_N12
\ix40241z55207|ix59_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55207|d\(0) = (nx40241z169 & ((nx40241z168 & (\ix40241z55207|ix59_fadd~1_cout\ & VCC)) # (!nx40241z168 & (!\ix40241z55207|ix59_fadd~1_cout\)))) # (!nx40241z169 & ((nx40241z168 & (!\ix40241z55207|ix59_fadd~1_cout\)) # (!nx40241z168 & 
-- ((\ix40241z55207|ix59_fadd~1_cout\) # (GND)))))
-- \ix40241z55207|nx60548z3\ = CARRY((nx40241z169 & (!nx40241z168 & !\ix40241z55207|ix59_fadd~1_cout\)) # (!nx40241z169 & ((!\ix40241z55207|ix59_fadd~1_cout\) # (!nx40241z168))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z169,
	datab => nx40241z168,
	datad => VCC,
	cin => \ix40241z55207|ix59_fadd~1_cout\,
	combout => \ix40241z55207|d\(0),
	cout => \ix40241z55207|nx60548z3\);

-- Location: LCCOMB_X65_Y54_N14
\ix40241z55207|ix63_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55207|d\(1) = ((nx40241z167 $ (nx40241z171 $ (!\ix40241z55207|nx60548z3\)))) # (GND)
-- \ix40241z55207|nx36136z3\ = CARRY((nx40241z167 & ((nx40241z171) # (!\ix40241z55207|nx60548z3\))) # (!nx40241z167 & (nx40241z171 & !\ix40241z55207|nx60548z3\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z167,
	datab => nx40241z171,
	datad => VCC,
	cin => \ix40241z55207|nx60548z3\,
	combout => \ix40241z55207|d\(1),
	cout => \ix40241z55207|nx36136z3\);

-- Location: LCCOMB_X65_Y54_N16
\ix40241z55207|ix67_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55207|d\(2) = (nx40241z169 & ((nx40241z166 & (\ix40241z55207|nx36136z3\ & VCC)) # (!nx40241z166 & (!\ix40241z55207|nx36136z3\)))) # (!nx40241z169 & ((nx40241z166 & (!\ix40241z55207|nx36136z3\)) # (!nx40241z166 & ((\ix40241z55207|nx36136z3\) # 
-- (GND)))))
-- \ix40241z55207|nx19805z2\ = CARRY((nx40241z169 & (!nx40241z166 & !\ix40241z55207|nx36136z3\)) # (!nx40241z169 & ((!\ix40241z55207|nx36136z3\) # (!nx40241z166))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z169,
	datab => nx40241z166,
	datad => VCC,
	cin => \ix40241z55207|nx36136z3\,
	combout => \ix40241z55207|d\(2),
	cout => \ix40241z55207|nx19805z2\);

-- Location: LCCOMB_X65_Y54_N18
\ix40241z55207|ix71_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55207|d\(3) = (nx40241z165 & (\ix40241z55207|nx19805z2\ $ (GND))) # (!nx40241z165 & (!\ix40241z55207|nx19805z2\ & VCC))
-- \ix40241z55207|nx14583z2\ = CARRY((nx40241z165 & !\ix40241z55207|nx19805z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z165,
	datad => VCC,
	cin => \ix40241z55207|nx19805z2\,
	combout => \ix40241z55207|d\(3),
	cout => \ix40241z55207|nx14583z2\);

-- Location: LCCOMB_X65_Y54_N20
\ix40241z55207|ix75_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55207|d\(4) = (nx18585z1 & (!\ix40241z55207|nx14583z2\)) # (!nx18585z1 & ((\ix40241z55207|nx14583z2\) # (GND)))
-- \ix40241z55207|nx16565z2\ = CARRY((!\ix40241z55207|nx14583z2\) # (!nx18585z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx18585z1,
	datad => VCC,
	cin => \ix40241z55207|nx14583z2\,
	combout => \ix40241z55207|d\(4),
	cout => \ix40241z55207|nx16565z2\);

-- Location: LCCOMB_X65_Y54_N22
\ix40241z55207|ix79_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55207|d\(5) = (nx40241z164 & (\ix40241z55207|nx16565z2\ $ (GND))) # (!nx40241z164 & (!\ix40241z55207|nx16565z2\ & VCC))
-- \ix40241z55207|nx234z2\ = CARRY((nx40241z164 & !\ix40241z55207|nx16565z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z164,
	datad => VCC,
	cin => \ix40241z55207|nx16565z2\,
	combout => \ix40241z55207|d\(5),
	cout => \ix40241z55207|nx234z2\);

-- Location: LCCOMB_X65_Y54_N24
\ix40241z55207|ix83_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55207|d\(6) = (nx40241z163 & (!\ix40241z55207|nx234z2\)) # (!nx40241z163 & ((\ix40241z55207|nx234z2\) # (GND)))
-- \ix40241z55207|nx34154z2\ = CARRY((!\ix40241z55207|nx234z2\) # (!nx40241z163))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z163,
	datad => VCC,
	cin => \ix40241z55207|nx234z2\,
	combout => \ix40241z55207|d\(6),
	cout => \ix40241z55207|nx34154z2\);

-- Location: LCCOMB_X65_Y54_N26
\ix40241z55207|ix87_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55207|d\(7) = (nx40241z162 & (\ix40241z55207|nx34154z2\ $ (GND))) # (!nx40241z162 & (!\ix40241z55207|nx34154z2\ & VCC))
-- \ix40241z55207|nx50485z2\ = CARRY((nx40241z162 & !\ix40241z55207|nx34154z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z162,
	datad => VCC,
	cin => \ix40241z55207|nx34154z2\,
	combout => \ix40241z55207|d\(7),
	cout => \ix40241z55207|nx50485z2\);

-- Location: LCCOMB_X65_Y54_N28
\ix40241z55207|ix91_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55207|d\(8) = (nx40241z161 & (!\ix40241z55207|nx50485z2\)) # (!nx40241z161 & ((\ix40241z55207|nx50485z2\) # (GND)))
-- \ix40241z55207|nx46199z2\ = CARRY((!\ix40241z55207|nx50485z2\) # (!nx40241z161))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z161,
	datad => VCC,
	cin => \ix40241z55207|nx50485z2\,
	combout => \ix40241z55207|d\(8),
	cout => \ix40241z55207|nx46199z2\);

-- Location: LCCOMB_X65_Y54_N30
\ix40241z55207|ix95_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55207|d\(9) = (nx40241z160 & (\ix40241z55207|nx46199z2\ $ (GND))) # (!nx40241z160 & (!\ix40241z55207|nx46199z2\ & VCC))
-- \ix40241z55207|nx53725z2\ = CARRY((nx40241z160 & !\ix40241z55207|nx46199z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z160,
	datad => VCC,
	cin => \ix40241z55207|nx46199z2\,
	combout => \ix40241z55207|d\(9),
	cout => \ix40241z55207|nx53725z2\);

-- Location: LCCOMB_X65_Y53_N0
\ix40241z55207|ix99_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55207|d\(10) = (nx40241z159 & (!\ix40241z55207|nx53725z2\)) # (!nx40241z159 & ((\ix40241z55207|nx53725z2\) # (GND)))
-- \ix40241z55207|nx10769z2\ = CARRY((!\ix40241z55207|nx53725z2\) # (!nx40241z159))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z159,
	datad => VCC,
	cin => \ix40241z55207|nx53725z2\,
	combout => \ix40241z55207|d\(10),
	cout => \ix40241z55207|nx10769z2\);

-- Location: LCCOMB_X65_Y53_N2
\ix40241z55207|ix103_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55207|d\(11) = (nx40241z158 & (\ix40241z55207|nx10769z2\ $ (GND))) # (!nx40241z158 & (!\ix40241z55207|nx10769z2\ & VCC))
-- \ix40241z55207|nx41917z2\ = CARRY((nx40241z158 & !\ix40241z55207|nx10769z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z158,
	datad => VCC,
	cin => \ix40241z55207|nx10769z2\,
	combout => \ix40241z55207|d\(11),
	cout => \ix40241z55207|nx41917z2\);

-- Location: LCCOMB_X65_Y53_N4
\ix40241z55207|ix107_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55207|d\(12) = (nx40241z157 & (!\ix40241z55207|nx41917z2\)) # (!nx40241z157 & ((\ix40241z55207|nx41917z2\) # (GND)))
-- \ix40241z55207|nx39950z2\ = CARRY((!\ix40241z55207|nx41917z2\) # (!nx40241z157))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z157,
	datad => VCC,
	cin => \ix40241z55207|nx41917z2\,
	combout => \ix40241z55207|d\(12),
	cout => \ix40241z55207|nx39950z2\);

-- Location: LCCOMB_X65_Y53_N6
\ix40241z55207|ix111_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55207|d\(13) = (nx40241z156 & (\ix40241z55207|nx39950z2\ $ (GND))) # (!nx40241z156 & (!\ix40241z55207|nx39950z2\ & VCC))
-- \ix40241z55207|nx8802z2\ = CARRY((nx40241z156 & !\ix40241z55207|nx39950z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z156,
	datad => VCC,
	cin => \ix40241z55207|nx39950z2\,
	combout => \ix40241z55207|d\(13),
	cout => \ix40241z55207|nx8802z2\);

-- Location: LCCOMB_X65_Y53_N8
\ix40241z55207|ix115_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55207|d\(14) = (nx40241z155 & (!\ix40241z55207|nx8802z2\)) # (!nx40241z155 & ((\ix40241z55207|nx8802z2\) # (GND)))
-- \ix40241z55207|nx22346z2\ = CARRY((!\ix40241z55207|nx8802z2\) # (!nx40241z155))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z155,
	datad => VCC,
	cin => \ix40241z55207|nx8802z2\,
	combout => \ix40241z55207|d\(14),
	cout => \ix40241z55207|nx22346z2\);

-- Location: LCCOMB_X65_Y53_N10
\ix40241z55207|ix119_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55207|d\(15) = (nx40241z154 & (\ix40241z55207|nx22346z2\ $ (GND))) # (!nx40241z154 & (!\ix40241z55207|nx22346z2\ & VCC))
-- \ix40241z55207|nx59521z2\ = CARRY((nx40241z154 & !\ix40241z55207|nx22346z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z154,
	datad => VCC,
	cin => \ix40241z55207|nx22346z2\,
	combout => \ix40241z55207|d\(15),
	cout => \ix40241z55207|nx59521z2\);

-- Location: LCCOMB_X65_Y53_N12
\ix40241z55207|ix123_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55207|d\(16) = (nx40241z153 & (!\ix40241z55207|nx59521z2\)) # (!nx40241z153 & ((\ix40241z55207|nx59521z2\) # (GND)))
-- \ix40241z55207|nx28373z2\ = CARRY((!\ix40241z55207|nx59521z2\) # (!nx40241z153))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z153,
	datad => VCC,
	cin => \ix40241z55207|nx59521z2\,
	combout => \ix40241z55207|d\(16),
	cout => \ix40241z55207|nx28373z2\);

-- Location: LCCOMB_X65_Y53_N14
\ix40241z55207|ix127_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55207|d\(17) = (nx40241z152 & (\ix40241z55207|nx28373z2\ $ (GND))) # (!nx40241z152 & (!\ix40241z55207|nx28373z2\ & VCC))
-- \ix40241z55207|nx20832z2\ = CARRY((nx40241z152 & !\ix40241z55207|nx28373z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z152,
	datad => VCC,
	cin => \ix40241z55207|nx28373z2\,
	combout => \ix40241z55207|d\(17),
	cout => \ix40241z55207|nx20832z2\);

-- Location: LCCOMB_X65_Y53_N16
\ix40241z55207|ix131_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55207|d\(18) = (nx40241z151 & (!\ix40241z55207|nx20832z2\)) # (!nx40241z151 & ((\ix40241z55207|nx20832z2\) # (GND)))
-- \ix40241z55207|nx51980z2\ = CARRY((!\ix40241z55207|nx20832z2\) # (!nx40241z151))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z151,
	datad => VCC,
	cin => \ix40241z55207|nx20832z2\,
	combout => \ix40241z55207|d\(18),
	cout => \ix40241z55207|nx51980z2\);

-- Location: LCCOMB_X65_Y53_N18
\ix40241z55207|ix135_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55207|d\(19) = (nx40241z150 & (\ix40241z55207|nx51980z2\ $ (GND))) # (!nx40241z150 & (!\ix40241z55207|nx51980z2\ & VCC))
-- \ix40241z55207|nx47944z2\ = CARRY((nx40241z150 & !\ix40241z55207|nx51980z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z150,
	datad => VCC,
	cin => \ix40241z55207|nx51980z2\,
	combout => \ix40241z55207|d\(19),
	cout => \ix40241z55207|nx47944z2\);

-- Location: LCCOMB_X65_Y53_N20
\ix40241z55207|ix139_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55207|d\(20) = (nx40241z149 & (!\ix40241z55207|nx47944z2\)) # (!nx40241z149 & ((\ix40241z55207|nx47944z2\) # (GND)))
-- \ix40241z55207|nx14313z3\ = CARRY((!\ix40241z55207|nx47944z2\) # (!nx40241z149))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z149,
	datad => VCC,
	cin => \ix40241z55207|nx47944z2\,
	combout => \ix40241z55207|d\(20),
	cout => \ix40241z55207|nx14313z3\);

-- Location: LCCOMB_X65_Y53_N22
\ix40241z55207|ix141_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55207|d\(21) = nx40241z148 $ (!\ix40241z55207|nx14313z3\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010110100101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z148,
	cin => \ix40241z55207|nx14313z3\,
	combout => \ix40241z55207|d\(21));

-- Location: LCCOMB_X62_Y54_N10
\ix40241z55205|ix78_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55205|d\(0) = (\ix40241z44271|d\(0) & (\ix40241z55207|d\(0) $ (VCC))) # (!\ix40241z44271|d\(0) & (\ix40241z55207|d\(0) & VCC))
-- \ix40241z55205|nx57983z3\ = CARRY((\ix40241z44271|d\(0) & \ix40241z55207|d\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z44271|d\(0),
	datab => \ix40241z55207|d\(0),
	datad => VCC,
	combout => \ix40241z55205|d\(0),
	cout => \ix40241z55205|nx57983z3\);

-- Location: LCCOMB_X62_Y54_N12
\ix40241z55205|ix82_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55205|d\(1) = (\ix40241z44271|d\(1) & ((\ix40241z55207|d\(1) & (\ix40241z55205|nx57983z3\ & VCC)) # (!\ix40241z55207|d\(1) & (!\ix40241z55205|nx57983z3\)))) # (!\ix40241z44271|d\(1) & ((\ix40241z55207|d\(1) & (!\ix40241z55205|nx57983z3\)) # 
-- (!\ix40241z55207|d\(1) & ((\ix40241z55205|nx57983z3\) # (GND)))))
-- \ix40241z55205|nx41941z3\ = CARRY((\ix40241z44271|d\(1) & (!\ix40241z55207|d\(1) & !\ix40241z55205|nx57983z3\)) # (!\ix40241z44271|d\(1) & ((!\ix40241z55205|nx57983z3\) # (!\ix40241z55207|d\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z44271|d\(1),
	datab => \ix40241z55207|d\(1),
	datad => VCC,
	cin => \ix40241z55205|nx57983z3\,
	combout => \ix40241z55205|d\(1),
	cout => \ix40241z55205|nx41941z3\);

-- Location: LCCOMB_X62_Y54_N14
\ix40241z55205|ix86_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55205|d\(2) = ((\ix40241z44271|d\(2) $ (\ix40241z55207|d\(2) $ (!\ix40241z55205|nx41941z3\)))) # (GND)
-- \ix40241z55205|nx58272z3\ = CARRY((\ix40241z44271|d\(2) & ((\ix40241z55207|d\(2)) # (!\ix40241z55205|nx41941z3\))) # (!\ix40241z44271|d\(2) & (\ix40241z55207|d\(2) & !\ix40241z55205|nx41941z3\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z44271|d\(2),
	datab => \ix40241z55207|d\(2),
	datad => VCC,
	cin => \ix40241z55205|nx41941z3\,
	combout => \ix40241z55205|d\(2),
	cout => \ix40241z55205|nx58272z3\);

-- Location: LCCOMB_X62_Y54_N16
\ix40241z55205|ix90_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55205|d\(3) = (\ix40241z55207|d\(3) & ((\ix40241z44271|d\(3) & (\ix40241z55205|nx58272z3\ & VCC)) # (!\ix40241z44271|d\(3) & (!\ix40241z55205|nx58272z3\)))) # (!\ix40241z55207|d\(3) & ((\ix40241z44271|d\(3) & (!\ix40241z55205|nx58272z3\)) # 
-- (!\ix40241z44271|d\(3) & ((\ix40241z55205|nx58272z3\) # (GND)))))
-- \ix40241z55205|nx38412z3\ = CARRY((\ix40241z55207|d\(3) & (!\ix40241z44271|d\(3) & !\ix40241z55205|nx58272z3\)) # (!\ix40241z55207|d\(3) & ((!\ix40241z55205|nx58272z3\) # (!\ix40241z44271|d\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z55207|d\(3),
	datab => \ix40241z44271|d\(3),
	datad => VCC,
	cin => \ix40241z55205|nx58272z3\,
	combout => \ix40241z55205|d\(3),
	cout => \ix40241z55205|nx38412z3\);

-- Location: LCCOMB_X62_Y54_N18
\ix40241z55205|ix94_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55205|d\(4) = ((\ix40241z55207|d\(4) $ (\ix40241z44271|d\(4) $ (!\ix40241z55205|nx38412z3\)))) # (GND)
-- \ix40241z55205|nx61512z3\ = CARRY((\ix40241z55207|d\(4) & ((\ix40241z44271|d\(4)) # (!\ix40241z55205|nx38412z3\))) # (!\ix40241z55207|d\(4) & (\ix40241z44271|d\(4) & !\ix40241z55205|nx38412z3\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z55207|d\(4),
	datab => \ix40241z44271|d\(4),
	datad => VCC,
	cin => \ix40241z55205|nx38412z3\,
	combout => \ix40241z55205|d\(4),
	cout => \ix40241z55205|nx61512z3\);

-- Location: LCCOMB_X62_Y54_N20
\ix40241z55205|ix98_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55205|d\(5) = (\ix40241z55207|d\(5) & ((\ix40241z44271|d\(5) & (\ix40241z55205|nx61512z3\ & VCC)) # (!\ix40241z44271|d\(5) & (!\ix40241z55205|nx61512z3\)))) # (!\ix40241z55207|d\(5) & ((\ix40241z44271|d\(5) & (!\ix40241z55205|nx61512z3\)) # 
-- (!\ix40241z44271|d\(5) & ((\ix40241z55205|nx61512z3\) # (GND)))))
-- \ix40241z55205|nx62554z3\ = CARRY((\ix40241z55207|d\(5) & (!\ix40241z44271|d\(5) & !\ix40241z55205|nx61512z3\)) # (!\ix40241z55207|d\(5) & ((!\ix40241z55205|nx61512z3\) # (!\ix40241z44271|d\(5)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z55207|d\(5),
	datab => \ix40241z44271|d\(5),
	datad => VCC,
	cin => \ix40241z55205|nx61512z3\,
	combout => \ix40241z55205|d\(5),
	cout => \ix40241z55205|nx62554z3\);

-- Location: LCCOMB_X62_Y54_N22
\ix40241z55205|ix102_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55205|d\(6) = ((\ix40241z55207|d\(6) $ (\ix40241z44271|d\(6) $ (!\ix40241z55205|nx62554z3\)))) # (GND)
-- \ix40241z55205|nx34130z3\ = CARRY((\ix40241z55207|d\(6) & ((\ix40241z44271|d\(6)) # (!\ix40241z55205|nx62554z3\))) # (!\ix40241z55207|d\(6) & (\ix40241z44271|d\(6) & !\ix40241z55205|nx62554z3\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z55207|d\(6),
	datab => \ix40241z44271|d\(6),
	datad => VCC,
	cin => \ix40241z55205|nx62554z3\,
	combout => \ix40241z55205|d\(6),
	cout => \ix40241z55205|nx34130z3\);

-- Location: LCCOMB_X62_Y54_N24
\ix40241z55205|ix106_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55205|d\(7) = (\ix40241z55207|d\(7) & ((\ix40241z44271|d\(7) & (\ix40241z55205|nx34130z3\ & VCC)) # (!\ix40241z44271|d\(7) & (!\ix40241z55205|nx34130z3\)))) # (!\ix40241z55207|d\(7) & ((\ix40241z44271|d\(7) & (!\ix40241z55205|nx34130z3\)) # 
-- (!\ix40241z44271|d\(7) & ((\ix40241z55205|nx34130z3\) # (GND)))))
-- \ix40241z55205|nx47737z3\ = CARRY((\ix40241z55207|d\(7) & (!\ix40241z44271|d\(7) & !\ix40241z55205|nx34130z3\)) # (!\ix40241z55207|d\(7) & ((!\ix40241z55205|nx34130z3\) # (!\ix40241z44271|d\(7)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z55207|d\(7),
	datab => \ix40241z44271|d\(7),
	datad => VCC,
	cin => \ix40241z55205|nx34130z3\,
	combout => \ix40241z55205|d\(7),
	cout => \ix40241z55205|nx47737z3\);

-- Location: LCCOMB_X62_Y54_N26
\ix40241z55205|ix110_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55205|d\(8) = ((\ix40241z55207|d\(8) $ (\ix40241z44271|d\(8) $ (!\ix40241z55205|nx47737z3\)))) # (GND)
-- \ix40241z55205|nx16589z3\ = CARRY((\ix40241z55207|d\(8) & ((\ix40241z44271|d\(8)) # (!\ix40241z55205|nx47737z3\))) # (!\ix40241z55207|d\(8) & (\ix40241z44271|d\(8) & !\ix40241z55205|nx47737z3\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z55207|d\(8),
	datab => \ix40241z44271|d\(8),
	datad => VCC,
	cin => \ix40241z55205|nx47737z3\,
	combout => \ix40241z55205|d\(8),
	cout => \ix40241z55205|nx16589z3\);

-- Location: LCCOMB_X62_Y54_N28
\ix40241z55205|ix114_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55205|d\(9) = (\ix40241z55207|d\(9) & ((\ix40241z44271|d\(9) & (\ix40241z55205|nx16589z3\ & VCC)) # (!\ix40241z44271|d\(9) & (!\ix40241z55205|nx16589z3\)))) # (!\ix40241z55207|d\(9) & ((\ix40241z44271|d\(9) & (!\ix40241z55205|nx16589z3\)) # 
-- (!\ix40241z44271|d\(9) & ((\ix40241z55205|nx16589z3\) # (GND)))))
-- \ix40241z55205|nx14559z3\ = CARRY((\ix40241z55207|d\(9) & (!\ix40241z44271|d\(9) & !\ix40241z55205|nx16589z3\)) # (!\ix40241z55207|d\(9) & ((!\ix40241z55205|nx16589z3\) # (!\ix40241z44271|d\(9)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z55207|d\(9),
	datab => \ix40241z44271|d\(9),
	datad => VCC,
	cin => \ix40241z55205|nx16589z3\,
	combout => \ix40241z55205|d\(9),
	cout => \ix40241z55205|nx14559z3\);

-- Location: LCCOMB_X62_Y54_N30
\ix40241z55205|ix118_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55205|d\(10) = ((\ix40241z55207|d\(10) $ (\ix40241z44271|d\(10) $ (!\ix40241z55205|nx14559z3\)))) # (GND)
-- \ix40241z55205|nx63764z3\ = CARRY((\ix40241z55207|d\(10) & ((\ix40241z44271|d\(10)) # (!\ix40241z55205|nx14559z3\))) # (!\ix40241z55207|d\(10) & (\ix40241z44271|d\(10) & !\ix40241z55205|nx14559z3\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z55207|d\(10),
	datab => \ix40241z44271|d\(10),
	datad => VCC,
	cin => \ix40241z55205|nx14559z3\,
	combout => \ix40241z55205|d\(10),
	cout => \ix40241z55205|nx63764z3\);

-- Location: LCCOMB_X62_Y53_N0
\ix40241z55205|ix122_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55205|d\(11) = (\ix40241z44271|d\(11) & ((\ix40241z55207|d\(11) & (\ix40241z55205|nx63764z3\ & VCC)) # (!\ix40241z55207|d\(11) & (!\ix40241z55205|nx63764z3\)))) # (!\ix40241z44271|d\(11) & ((\ix40241z55207|d\(11) & (!\ix40241z55205|nx63764z3\)) # 
-- (!\ix40241z55207|d\(11) & ((\ix40241z55205|nx63764z3\) # (GND)))))
-- \ix40241z55205|nx36160z3\ = CARRY((\ix40241z44271|d\(11) & (!\ix40241z55207|d\(11) & !\ix40241z55205|nx63764z3\)) # (!\ix40241z44271|d\(11) & ((!\ix40241z55205|nx63764z3\) # (!\ix40241z55207|d\(11)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z44271|d\(11),
	datab => \ix40241z55207|d\(11),
	datad => VCC,
	cin => \ix40241z55205|nx63764z3\,
	combout => \ix40241z55205|d\(11),
	cout => \ix40241z55205|nx36160z3\);

-- Location: LCCOMB_X62_Y53_N2
\ix40241z55205|ix126_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55205|d\(12) = ((\ix40241z44271|d\(12) $ (\ix40241z55207|d\(12) $ (!\ix40241z55205|nx36160z3\)))) # (GND)
-- \ix40241z55205|nx13045z3\ = CARRY((\ix40241z44271|d\(12) & ((\ix40241z55207|d\(12)) # (!\ix40241z55205|nx36160z3\))) # (!\ix40241z44271|d\(12) & (\ix40241z55207|d\(12) & !\ix40241z55205|nx36160z3\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z44271|d\(12),
	datab => \ix40241z55207|d\(12),
	datad => VCC,
	cin => \ix40241z55205|nx36160z3\,
	combout => \ix40241z55205|d\(12),
	cout => \ix40241z55205|nx13045z3\);

-- Location: LCCOMB_X62_Y53_N4
\ix40241z55205|ix130_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55205|d\(13) = (\ix40241z55207|d\(13) & ((\ix40241z44271|d\(13) & (\ix40241z55205|nx13045z3\ & VCC)) # (!\ix40241z44271|d\(13) & (!\ix40241z55205|nx13045z3\)))) # (!\ix40241z55207|d\(13) & ((\ix40241z44271|d\(13) & (!\ix40241z55205|nx13045z3\)) # 
-- (!\ix40241z44271|d\(13) & ((\ix40241z55205|nx13045z3\) # (GND)))))
-- \ix40241z55205|nx44193z3\ = CARRY((\ix40241z55207|d\(13) & (!\ix40241z44271|d\(13) & !\ix40241z55205|nx13045z3\)) # (!\ix40241z55207|d\(13) & ((!\ix40241z55205|nx13045z3\) # (!\ix40241z44271|d\(13)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z55207|d\(13),
	datab => \ix40241z44271|d\(13),
	datad => VCC,
	cin => \ix40241z55205|nx13045z3\,
	combout => \ix40241z55205|d\(13),
	cout => \ix40241z55205|nx44193z3\);

-- Location: LCCOMB_X62_Y53_N6
\ix40241z55205|ix134_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55205|d\(14) = ((\ix40241z44271|d\(14) $ (\ix40241z55207|d\(14) $ (!\ix40241z55205|nx44193z3\)))) # (GND)
-- \ix40241z55205|nx55731z3\ = CARRY((\ix40241z44271|d\(14) & ((\ix40241z55207|d\(14)) # (!\ix40241z55205|nx44193z3\))) # (!\ix40241z44271|d\(14) & (\ix40241z55207|d\(14) & !\ix40241z55205|nx44193z3\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z44271|d\(14),
	datab => \ix40241z55207|d\(14),
	datad => VCC,
	cin => \ix40241z55205|nx44193z3\,
	combout => \ix40241z55205|d\(14),
	cout => \ix40241z55205|nx55731z3\);

-- Location: LCCOMB_X62_Y53_N8
\ix40241z55205|ix138_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55205|d\(15) = (\ix40241z55207|d\(15) & ((\ix40241z44271|d\(15) & (\ix40241z55205|nx55731z3\ & VCC)) # (!\ix40241z44271|d\(15) & (!\ix40241z55205|nx55731z3\)))) # (!\ix40241z55207|d\(15) & ((\ix40241z44271|d\(15) & (!\ix40241z55205|nx55731z3\)) # 
-- (!\ix40241z44271|d\(15) & ((\ix40241z55205|nx55731z3\) # (GND)))))
-- \ix40241z55205|nx59010z3\ = CARRY((\ix40241z55207|d\(15) & (!\ix40241z44271|d\(15) & !\ix40241z55205|nx55731z3\)) # (!\ix40241z55207|d\(15) & ((!\ix40241z55205|nx55731z3\) # (!\ix40241z44271|d\(15)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z55207|d\(15),
	datab => \ix40241z44271|d\(15),
	datad => VCC,
	cin => \ix40241z55205|nx55731z3\,
	combout => \ix40241z55205|d\(15),
	cout => \ix40241z55205|nx59010z3\);

-- Location: LCCOMB_X62_Y53_N10
\ix40241z55205|ix142_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55205|d\(16) = ((\ix40241z44271|d\(16) $ (\ix40241z55207|d\(16) $ (!\ix40241z55205|nx59010z3\)))) # (GND)
-- \ix40241z55205|nx24622z3\ = CARRY((\ix40241z44271|d\(16) & ((\ix40241z55207|d\(16)) # (!\ix40241z55205|nx59010z3\))) # (!\ix40241z44271|d\(16) & (\ix40241z55207|d\(16) & !\ix40241z55205|nx59010z3\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z44271|d\(16),
	datab => \ix40241z55207|d\(16),
	datad => VCC,
	cin => \ix40241z55205|nx59010z3\,
	combout => \ix40241z55205|d\(16),
	cout => \ix40241z55205|nx24622z3\);

-- Location: LCCOMB_X62_Y53_N12
\ix40241z55205|ix146_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55205|d\(17) = (\ix40241z44271|d\(17) & ((\ix40241z55207|d\(17) & (\ix40241z55205|nx24622z3\ & VCC)) # (!\ix40241z55207|d\(17) & (!\ix40241z55205|nx24622z3\)))) # (!\ix40241z44271|d\(17) & ((\ix40241z55207|d\(17) & (!\ix40241z55205|nx24622z3\)) # 
-- (!\ix40241z55207|d\(17) & ((\ix40241z55205|nx24622z3\) # (GND)))))
-- \ix40241z55205|nx57245z3\ = CARRY((\ix40241z44271|d\(17) & (!\ix40241z55207|d\(17) & !\ix40241z55205|nx24622z3\)) # (!\ix40241z44271|d\(17) & ((!\ix40241z55205|nx24622z3\) # (!\ix40241z55207|d\(17)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z44271|d\(17),
	datab => \ix40241z55207|d\(17),
	datad => VCC,
	cin => \ix40241z55205|nx24622z3\,
	combout => \ix40241z55205|d\(17),
	cout => \ix40241z55205|nx57245z3\);

-- Location: LCCOMB_X62_Y53_N14
\ix40241z55205|ix150_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55205|d\(18) = ((\ix40241z44271|d\(18) $ (\ix40241z55207|d\(18) $ (!\ix40241z55205|nx57245z3\)))) # (GND)
-- \ix40241z55205|nx26097z3\ = CARRY((\ix40241z44271|d\(18) & ((\ix40241z55207|d\(18)) # (!\ix40241z55205|nx57245z3\))) # (!\ix40241z44271|d\(18) & (\ix40241z55207|d\(18) & !\ix40241z55205|nx57245z3\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z44271|d\(18),
	datab => \ix40241z55207|d\(18),
	datad => VCC,
	cin => \ix40241z55205|nx57245z3\,
	combout => \ix40241z55205|d\(18),
	cout => \ix40241z55205|nx26097z3\);

-- Location: LCCOMB_X62_Y53_N16
\ix40241z55205|ix154_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55205|d\(19) = (\ix40241z55207|d\(19) & ((\ix40241z44271|d\(19) & (\ix40241z55205|nx26097z3\ & VCC)) # (!\ix40241z44271|d\(19) & (!\ix40241z55205|nx26097z3\)))) # (!\ix40241z55207|d\(19) & ((\ix40241z44271|d\(19) & (!\ix40241z55205|nx26097z3\)) # 
-- (!\ix40241z44271|d\(19) & ((\ix40241z55205|nx26097z3\) # (GND)))))
-- \ix40241z55205|nx5051z3\ = CARRY((\ix40241z55207|d\(19) & (!\ix40241z44271|d\(19) & !\ix40241z55205|nx26097z3\)) # (!\ix40241z55207|d\(19) & ((!\ix40241z55205|nx26097z3\) # (!\ix40241z44271|d\(19)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z55207|d\(19),
	datab => \ix40241z44271|d\(19),
	datad => VCC,
	cin => \ix40241z55205|nx26097z3\,
	combout => \ix40241z55205|d\(19),
	cout => \ix40241z55205|nx5051z3\);

-- Location: LCCOMB_X62_Y53_N18
\ix40241z55205|ix158_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55205|d\(20) = ((\ix40241z55207|d\(20) $ (\ix40241z44271|d\(20) $ (!\ix40241z55205|nx5051z3\)))) # (GND)
-- \ix40241z55205|nx38682z4\ = CARRY((\ix40241z55207|d\(20) & ((\ix40241z44271|d\(20)) # (!\ix40241z55205|nx5051z3\))) # (!\ix40241z55207|d\(20) & (\ix40241z44271|d\(20) & !\ix40241z55205|nx5051z3\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z55207|d\(20),
	datab => \ix40241z44271|d\(20),
	datad => VCC,
	cin => \ix40241z55205|nx5051z3\,
	combout => \ix40241z55205|d\(20),
	cout => \ix40241z55205|nx38682z4\);

-- Location: LCCOMB_X62_Y53_N20
\ix40241z55205|ix160_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55205|d\(21) = \ix40241z44271|cout\ $ (\ix40241z55205|nx38682z4\ $ (\ix40241z55207|d\(21)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100111100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \ix40241z44271|cout\,
	datad => \ix40241z55207|d\(21),
	cin => \ix40241z55205|nx38682z4\,
	combout => \ix40241z55205|d\(21));

-- Location: LCCOMB_X67_Y53_N8
ix40241z49448 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z475 = (nx40241z1 & (\ix40241z36007|d\(26) $ ((\ix40241z36007|cout\)))) # (!nx40241z1 & (((!nx40241z68))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110000001101111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z36007|d\(26),
	datab => \ix40241z36007|cout\,
	datac => nx40241z1,
	datad => nx40241z68,
	combout => nx40241z475);

-- Location: LCCOMB_X67_Y56_N18
\ix40241z49449~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z49449~1_cout\ = CARRY(nx40241z1)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx40241z1,
	datad => VCC,
	cout => \ix40241z49449~1_cout\);

-- Location: LCCOMB_X67_Y56_N20
ix40241z49449 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z507 = (nx12563z1 & (((!\ix40241z49449~1_cout\)) # (!\ix40241z36007|cout\))) # (!nx12563z1 & (((\ix40241z36007|cout\ & \ix40241z49449~1_cout\)) # (GND)))
-- nx40241z476 = CARRY(((!\ix40241z49449~1_cout\) # (!\ix40241z36007|cout\)) # (!nx12563z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110101001111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx12563z1,
	datab => \ix40241z36007|cout\,
	datad => VCC,
	cin => \ix40241z49449~1_cout\,
	combout => nx40241z507,
	cout => nx40241z476);

-- Location: LCCOMB_X67_Y56_N22
ix40241z49447 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z504 = ((nx12563z1 $ (nx40241z475 $ (!nx40241z476)))) # (GND)
-- nx40241z474 = CARRY((nx12563z1 & ((nx40241z475) # (!nx40241z476))) # (!nx12563z1 & (nx40241z475 & !nx40241z476)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx12563z1,
	datab => nx40241z475,
	datad => VCC,
	cin => nx40241z476,
	combout => nx40241z504,
	cout => nx40241z474);

-- Location: LCCOMB_X70_Y57_N18
ix40241z49462 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z492 = (nx40241z1 & ((\ix40241z36007|d\(1)))) # (!nx40241z1 & (!nx40241z143))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110001010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z143,
	datab => \ix40241z36007|d\(1),
	datad => nx40241z1,
	combout => nx40241z492);

-- Location: LCCOMB_X65_Y54_N8
ix40241z49457 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z485 = nx40241z169 $ (((nx40241z1 & (\ix40241z36007|d\(6))) # (!nx40241z1 & ((!nx40241z128)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110101001100101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z169,
	datab => \ix40241z36007|d\(6),
	datac => nx40241z1,
	datad => nx40241z128,
	combout => nx40241z485);

-- Location: LCCOMB_X66_Y56_N16
ix40241z49458 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z499 = (nx40241z66 & (nx40241z169 $ (VCC))) # (!nx40241z66 & (nx40241z169 & VCC))
-- nx40241z486 = CARRY((nx40241z66 & nx40241z169))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z66,
	datab => nx40241z169,
	datad => VCC,
	combout => nx40241z499,
	cout => nx40241z486);

-- Location: LCCOMB_X66_Y56_N18
ix40241z49456 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z494 = (nx40241z66 & ((nx40241z485 & (nx40241z486 & VCC)) # (!nx40241z485 & (!nx40241z486)))) # (!nx40241z66 & ((nx40241z485 & (!nx40241z486)) # (!nx40241z485 & ((nx40241z486) # (GND)))))
-- nx40241z484 = CARRY((nx40241z66 & (!nx40241z485 & !nx40241z486)) # (!nx40241z66 & ((!nx40241z486) # (!nx40241z485))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z66,
	datab => nx40241z485,
	datad => VCC,
	cin => nx40241z486,
	combout => nx40241z494,
	cout => nx40241z484);

-- Location: LCCOMB_X70_Y57_N28
ix40241z49465 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z498 = (ADC_channel_in_int & ((!rtlc1n0_1n1s5(0)))) # (!ADC_channel_in_int & (!rtlc1n0_1n1s3(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => rtlc1n0_1n1s3(0),
	datac => rtlc1n0_1n1s5(0),
	datad => ADC_channel_in_int,
	combout => nx40241z498);

-- Location: LCCOMB_X69_Y57_N0
ix40241z49464 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z496 = (nx40241z1 & (\ix40241z36007|d\(0))) # (!nx40241z1 & ((!nx40241z498)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx40241z1,
	datac => \ix40241z36007|d\(0),
	datad => nx40241z498,
	combout => nx40241z496);

-- Location: LCCOMB_X66_Y56_N2
ix40241z49463 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z508 = (nx40241z496 & (nx40241z499 $ (VCC))) # (!nx40241z496 & (nx40241z499 & VCC))
-- nx40241z495 = CARRY((nx40241z496 & nx40241z499))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z496,
	datab => nx40241z499,
	datad => VCC,
	combout => nx40241z508,
	cout => nx40241z495);

-- Location: LCCOMB_X66_Y56_N4
ix40241z49461 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z505 = (nx40241z492 & ((nx40241z494 & (nx40241z495 & VCC)) # (!nx40241z494 & (!nx40241z495)))) # (!nx40241z492 & ((nx40241z494 & (!nx40241z495)) # (!nx40241z494 & ((nx40241z495) # (GND)))))
-- nx40241z491 = CARRY((nx40241z492 & (!nx40241z494 & !nx40241z495)) # (!nx40241z492 & ((!nx40241z495) # (!nx40241z494))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z492,
	datab => nx40241z494,
	datad => VCC,
	cin => nx40241z495,
	combout => nx40241z505,
	cout => nx40241z491);

-- Location: LCCOMB_X67_Y56_N0
ix40241z49468 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z563 = (nx40241z508 & (nx40241z507 $ (VCC))) # (!nx40241z508 & (nx40241z507 & VCC))
-- nx40241z506 = CARRY((nx40241z508 & nx40241z507))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z508,
	datab => nx40241z507,
	datad => VCC,
	combout => nx40241z563,
	cout => nx40241z506);

-- Location: LCCOMB_X67_Y56_N2
ix40241z49467 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z560 = (nx40241z504 & ((nx40241z505 & (nx40241z506 & VCC)) # (!nx40241z505 & (!nx40241z506)))) # (!nx40241z504 & ((nx40241z505 & (!nx40241z506)) # (!nx40241z505 & ((nx40241z506) # (GND)))))
-- nx40241z503 = CARRY((nx40241z504 & (!nx40241z505 & !nx40241z506)) # (!nx40241z504 & ((!nx40241z506) # (!nx40241z505))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z504,
	datab => nx40241z505,
	datad => VCC,
	cin => nx40241z506,
	combout => nx40241z560,
	cout => nx40241z503);

-- Location: LCCOMB_X61_Y55_N0
ix40241z49489 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z540 = (nx40241z275 & (nx40241z278 $ (VCC))) # (!nx40241z275 & (nx40241z278 & VCC))
-- nx40241z534 = CARRY((nx40241z275 & nx40241z278))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z275,
	datab => nx40241z278,
	datad => VCC,
	combout => nx40241z540,
	cout => nx40241z534);

-- Location: LCCOMB_X61_Y55_N2
ix40241z49488 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z538 = (nx40241z278 & (!nx40241z534)) # (!nx40241z278 & ((nx40241z534) # (GND)))
-- nx40241z533 = CARRY((!nx40241z534) # (!nx40241z278))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z278,
	datad => VCC,
	cin => nx40241z534,
	combout => nx40241z538,
	cout => nx40241z533);

-- Location: LCCOMB_X61_Y55_N16
ix40241z49492 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z546 = (nx40241z284 & (nx40241z540 $ (VCC))) # (!nx40241z284 & (nx40241z540 & VCC))
-- nx40241z539 = CARRY((nx40241z284 & nx40241z540))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z284,
	datab => nx40241z540,
	datad => VCC,
	combout => nx40241z546,
	cout => nx40241z539);

-- Location: LCCOMB_X61_Y55_N18
ix40241z49491 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z544 = (nx40241z312 & ((nx40241z538 & (nx40241z539 & VCC)) # (!nx40241z538 & (!nx40241z539)))) # (!nx40241z312 & ((nx40241z538 & (!nx40241z539)) # (!nx40241z538 & ((nx40241z539) # (GND)))))
-- nx40241z537 = CARRY((nx40241z312 & (!nx40241z538 & !nx40241z539)) # (!nx40241z312 & ((!nx40241z539) # (!nx40241z538))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z312,
	datab => nx40241z538,
	datad => VCC,
	cin => nx40241z539,
	combout => nx40241z544,
	cout => nx40241z537);

-- Location: LCCOMB_X60_Y55_N18
ix40241z49495 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z555 = (nx40241z338 & (nx40241z546 $ (VCC))) # (!nx40241z338 & (nx40241z546 & VCC))
-- nx40241z545 = CARRY((nx40241z338 & nx40241z546))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z338,
	datab => nx40241z546,
	datad => VCC,
	combout => nx40241z555,
	cout => nx40241z545);

-- Location: LCCOMB_X60_Y55_N20
ix40241z49494 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z552 = (nx40241z544 & ((nx40241z336 & (nx40241z545 & VCC)) # (!nx40241z336 & (!nx40241z545)))) # (!nx40241z544 & ((nx40241z336 & (!nx40241z545)) # (!nx40241z336 & ((nx40241z545) # (GND)))))
-- nx40241z543 = CARRY((nx40241z544 & (!nx40241z336 & !nx40241z545)) # (!nx40241z544 & ((!nx40241z545) # (!nx40241z336))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z544,
	datab => nx40241z336,
	datad => VCC,
	cin => nx40241z545,
	combout => nx40241z552,
	cout => nx40241z543);

-- Location: LCCOMB_X65_Y55_N16
ix40241z49475 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z524 = (nx40241z236 & (nx40241z232 $ (VCC))) # (!nx40241z236 & (nx40241z232 & VCC))
-- nx40241z515 = CARRY((nx40241z236 & nx40241z232))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z236,
	datab => nx40241z232,
	datad => VCC,
	combout => nx40241z524,
	cout => nx40241z515);

-- Location: LCCOMB_X63_Y55_N6
ix40241z49479 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z527 = (nx40241z225 & (nx40241z203 $ (VCC))) # (!nx40241z225 & (nx40241z203 & VCC))
-- nx40241z519 = CARRY((nx40241z225 & nx40241z203))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z225,
	datab => nx40241z203,
	datad => VCC,
	combout => nx40241z527,
	cout => nx40241z519);

-- Location: LCCOMB_X63_Y55_N8
ix40241z49478 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z525 = (nx40241z217 & ((nx40241z200 & (nx40241z519 & VCC)) # (!nx40241z200 & (!nx40241z519)))) # (!nx40241z217 & ((nx40241z200 & (!nx40241z519)) # (!nx40241z200 & ((nx40241z519) # (GND)))))
-- nx40241z518 = CARRY((nx40241z217 & (!nx40241z200 & !nx40241z519)) # (!nx40241z217 & ((!nx40241z519) # (!nx40241z200))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z217,
	datab => nx40241z200,
	datad => VCC,
	cin => nx40241z519,
	combout => nx40241z525,
	cout => nx40241z518);

-- Location: LCCOMB_X62_Y55_N2
ix40241z49482 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z554 = (nx40241z527 & (nx40241z236 $ (VCC))) # (!nx40241z527 & (nx40241z236 & VCC))
-- nx40241z526 = CARRY((nx40241z527 & nx40241z236))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z527,
	datab => nx40241z236,
	datad => VCC,
	combout => nx40241z554,
	cout => nx40241z526);

-- Location: LCCOMB_X62_Y55_N4
ix40241z49481 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z551 = (nx40241z524 & ((nx40241z525 & (nx40241z526 & VCC)) # (!nx40241z525 & (!nx40241z526)))) # (!nx40241z524 & ((nx40241z525 & (!nx40241z526)) # (!nx40241z525 & ((nx40241z526) # (GND)))))
-- nx40241z523 = CARRY((nx40241z524 & (!nx40241z525 & !nx40241z526)) # (!nx40241z524 & ((!nx40241z526) # (!nx40241z525))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z524,
	datab => nx40241z525,
	datad => VCC,
	cin => nx40241z526,
	combout => nx40241z551,
	cout => nx40241z523);

-- Location: LCCOMB_X62_Y55_N16
ix40241z49498 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z564 = (nx40241z555 & (nx40241z554 $ (VCC))) # (!nx40241z555 & (nx40241z554 & VCC))
-- nx40241z553 = CARRY((nx40241z555 & nx40241z554))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z555,
	datab => nx40241z554,
	datad => VCC,
	combout => nx40241z564,
	cout => nx40241z553);

-- Location: LCCOMB_X62_Y55_N18
ix40241z49497 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z561 = (nx40241z552 & ((nx40241z551 & (nx40241z553 & VCC)) # (!nx40241z551 & (!nx40241z553)))) # (!nx40241z552 & ((nx40241z551 & (!nx40241z553)) # (!nx40241z551 & ((nx40241z553) # (GND)))))
-- nx40241z550 = CARRY((nx40241z552 & (!nx40241z551 & !nx40241z553)) # (!nx40241z552 & ((!nx40241z553) # (!nx40241z551))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z552,
	datab => nx40241z551,
	datad => VCC,
	cin => nx40241z553,
	combout => nx40241z561,
	cout => nx40241z550);

-- Location: LCCOMB_X63_Y56_N14
ix40241z49501 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z677 = (nx40241z564 & (nx40241z563 $ (VCC))) # (!nx40241z564 & (nx40241z563 & VCC))
-- nx40241z562 = CARRY((nx40241z564 & nx40241z563))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z564,
	datab => nx40241z563,
	datad => VCC,
	combout => nx40241z677,
	cout => nx40241z562);

-- Location: LCCOMB_X63_Y56_N16
ix40241z49500 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z651 = (nx40241z560 & ((nx40241z561 & (nx40241z562 & VCC)) # (!nx40241z561 & (!nx40241z562)))) # (!nx40241z560 & ((nx40241z561 & (!nx40241z562)) # (!nx40241z561 & ((nx40241z562) # (GND)))))
-- nx40241z559 = CARRY((nx40241z560 & (!nx40241z561 & !nx40241z562)) # (!nx40241z560 & ((!nx40241z562) # (!nx40241z561))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z560,
	datab => nx40241z561,
	datad => VCC,
	cin => nx40241z562,
	combout => nx40241z651,
	cout => nx40241z559);

-- Location: LCCOMB_X65_Y55_N10
ix40241z49474 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z514 = nx40241z234 $ (((nx40241z1 & (\ix40241z36007|d\(8))) # (!nx40241z1 & ((!nx40241z122)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110110000111001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z1,
	datab => nx40241z234,
	datac => \ix40241z36007|d\(8),
	datad => nx40241z122,
	combout => nx40241z514);

-- Location: LCCOMB_X65_Y55_N18
ix40241z49473 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z521 = (nx40241z236 & ((nx40241z514 & (nx40241z515 & VCC)) # (!nx40241z514 & (!nx40241z515)))) # (!nx40241z236 & ((nx40241z514 & (!nx40241z515)) # (!nx40241z514 & ((nx40241z515) # (GND)))))
-- nx40241z513 = CARRY((nx40241z236 & (!nx40241z514 & !nx40241z515)) # (!nx40241z236 & ((!nx40241z515) # (!nx40241z514))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z236,
	datab => nx40241z514,
	datad => VCC,
	cin => nx40241z515,
	combout => nx40241z521,
	cout => nx40241z513);

-- Location: LCCOMB_X63_Y55_N10
ix40241z49477 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z522 = (nx40241z209 & (nx40241z518 $ (GND))) # (!nx40241z209 & (!nx40241z518 & VCC))
-- nx40241z517 = CARRY((nx40241z209 & !nx40241z518))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z209,
	datad => VCC,
	cin => nx40241z518,
	combout => nx40241z522,
	cout => nx40241z517);

-- Location: LCCOMB_X62_Y55_N6
ix40241z49480 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z548 = ((nx40241z521 $ (nx40241z522 $ (!nx40241z523)))) # (GND)
-- nx40241z520 = CARRY((nx40241z521 & ((nx40241z522) # (!nx40241z523))) # (!nx40241z521 & (nx40241z522 & !nx40241z523)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z521,
	datab => nx40241z522,
	datad => VCC,
	cin => nx40241z523,
	combout => nx40241z548,
	cout => nx40241z520);

-- Location: LCCOMB_X61_Y55_N4
ix40241z49487 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z536 = (nx40241z275 & (nx40241z533 $ (GND))) # (!nx40241z275 & (!nx40241z533 & VCC))
-- nx40241z532 = CARRY((nx40241z275 & !nx40241z533))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z275,
	datad => VCC,
	cin => nx40241z533,
	combout => nx40241z536,
	cout => nx40241z532);

-- Location: LCCOMB_X61_Y55_N20
ix40241z49490 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z542 = ((nx40241z304 $ (nx40241z536 $ (!nx40241z537)))) # (GND)
-- nx40241z535 = CARRY((nx40241z304 & ((nx40241z536) # (!nx40241z537))) # (!nx40241z304 & (nx40241z536 & !nx40241z537)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z304,
	datab => nx40241z536,
	datad => VCC,
	cin => nx40241z537,
	combout => nx40241z542,
	cout => nx40241z535);

-- Location: LCCOMB_X60_Y55_N22
ix40241z49493 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z549 = ((nx40241z362 $ (nx40241z542 $ (!nx40241z543)))) # (GND)
-- nx40241z541 = CARRY((nx40241z362 & ((nx40241z542) # (!nx40241z543))) # (!nx40241z362 & (nx40241z542 & !nx40241z543)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z362,
	datab => nx40241z542,
	datad => VCC,
	cin => nx40241z543,
	combout => nx40241z549,
	cout => nx40241z541);

-- Location: LCCOMB_X62_Y55_N20
ix40241z49496 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z558 = ((nx40241z548 $ (nx40241z549 $ (!nx40241z550)))) # (GND)
-- nx40241z547 = CARRY((nx40241z548 & ((nx40241z549) # (!nx40241z550))) # (!nx40241z548 & (nx40241z549 & !nx40241z550)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z548,
	datab => nx40241z549,
	datad => VCC,
	cin => nx40241z550,
	combout => nx40241z558,
	cout => nx40241z547);

-- Location: LCCOMB_X67_Y57_N22
ix40241z49460 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z488 = (nx40241z1 & ((\ix40241z36007|d\(2)))) # (!nx40241z1 & (!nx40241z140))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101000111010001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z140,
	datab => nx40241z1,
	datac => \ix40241z36007|d\(2),
	combout => nx40241z488);

-- Location: LCCOMB_X65_Y54_N6
ix40241z49455 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z483 = (!nx40241z169 & ((nx40241z1 & (\ix40241z36007|d\(6))) # (!nx40241z1 & ((!nx40241z128)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000001000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z169,
	datab => \ix40241z36007|d\(6),
	datac => nx40241z1,
	datad => nx40241z128,
	combout => nx40241z483);

-- Location: LCCOMB_X66_Y56_N20
ix40241z49454 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z490 = ((nx40241z66 $ (nx40241z483 $ (!nx40241z484)))) # (GND)
-- nx40241z482 = CARRY((nx40241z66 & ((nx40241z483) # (!nx40241z484))) # (!nx40241z66 & (nx40241z483 & !nx40241z484)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z66,
	datab => nx40241z483,
	datad => VCC,
	cin => nx40241z484,
	combout => nx40241z490,
	cout => nx40241z482);

-- Location: LCCOMB_X66_Y56_N6
ix40241z49459 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z502 = ((nx40241z488 $ (nx40241z490 $ (!nx40241z491)))) # (GND)
-- nx40241z487 = CARRY((nx40241z488 & ((nx40241z490) # (!nx40241z491))) # (!nx40241z488 & (nx40241z490 & !nx40241z491)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z488,
	datab => nx40241z490,
	datad => VCC,
	cin => nx40241z491,
	combout => nx40241z502,
	cout => nx40241z487);

-- Location: LCCOMB_X67_Y53_N6
ix40241z49446 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z473 = (nx40241z1 & (\ix40241z36007|d\(26) & (!\ix40241z36007|cout\))) # (!nx40241z1 & (((!nx40241z68))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000101111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z36007|d\(26),
	datab => \ix40241z36007|cout\,
	datac => nx40241z1,
	datad => nx40241z68,
	combout => nx40241z473);

-- Location: LCCOMB_X67_Y56_N24
ix40241z49445 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z501 = (nx12563z1 & ((nx40241z473 & (nx40241z474 & VCC)) # (!nx40241z473 & (!nx40241z474)))) # (!nx12563z1 & ((nx40241z473 & (!nx40241z474)) # (!nx40241z473 & ((nx40241z474) # (GND)))))
-- nx40241z472 = CARRY((nx12563z1 & (!nx40241z473 & !nx40241z474)) # (!nx12563z1 & ((!nx40241z474) # (!nx40241z473))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx12563z1,
	datab => nx40241z473,
	datad => VCC,
	cin => nx40241z474,
	combout => nx40241z501,
	cout => nx40241z472);

-- Location: LCCOMB_X67_Y56_N4
ix40241z49466 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z557 = ((nx40241z502 $ (nx40241z501 $ (!nx40241z503)))) # (GND)
-- nx40241z500 = CARRY((nx40241z502 & ((nx40241z501) # (!nx40241z503))) # (!nx40241z502 & (nx40241z501 & !nx40241z503)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z502,
	datab => nx40241z501,
	datad => VCC,
	cin => nx40241z503,
	combout => nx40241z557,
	cout => nx40241z500);

-- Location: LCCOMB_X63_Y56_N18
ix40241z49499 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z652 = ((nx40241z558 $ (nx40241z557 $ (!nx40241z559)))) # (GND)
-- nx40241z556 = CARRY((nx40241z558 & ((nx40241z557) # (!nx40241z559))) # (!nx40241z558 & (nx40241z557 & !nx40241z559)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z558,
	datab => nx40241z557,
	datad => VCC,
	cin => nx40241z559,
	combout => nx40241z652,
	cout => nx40241z556);

-- Location: LCCOMB_X65_Y55_N6
ix40241z49518 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z589 = nx40241z236 $ (((nx40241z1 & (\ix40241z36007|d\(10))) # (!nx40241z1 & ((!nx40241z116)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111001010001101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z1,
	datab => \ix40241z36007|d\(10),
	datac => nx40241z116,
	datad => nx40241z236,
	combout => nx40241z589);

-- Location: LCCOMB_X65_Y55_N28
ix40241z49517 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z588 = (nx40241z234 & ((nx40241z1 & (\ix40241z36007|d\(8))) # (!nx40241z1 & ((!nx40241z122)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000011000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z1,
	datab => nx40241z234,
	datac => \ix40241z36007|d\(8),
	datad => nx40241z122,
	combout => nx40241z588);

-- Location: LCCOMB_X65_Y55_N8
ix40241z49472 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z512 = (nx40241z234 & ((nx40241z1 & (!\ix40241z36007|d\(8))) # (!nx40241z1 & ((nx40241z122)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100110000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z1,
	datab => nx40241z234,
	datac => \ix40241z36007|d\(8),
	datad => nx40241z122,
	combout => nx40241z512);

-- Location: LCCOMB_X65_Y55_N20
ix40241z49471 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z511 = ((nx40241z512 $ (nx40241z238 $ (!nx40241z513)))) # (GND)
-- nx40241z590 = CARRY((nx40241z512 & ((nx40241z238) # (!nx40241z513))) # (!nx40241z512 & (nx40241z238 & !nx40241z513)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z512,
	datab => nx40241z238,
	datad => VCC,
	cin => nx40241z513,
	combout => nx40241z511,
	cout => nx40241z590);

-- Location: LCCOMB_X65_Y55_N22
ix40241z49516 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z595 = (nx40241z589 & ((nx40241z588 & (nx40241z590 & VCC)) # (!nx40241z588 & (!nx40241z590)))) # (!nx40241z589 & ((nx40241z588 & (!nx40241z590)) # (!nx40241z588 & ((nx40241z590) # (GND)))))
-- nx40241z587 = CARRY((nx40241z589 & (!nx40241z588 & !nx40241z590)) # (!nx40241z589 & ((!nx40241z590) # (!nx40241z588))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z589,
	datab => nx40241z588,
	datad => VCC,
	cin => nx40241z590,
	combout => nx40241z595,
	cout => nx40241z587);

-- Location: LCCOMB_X65_Y55_N24
ix40241z49515 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z586 = !nx40241z587

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => nx40241z587,
	combout => nx40241z586);

-- Location: LCCOMB_X65_Y55_N26
ix40241z49514 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z585 = nx40241z586 $ (((nx40241z238 & nx40241z236)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx40241z586,
	datac => nx40241z238,
	datad => nx40241z236,
	combout => nx40241z585);

-- Location: LCCOMB_X63_Y55_N12
ix40241z49476 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z516 = (nx40241z203 & (!nx40241z517)) # (!nx40241z203 & ((nx40241z517) # (GND)))
-- nx40241z593 = CARRY((!nx40241z517) # (!nx40241z203))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z203,
	datad => VCC,
	cin => nx40241z517,
	combout => nx40241z516,
	cout => nx40241z593);

-- Location: LCCOMB_X63_Y55_N14
ix40241z49520 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z596 = ((nx40241z225 $ (nx40241z200 $ (!nx40241z593)))) # (GND)
-- nx40241z592 = CARRY((nx40241z225 & ((nx40241z200) # (!nx40241z593))) # (!nx40241z225 & (nx40241z200 & !nx40241z593)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z225,
	datab => nx40241z200,
	datad => VCC,
	cin => nx40241z593,
	combout => nx40241z596,
	cout => nx40241z592);

-- Location: LCCOMB_X63_Y55_N16
ix40241z49519 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z591 = (nx40241z217 & (!nx40241z592)) # (!nx40241z217 & ((nx40241z592) # (GND)))
-- nx40241z628 = CARRY((!nx40241z592) # (!nx40241z217))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z217,
	datad => VCC,
	cin => nx40241z592,
	combout => nx40241z591,
	cout => nx40241z628);

-- Location: LCCOMB_X62_Y55_N8
ix40241z49470 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z510 = (nx40241z511 & ((nx40241z516 & (nx40241z520 & VCC)) # (!nx40241z516 & (!nx40241z520)))) # (!nx40241z511 & ((nx40241z516 & (!nx40241z520)) # (!nx40241z516 & ((nx40241z520) # (GND)))))
-- nx40241z597 = CARRY((nx40241z511 & (!nx40241z516 & !nx40241z520)) # (!nx40241z511 & ((!nx40241z520) # (!nx40241z516))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z511,
	datab => nx40241z516,
	datad => VCC,
	cin => nx40241z520,
	combout => nx40241z510,
	cout => nx40241z597);

-- Location: LCCOMB_X62_Y55_N10
ix40241z49521 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z610 = ((nx40241z595 $ (nx40241z596 $ (!nx40241z597)))) # (GND)
-- nx40241z594 = CARRY((nx40241z595 & ((nx40241z596) # (!nx40241z597))) # (!nx40241z595 & (nx40241z596 & !nx40241z597)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z595,
	datab => nx40241z596,
	datad => VCC,
	cin => nx40241z597,
	combout => nx40241z610,
	cout => nx40241z594);

-- Location: LCCOMB_X62_Y55_N12
ix40241z49513 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z584 = (nx40241z585 & ((nx40241z591 & (nx40241z594 & VCC)) # (!nx40241z591 & (!nx40241z594)))) # (!nx40241z585 & ((nx40241z591 & (!nx40241z594)) # (!nx40241z591 & ((nx40241z594) # (GND)))))
-- nx40241z627 = CARRY((nx40241z585 & (!nx40241z591 & !nx40241z594)) # (!nx40241z585 & ((!nx40241z594) # (!nx40241z591))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z585,
	datab => nx40241z591,
	datad => VCC,
	cin => nx40241z594,
	combout => nx40241z584,
	cout => nx40241z627);

-- Location: LCCOMB_X61_Y55_N6
ix40241z49486 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z531 = (nx40241z275 & (!nx40241z532)) # (!nx40241z275 & ((nx40241z532) # (GND)))
-- nx40241z603 = CARRY((!nx40241z532) # (!nx40241z275))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z275,
	datad => VCC,
	cin => nx40241z532,
	combout => nx40241z531,
	cout => nx40241z603);

-- Location: LCCOMB_X61_Y55_N8
ix40241z49526 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z602 = (nx40241z278 & (nx40241z603 $ (GND))) # (!nx40241z278 & (!nx40241z603 & VCC))
-- nx40241z605 = CARRY((nx40241z278 & !nx40241z603))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z278,
	datad => VCC,
	cin => nx40241z603,
	combout => nx40241z602,
	cout => nx40241z605);

-- Location: LCCOMB_X67_Y57_N24
ix40241z49485 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z530 = (!nx40241z281 & ((nx40241z1 & ((\ix40241z36007|d\(16)))) # (!nx40241z1 & (!nx40241z98))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010100000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z281,
	datab => nx40241z1,
	datac => nx40241z98,
	datad => \ix40241z36007|d\(16),
	combout => nx40241z530);

-- Location: LCCOMB_X61_Y55_N22
ix40241z49484 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z529 = (nx40241z531 & ((nx40241z530 & (nx40241z535 & VCC)) # (!nx40241z530 & (!nx40241z535)))) # (!nx40241z531 & ((nx40241z530 & (!nx40241z535)) # (!nx40241z530 & ((nx40241z535) # (GND)))))
-- nx40241z604 = CARRY((nx40241z531 & (!nx40241z530 & !nx40241z535)) # (!nx40241z531 & ((!nx40241z535) # (!nx40241z530))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z531,
	datab => nx40241z530,
	datad => VCC,
	cin => nx40241z535,
	combout => nx40241z529,
	cout => nx40241z604);

-- Location: LCCOMB_X61_Y55_N24
ix40241z49525 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z607 = ((nx40241z304 $ (nx40241z602 $ (!nx40241z604)))) # (GND)
-- nx40241z601 = CARRY((nx40241z304 & ((nx40241z602) # (!nx40241z604))) # (!nx40241z304 & (nx40241z602 & !nx40241z604)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z304,
	datab => nx40241z602,
	datad => VCC,
	cin => nx40241z604,
	combout => nx40241z607,
	cout => nx40241z601);

-- Location: LCCOMB_X61_Y55_N26
ix40241z49524 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z600 = nx40241z601

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => nx40241z601,
	combout => nx40241z600);

-- Location: LCCOMB_X61_Y55_N10
ix40241z49523 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z599 = (nx40241z600 & ((nx40241z301 & (nx40241z605 & VCC)) # (!nx40241z301 & (!nx40241z605)))) # (!nx40241z600 & ((nx40241z301 & (!nx40241z605)) # (!nx40241z301 & ((nx40241z605) # (GND)))))
-- nx40241z632 = CARRY((nx40241z600 & (!nx40241z301 & !nx40241z605)) # (!nx40241z600 & ((!nx40241z605) # (!nx40241z301))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z600,
	datab => nx40241z301,
	datad => VCC,
	cin => nx40241z605,
	combout => nx40241z599,
	cout => nx40241z632);

-- Location: LCCOMB_X60_Y55_N24
ix40241z49483 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z528 = (nx40241z360 & ((nx40241z529 & (nx40241z541 & VCC)) # (!nx40241z529 & (!nx40241z541)))) # (!nx40241z360 & ((nx40241z529 & (!nx40241z541)) # (!nx40241z529 & ((nx40241z541) # (GND)))))
-- nx40241z608 = CARRY((nx40241z360 & (!nx40241z529 & !nx40241z541)) # (!nx40241z360 & ((!nx40241z541) # (!nx40241z529))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z360,
	datab => nx40241z529,
	datad => VCC,
	cin => nx40241z541,
	combout => nx40241z528,
	cout => nx40241z608);

-- Location: LCCOMB_X60_Y55_N26
ix40241z49527 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z611 = (nx40241z607 & (nx40241z608 $ (GND))) # (!nx40241z607 & (!nx40241z608 & VCC))
-- nx40241z606 = CARRY((nx40241z607 & !nx40241z608))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z607,
	datad => VCC,
	cin => nx40241z608,
	combout => nx40241z611,
	cout => nx40241z606);

-- Location: LCCOMB_X60_Y55_N28
ix40241z49522 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z598 = (nx40241z599 & (!nx40241z606)) # (!nx40241z599 & ((nx40241z606) # (GND)))
-- nx40241z631 = CARRY((!nx40241z606) # (!nx40241z599))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z599,
	datad => VCC,
	cin => nx40241z606,
	combout => nx40241z598,
	cout => nx40241z631);

-- Location: LCCOMB_X62_Y55_N22
ix40241z49469 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z509 = (nx40241z510 & ((nx40241z528 & (nx40241z547 & VCC)) # (!nx40241z528 & (!nx40241z547)))) # (!nx40241z510 & ((nx40241z528 & (!nx40241z547)) # (!nx40241z528 & ((nx40241z547) # (GND)))))
-- nx40241z612 = CARRY((nx40241z510 & (!nx40241z528 & !nx40241z547)) # (!nx40241z510 & ((!nx40241z547) # (!nx40241z528))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z510,
	datab => nx40241z528,
	datad => VCC,
	cin => nx40241z547,
	combout => nx40241z509,
	cout => nx40241z612);

-- Location: LCCOMB_X62_Y55_N24
ix40241z49528 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z615 = ((nx40241z610 $ (nx40241z611 $ (!nx40241z612)))) # (GND)
-- nx40241z609 = CARRY((nx40241z610 & ((nx40241z611) # (!nx40241z612))) # (!nx40241z610 & (nx40241z611 & !nx40241z612)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z610,
	datab => nx40241z611,
	datad => VCC,
	cin => nx40241z612,
	combout => nx40241z615,
	cout => nx40241z609);

-- Location: LCCOMB_X62_Y55_N26
ix40241z49512 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z583 = (nx40241z584 & ((nx40241z598 & (nx40241z609 & VCC)) # (!nx40241z598 & (!nx40241z609)))) # (!nx40241z584 & ((nx40241z598 & (!nx40241z609)) # (!nx40241z598 & ((nx40241z609) # (GND)))))
-- nx40241z633 = CARRY((nx40241z584 & (!nx40241z598 & !nx40241z609)) # (!nx40241z584 & ((!nx40241z609) # (!nx40241z598))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z584,
	datab => nx40241z598,
	datad => VCC,
	cin => nx40241z609,
	combout => nx40241z583,
	cout => nx40241z633);

-- Location: LCCOMB_X67_Y57_N10
ix40241z49510 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z574 = (nx40241z1 & ((\ix40241z36007|d\(4)))) # (!nx40241z1 & (!nx40241z134))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101000111010001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z134,
	datab => nx40241z1,
	datac => \ix40241z36007|d\(4),
	combout => nx40241z574);

-- Location: LCCOMB_X65_Y54_N4
ix40241z49453 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z481 = (nx40241z169 & ((nx40241z1 & (\ix40241z36007|d\(6))) # (!nx40241z1 & ((!nx40241z128)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000010001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z169,
	datab => \ix40241z36007|d\(6),
	datac => nx40241z1,
	datad => nx40241z128,
	combout => nx40241z481);

-- Location: LCCOMB_X66_Y56_N22
ix40241z49452 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z480 = (nx40241z482 & (((nx40241z481)) # (!nx40241z171))) # (!nx40241z482 & (((nx40241z171 & !nx40241z481)) # (GND)))
-- nx40241z576 = CARRY(((nx40241z481) # (!nx40241z482)) # (!nx40241z171))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101001011011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z171,
	datab => nx40241z481,
	datad => VCC,
	cin => nx40241z482,
	combout => nx40241z480,
	cout => nx40241z576);

-- Location: LCCOMB_X66_Y56_N24
ix40241z49509 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z573 = ((nx40241z574 $ (nx40241z481 $ (!nx40241z576)))) # (GND)
-- nx40241z578 = CARRY((nx40241z574 & ((nx40241z481) # (!nx40241z576))) # (!nx40241z574 & (nx40241z481 & !nx40241z576)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z574,
	datab => nx40241z481,
	datad => VCC,
	cin => nx40241z576,
	combout => nx40241z573,
	cout => nx40241z578);

-- Location: LCCOMB_X66_Y56_N0
ix40241z49451 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z478 = (nx40241z1 & (\ix40241z36007|d\(3))) # (!nx40241z1 & ((!nx40241z137)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010101111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z36007|d\(3),
	datac => nx40241z1,
	datad => nx40241z137,
	combout => nx40241z478);

-- Location: LCCOMB_X66_Y56_N8
ix40241z49450 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z477 = (nx40241z480 & ((nx40241z478 & (nx40241z487 & VCC)) # (!nx40241z478 & (!nx40241z487)))) # (!nx40241z480 & ((nx40241z478 & (!nx40241z487)) # (!nx40241z478 & ((nx40241z487) # (GND)))))
-- nx40241z577 = CARRY((nx40241z480 & (!nx40241z478 & !nx40241z487)) # (!nx40241z480 & ((!nx40241z487) # (!nx40241z478))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z480,
	datab => nx40241z478,
	datad => VCC,
	cin => nx40241z487,
	combout => nx40241z477,
	cout => nx40241z577);

-- Location: LCCOMB_X66_Y56_N10
ix40241z49508 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z581 = (nx40241z573 & (nx40241z577 $ (GND))) # (!nx40241z573 & (!nx40241z577 & VCC))
-- nx40241z572 = CARRY((nx40241z573 & !nx40241z577))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z573,
	datad => VCC,
	cin => nx40241z577,
	combout => nx40241z581,
	cout => nx40241z572);

-- Location: LCCOMB_X66_Y56_N12
ix40241z49507 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z571 = nx40241z572

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => nx40241z572,
	combout => nx40241z571);

-- Location: LCCOMB_X66_Y56_N26
ix40241z49506 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z570 = (nx40241z571 & (!nx40241z578)) # (!nx40241z571 & ((nx40241z578) # (GND)))
-- nx40241z622 = CARRY((!nx40241z578) # (!nx40241z571))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z571,
	datad => VCC,
	cin => nx40241z578,
	combout => nx40241z570,
	cout => nx40241z622);

-- Location: LCCOMB_X67_Y56_N16
ix40241z49444 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z471 = (nx40241z1 & (\ix40241z36007|cout\ & \ix40241z36007|d\(26)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx40241z1,
	datac => \ix40241z36007|cout\,
	datad => \ix40241z36007|d\(26),
	combout => nx40241z471);

-- Location: LCCOMB_X67_Y56_N26
ix40241z49443 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z470 = (nx40241z472 & (nx46194z1 & (!nx40241z471 & VCC))) # (!nx40241z472 & ((((nx46194z1 & !nx40241z471)))))
-- nx40241z569 = CARRY((nx46194z1 & (!nx40241z471 & !nx40241z472)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010110100000010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx46194z1,
	datab => nx40241z471,
	datad => VCC,
	cin => nx40241z472,
	combout => nx40241z470,
	cout => nx40241z569);

-- Location: LCCOMB_X67_Y56_N28
ix40241z49505 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z580 = (nx18585z1 & ((nx40241z471 & (nx40241z569 & VCC)) # (!nx40241z471 & (!nx40241z569)))) # (!nx18585z1 & ((nx40241z471 & (!nx40241z569)) # (!nx40241z471 & ((nx40241z569) # (GND)))))
-- nx40241z568 = CARRY((nx18585z1 & (!nx40241z471 & !nx40241z569)) # (!nx18585z1 & ((!nx40241z569) # (!nx40241z471))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx18585z1,
	datab => nx40241z471,
	datad => VCC,
	cin => nx40241z569,
	combout => nx40241z580,
	cout => nx40241z568);

-- Location: LCCOMB_X67_Y56_N30
ix40241z49504 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z567 = !nx40241z568

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => nx40241z568,
	combout => nx40241z567);

-- Location: LCCOMB_X67_Y56_N6
ix40241z49442 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z469 = (nx40241z470 & ((nx40241z477 & (nx40241z500 & VCC)) # (!nx40241z477 & (!nx40241z500)))) # (!nx40241z470 & ((nx40241z477 & (!nx40241z500)) # (!nx40241z477 & ((nx40241z500) # (GND)))))
-- nx40241z582 = CARRY((nx40241z470 & (!nx40241z477 & !nx40241z500)) # (!nx40241z470 & ((!nx40241z500) # (!nx40241z477))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z470,
	datab => nx40241z477,
	datad => VCC,
	cin => nx40241z500,
	combout => nx40241z469,
	cout => nx40241z582);

-- Location: LCCOMB_X67_Y56_N8
ix40241z49511 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z614 = ((nx40241z581 $ (nx40241z580 $ (!nx40241z582)))) # (GND)
-- nx40241z579 = CARRY((nx40241z581 & ((nx40241z580) # (!nx40241z582))) # (!nx40241z581 & (nx40241z580 & !nx40241z582)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z581,
	datab => nx40241z580,
	datad => VCC,
	cin => nx40241z582,
	combout => nx40241z614,
	cout => nx40241z579);

-- Location: LCCOMB_X67_Y56_N10
ix40241z49503 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z566 = (nx40241z570 & ((nx40241z567 & (nx40241z579 & VCC)) # (!nx40241z567 & (!nx40241z579)))) # (!nx40241z570 & ((nx40241z567 & (!nx40241z579)) # (!nx40241z567 & ((nx40241z579) # (GND)))))
-- nx40241z621 = CARRY((nx40241z570 & (!nx40241z567 & !nx40241z579)) # (!nx40241z570 & ((!nx40241z579) # (!nx40241z567))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z570,
	datab => nx40241z567,
	datad => VCC,
	cin => nx40241z579,
	combout => nx40241z566,
	cout => nx40241z621);

-- Location: LCCOMB_X63_Y56_N20
ix40241z49441 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z468 = (nx40241z509 & ((nx40241z469 & (nx40241z556 & VCC)) # (!nx40241z469 & (!nx40241z556)))) # (!nx40241z509 & ((nx40241z469 & (!nx40241z556)) # (!nx40241z469 & ((nx40241z556) # (GND)))))
-- nx40241z616 = CARRY((nx40241z509 & (!nx40241z469 & !nx40241z556)) # (!nx40241z509 & ((!nx40241z556) # (!nx40241z469))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z509,
	datab => nx40241z469,
	datad => VCC,
	cin => nx40241z556,
	combout => nx40241z468,
	cout => nx40241z616);

-- Location: LCCOMB_X63_Y56_N22
ix40241z49529 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z617 = ((nx40241z615 $ (nx40241z614 $ (!nx40241z616)))) # (GND)
-- nx40241z613 = CARRY((nx40241z615 & ((nx40241z614) # (!nx40241z616))) # (!nx40241z615 & (nx40241z614 & !nx40241z616)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z615,
	datab => nx40241z614,
	datad => VCC,
	cin => nx40241z616,
	combout => nx40241z617,
	cout => nx40241z613);

-- Location: LCCOMB_X63_Y56_N24
ix40241z49502 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z565 = (nx40241z583 & ((nx40241z566 & (nx40241z613 & VCC)) # (!nx40241z566 & (!nx40241z613)))) # (!nx40241z583 & ((nx40241z566 & (!nx40241z613)) # (!nx40241z566 & ((nx40241z613) # (GND)))))
-- nx40241z634 = CARRY((nx40241z583 & (!nx40241z566 & !nx40241z613)) # (!nx40241z583 & ((!nx40241z613) # (!nx40241z566))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z583,
	datab => nx40241z566,
	datad => VCC,
	cin => nx40241z613,
	combout => nx40241z565,
	cout => nx40241z634);

-- Location: LCCOMB_X63_Y56_N8
ix40241z49547 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z650 = ((!nx40241z651 & (!nx40241z652 & !nx40241z468))) # (!nx40241z565)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100011111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z651,
	datab => nx40241z652,
	datac => nx40241z565,
	datad => nx40241z468,
	combout => nx40241z650);

-- Location: LCCOMB_X67_Y56_N12
ix40241z49532 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z620 = !nx40241z621

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => nx40241z621,
	combout => nx40241z620);

-- Location: LCCOMB_X66_Y56_N28
ix40241z49531 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z619 = (nx40241z620 & (nx40241z622 $ (GND))) # (!nx40241z620 & (!nx40241z622 & VCC))
-- nx40241z637 = CARRY((nx40241z620 & !nx40241z622))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z620,
	datad => VCC,
	cin => nx40241z622,
	combout => nx40241z619,
	cout => nx40241z637);

-- Location: LCCOMB_X60_Y55_N30
ix40241z49538 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z630 = !nx40241z631

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => nx40241z631,
	combout => nx40241z630);

-- Location: LCCOMB_X61_Y55_N12
ix40241z49537 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z629 = (nx40241z630 & (nx40241z632 $ (GND))) # (!nx40241z630 & (!nx40241z632 & VCC))
-- nx40241z640 = CARRY((nx40241z630 & !nx40241z632))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z630,
	datad => VCC,
	cin => nx40241z632,
	combout => nx40241z629,
	cout => nx40241z640);

-- Location: LCCOMB_X62_Y55_N14
ix40241z49536 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z626 = !nx40241z627

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => nx40241z627,
	combout => nx40241z626);

-- Location: LCCOMB_X65_Y55_N12
ix40241z49535 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z625 = (nx40241z586 & (nx40241z238 & nx40241z236))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx40241z586,
	datac => nx40241z238,
	datad => nx40241z236,
	combout => nx40241z625);

-- Location: LCCOMB_X63_Y55_N18
ix40241z49534 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z624 = ((nx40241z626 $ (nx40241z625 $ (!nx40241z628)))) # (GND)
-- nx40241z643 = CARRY((nx40241z626 & ((nx40241z625) # (!nx40241z628))) # (!nx40241z626 & (nx40241z625 & !nx40241z628)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z626,
	datab => nx40241z625,
	datad => VCC,
	cin => nx40241z628,
	combout => nx40241z624,
	cout => nx40241z643);

-- Location: LCCOMB_X62_Y55_N28
ix40241z49533 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z623 = ((nx40241z629 $ (nx40241z624 $ (!nx40241z633)))) # (GND)
-- nx40241z642 = CARRY((nx40241z629 & ((nx40241z624) # (!nx40241z633))) # (!nx40241z629 & (nx40241z624 & !nx40241z633)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z629,
	datab => nx40241z624,
	datad => VCC,
	cin => nx40241z633,
	combout => nx40241z623,
	cout => nx40241z642);

-- Location: LCCOMB_X63_Y56_N26
ix40241z49530 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z618 = ((nx40241z619 $ (nx40241z623 $ (!nx40241z634)))) # (GND)
-- nx40241z644 = CARRY((nx40241z619 & ((nx40241z623) # (!nx40241z634))) # (!nx40241z619 & (nx40241z623 & !nx40241z634)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z619,
	datab => nx40241z623,
	datad => VCC,
	cin => nx40241z634,
	combout => nx40241z618,
	cout => nx40241z644);

-- Location: LCCOMB_X66_Y56_N30
ix40241z49540 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z636 = nx40241z637

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => nx40241z637,
	combout => nx40241z636);

-- Location: LCCOMB_X61_Y55_N14
ix40241z49542 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z639 = nx40241z640

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => nx40241z640,
	combout => nx40241z639);

-- Location: LCCOMB_X62_Y55_N30
ix40241z49543 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z641 = nx40241z642

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => nx40241z642,
	combout => nx40241z641);

-- Location: LCCOMB_X63_Y55_N20
ix40241z49541 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z638 = (nx40241z639 & ((nx40241z641 & (nx40241z643 & VCC)) # (!nx40241z641 & (!nx40241z643)))) # (!nx40241z639 & ((nx40241z641 & (!nx40241z643)) # (!nx40241z641 & ((nx40241z643) # (GND)))))
-- nx40241z648 = CARRY((nx40241z639 & (!nx40241z641 & !nx40241z643)) # (!nx40241z639 & ((!nx40241z643) # (!nx40241z641))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z639,
	datab => nx40241z641,
	datad => VCC,
	cin => nx40241z643,
	combout => nx40241z638,
	cout => nx40241z648);

-- Location: LCCOMB_X63_Y56_N28
ix40241z49539 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z635 = (nx40241z636 & ((nx40241z638 & (nx40241z644 & VCC)) # (!nx40241z638 & (!nx40241z644)))) # (!nx40241z636 & ((nx40241z638 & (!nx40241z644)) # (!nx40241z638 & ((nx40241z644) # (GND)))))
-- nx40241z647 = CARRY((nx40241z636 & (!nx40241z638 & !nx40241z644)) # (!nx40241z636 & ((!nx40241z644) # (!nx40241z638))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z636,
	datab => nx40241z638,
	datad => VCC,
	cin => nx40241z644,
	combout => nx40241z635,
	cout => nx40241z647);

-- Location: LCCOMB_X60_Y56_N10
ix40241z49546 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z649 = (!nx40241z618 & (!nx40241z635 & ((nx40241z650) # (!nx40241z617))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000100011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z650,
	datab => nx40241z618,
	datac => nx40241z617,
	datad => nx40241z635,
	combout => nx40241z649);

-- Location: LCCOMB_X63_Y56_N30
ix40241z49545 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z646 = !nx40241z647

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => nx40241z647,
	combout => nx40241z646);

-- Location: LCCOMB_X63_Y55_N22
ix40241z49544 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z645 = (nx40241z646 & (nx40241z648 $ (GND))) # (!nx40241z646 & (!nx40241z648 & VCC))
-- nx40241z653 = CARRY((nx40241z646 & !nx40241z648))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx40241z646,
	datad => VCC,
	cin => nx40241z648,
	combout => nx40241z645,
	cout => nx40241z653);

-- Location: LCCOMB_X62_Y56_N24
ix40241z49440 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z467 = (nx40241z618 & ((nx40241z565) # ((nx40241z468) # (nx40241z617))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z565,
	datab => nx40241z618,
	datac => nx40241z468,
	datad => nx40241z617,
	combout => nx40241z467);

-- Location: LCCOMB_X60_Y56_N8
ix40241z49439 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z466 = (nx40241z645) # ((nx40241z467 & nx40241z635))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx40241z645,
	datac => nx40241z467,
	datad => nx40241z635,
	combout => nx40241z466);

-- Location: LCCOMB_X63_Y55_N24
ix40241z49548 : cycloneive_lcell_comb
-- Equation(s):
-- \NOT_rtlc1n0_divs_1i3_rtlcm_0_r_1521_\ = !nx40241z653

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => nx40241z653,
	combout => \NOT_rtlc1n0_divs_1i3_rtlcm_0_r_1521_\);

-- Location: LCCOMB_X60_Y56_N4
ix40241z49438 : cycloneive_lcell_comb
-- Equation(s):
-- rtlc1n0_divs_1i3_rtlcm_0_i(3) = (nx40241z466 & (\NOT_rtlc1n0_divs_1i3_rtlcm_0_r_1521_\ & ((nx40241z649) # (!nx40241z645))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z649,
	datab => nx40241z466,
	datac => \NOT_rtlc1n0_divs_1i3_rtlcm_0_r_1521_\,
	datad => nx40241z645,
	combout => rtlc1n0_divs_1i3_rtlcm_0_i(3));

-- Location: LCCOMB_X63_Y56_N10
ix40241z49554 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z659 = (nx40241z652 & (((!nx40241z617 & nx40241z468)))) # (!nx40241z652 & (!nx40241z651 & (nx40241z617 & !nx40241z468)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z651,
	datab => nx40241z652,
	datac => nx40241z617,
	datad => nx40241z468,
	combout => nx40241z659);

-- Location: LCCOMB_X60_Y56_N6
ix40241z49553 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z658 = (nx40241z659 & (!nx40241z618 & (nx40241z565 & !nx40241z635)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z659,
	datab => nx40241z618,
	datac => nx40241z565,
	datad => nx40241z635,
	combout => nx40241z658);

-- Location: LCCOMB_X62_Y56_N12
ix40241z49552 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z657 = (!nx40241z565 & (!nx40241z468 & !nx40241z617))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z565,
	datac => nx40241z468,
	datad => nx40241z617,
	combout => nx40241z657);

-- Location: LCCOMB_X62_Y56_N10
ix40241z49551 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z656 = (nx40241z565 & ((nx40241z652) # ((nx40241z468) # (nx40241z617))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z565,
	datab => nx40241z652,
	datac => nx40241z468,
	datad => nx40241z617,
	combout => nx40241z656);

-- Location: LCCOMB_X62_Y56_N22
ix40241z49550 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z655 = (nx40241z618 & ((nx40241z635 & (nx40241z657)) # (!nx40241z635 & ((nx40241z656))))) # (!nx40241z618 & (((nx40241z635))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z657,
	datab => nx40241z618,
	datac => nx40241z656,
	datad => nx40241z635,
	combout => nx40241z655);

-- Location: LCCOMB_X60_Y56_N0
ix40241z49549 : cycloneive_lcell_comb
-- Equation(s):
-- rtlc1n0_divs_1i3_rtlcm_0_i(2) = (\NOT_rtlc1n0_divs_1i3_rtlcm_0_r_1521_\ & ((nx40241z645 & (nx40241z658)) # (!nx40241z645 & ((nx40241z655)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z658,
	datab => nx40241z655,
	datac => \NOT_rtlc1n0_divs_1i3_rtlcm_0_r_1521_\,
	datad => nx40241z645,
	combout => rtlc1n0_divs_1i3_rtlcm_0_i(2));

-- Location: LCCOMB_X62_Y56_N0
ix40241z49557 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z662 = (!nx40241z635 & (((!nx40241z468) # (!nx40241z652)) # (!nx40241z565)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z565,
	datab => nx40241z652,
	datac => nx40241z468,
	datad => nx40241z635,
	combout => nx40241z662);

-- Location: LCCOMB_X62_Y56_N2
ix40241z49558 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z663 = (!nx40241z618 & (!nx40241z565 & !nx40241z635))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx40241z618,
	datac => nx40241z565,
	datad => nx40241z635,
	combout => nx40241z663);

-- Location: LCCOMB_X62_Y56_N4
ix40241z49556 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z661 = (nx40241z617 & (((nx40241z663)))) # (!nx40241z617 & (nx40241z662 & ((!nx40241z618))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000011100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z617,
	datab => nx40241z662,
	datac => nx40241z663,
	datad => nx40241z618,
	combout => nx40241z661);

-- Location: LCCOMB_X62_Y56_N6
ix40241z49561 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z666 = (nx40241z565 & nx40241z635)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => nx40241z565,
	datad => nx40241z635,
	combout => nx40241z666);

-- Location: LCCOMB_X62_Y56_N16
ix40241z49562 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z667 = (nx40241z565 & (!nx40241z652 & (!nx40241z468 & !nx40241z635))) # (!nx40241z565 & (((!nx40241z635) # (!nx40241z468))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010101010111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z565,
	datab => nx40241z652,
	datac => nx40241z468,
	datad => nx40241z635,
	combout => nx40241z667);

-- Location: LCCOMB_X62_Y56_N26
ix40241z49560 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z665 = (nx40241z617) # ((nx40241z618 & ((nx40241z667))) # (!nx40241z618 & (nx40241z666)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z666,
	datab => nx40241z618,
	datac => nx40241z667,
	datad => nx40241z617,
	combout => nx40241z665);

-- Location: LCCOMB_X62_Y56_N18
ix40241z49567 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z672 = (nx40241z565 & ((nx40241z652) # ((nx40241z468) # (nx40241z651))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z565,
	datab => nx40241z652,
	datac => nx40241z468,
	datad => nx40241z651,
	combout => nx40241z672);

-- Location: LCCOMB_X62_Y56_N28
ix40241z49566 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z671 = (nx40241z635) # ((nx40241z618 & ((!nx40241z565))) # (!nx40241z618 & (nx40241z672)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z672,
	datab => nx40241z618,
	datac => nx40241z565,
	datad => nx40241z635,
	combout => nx40241z671);

-- Location: LCCOMB_X62_Y56_N20
ix40241z49564 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z669 = (nx40241z565) # ((nx40241z468) # ((nx40241z652 & nx40241z651)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z565,
	datab => nx40241z652,
	datac => nx40241z468,
	datad => nx40241z651,
	combout => nx40241z669);

-- Location: LCCOMB_X62_Y56_N30
ix40241z49565 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z670 = (nx40241z565 & (nx40241z468 & ((nx40241z652) # (nx40241z651))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z565,
	datab => nx40241z652,
	datac => nx40241z468,
	datad => nx40241z651,
	combout => nx40241z670);

-- Location: LCCOMB_X62_Y56_N8
ix40241z49563 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z668 = ((nx40241z618 & ((nx40241z670))) # (!nx40241z618 & (nx40241z669))) # (!nx40241z635)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z669,
	datab => nx40241z618,
	datac => nx40241z670,
	datad => nx40241z635,
	combout => nx40241z668);

-- Location: LCCOMB_X62_Y56_N14
ix40241z49559 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z664 = (nx40241z665 & (((nx40241z671 & nx40241z668)) # (!nx40241z617)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z665,
	datab => nx40241z671,
	datac => nx40241z668,
	datad => nx40241z617,
	combout => nx40241z664);

-- Location: LCCOMB_X61_Y56_N4
ix40241z49555 : cycloneive_lcell_comb
-- Equation(s):
-- rtlc1n0_divs_1i3_rtlcm_0_i(1) = (\NOT_rtlc1n0_divs_1i3_rtlcm_0_r_1521_\ & ((nx40241z645 & (nx40241z661)) # (!nx40241z645 & ((nx40241z664)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z661,
	datab => nx40241z645,
	datac => nx40241z664,
	datad => \NOT_rtlc1n0_divs_1i3_rtlcm_0_r_1521_\,
	combout => rtlc1n0_divs_1i3_rtlcm_0_i(1));

-- Location: LCCOMB_X65_Y56_N12
ix40241z49572 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z678 = (nx40241z565 & (!nx40241z635 & ((!nx40241z468) # (!nx40241z652))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z652,
	datab => nx40241z565,
	datac => nx40241z635,
	datad => nx40241z468,
	combout => nx40241z678);

-- Location: LCCOMB_X65_Y56_N24
ix40241z49571 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z676 = (!nx40241z635 & ((nx40241z652) # ((nx40241z651 & nx40241z677))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z635,
	datab => nx40241z651,
	datac => nx40241z652,
	datad => nx40241z677,
	combout => nx40241z676);

-- Location: LCCOMB_X65_Y56_N2
ix40241z49570 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z675 = (!nx40241z565 & ((nx40241z468 & (!nx40241z635)) # (!nx40241z468 & ((nx40241z676)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001100000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z468,
	datab => nx40241z565,
	datac => nx40241z635,
	datad => nx40241z676,
	combout => nx40241z675);

-- Location: LCCOMB_X65_Y56_N6
ix40241z49569 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z674 = (!nx40241z618 & ((nx40241z617 & ((nx40241z675))) # (!nx40241z617 & (nx40241z678))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z678,
	datab => nx40241z618,
	datac => nx40241z617,
	datad => nx40241z675,
	combout => nx40241z674);

-- Location: LCCOMB_X63_Y56_N12
ix40241z49576 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z682 = (nx40241z652 & (((nx40241z635)))) # (!nx40241z652 & ((nx40241z651) # ((nx40241z677) # (!nx40241z635))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111000110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z651,
	datab => nx40241z652,
	datac => nx40241z677,
	datad => nx40241z635,
	combout => nx40241z682);

-- Location: LCCOMB_X63_Y56_N6
ix40241z49575 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z681 = (nx40241z617) # ((nx40241z468 & ((nx40241z635))) # (!nx40241z468 & (nx40241z682)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z682,
	datab => nx40241z635,
	datac => nx40241z617,
	datad => nx40241z468,
	combout => nx40241z681);

-- Location: LCCOMB_X63_Y56_N0
ix40241z49578 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z684 = (nx40241z652 & (!nx40241z635 & ((nx40241z651) # (nx40241z677)))) # (!nx40241z652 & (!nx40241z651 & ((nx40241z635))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000111001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z651,
	datab => nx40241z652,
	datac => nx40241z677,
	datad => nx40241z635,
	combout => nx40241z684);

-- Location: LCCOMB_X63_Y56_N2
ix40241z49577 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z683 = (nx40241z468 & (nx40241z684)) # (!nx40241z468 & ((nx40241z635)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx40241z684,
	datac => nx40241z468,
	datad => nx40241z635,
	combout => nx40241z683);

-- Location: LCCOMB_X63_Y56_N4
ix40241z49574 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z680 = ((nx40241z681 & ((nx40241z683) # (!nx40241z617)))) # (!nx40241z618)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101100111011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z681,
	datab => nx40241z618,
	datac => nx40241z617,
	datad => nx40241z683,
	combout => nx40241z680);

-- Location: LCCOMB_X65_Y56_N8
ix40241z49581 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z687 = ((nx40241z651 & (nx40241z652 & nx40241z677))) # (!nx40241z635)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101010101010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z635,
	datab => nx40241z651,
	datac => nx40241z652,
	datad => nx40241z677,
	combout => nx40241z687);

-- Location: LCCOMB_X65_Y56_N26
ix40241z49580 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z686 = (nx40241z617) # ((nx40241z468 & (nx40241z687)) # (!nx40241z468 & ((!nx40241z635))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101011111011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z617,
	datab => nx40241z468,
	datac => nx40241z687,
	datad => nx40241z635,
	combout => nx40241z686);

-- Location: LCCOMB_X65_Y56_N28
ix40241z49582 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z688 = (nx40241z635) # ((!nx40241z651 & (!nx40241z652 & !nx40241z468)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010101011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z635,
	datab => nx40241z651,
	datac => nx40241z652,
	datad => nx40241z468,
	combout => nx40241z688);

-- Location: LCCOMB_X65_Y56_N30
ix40241z49579 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z685 = (nx40241z618) # ((nx40241z686 & ((nx40241z688) # (!nx40241z617))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111011001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z686,
	datab => nx40241z618,
	datac => nx40241z617,
	datad => nx40241z688,
	combout => nx40241z685);

-- Location: LCCOMB_X65_Y56_N10
ix40241z49586 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z692 = (nx40241z635 & ((!nx40241z651) # (!nx40241z652)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z635,
	datac => nx40241z652,
	datad => nx40241z651,
	combout => nx40241z692);

-- Location: LCCOMB_X65_Y56_N4
ix40241z49587 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z693 = (!nx40241z635 & ((nx40241z651) # ((nx40241z652) # (nx40241z677))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010101010100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z635,
	datab => nx40241z651,
	datac => nx40241z652,
	datad => nx40241z677,
	combout => nx40241z693);

-- Location: LCCOMB_X65_Y56_N22
ix40241z49585 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z691 = (!nx40241z618 & ((nx40241z468 & ((nx40241z693))) # (!nx40241z468 & (nx40241z692))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z692,
	datab => nx40241z468,
	datac => nx40241z693,
	datad => nx40241z618,
	combout => nx40241z691);

-- Location: LCCOMB_X65_Y56_N16
ix40241z49584 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z690 = (nx40241z618 & !nx40241z635)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx40241z618,
	datac => nx40241z635,
	combout => nx40241z690);

-- Location: LCCOMB_X65_Y56_N0
ix40241z49588 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z694 = (nx40241z468 & ((nx40241z618 & ((nx40241z676))) # (!nx40241z618 & (nx40241z635)))) # (!nx40241z468 & (((nx40241z635))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100001110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z468,
	datab => nx40241z618,
	datac => nx40241z635,
	datad => nx40241z676,
	combout => nx40241z694);

-- Location: LCCOMB_X65_Y56_N18
ix40241z49583 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z689 = (nx40241z617 & ((nx40241z691) # ((nx40241z690)))) # (!nx40241z617 & (((nx40241z694))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111111100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z691,
	datab => nx40241z690,
	datac => nx40241z617,
	datad => nx40241z694,
	combout => nx40241z689);

-- Location: LCCOMB_X65_Y56_N20
ix40241z49573 : cycloneive_lcell_comb
-- Equation(s):
-- nx40241z679 = (nx40241z565 & (nx40241z680 & (nx40241z685))) # (!nx40241z565 & (((nx40241z689))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011001110000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z680,
	datab => nx40241z565,
	datac => nx40241z685,
	datad => nx40241z689,
	combout => nx40241z679);

-- Location: LCCOMB_X65_Y56_N14
ix40241z49568 : cycloneive_lcell_comb
-- Equation(s):
-- rtlc1n0_divs_1i3_rtlcm_0_i(0) = (\NOT_rtlc1n0_divs_1i3_rtlcm_0_r_1521_\ & ((nx40241z645 & (nx40241z674)) # (!nx40241z645 & ((nx40241z679)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000110010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx40241z674,
	datab => \NOT_rtlc1n0_divs_1i3_rtlcm_0_r_1521_\,
	datac => nx40241z645,
	datad => nx40241z679,
	combout => rtlc1n0_divs_1i3_rtlcm_0_i(0));

-- Location: LCCOMB_X66_Y58_N10
\ix40241z55203|ix60_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55203|d\(0) = (rtlc1n0_divs_1i3_rtlcm_0_i(0) & (\ix40241z55205|d\(0) $ (VCC))) # (!rtlc1n0_divs_1i3_rtlcm_0_i(0) & (\ix40241z55205|d\(0) & VCC))
-- \ix40241z55203|nx52761z3\ = CARRY((rtlc1n0_divs_1i3_rtlcm_0_i(0) & \ix40241z55205|d\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => rtlc1n0_divs_1i3_rtlcm_0_i(0),
	datab => \ix40241z55205|d\(0),
	datad => VCC,
	combout => \ix40241z55203|d\(0),
	cout => \ix40241z55203|nx52761z3\);

-- Location: LCCOMB_X66_Y58_N12
\ix40241z55203|ix64_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55203|d\(1) = (\ix40241z55205|d\(1) & ((rtlc1n0_divs_1i3_rtlcm_0_i(1) & (\ix40241z55203|nx52761z3\ & VCC)) # (!rtlc1n0_divs_1i3_rtlcm_0_i(1) & (!\ix40241z55203|nx52761z3\)))) # (!\ix40241z55205|d\(1) & ((rtlc1n0_divs_1i3_rtlcm_0_i(1) & 
-- (!\ix40241z55203|nx52761z3\)) # (!rtlc1n0_divs_1i3_rtlcm_0_i(1) & ((\ix40241z55203|nx52761z3\) # (GND)))))
-- \ix40241z55203|nx43923z3\ = CARRY((\ix40241z55205|d\(1) & (!rtlc1n0_divs_1i3_rtlcm_0_i(1) & !\ix40241z55203|nx52761z3\)) # (!\ix40241z55205|d\(1) & ((!\ix40241z55203|nx52761z3\) # (!rtlc1n0_divs_1i3_rtlcm_0_i(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z55205|d\(1),
	datab => rtlc1n0_divs_1i3_rtlcm_0_i(1),
	datad => VCC,
	cin => \ix40241z55203|nx52761z3\,
	combout => \ix40241z55203|d\(1),
	cout => \ix40241z55203|nx43923z3\);

-- Location: LCCOMB_X66_Y58_N14
\ix40241z55203|ix68_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55203|d\(2) = ((rtlc1n0_divs_1i3_rtlcm_0_i(2) $ (\ix40241z55205|d\(2) $ (!\ix40241z55203|nx43923z3\)))) # (GND)
-- \ix40241z55203|nx37944z3\ = CARRY((rtlc1n0_divs_1i3_rtlcm_0_i(2) & ((\ix40241z55205|d\(2)) # (!\ix40241z55203|nx43923z3\))) # (!rtlc1n0_divs_1i3_rtlcm_0_i(2) & (\ix40241z55205|d\(2) & !\ix40241z55203|nx43923z3\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => rtlc1n0_divs_1i3_rtlcm_0_i(2),
	datab => \ix40241z55205|d\(2),
	datad => VCC,
	cin => \ix40241z55203|nx43923z3\,
	combout => \ix40241z55203|d\(2),
	cout => \ix40241z55203|nx37944z3\);

-- Location: LCCOMB_X66_Y58_N16
\ix40241z55203|ix72_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55203|d\(3) = (\ix40241z55205|d\(3) & ((rtlc1n0_divs_1i3_rtlcm_0_i(3) & (\ix40241z55203|nx37944z3\ & VCC)) # (!rtlc1n0_divs_1i3_rtlcm_0_i(3) & (!\ix40241z55203|nx37944z3\)))) # (!\ix40241z55205|d\(3) & ((rtlc1n0_divs_1i3_rtlcm_0_i(3) & 
-- (!\ix40241z55203|nx37944z3\)) # (!rtlc1n0_divs_1i3_rtlcm_0_i(3) & ((\ix40241z55203|nx37944z3\) # (GND)))))
-- \ix40241z55203|nx6796z2\ = CARRY((\ix40241z55205|d\(3) & (!rtlc1n0_divs_1i3_rtlcm_0_i(3) & !\ix40241z55203|nx37944z3\)) # (!\ix40241z55205|d\(3) & ((!\ix40241z55203|nx37944z3\) # (!rtlc1n0_divs_1i3_rtlcm_0_i(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z55205|d\(3),
	datab => rtlc1n0_divs_1i3_rtlcm_0_i(3),
	datad => VCC,
	cin => \ix40241z55203|nx37944z3\,
	combout => \ix40241z55203|d\(3),
	cout => \ix40241z55203|nx6796z2\);

-- Location: LCCOMB_X66_Y58_N18
\ix40241z55203|ix76_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55203|d\(4) = (\ix40241z55205|d\(4) & (\ix40241z55203|nx6796z2\ $ (GND))) # (!\ix40241z55205|d\(4) & (!\ix40241z55203|nx6796z2\ & VCC))
-- \ix40241z55203|nx42409z2\ = CARRY((\ix40241z55205|d\(4) & !\ix40241z55203|nx6796z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \ix40241z55205|d\(4),
	datad => VCC,
	cin => \ix40241z55203|nx6796z2\,
	combout => \ix40241z55203|d\(4),
	cout => \ix40241z55203|nx42409z2\);

-- Location: LCCOMB_X66_Y58_N20
\ix40241z55203|ix80_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55203|d\(5) = (\ix40241z55205|d\(5) & (!\ix40241z55203|nx42409z2\)) # (!\ix40241z55205|d\(5) & ((\ix40241z55203|nx42409z2\) # (GND)))
-- \ix40241z55203|nx8021z2\ = CARRY((!\ix40241z55203|nx42409z2\) # (!\ix40241z55205|d\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z55205|d\(5),
	datad => VCC,
	cin => \ix40241z55203|nx42409z2\,
	combout => \ix40241z55203|d\(5),
	cout => \ix40241z55203|nx8021z2\);

-- Location: LCCOMB_X66_Y58_N22
\ix40241z55203|ix84_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55203|d\(6) = (\ix40241z55205|d\(6) & (\ix40241z55203|nx8021z2\ $ (GND))) # (!\ix40241z55205|d\(6) & (!\ix40241z55203|nx8021z2\ & VCC))
-- \ix40241z55203|nx26367z2\ = CARRY((\ix40241z55205|d\(6) & !\ix40241z55203|nx8021z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z55205|d\(6),
	datad => VCC,
	cin => \ix40241z55203|nx8021z2\,
	combout => \ix40241z55203|d\(6),
	cout => \ix40241z55203|nx26367z2\);

-- Location: LCCOMB_X66_Y58_N24
\ix40241z55203|ix88_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55203|d\(7) = (\ix40241z55205|d\(7) & (!\ix40241z55203|nx26367z2\)) # (!\ix40241z55205|d\(7) & ((\ix40241z55203|nx26367z2\) # (GND)))
-- \ix40241z55203|nx22838z2\ = CARRY((!\ix40241z55203|nx26367z2\) # (!\ix40241z55205|d\(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z55205|d\(7),
	datad => VCC,
	cin => \ix40241z55203|nx26367z2\,
	combout => \ix40241z55203|d\(7),
	cout => \ix40241z55203|nx22838z2\);

-- Location: LCCOMB_X66_Y58_N26
\ix40241z55203|ix92_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55203|d\(8) = (\ix40241z55205|d\(8) & (\ix40241z55203|nx22838z2\ $ (GND))) # (!\ix40241z55205|d\(8) & (!\ix40241z55203|nx22838z2\ & VCC))
-- \ix40241z55203|nx53986z2\ = CARRY((\ix40241z55205|d\(8) & !\ix40241z55203|nx22838z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \ix40241z55205|d\(8),
	datad => VCC,
	cin => \ix40241z55203|nx22838z2\,
	combout => \ix40241z55203|d\(8),
	cout => \ix40241z55203|nx53986z2\);

-- Location: LCCOMB_X66_Y58_N28
\ix40241z55203|ix96_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55203|d\(9) = (\ix40241z55205|d\(9) & (!\ix40241z55203|nx53986z2\)) # (!\ix40241z55205|d\(9) & ((\ix40241z55203|nx53986z2\) # (GND)))
-- \ix40241z55203|nx12592z2\ = CARRY((!\ix40241z55203|nx53986z2\) # (!\ix40241z55205|d\(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z55205|d\(9),
	datad => VCC,
	cin => \ix40241z55203|nx53986z2\,
	combout => \ix40241z55203|d\(9),
	cout => \ix40241z55203|nx12592z2\);

-- Location: LCCOMB_X66_Y58_N30
\ix40241z55203|ix100_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55203|d\(10) = (\ix40241z55205|d\(10) & (\ix40241z55203|nx12592z2\ $ (GND))) # (!\ix40241z55205|d\(10) & (!\ix40241z55203|nx12592z2\ & VCC))
-- \ix40241z55203|nx18556z2\ = CARRY((\ix40241z55205|d\(10) & !\ix40241z55203|nx12592z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z55205|d\(10),
	datad => VCC,
	cin => \ix40241z55203|nx12592z2\,
	combout => \ix40241z55203|d\(10),
	cout => \ix40241z55203|nx18556z2\);

-- Location: LCCOMB_X66_Y57_N0
\ix40241z55203|ix104_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55203|d\(11) = (\ix40241z55205|d\(11) & (!\ix40241z55203|nx18556z2\)) # (!\ix40241z55205|d\(11) & ((\ix40241z55203|nx18556z2\) # (GND)))
-- \ix40241z55203|nx49704z2\ = CARRY((!\ix40241z55203|nx18556z2\) # (!\ix40241z55205|d\(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z55205|d\(11),
	datad => VCC,
	cin => \ix40241z55203|nx18556z2\,
	combout => \ix40241z55203|d\(11),
	cout => \ix40241z55203|nx49704z2\);

-- Location: LCCOMB_X66_Y57_N2
\ix40241z55203|ix108_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55203|d\(12) = (\ix40241z55205|d\(12) & (\ix40241z55203|nx49704z2\ $ (GND))) # (!\ix40241z55205|d\(12) & (!\ix40241z55203|nx49704z2\ & VCC))
-- \ix40241z55203|nx32163z2\ = CARRY((\ix40241z55205|d\(12) & !\ix40241z55203|nx49704z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z55205|d\(12),
	datad => VCC,
	cin => \ix40241z55203|nx49704z2\,
	combout => \ix40241z55203|d\(12),
	cout => \ix40241z55203|nx32163z2\);

-- Location: LCCOMB_X66_Y57_N4
\ix40241z55203|ix112_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55203|d\(13) = (\ix40241z55205|d\(13) & (!\ix40241z55203|nx32163z2\)) # (!\ix40241z55205|d\(13) & ((\ix40241z55203|nx32163z2\) # (GND)))
-- \ix40241z55203|nx64521z2\ = CARRY((!\ix40241z55203|nx32163z2\) # (!\ix40241z55205|d\(13)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \ix40241z55205|d\(13),
	datad => VCC,
	cin => \ix40241z55203|nx32163z2\,
	combout => \ix40241z55203|d\(13),
	cout => \ix40241z55203|nx64521z2\);

-- Location: LCCOMB_X66_Y57_N6
\ix40241z55203|ix116_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55203|d\(14) = (\ix40241z55205|d\(14) & (\ix40241z55203|nx64521z2\ $ (GND))) # (!\ix40241z55205|d\(14) & (!\ix40241z55203|nx64521z2\ & VCC))
-- \ix40241z55203|nx48190z2\ = CARRY((\ix40241z55205|d\(14) & !\ix40241z55203|nx64521z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z55205|d\(14),
	datad => VCC,
	cin => \ix40241z55203|nx64521z2\,
	combout => \ix40241z55203|d\(14),
	cout => \ix40241z55203|nx48190z2\);

-- Location: LCCOMB_X66_Y57_N8
\ix40241z55203|ix120_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55203|d\(15) = (\ix40241z55205|d\(15) & (!\ix40241z55203|nx48190z2\)) # (!\ix40241z55205|d\(15) & ((\ix40241z55203|nx48190z2\) # (GND)))
-- \ix40241z55203|nx51734z2\ = CARRY((!\ix40241z55203|nx48190z2\) # (!\ix40241z55205|d\(15)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \ix40241z55205|d\(15),
	datad => VCC,
	cin => \ix40241z55203|nx48190z2\,
	combout => \ix40241z55203|d\(15),
	cout => \ix40241z55203|nx51734z2\);

-- Location: LCCOMB_X66_Y57_N10
\ix40241z55203|ix124_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55203|d\(16) = (\ix40241z55205|d\(16) & (\ix40241z55203|nx51734z2\ $ (GND))) # (!\ix40241z55205|d\(16) & (!\ix40241z55203|nx51734z2\ & VCC))
-- \ix40241z55203|nx20586z2\ = CARRY((\ix40241z55205|d\(16) & !\ix40241z55203|nx51734z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \ix40241z55205|d\(16),
	datad => VCC,
	cin => \ix40241z55203|nx51734z2\,
	combout => \ix40241z55203|d\(16),
	cout => \ix40241z55203|nx20586z2\);

-- Location: LCCOMB_X66_Y57_N12
\ix40241z55203|ix128_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55203|d\(17) = (\ix40241z55205|d\(17) & (!\ix40241z55203|nx20586z2\)) # (!\ix40241z55205|d\(17) & ((\ix40241z55203|nx20586z2\) # (GND)))
-- \ix40241z55203|nx28619z2\ = CARRY((!\ix40241z55203|nx20586z2\) # (!\ix40241z55205|d\(17)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z55205|d\(17),
	datad => VCC,
	cin => \ix40241z55203|nx20586z2\,
	combout => \ix40241z55203|d\(17),
	cout => \ix40241z55203|nx28619z2\);

-- Location: LCCOMB_X66_Y57_N14
\ix40241z55203|ix132_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55203|d\(18) = (\ix40241z55205|d\(18) & (\ix40241z55203|nx28619z2\ $ (GND))) # (!\ix40241z55205|d\(18) & (!\ix40241z55203|nx28619z2\ & VCC))
-- \ix40241z55203|nx5769z2\ = CARRY((\ix40241z55205|d\(18) & !\ix40241z55203|nx28619z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \ix40241z55205|d\(18),
	datad => VCC,
	cin => \ix40241z55203|nx28619z2\,
	combout => \ix40241z55203|d\(18),
	cout => \ix40241z55203|nx5769z2\);

-- Location: LCCOMB_X66_Y57_N16
\ix40241z55203|ix136_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55203|d\(19) = (\ix40241z55205|d\(19) & (!\ix40241z55203|nx5769z2\)) # (!\ix40241z55205|d\(19) & ((\ix40241z55203|nx5769z2\) # (GND)))
-- \ix40241z55203|nx22100z2\ = CARRY((!\ix40241z55203|nx5769z2\) # (!\ix40241z55205|d\(19)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z55205|d\(19),
	datad => VCC,
	cin => \ix40241z55203|nx5769z2\,
	combout => \ix40241z55203|d\(19),
	cout => \ix40241z55203|nx22100z2\);

-- Location: LCCOMB_X66_Y57_N18
\ix40241z55203|ix140_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55203|d\(20) = (\ix40241z55205|d\(20) & (\ix40241z55203|nx22100z2\ $ (GND))) # (!\ix40241z55205|d\(20) & (!\ix40241z55203|nx22100z2\ & VCC))
-- \ix40241z55203|nx59010z3\ = CARRY((\ix40241z55205|d\(20) & !\ix40241z55203|nx22100z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z55205|d\(20),
	datad => VCC,
	cin => \ix40241z55203|nx22100z2\,
	combout => \ix40241z55203|d\(20),
	cout => \ix40241z55203|nx59010z3\);

-- Location: LCCOMB_X66_Y57_N20
\ix40241z55203|ix142_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z55203|d\(21) = \ix40241z55203|nx59010z3\ $ (\ix40241z55205|d\(21))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => \ix40241z55205|d\(21),
	cin => \ix40241z55203|nx59010z3\,
	combout => \ix40241z55203|d\(21));

-- Location: LCCOMB_X66_Y58_N8
ix40241z49291 : cycloneive_lcell_comb
-- Equation(s):
-- rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(21) = \ix40241z55203|d\(21) $ (((ADC_channel_in_int & ((rtlc1n0_1n1s5(27)))) # (!ADC_channel_in_int & (rtlc1n0_1n1s3(27)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011011010011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ADC_channel_in_int,
	datab => \ix40241z55203|d\(21),
	datac => rtlc1n0_1n1s3(27),
	datad => rtlc1n0_1n1s5(27),
	combout => rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(21));

-- Location: LCCOMB_X67_Y58_N0
ix40241z49589 : cycloneive_lcell_comb
-- Equation(s):
-- rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(20) = \ix40241z55203|d\(20) $ (((ADC_channel_in_int & ((rtlc1n0_1n1s5(27)))) # (!ADC_channel_in_int & (rtlc1n0_1n1s3(27)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011011010011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ADC_channel_in_int,
	datab => \ix40241z55203|d\(20),
	datac => rtlc1n0_1n1s3(27),
	datad => rtlc1n0_1n1s5(27),
	combout => rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(20));

-- Location: LCCOMB_X66_Y57_N24
ix40241z49590 : cycloneive_lcell_comb
-- Equation(s):
-- rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(19) = \ix40241z55203|d\(19) $ (((ADC_channel_in_int & (rtlc1n0_1n1s5(27))) # (!ADC_channel_in_int & ((rtlc1n0_1n1s3(27))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011100101101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ADC_channel_in_int,
	datab => \ix40241z55203|d\(19),
	datac => rtlc1n0_1n1s5(27),
	datad => rtlc1n0_1n1s3(27),
	combout => rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(19));

-- Location: LCCOMB_X67_Y58_N18
ix40241z49591 : cycloneive_lcell_comb
-- Equation(s):
-- rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(18) = \ix40241z55203|d\(18) $ (((ADC_channel_in_int & ((rtlc1n0_1n1s5(27)))) # (!ADC_channel_in_int & (rtlc1n0_1n1s3(27)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011011010011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ADC_channel_in_int,
	datab => \ix40241z55203|d\(18),
	datac => rtlc1n0_1n1s3(27),
	datad => rtlc1n0_1n1s5(27),
	combout => rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(18));

-- Location: LCCOMB_X66_Y57_N26
ix40241z49592 : cycloneive_lcell_comb
-- Equation(s):
-- rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(17) = \ix40241z55203|d\(17) $ (((ADC_channel_in_int & ((rtlc1n0_1n1s5(27)))) # (!ADC_channel_in_int & (rtlc1n0_1n1s3(27)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001101111100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ADC_channel_in_int,
	datab => rtlc1n0_1n1s3(27),
	datac => rtlc1n0_1n1s5(27),
	datad => \ix40241z55203|d\(17),
	combout => rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(17));

-- Location: LCCOMB_X66_Y61_N22
ix40241z49593 : cycloneive_lcell_comb
-- Equation(s):
-- rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(16) = \ix40241z55203|d\(16) $ (((ADC_channel_in_int & (rtlc1n0_1n1s5(27))) # (!ADC_channel_in_int & ((rtlc1n0_1n1s3(27))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => rtlc1n0_1n1s5(27),
	datab => \ix40241z55203|d\(16),
	datac => rtlc1n0_1n1s3(27),
	datad => ADC_channel_in_int,
	combout => rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(16));

-- Location: LCCOMB_X66_Y61_N24
ix40241z49594 : cycloneive_lcell_comb
-- Equation(s):
-- rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(15) = \ix40241z55203|d\(15) $ (((ADC_channel_in_int & (rtlc1n0_1n1s5(27))) # (!ADC_channel_in_int & ((rtlc1n0_1n1s3(27))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => rtlc1n0_1n1s5(27),
	datab => \ix40241z55203|d\(15),
	datac => rtlc1n0_1n1s3(27),
	datad => ADC_channel_in_int,
	combout => rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(15));

-- Location: LCCOMB_X66_Y61_N26
ix40241z49595 : cycloneive_lcell_comb
-- Equation(s):
-- rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(14) = \ix40241z55203|d\(14) $ (((ADC_channel_in_int & ((rtlc1n0_1n1s5(27)))) # (!ADC_channel_in_int & (rtlc1n0_1n1s3(27)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001101111100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ADC_channel_in_int,
	datab => rtlc1n0_1n1s3(27),
	datac => rtlc1n0_1n1s5(27),
	datad => \ix40241z55203|d\(14),
	combout => rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(14));

-- Location: LCCOMB_X66_Y61_N28
ix40241z49596 : cycloneive_lcell_comb
-- Equation(s):
-- rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(13) = \ix40241z55203|d\(13) $ (((ADC_channel_in_int & (rtlc1n0_1n1s5(27))) # (!ADC_channel_in_int & ((rtlc1n0_1n1s3(27))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => rtlc1n0_1n1s5(27),
	datab => \ix40241z55203|d\(13),
	datac => rtlc1n0_1n1s3(27),
	datad => ADC_channel_in_int,
	combout => rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(13));

-- Location: LCCOMB_X66_Y57_N28
ix40241z49597 : cycloneive_lcell_comb
-- Equation(s):
-- rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(12) = \ix40241z55203|d\(12) $ (((ADC_channel_in_int & (rtlc1n0_1n1s5(27))) # (!ADC_channel_in_int & ((rtlc1n0_1n1s3(27))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011100101101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ADC_channel_in_int,
	datab => \ix40241z55203|d\(12),
	datac => rtlc1n0_1n1s5(27),
	datad => rtlc1n0_1n1s3(27),
	combout => rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(12));

-- Location: LCCOMB_X66_Y61_N30
ix40241z49598 : cycloneive_lcell_comb
-- Equation(s):
-- rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(11) = \ix40241z55203|d\(11) $ (((ADC_channel_in_int & (rtlc1n0_1n1s5(27))) # (!ADC_channel_in_int & ((rtlc1n0_1n1s3(27))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => rtlc1n0_1n1s5(27),
	datab => \ix40241z55203|d\(11),
	datac => rtlc1n0_1n1s3(27),
	datad => ADC_channel_in_int,
	combout => rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(11));

-- Location: LCCOMB_X67_Y58_N12
ix40241z49599 : cycloneive_lcell_comb
-- Equation(s):
-- rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(10) = \ix40241z55203|d\(10) $ (((ADC_channel_in_int & ((rtlc1n0_1n1s5(27)))) # (!ADC_channel_in_int & (rtlc1n0_1n1s3(27)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011011011000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => rtlc1n0_1n1s3(27),
	datab => \ix40241z55203|d\(10),
	datac => ADC_channel_in_int,
	datad => rtlc1n0_1n1s5(27),
	combout => rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(10));

-- Location: LCCOMB_X67_Y58_N14
ix40241z49600 : cycloneive_lcell_comb
-- Equation(s):
-- rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(9) = \ix40241z55203|d\(9) $ (((ADC_channel_in_int & ((rtlc1n0_1n1s5(27)))) # (!ADC_channel_in_int & (rtlc1n0_1n1s3(27)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011011011000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => rtlc1n0_1n1s3(27),
	datab => \ix40241z55203|d\(9),
	datac => ADC_channel_in_int,
	datad => rtlc1n0_1n1s5(27),
	combout => rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(9));

-- Location: LCCOMB_X66_Y58_N2
ix40241z49601 : cycloneive_lcell_comb
-- Equation(s):
-- rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(8) = \ix40241z55203|d\(8) $ (((ADC_channel_in_int & ((rtlc1n0_1n1s5(27)))) # (!ADC_channel_in_int & (rtlc1n0_1n1s3(27)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011011010011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ADC_channel_in_int,
	datab => \ix40241z55203|d\(8),
	datac => rtlc1n0_1n1s3(27),
	datad => rtlc1n0_1n1s5(27),
	combout => rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(8));

-- Location: LCCOMB_X67_Y58_N16
ix40241z49602 : cycloneive_lcell_comb
-- Equation(s):
-- rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(7) = \ix40241z55203|d\(7) $ (((ADC_channel_in_int & ((rtlc1n0_1n1s5(27)))) # (!ADC_channel_in_int & (rtlc1n0_1n1s3(27)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011011011000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => rtlc1n0_1n1s3(27),
	datab => \ix40241z55203|d\(7),
	datac => ADC_channel_in_int,
	datad => rtlc1n0_1n1s5(27),
	combout => rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(7));

-- Location: LCCOMB_X67_Y58_N26
ix40241z49603 : cycloneive_lcell_comb
-- Equation(s):
-- rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(6) = \ix40241z55203|d\(6) $ (((ADC_channel_in_int & ((rtlc1n0_1n1s5(27)))) # (!ADC_channel_in_int & (rtlc1n0_1n1s3(27)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011011011000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => rtlc1n0_1n1s3(27),
	datab => \ix40241z55203|d\(6),
	datac => ADC_channel_in_int,
	datad => rtlc1n0_1n1s5(27),
	combout => rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(6));

-- Location: LCCOMB_X67_Y58_N4
ix40241z49604 : cycloneive_lcell_comb
-- Equation(s):
-- rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(5) = \ix40241z55203|d\(5) $ (((ADC_channel_in_int & ((rtlc1n0_1n1s5(27)))) # (!ADC_channel_in_int & (rtlc1n0_1n1s3(27)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011011011000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => rtlc1n0_1n1s3(27),
	datab => \ix40241z55203|d\(5),
	datac => ADC_channel_in_int,
	datad => rtlc1n0_1n1s5(27),
	combout => rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(5));

-- Location: LCCOMB_X66_Y58_N4
ix40241z49605 : cycloneive_lcell_comb
-- Equation(s):
-- rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(4) = \ix40241z55203|d\(4) $ (((ADC_channel_in_int & ((rtlc1n0_1n1s5(27)))) # (!ADC_channel_in_int & (rtlc1n0_1n1s3(27)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011011010011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ADC_channel_in_int,
	datab => \ix40241z55203|d\(4),
	datac => rtlc1n0_1n1s3(27),
	datad => rtlc1n0_1n1s5(27),
	combout => rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(4));

-- Location: LCCOMB_X67_Y58_N22
ix40241z49606 : cycloneive_lcell_comb
-- Equation(s):
-- rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(3) = \ix40241z55203|d\(3) $ (((ADC_channel_in_int & ((rtlc1n0_1n1s5(27)))) # (!ADC_channel_in_int & (rtlc1n0_1n1s3(27)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011011010011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ADC_channel_in_int,
	datab => \ix40241z55203|d\(3),
	datac => rtlc1n0_1n1s3(27),
	datad => rtlc1n0_1n1s5(27),
	combout => rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(3));

-- Location: LCCOMB_X66_Y58_N6
ix40241z49607 : cycloneive_lcell_comb
-- Equation(s):
-- rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(2) = \ix40241z55203|d\(2) $ (((ADC_channel_in_int & ((rtlc1n0_1n1s5(27)))) # (!ADC_channel_in_int & (rtlc1n0_1n1s3(27)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011011010011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ADC_channel_in_int,
	datab => \ix40241z55203|d\(2),
	datac => rtlc1n0_1n1s3(27),
	datad => rtlc1n0_1n1s5(27),
	combout => rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(2));

-- Location: LCCOMB_X67_Y58_N24
ix40241z49608 : cycloneive_lcell_comb
-- Equation(s):
-- rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(1) = \ix40241z55203|d\(1) $ (((ADC_channel_in_int & ((rtlc1n0_1n1s5(27)))) # (!ADC_channel_in_int & (rtlc1n0_1n1s3(27)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011011010011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ADC_channel_in_int,
	datab => \ix40241z55203|d\(1),
	datac => rtlc1n0_1n1s3(27),
	datad => rtlc1n0_1n1s5(27),
	combout => rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(1));

-- Location: LCCOMB_X66_Y58_N0
ix40241z49609 : cycloneive_lcell_comb
-- Equation(s):
-- rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(0) = \ix40241z55203|d\(0) $ (((ADC_channel_in_int & ((rtlc1n0_1n1s5(27)))) # (!ADC_channel_in_int & (rtlc1n0_1n1s3(27)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011011010011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ADC_channel_in_int,
	datab => \ix40241z55203|d\(0),
	datac => rtlc1n0_1n1s3(27),
	datad => rtlc1n0_1n1s5(27),
	combout => rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(0));

-- Location: LCCOMB_X66_Y62_N10
\ix40241z25289|ix13_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z25289|d\(0) = (rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(0) & (nx40241z1 $ (VCC))) # (!rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(0) & (nx40241z1 & VCC))
-- \ix40241z25289|nx15253z1\ = CARRY((rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(0) & nx40241z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(0),
	datab => nx40241z1,
	datad => VCC,
	combout => \ix40241z25289|d\(0),
	cout => \ix40241z25289|nx15253z1\);

-- Location: LCCOMB_X66_Y62_N12
\ix40241z25289|ix17_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z25289|d\(1) = (rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(1) & (!\ix40241z25289|nx15253z1\)) # (!rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(1) & ((\ix40241z25289|nx15253z1\) # (GND)))
-- \ix40241z25289|nx1078z1\ = CARRY((!\ix40241z25289|nx15253z1\) # (!rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(1),
	datad => VCC,
	cin => \ix40241z25289|nx15253z1\,
	combout => \ix40241z25289|d\(1),
	cout => \ix40241z25289|nx1078z1\);

-- Location: LCCOMB_X66_Y62_N14
\ix40241z25289|ix21_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z25289|d\(2) = (rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(2) & (\ix40241z25289|nx1078z1\ $ (GND))) # (!rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(2) & (!\ix40241z25289|nx1078z1\ & VCC))
-- \ix40241z25289|nx35466z1\ = CARRY((rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(2) & !\ix40241z25289|nx1078z1\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(2),
	datad => VCC,
	cin => \ix40241z25289|nx1078z1\,
	combout => \ix40241z25289|d\(2),
	cout => \ix40241z25289|nx35466z1\);

-- Location: LCCOMB_X66_Y62_N16
\ix40241z25289|ix25_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z25289|d\(3) = (rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(3) & (!\ix40241z25289|nx35466z1\)) # (!rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(3) & ((\ix40241z25289|nx35466z1\) # (GND)))
-- \ix40241z25289|nx61218z1\ = CARRY((!\ix40241z25289|nx35466z1\) # (!rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(3),
	datad => VCC,
	cin => \ix40241z25289|nx35466z1\,
	combout => \ix40241z25289|d\(3),
	cout => \ix40241z25289|nx61218z1\);

-- Location: LCCOMB_X66_Y62_N18
\ix40241z25289|ix29_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z25289|d\(4) = (rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(4) & (\ix40241z25289|nx61218z1\ $ (GND))) # (!rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(4) & (!\ix40241z25289|nx61218z1\ & VCC))
-- \ix40241z25289|nx20649z1\ = CARRY((rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(4) & !\ix40241z25289|nx61218z1\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(4),
	datad => VCC,
	cin => \ix40241z25289|nx61218z1\,
	combout => \ix40241z25289|d\(4),
	cout => \ix40241z25289|nx20649z1\);

-- Location: LCCOMB_X66_Y62_N20
\ix40241z25289|ix33_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z25289|d\(5) = (rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(5) & (!\ix40241z25289|nx20649z1\)) # (!rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(5) & ((\ix40241z25289|nx20649z1\) # (GND)))
-- \ix40241z25289|nx55037z1\ = CARRY((!\ix40241z25289|nx20649z1\) # (!rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(5),
	datad => VCC,
	cin => \ix40241z25289|nx20649z1\,
	combout => \ix40241z25289|d\(5),
	cout => \ix40241z25289|nx55037z1\);

-- Location: LCCOMB_X66_Y62_N22
\ix40241z25289|ix37_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z25289|d\(6) = (rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(6) & (\ix40241z25289|nx55037z1\ $ (GND))) # (!rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(6) & (!\ix40241z25289|nx55037z1\ & VCC))
-- \ix40241z25289|nx59704z1\ = CARRY((rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(6) & !\ix40241z25289|nx55037z1\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(6),
	datad => VCC,
	cin => \ix40241z25289|nx55037z1\,
	combout => \ix40241z25289|d\(6),
	cout => \ix40241z25289|nx59704z1\);

-- Location: LCCOMB_X66_Y62_N24
\ix40241z25289|ix41_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z25289|d\(7) = (rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(7) & (!\ix40241z25289|nx59704z1\)) # (!rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(7) & ((\ix40241z25289|nx59704z1\) # (GND)))
-- \ix40241z25289|nx25316z1\ = CARRY((!\ix40241z25289|nx59704z1\) # (!rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(7),
	datad => VCC,
	cin => \ix40241z25289|nx59704z1\,
	combout => \ix40241z25289|d\(7),
	cout => \ix40241z25289|nx25316z1\);

-- Location: LCCOMB_X66_Y62_N26
\ix40241z25289|ix45_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z25289|d\(8) = (rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(8) & (\ix40241z25289|nx25316z1\ $ (GND))) # (!rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(8) & (!\ix40241z25289|nx25316z1\ & VCC))
-- \ix40241z25289|nx9072z1\ = CARRY((rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(8) & !\ix40241z25289|nx25316z1\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(8),
	datad => VCC,
	cin => \ix40241z25289|nx25316z1\,
	combout => \ix40241z25289|d\(8),
	cout => \ix40241z25289|nx9072z1\);

-- Location: LCCOMB_X66_Y62_N28
\ix40241z25289|ix49_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z25289|d\(9) = (rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(9) & (!\ix40241z25289|nx9072z1\)) # (!rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(9) & ((\ix40241z25289|nx9072z1\) # (GND)))
-- \ix40241z25289|nx40133z1\ = CARRY((!\ix40241z25289|nx9072z1\) # (!rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(9),
	datad => VCC,
	cin => \ix40241z25289|nx9072z1\,
	combout => \ix40241z25289|d\(9),
	cout => \ix40241z25289|nx40133z1\);

-- Location: LCCOMB_X66_Y62_N30
\ix40241z25289|ix53_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z25289|d\(10) = (rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(10) & (\ix40241z25289|nx40133z1\ $ (GND))) # (!rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(10) & (!\ix40241z25289|nx40133z1\ & VCC))
-- \ix40241z25289|nx5745z1\ = CARRY((rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(10) & !\ix40241z25289|nx40133z1\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(10),
	datad => VCC,
	cin => \ix40241z25289|nx40133z1\,
	combout => \ix40241z25289|d\(10),
	cout => \ix40241z25289|nx5745z1\);

-- Location: LCCOMB_X66_Y61_N0
\ix40241z25289|ix57_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z25289|d\(11) = (rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(11) & (!\ix40241z25289|nx5745z1\)) # (!rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(11) & ((\ix40241z25289|nx5745z1\) # (GND)))
-- \ix40241z25289|nx10586z1\ = CARRY((!\ix40241z25289|nx5745z1\) # (!rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(11),
	datad => VCC,
	cin => \ix40241z25289|nx5745z1\,
	combout => \ix40241z25289|d\(11),
	cout => \ix40241z25289|nx10586z1\);

-- Location: LCCOMB_X66_Y61_N2
\ix40241z25289|ix61_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z25289|d\(12) = (rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(12) & (\ix40241z25289|nx10586z1\ $ (GND))) # (!rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(12) & (!\ix40241z25289|nx10586z1\ & VCC))
-- \ix40241z25289|nx20562z1\ = CARRY((rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(12) & !\ix40241z25289|nx10586z1\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(12),
	datad => VCC,
	cin => \ix40241z25289|nx10586z1\,
	combout => \ix40241z25289|d\(12),
	cout => \ix40241z25289|nx20562z1\);

-- Location: LCCOMB_X66_Y61_N4
\ix40241z25289|ix65_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z25289|d\(13) = (rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(13) & (!\ix40241z25289|nx20562z1\)) # (!rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(13) & ((\ix40241z25289|nx20562z1\) # (GND)))
-- \ix40241z25289|nx51710z1\ = CARRY((!\ix40241z25289|nx20562z1\) # (!rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(13)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(13),
	datad => VCC,
	cin => \ix40241z25289|nx20562z1\,
	combout => \ix40241z25289|d\(13),
	cout => \ix40241z25289|nx51710z1\);

-- Location: LCCOMB_X66_Y61_N6
\ix40241z25289|ix69_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z25289|d\(14) = (rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(14) & (\ix40241z25289|nx51710z1\ $ (GND))) # (!rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(14) & (!\ix40241z25289|nx51710z1\ & VCC))
-- \ix40241z25289|nx30157z1\ = CARRY((rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(14) & !\ix40241z25289|nx51710z1\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(14),
	datad => VCC,
	cin => \ix40241z25289|nx51710z1\,
	combout => \ix40241z25289|d\(14),
	cout => \ix40241z25289|nx30157z1\);

-- Location: LCCOMB_X66_Y61_N8
\ix40241z25289|ix73_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z25289|d\(15) = (rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(15) & (!\ix40241z25289|nx30157z1\)) # (!rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(15) & ((\ix40241z25289|nx30157z1\) # (GND)))
-- \ix40241z25289|nx64545z1\ = CARRY((!\ix40241z25289|nx30157z1\) # (!rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(15)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(15),
	datad => VCC,
	cin => \ix40241z25289|nx30157z1\,
	combout => \ix40241z25289|d\(15),
	cout => \ix40241z25289|nx64545z1\);

-- Location: LCCOMB_X66_Y61_N10
\ix40241z25289|ix77_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z25289|d\(16) = (rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(16) & (\ix40241z25289|nx64545z1\ $ (GND))) # (!rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(16) & (!\ix40241z25289|nx64545z1\ & VCC))
-- \ix40241z25289|nx50196z1\ = CARRY((rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(16) & !\ix40241z25289|nx64545z1\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(16),
	datad => VCC,
	cin => \ix40241z25289|nx64545z1\,
	combout => \ix40241z25289|d\(16),
	cout => \ix40241z25289|nx50196z1\);

-- Location: LCCOMB_X66_Y61_N12
\ix40241z25289|ix81_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z25289|d\(17) = (rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(17) & (!\ix40241z25289|nx50196z1\)) # (!rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(17) & ((\ix40241z25289|nx50196z1\) # (GND)))
-- \ix40241z25289|nx49728z1\ = CARRY((!\ix40241z25289|nx50196z1\) # (!rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(17)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(17),
	datad => VCC,
	cin => \ix40241z25289|nx50196z1\,
	combout => \ix40241z25289|d\(17),
	cout => \ix40241z25289|nx49728z1\);

-- Location: LCCOMB_X66_Y61_N14
\ix40241z25289|ix85_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z25289|d\(18) = (rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(18) & (\ix40241z25289|nx49728z1\ $ (GND))) # (!rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(18) & (!\ix40241z25289|nx49728z1\ & VCC))
-- \ix40241z25289|nx18580z1\ = CARRY((rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(18) & !\ix40241z25289|nx49728z1\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(18),
	datad => VCC,
	cin => \ix40241z25289|nx49728z1\,
	combout => \ix40241z25289|d\(18),
	cout => \ix40241z25289|nx18580z1\);

-- Location: LCCOMB_X66_Y61_N16
\ix40241z25289|ix89_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z25289|d\(19) = (rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(19) & (!\ix40241z25289|nx18580z1\)) # (!rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(19) & ((\ix40241z25289|nx18580z1\) # (GND)))
-- \ix40241z25289|nx30625z1\ = CARRY((!\ix40241z25289|nx18580z1\) # (!rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(19)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(19),
	datad => VCC,
	cin => \ix40241z25289|nx18580z1\,
	combout => \ix40241z25289|d\(19),
	cout => \ix40241z25289|nx30625z1\);

-- Location: LCCOMB_X66_Y61_N18
\ix40241z25289|ix93_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z25289|d\(20) = (rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(20) & (\ix40241z25289|nx30625z1\ $ (GND))) # (!rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(20) & (!\ix40241z25289|nx30625z1\ & VCC))
-- \ix40241z25289|nx46199z2\ = CARRY((rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(20) & !\ix40241z25289|nx30625z1\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(20),
	datad => VCC,
	cin => \ix40241z25289|nx30625z1\,
	combout => \ix40241z25289|d\(20),
	cout => \ix40241z25289|nx46199z2\);

-- Location: LCCOMB_X66_Y61_N20
\ix40241z25289|ix95_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \ix40241z25289|d\(21) = \ix40241z25289|nx46199z2\ $ (rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(21))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => rtlc1n0_divs_1i3_rtlcm_0_out_27_f1(21),
	cin => \ix40241z25289|nx46199z2\,
	combout => \ix40241z25289|d\(21));

-- Location: LCCOMB_X66_Y65_N8
ix39244z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \ADC_amplitude_out_dup_0_18_\ = (\ix40241z25289|d\(19) & (((\ix40241z25289|d\(18) & \ix40241z25289|d\(20))) # (!\ix40241z25289|d\(21)))) # (!\ix40241z25289|d\(19) & (!\ix40241z25289|d\(21) & ((\ix40241z25289|d\(18)) # (\ix40241z25289|d\(20)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000011111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z25289|d\(19),
	datab => \ix40241z25289|d\(18),
	datac => \ix40241z25289|d\(20),
	datad => \ix40241z25289|d\(21),
	combout => \ADC_amplitude_out_dup_0_18_\);

-- Location: LCCOMB_X66_Y65_N2
ix38247z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \ADC_amplitude_out_dup_0_17_\ = (\ix40241z25289|d\(19) & (((\ix40241z25289|d\(20) & \ix40241z25289|d\(17))) # (!\ix40241z25289|d\(21)))) # (!\ix40241z25289|d\(19) & (!\ix40241z25289|d\(21) & ((\ix40241z25289|d\(20)) # (\ix40241z25289|d\(17)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011001100110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z25289|d\(19),
	datab => \ix40241z25289|d\(21),
	datac => \ix40241z25289|d\(20),
	datad => \ix40241z25289|d\(17),
	combout => \ADC_amplitude_out_dup_0_17_\);

-- Location: LCCOMB_X66_Y65_N4
ix37250z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \ADC_amplitude_out_dup_0_16_\ = (\ix40241z25289|d\(20) & (((\ix40241z25289|d\(16) & \ix40241z25289|d\(19))) # (!\ix40241z25289|d\(21)))) # (!\ix40241z25289|d\(20) & (!\ix40241z25289|d\(21) & ((\ix40241z25289|d\(16)) # (\ix40241z25289|d\(19)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000011111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z25289|d\(20),
	datab => \ix40241z25289|d\(16),
	datac => \ix40241z25289|d\(19),
	datad => \ix40241z25289|d\(21),
	combout => \ADC_amplitude_out_dup_0_16_\);

-- Location: LCCOMB_X66_Y65_N14
ix36253z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \ADC_amplitude_out_dup_0_15_\ = (\ix40241z25289|d\(19) & (((\ix40241z25289|d\(20) & \ix40241z25289|d\(15))) # (!\ix40241z25289|d\(21)))) # (!\ix40241z25289|d\(19) & (!\ix40241z25289|d\(21) & ((\ix40241z25289|d\(20)) # (\ix40241z25289|d\(15)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011001100110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z25289|d\(19),
	datab => \ix40241z25289|d\(21),
	datac => \ix40241z25289|d\(20),
	datad => \ix40241z25289|d\(15),
	combout => \ADC_amplitude_out_dup_0_15_\);

-- Location: LCCOMB_X66_Y65_N24
ix35256z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \ADC_amplitude_out_dup_0_14_\ = (\ix40241z25289|d\(20) & (((\ix40241z25289|d\(19) & \ix40241z25289|d\(14))) # (!\ix40241z25289|d\(21)))) # (!\ix40241z25289|d\(20) & (!\ix40241z25289|d\(21) & ((\ix40241z25289|d\(19)) # (\ix40241z25289|d\(14)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011001100110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z25289|d\(20),
	datab => \ix40241z25289|d\(21),
	datac => \ix40241z25289|d\(19),
	datad => \ix40241z25289|d\(14),
	combout => \ADC_amplitude_out_dup_0_14_\);

-- Location: LCCOMB_X66_Y65_N10
ix34259z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \ADC_amplitude_out_dup_0_13_\ = (\ix40241z25289|d\(19) & (((\ix40241z25289|d\(20) & \ix40241z25289|d\(13))) # (!\ix40241z25289|d\(21)))) # (!\ix40241z25289|d\(19) & (!\ix40241z25289|d\(21) & ((\ix40241z25289|d\(20)) # (\ix40241z25289|d\(13)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011001100110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z25289|d\(19),
	datab => \ix40241z25289|d\(21),
	datac => \ix40241z25289|d\(20),
	datad => \ix40241z25289|d\(13),
	combout => \ADC_amplitude_out_dup_0_13_\);

-- Location: LCCOMB_X66_Y65_N12
ix33262z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \ADC_amplitude_out_dup_0_12_\ = (\ix40241z25289|d\(20) & (((\ix40241z25289|d\(12) & \ix40241z25289|d\(19))) # (!\ix40241z25289|d\(21)))) # (!\ix40241z25289|d\(20) & (!\ix40241z25289|d\(21) & ((\ix40241z25289|d\(12)) # (\ix40241z25289|d\(19)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000011111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z25289|d\(20),
	datab => \ix40241z25289|d\(12),
	datac => \ix40241z25289|d\(19),
	datad => \ix40241z25289|d\(21),
	combout => \ADC_amplitude_out_dup_0_12_\);

-- Location: LCCOMB_X66_Y65_N22
ix32265z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \ADC_amplitude_out_dup_0_11_\ = (\ix40241z25289|d\(19) & (((\ix40241z25289|d\(20) & \ix40241z25289|d\(11))) # (!\ix40241z25289|d\(21)))) # (!\ix40241z25289|d\(19) & (!\ix40241z25289|d\(21) & ((\ix40241z25289|d\(20)) # (\ix40241z25289|d\(11)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011001100110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z25289|d\(19),
	datab => \ix40241z25289|d\(21),
	datac => \ix40241z25289|d\(20),
	datad => \ix40241z25289|d\(11),
	combout => \ADC_amplitude_out_dup_0_11_\);

-- Location: LCCOMB_X66_Y65_N0
ix31268z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \ADC_amplitude_out_dup_0_10_\ = (\ix40241z25289|d\(19) & (((\ix40241z25289|d\(20) & \ix40241z25289|d\(10))) # (!\ix40241z25289|d\(21)))) # (!\ix40241z25289|d\(19) & (!\ix40241z25289|d\(21) & ((\ix40241z25289|d\(20)) # (\ix40241z25289|d\(10)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011001100110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z25289|d\(19),
	datab => \ix40241z25289|d\(21),
	datac => \ix40241z25289|d\(20),
	datad => \ix40241z25289|d\(10),
	combout => \ADC_amplitude_out_dup_0_10_\);

-- Location: LCCOMB_X66_Y62_N8
ix30848z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \ADC_amplitude_out_dup_0_9_\ = (\ix40241z25289|d\(20) & (((\ix40241z25289|d\(19) & \ix40241z25289|d\(9))) # (!\ix40241z25289|d\(21)))) # (!\ix40241z25289|d\(20) & (!\ix40241z25289|d\(21) & ((\ix40241z25289|d\(19)) # (\ix40241z25289|d\(9)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000111100001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z25289|d\(20),
	datab => \ix40241z25289|d\(19),
	datac => \ix40241z25289|d\(21),
	datad => \ix40241z25289|d\(9),
	combout => \ADC_amplitude_out_dup_0_9_\);

-- Location: LCCOMB_X66_Y65_N18
ix31845z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \ADC_amplitude_out_dup_0_8_\ = (\ix40241z25289|d\(19) & (((\ix40241z25289|d\(20) & \ix40241z25289|d\(8))) # (!\ix40241z25289|d\(21)))) # (!\ix40241z25289|d\(19) & (!\ix40241z25289|d\(21) & ((\ix40241z25289|d\(20)) # (\ix40241z25289|d\(8)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011001100110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z25289|d\(19),
	datab => \ix40241z25289|d\(21),
	datac => \ix40241z25289|d\(20),
	datad => \ix40241z25289|d\(8),
	combout => \ADC_amplitude_out_dup_0_8_\);

-- Location: LCCOMB_X66_Y62_N2
ix32842z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \ADC_amplitude_out_dup_0_7_\ = (\ix40241z25289|d\(20) & (((\ix40241z25289|d\(19) & \ix40241z25289|d\(7))) # (!\ix40241z25289|d\(21)))) # (!\ix40241z25289|d\(20) & (!\ix40241z25289|d\(21) & ((\ix40241z25289|d\(19)) # (\ix40241z25289|d\(7)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000111100001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z25289|d\(20),
	datab => \ix40241z25289|d\(19),
	datac => \ix40241z25289|d\(21),
	datad => \ix40241z25289|d\(7),
	combout => \ADC_amplitude_out_dup_0_7_\);

-- Location: LCCOMB_X66_Y65_N20
ix33839z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \ADC_amplitude_out_dup_0_6_\ = (\ix40241z25289|d\(19) & (((\ix40241z25289|d\(20) & \ix40241z25289|d\(6))) # (!\ix40241z25289|d\(21)))) # (!\ix40241z25289|d\(19) & (!\ix40241z25289|d\(21) & ((\ix40241z25289|d\(20)) # (\ix40241z25289|d\(6)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011001100110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z25289|d\(19),
	datab => \ix40241z25289|d\(21),
	datac => \ix40241z25289|d\(20),
	datad => \ix40241z25289|d\(6),
	combout => \ADC_amplitude_out_dup_0_6_\);

-- Location: LCCOMB_X66_Y65_N30
ix34836z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \ADC_amplitude_out_dup_0_5_\ = (\ix40241z25289|d\(19) & (((\ix40241z25289|d\(20) & \ix40241z25289|d\(5))) # (!\ix40241z25289|d\(21)))) # (!\ix40241z25289|d\(19) & (!\ix40241z25289|d\(21) & ((\ix40241z25289|d\(20)) # (\ix40241z25289|d\(5)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011001100110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z25289|d\(19),
	datab => \ix40241z25289|d\(21),
	datac => \ix40241z25289|d\(20),
	datad => \ix40241z25289|d\(5),
	combout => \ADC_amplitude_out_dup_0_5_\);

-- Location: LCCOMB_X66_Y65_N16
ix35833z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \ADC_amplitude_out_dup_0_4_\ = (\ix40241z25289|d\(19) & (((\ix40241z25289|d\(20) & \ix40241z25289|d\(4))) # (!\ix40241z25289|d\(21)))) # (!\ix40241z25289|d\(19) & (!\ix40241z25289|d\(21) & ((\ix40241z25289|d\(20)) # (\ix40241z25289|d\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011001100110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z25289|d\(19),
	datab => \ix40241z25289|d\(21),
	datac => \ix40241z25289|d\(20),
	datad => \ix40241z25289|d\(4),
	combout => \ADC_amplitude_out_dup_0_4_\);

-- Location: LCCOMB_X66_Y65_N26
ix36830z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \ADC_amplitude_out_dup_0_3_\ = (\ix40241z25289|d\(19) & (((\ix40241z25289|d\(20) & \ix40241z25289|d\(3))) # (!\ix40241z25289|d\(21)))) # (!\ix40241z25289|d\(19) & (!\ix40241z25289|d\(21) & ((\ix40241z25289|d\(20)) # (\ix40241z25289|d\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011001100110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z25289|d\(19),
	datab => \ix40241z25289|d\(21),
	datac => \ix40241z25289|d\(20),
	datad => \ix40241z25289|d\(3),
	combout => \ADC_amplitude_out_dup_0_3_\);

-- Location: LCCOMB_X66_Y62_N4
ix37827z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \ADC_amplitude_out_dup_0_2_\ = (\ix40241z25289|d\(20) & (((\ix40241z25289|d\(2) & \ix40241z25289|d\(19))) # (!\ix40241z25289|d\(21)))) # (!\ix40241z25289|d\(20) & (!\ix40241z25289|d\(21) & ((\ix40241z25289|d\(2)) # (\ix40241z25289|d\(19)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011001100110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z25289|d\(20),
	datab => \ix40241z25289|d\(21),
	datac => \ix40241z25289|d\(2),
	datad => \ix40241z25289|d\(19),
	combout => \ADC_amplitude_out_dup_0_2_\);

-- Location: LCCOMB_X66_Y62_N6
ix38824z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \ADC_amplitude_out_dup_0_1_\ = (\ix40241z25289|d\(1) & (((\ix40241z25289|d\(20) & \ix40241z25289|d\(19))) # (!\ix40241z25289|d\(21)))) # (!\ix40241z25289|d\(1) & (!\ix40241z25289|d\(21) & ((\ix40241z25289|d\(20)) # (\ix40241z25289|d\(19)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000111100001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z25289|d\(1),
	datab => \ix40241z25289|d\(20),
	datac => \ix40241z25289|d\(21),
	datad => \ix40241z25289|d\(19),
	combout => \ADC_amplitude_out_dup_0_1_\);

-- Location: LCCOMB_X66_Y65_N28
ix39821z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \ADC_amplitude_out_dup_0_0_\ = (\ix40241z25289|d\(19) & (((\ix40241z25289|d\(20) & \ix40241z25289|d\(0))) # (!\ix40241z25289|d\(21)))) # (!\ix40241z25289|d\(19) & (!\ix40241z25289|d\(21) & ((\ix40241z25289|d\(20)) # (\ix40241z25289|d\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011001100110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \ix40241z25289|d\(19),
	datab => \ix40241z25289|d\(21),
	datac => \ix40241z25289|d\(20),
	datad => \ix40241z25289|d\(0),
	combout => \ADC_amplitude_out_dup_0_0_\);

ww_ADC_amplitude_out(0) <= \ADC_amplitude_out_obuf_0_~o\;

ww_ADC_amplitude_out(1) <= \ADC_amplitude_out_obuf_1_~o\;

ww_ADC_amplitude_out(2) <= \ADC_amplitude_out_obuf_2_~o\;

ww_ADC_amplitude_out(3) <= \ADC_amplitude_out_obuf_3_~o\;

ww_ADC_amplitude_out(4) <= \ADC_amplitude_out_obuf_4_~o\;

ww_ADC_amplitude_out(5) <= \ADC_amplitude_out_obuf_5_~o\;

ww_ADC_amplitude_out(6) <= \ADC_amplitude_out_obuf_6_~o\;

ww_ADC_amplitude_out(7) <= \ADC_amplitude_out_obuf_7_~o\;

ww_ADC_amplitude_out(8) <= \ADC_amplitude_out_obuf_8_~o\;

ww_ADC_amplitude_out(9) <= \ADC_amplitude_out_obuf_9_~o\;

ww_ADC_amplitude_out(10) <= \ADC_amplitude_out_obuf_10_~o\;

ww_ADC_amplitude_out(11) <= \ADC_amplitude_out_obuf_11_~o\;

ww_ADC_amplitude_out(12) <= \ADC_amplitude_out_obuf_12_~o\;

ww_ADC_amplitude_out(13) <= \ADC_amplitude_out_obuf_13_~o\;

ww_ADC_amplitude_out(14) <= \ADC_amplitude_out_obuf_14_~o\;

ww_ADC_amplitude_out(15) <= \ADC_amplitude_out_obuf_15_~o\;

ww_ADC_amplitude_out(16) <= \ADC_amplitude_out_obuf_16_~o\;

ww_ADC_amplitude_out(17) <= \ADC_amplitude_out_obuf_17_~o\;

ww_ADC_amplitude_out(18) <= \ADC_amplitude_out_obuf_18_~o\;

ww_ADC_amplitude_out(19) <= \ADC_amplitude_out_obuf_19_~o\;

ww_ADC_channel_out <= \ADC_channel_out_obuf~o\;

ww_balance_out(0) <= \balance_out_obuf_0_~o\;

ww_balance_out(1) <= \balance_out_obuf_1_~o\;

ww_balance_out(2) <= \balance_out_obuf_2_~o\;

ww_balance_out(3) <= \balance_out_obuf_3_~o\;

ww_volume_out(0) <= \volume_out_obuf_0_~o\;

ww_volume_out(1) <= \volume_out_obuf_1_~o\;

ww_volume_out(2) <= \volume_out_obuf_2_~o\;

ww_volume_out(3) <= \volume_out_obuf_3_~o\;
END structure;


