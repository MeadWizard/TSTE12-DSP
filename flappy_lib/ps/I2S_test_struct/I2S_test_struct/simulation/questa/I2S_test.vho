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

-- DATE "11/27/2026 09:30:21"

-- 
-- Device: Altera EP4CE115F29C7 Package FBGA780
-- 

-- 
-- This VHDL file should be used for QuestaSim (VHDL) only
-- 

LIBRARY ALTERA;
LIBRARY CYCLONEIVE;
LIBRARY IEEE;
USE ALTERA.ALTERA_PRIMITIVES_COMPONENTS.ALL;
USE CYCLONEIVE.CYCLONEIVE_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	I2S_test IS
    PORT (
	ADCDAT : IN std_logic;
	ADCLRC : IN std_logic;
	BCLK : IN std_logic;
	DACLRC : IN std_logic;
	fpga_clk : IN std_logic;
	reset : IN std_logic;
	DACDAT : OUT std_logic;
	XTIMCLK : OUT std_logic;
	hex6 : OUT std_logic_vector(6 DOWNTO 0);
	hex7 : OUT std_logic_vector(6 DOWNTO 0);
	led0 : OUT std_logic;
	led1 : OUT std_logic;
	led2 : OUT std_logic;
	led3 : OUT std_logic;
	vga_b : OUT std_logic_vector(7 DOWNTO 0);
	vga_blank : OUT std_logic;
	vga_clk : OUT std_logic;
	vga_g : OUT std_logic_vector(7 DOWNTO 0);
	vga_hsync_n : OUT std_logic;
	vga_r : OUT std_logic_vector(7 DOWNTO 0);
	vga_sync : OUT std_logic;
	vga_vsync_n : OUT std_logic;
	I2C_clk : INOUT std_logic;
	I2C_dat : INOUT std_logic
	);
END I2S_test;

-- Design Ports Information
-- DACDAT	=>  Location: PIN_D1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- XTIMCLK	=>  Location: PIN_E1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex6[0]	=>  Location: PIN_AA17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex6[1]	=>  Location: PIN_AB16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex6[2]	=>  Location: PIN_AA16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex6[3]	=>  Location: PIN_AB17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex6[4]	=>  Location: PIN_AB15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex6[5]	=>  Location: PIN_AA15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex6[6]	=>  Location: PIN_AC17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex7[0]	=>  Location: PIN_AD17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex7[1]	=>  Location: PIN_AE17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex7[2]	=>  Location: PIN_AG17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex7[3]	=>  Location: PIN_AH17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex7[4]	=>  Location: PIN_AF17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex7[5]	=>  Location: PIN_AG18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hex7[6]	=>  Location: PIN_AA14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- led0	=>  Location: PIN_E21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- led1	=>  Location: PIN_E22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- led2	=>  Location: PIN_E25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- led3	=>  Location: PIN_E24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_b[0]	=>  Location: PIN_B10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_b[1]	=>  Location: PIN_A10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_b[2]	=>  Location: PIN_C11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_b[3]	=>  Location: PIN_B11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_b[4]	=>  Location: PIN_A11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_b[5]	=>  Location: PIN_C12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_b[6]	=>  Location: PIN_D11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_b[7]	=>  Location: PIN_D12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_blank	=>  Location: PIN_F11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_clk	=>  Location: PIN_A12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_g[0]	=>  Location: PIN_G8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_g[1]	=>  Location: PIN_G11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_g[2]	=>  Location: PIN_F8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_g[3]	=>  Location: PIN_H12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_g[4]	=>  Location: PIN_C8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_g[5]	=>  Location: PIN_B8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_g[6]	=>  Location: PIN_F10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_g[7]	=>  Location: PIN_C9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_hsync_n	=>  Location: PIN_G13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_r[0]	=>  Location: PIN_E12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_r[1]	=>  Location: PIN_E11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_r[2]	=>  Location: PIN_D10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_r[3]	=>  Location: PIN_F12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_r[4]	=>  Location: PIN_G10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_r[5]	=>  Location: PIN_J12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_r[6]	=>  Location: PIN_H8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_r[7]	=>  Location: PIN_H10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_sync	=>  Location: PIN_C10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_vsync_n	=>  Location: PIN_C13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- I2C_clk	=>  Location: PIN_B7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- I2C_dat	=>  Location: PIN_A8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADCDAT	=>  Location: PIN_D2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ADCLRC	=>  Location: PIN_C2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- BCLK	=>  Location: PIN_F2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- DACLRC	=>  Location: PIN_E3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- fpga_clk	=>  Location: PIN_Y2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- reset	=>  Location: PIN_M23,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF I2S_test IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_ADCDAT : std_logic;
SIGNAL ww_ADCLRC : std_logic;
SIGNAL ww_BCLK : std_logic;
SIGNAL ww_DACLRC : std_logic;
SIGNAL ww_fpga_clk : std_logic;
SIGNAL ww_reset : std_logic;
SIGNAL ww_DACDAT : std_logic;
SIGNAL ww_XTIMCLK : std_logic;
SIGNAL ww_hex6 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_hex7 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_led0 : std_logic;
SIGNAL ww_led1 : std_logic;
SIGNAL ww_led2 : std_logic;
SIGNAL ww_led3 : std_logic;
SIGNAL ww_vga_b : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_vga_blank : std_logic;
SIGNAL ww_vga_clk : std_logic;
SIGNAL ww_vga_g : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_vga_hsync_n : std_logic;
SIGNAL ww_vga_r : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_vga_sync : std_logic;
SIGNAL ww_vga_vsync_n : std_logic;
SIGNAL \U_1_altpll_component|auto_generated|pll1_INCLK_bus\ : std_logic_vector(1 DOWNTO 0);
SIGNAL \U_1_altpll_component|auto_generated|pll1_CLK_bus\ : std_logic_vector(4 DOWNTO 0);
SIGNAL \U_1_altpll_component|auto_generated|locked~clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \I2C_clk~input_o\ : std_logic;
SIGNAL \I2C_dat~input_o\ : std_logic;
SIGNAL \~ALTERA_ASDO_DATA1~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_ASDO_DATA1~~padout\ : std_logic;
SIGNAL \~ALTERA_FLASH_nCE_nCSO~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_FLASH_nCE_nCSO~~padout\ : std_logic;
SIGNAL \~ALTERA_DCLK~~padout\ : std_logic;
SIGNAL \~ALTERA_DATA0~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_DATA0~~padout\ : std_logic;
SIGNAL \~ALTERA_nCEO~~padout\ : std_logic;
SIGNAL \~ALTERA_DCLK~~obuf_o\ : std_logic;
SIGNAL \~ALTERA_nCEO~~obuf_o\ : std_logic;
SIGNAL reset_int : std_logic;
SIGNAL fpga_clk_int : std_logic;
SIGNAL \U_1_altpll_component|auto_generated|wire_pll1_fbout\ : std_logic;
SIGNAL \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\ : std_logic;
SIGNAL DACLRC_int : std_logic;
SIGNAL BCLK_int : std_logic;
SIGNAL \U_1_altpll_component|auto_generated|wire_pll1_locked\ : std_logic;
SIGNAL \U_1_altpll_component|auto_generated|pll_lock_sync~feeder_combout\ : std_logic;
SIGNAL \U_1_altpll_component|auto_generated|pll_lock_sync~q\ : std_logic;
SIGNAL \U_1_altpll_component|auto_generated|locked~combout\ : std_logic;
SIGNAL \U_0_U_0_reg_old_bclk~feeder_combout\ : std_logic;
SIGNAL \U_1_altpll_component|auto_generated|locked~clkctrl_outclk\ : std_logic;
SIGNAL \U_0_U_0_reg_old_bclk~q\ : std_logic;
SIGNAL nx50511z1 : std_logic;
SIGNAL \U_0_U_0_reg_bclk_pulse_fall~q\ : std_logic;
SIGNAL nx22801z1 : std_logic;
SIGNAL \U_0_U_2_reg_DACLRC_old_bit_counter~q\ : std_logic;
SIGNAL nx49700z2 : std_logic;
SIGNAL nx47706z1 : std_logic;
SIGNAL nx47706z3 : std_logic;
SIGNAL nx47706z2 : std_logic;
SIGNAL \U_0_U_2_reg_counter_0_~q\ : std_logic;
SIGNAL nx48703z1 : std_logic;
SIGNAL \U_0_U_2_reg_counter_1_~q\ : std_logic;
SIGNAL nx49700z1 : std_logic;
SIGNAL \U_0_U_2_reg_counter_2_~q\ : std_logic;
SIGNAL nx50697z2 : std_logic;
SIGNAL nx50697z1 : std_logic;
SIGNAL \U_0_U_2_reg_counter_3_~q\ : std_logic;
SIGNAL nx51694z4 : std_logic;
SIGNAL nx51694z2 : std_logic;
SIGNAL nx51694z1 : std_logic;
SIGNAL \U_0_U_2_reg_counter_4_~q\ : std_logic;
SIGNAL ADCDAT_int : std_logic;
SIGNAL \U_0_U_1_reg_sreg_0_~feeder_combout\ : std_logic;
SIGNAL nx1817z1 : std_logic;
SIGNAL \U_0_U_0_reg_bclk_pulse~q\ : std_logic;
SIGNAL \U_0_U_1_reg_sreg_0_~q\ : std_logic;
SIGNAL \U_0_U_1_reg_sreg_1_~feeder_combout\ : std_logic;
SIGNAL \U_0_U_1_reg_sreg_1_~q\ : std_logic;
SIGNAL \U_0_U_1_reg_sreg_2_~feeder_combout\ : std_logic;
SIGNAL \U_0_U_1_reg_sreg_2_~q\ : std_logic;
SIGNAL \U_0_U_1_reg_sreg_3_~q\ : std_logic;
SIGNAL \U_0_U_1_reg_sreg_4_~q\ : std_logic;
SIGNAL \U_0_U_1_reg_sreg_5_~feeder_combout\ : std_logic;
SIGNAL \U_0_U_1_reg_sreg_5_~q\ : std_logic;
SIGNAL \U_0_U_1_reg_sreg_6_~feeder_combout\ : std_logic;
SIGNAL \U_0_U_1_reg_sreg_6_~q\ : std_logic;
SIGNAL \U_0_U_1_reg_sreg_7_~feeder_combout\ : std_logic;
SIGNAL \U_0_U_1_reg_sreg_7_~q\ : std_logic;
SIGNAL \U_0_U_1_reg_sreg_8_~q\ : std_logic;
SIGNAL \U_0_U_1_reg_sreg_9_~feeder_combout\ : std_logic;
SIGNAL \U_0_U_1_reg_sreg_9_~q\ : std_logic;
SIGNAL \U_0_U_1_reg_sreg_10_~feeder_combout\ : std_logic;
SIGNAL \U_0_U_1_reg_sreg_10_~q\ : std_logic;
SIGNAL \U_0_U_1_reg_sreg_11_~feeder_combout\ : std_logic;
SIGNAL \U_0_U_1_reg_sreg_11_~q\ : std_logic;
SIGNAL \U_0_U_1_reg_sreg_12_~feeder_combout\ : std_logic;
SIGNAL \U_0_U_1_reg_sreg_12_~q\ : std_logic;
SIGNAL \U_0_U_1_reg_sreg_13_~feeder_combout\ : std_logic;
SIGNAL \U_0_U_1_reg_sreg_13_~q\ : std_logic;
SIGNAL \U_0_U_1_reg_ADC_amplitude_13_~feeder_combout\ : std_logic;
SIGNAL ADCLRC_int : std_logic;
SIGNAL \U_0_U_1_reg_ADCLRC_old~q\ : std_logic;
SIGNAL nx30125z1 : std_logic;
SIGNAL nx30125z4 : std_logic;
SIGNAL nx33116z2 : std_logic;
SIGNAL nx34113z1 : std_logic;
SIGNAL \U_0_U_1_reg_counter_4_~q\ : std_logic;
SIGNAL \a_4_\ : std_logic;
SIGNAL nx30125z2 : std_logic;
SIGNAL \U_0_U_1_reg_counter_0_~q\ : std_logic;
SIGNAL nx31122z1 : std_logic;
SIGNAL \U_0_U_1_reg_counter_1_~q\ : std_logic;
SIGNAL nx30125z3 : std_logic;
SIGNAL nx32119z1 : std_logic;
SIGNAL \U_0_U_1_reg_counter_2_~q\ : std_logic;
SIGNAL nx33116z1 : std_logic;
SIGNAL \U_0_U_1_reg_counter_3_~q\ : std_logic;
SIGNAL nx50152z2 : std_logic;
SIGNAL nx50152z1 : std_logic;
SIGNAL \U_0_U_1_reg_ADC_amplitude_13_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_right_13_~feeder_combout\ : std_logic;
SIGNAL \U_0_U_1_reg_ADC_channel~q\ : std_logic;
SIGNAL \U_0_U_2_reg_DAC_channel_old~q\ : std_logic;
SIGNAL nx44764z1 : std_logic;
SIGNAL \U_0_U_2_reg_reg_right_13_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_left_13_~feeder_combout\ : std_logic;
SIGNAL nx43027z1 : std_logic;
SIGNAL \U_0_U_2_reg_reg_left_13_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_DACLRC_old~q\ : std_logic;
SIGNAL nx17550z1 : std_logic;
SIGNAL \U_0_U_2_reg_output_13_~q\ : std_logic;
SIGNAL \U_0_U_1_reg_ADC_amplitude_12_~feeder_combout\ : std_logic;
SIGNAL \U_0_U_1_reg_ADC_amplitude_12_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_right_12_~feeder_combout\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_right_12_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_left_12_~feeder_combout\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_left_12_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_output_12_~q\ : std_logic;
SIGNAL nx42272z16 : std_logic;
SIGNAL \U_0_U_1_reg_sreg_14_~feeder_combout\ : std_logic;
SIGNAL \U_0_U_1_reg_sreg_14_~q\ : std_logic;
SIGNAL \U_0_U_1_reg_sreg_15_~q\ : std_logic;
SIGNAL \U_0_U_1_reg_ADC_amplitude_15_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_left_15_~feeder_combout\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_left_15_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_right_15_~feeder_combout\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_right_15_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_output_15_~q\ : std_logic;
SIGNAL \U_0_U_1_reg_ADC_amplitude_14_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_right_14_~feeder_combout\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_right_14_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_left_14_~feeder_combout\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_left_14_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_output_14_~q\ : std_logic;
SIGNAL nx42272z15 : std_logic;
SIGNAL \U_0_U_1_reg_ADC_amplitude_9_~feeder_combout\ : std_logic;
SIGNAL \U_0_U_1_reg_ADC_amplitude_9_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_right_9_~feeder_combout\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_right_9_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_left_9_~feeder_combout\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_left_9_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_output_9_~q\ : std_logic;
SIGNAL \U_0_U_1_reg_ADC_amplitude_8_~feeder_combout\ : std_logic;
SIGNAL \U_0_U_1_reg_ADC_amplitude_8_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_right_8_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_left_8_~feeder_combout\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_left_8_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_output_8_~q\ : std_logic;
SIGNAL nx42272z14 : std_logic;
SIGNAL \U_0_U_1_reg_ADC_amplitude_11_~feeder_combout\ : std_logic;
SIGNAL \U_0_U_1_reg_ADC_amplitude_11_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_left_11_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_right_11_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_output_11_~q\ : std_logic;
SIGNAL \U_0_U_1_reg_ADC_amplitude_10_~feeder_combout\ : std_logic;
SIGNAL \U_0_U_1_reg_ADC_amplitude_10_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_right_10_~feeder_combout\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_right_10_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_left_10_~feeder_combout\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_left_10_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_output_10_~q\ : std_logic;
SIGNAL nx42272z13 : std_logic;
SIGNAL \U_0_U_1_reg_ADC_amplitude_3_~feeder_combout\ : std_logic;
SIGNAL \U_0_U_1_reg_ADC_amplitude_3_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_right_3_~feeder_combout\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_right_3_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_left_3_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_output_3_~q\ : std_logic;
SIGNAL \U_0_U_1_reg_ADC_amplitude_0_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_right_0_~feeder_combout\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_right_0_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_left_0_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_output_0_~q\ : std_logic;
SIGNAL \U_0_U_1_reg_ADC_amplitude_1_~feeder_combout\ : std_logic;
SIGNAL \U_0_U_1_reg_ADC_amplitude_1_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_right_1_~feeder_combout\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_right_1_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_left_1_~feeder_combout\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_left_1_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_output_1_~q\ : std_logic;
SIGNAL nx42272z10 : std_logic;
SIGNAL \U_0_U_1_reg_ADC_amplitude_2_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_right_2_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_left_2_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_output_2_~q\ : std_logic;
SIGNAL nx42272z9 : std_logic;
SIGNAL \U_0_U_1_reg_ADC_amplitude_6_~feeder_combout\ : std_logic;
SIGNAL \U_0_U_1_reg_ADC_amplitude_6_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_right_6_~feeder_combout\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_right_6_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_left_6_~feeder_combout\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_left_6_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_output_6_~q\ : std_logic;
SIGNAL \U_0_U_1_reg_ADC_amplitude_4_~feeder_combout\ : std_logic;
SIGNAL \U_0_U_1_reg_ADC_amplitude_4_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_right_4_~feeder_combout\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_right_4_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_left_4_~feeder_combout\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_left_4_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_output_4_~q\ : std_logic;
SIGNAL \U_0_U_1_reg_ADC_amplitude_5_~feeder_combout\ : std_logic;
SIGNAL \U_0_U_1_reg_ADC_amplitude_5_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_left_5_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_right_5_~feeder_combout\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_right_5_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_output_5_~q\ : std_logic;
SIGNAL nx42272z12 : std_logic;
SIGNAL \U_0_U_1_reg_ADC_amplitude_7_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_left_7_~feeder_combout\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_left_7_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_right_7_~feeder_combout\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_right_7_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_output_7_~q\ : std_logic;
SIGNAL nx42272z11 : std_logic;
SIGNAL nx42272z8 : std_logic;
SIGNAL nx42272z7 : std_logic;
SIGNAL \U_0_U_1_reg_sreg_16_~q\ : std_logic;
SIGNAL \U_0_U_1_reg_ADC_amplitude_16_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_right_16_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_left_16_~feeder_combout\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_left_16_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_output_16_~q\ : std_logic;
SIGNAL \U_0_U_1_reg_sreg_17_~q\ : std_logic;
SIGNAL \U_0_U_1_reg_ADC_amplitude_17_~feeder_combout\ : std_logic;
SIGNAL \U_0_U_1_reg_ADC_amplitude_17_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_right_17_~feeder_combout\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_right_17_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_left_17_~feeder_combout\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_left_17_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_output_17_~q\ : std_logic;
SIGNAL nx42272z5 : std_logic;
SIGNAL \U_0_U_1_reg_sreg_18_~feeder_combout\ : std_logic;
SIGNAL \U_0_U_1_reg_sreg_18_~q\ : std_logic;
SIGNAL \U_0_U_1_reg_ADC_amplitude_18_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_right_18_~feeder_combout\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_right_18_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_left_18_~feeder_combout\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_left_18_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_output_18_~q\ : std_logic;
SIGNAL \U_0_U_1_reg_sreg_19_~feeder_combout\ : std_logic;
SIGNAL \U_0_U_1_reg_sreg_19_~q\ : std_logic;
SIGNAL \U_0_U_1_reg_ADC_amplitude_19_~feeder_combout\ : std_logic;
SIGNAL \U_0_U_1_reg_ADC_amplitude_19_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_right_19_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_left_19_~feeder_combout\ : std_logic;
SIGNAL \U_0_U_2_reg_reg_left_19_~q\ : std_logic;
SIGNAL \U_0_U_2_reg_output_19_~q\ : std_logic;
SIGNAL nx42272z4 : std_logic;
SIGNAL nx42272z3 : std_logic;
SIGNAL nx42272z2 : std_logic;
SIGNAL nx42272z1 : std_logic;
SIGNAL \U_0_U_2_reg_output_bit~q\ : std_logic;
SIGNAL \U_7_reg_counter~0_combout\ : std_logic;
SIGNAL \U_7_reg_counter~q\ : std_logic;
SIGNAL nx18425z1 : std_logic;
SIGNAL \U_7_reg_XTIMCLK~q\ : std_logic;
SIGNAL \U_9_reg_prev_bclk~0_combout\ : std_logic;
SIGNAL \U_9_reg_prev_bclk~q\ : std_logic;
SIGNAL nx33324z2 : std_logic;
SIGNAL \U_9_reg_counter_0_~q\ : std_logic;
SIGNAL \U_9_reg_counter_4_~q\ : std_logic;
SIGNAL \U_9_rtlc2_106_dec_11|nx13532z2\ : std_logic;
SIGNAL \U_9_reg_counter_1_~q\ : std_logic;
SIGNAL \U_9_rtlc2_106_dec_11|nx2799z2\ : std_logic;
SIGNAL \U_9_reg_counter_2_~q\ : std_logic;
SIGNAL \U_9_rtlc2_106_dec_11|nx28349z2\ : std_logic;
SIGNAL \U_9_reg_counter_3_~q\ : std_logic;
SIGNAL \U_9_rtlc2_106_dec_11|nx12018z2\ : std_logic;
SIGNAL nx33324z5 : std_logic;
SIGNAL nx33324z4 : std_logic;
SIGNAL \U_9_reg_counter_15_~q\ : std_logic;
SIGNAL \U_9_rtlc2_106_dec_11|nx22370z2\ : std_logic;
SIGNAL \U_9_reg_counter_5_~q\ : std_logic;
SIGNAL \U_9_rtlc2_106_dec_11|nx56758z2\ : std_logic;
SIGNAL \U_9_rtlc2_106_dec_11|d[6]~_wirecell_combout\ : std_logic;
SIGNAL \U_9_reg_counter_6_~q\ : std_logic;
SIGNAL \U_9_rtlc2_106_dec_11|nx57983z2\ : std_logic;
SIGNAL \U_9_reg_counter_7_~q\ : std_logic;
SIGNAL \U_9_rtlc2_106_dec_11|nx41941z2\ : std_logic;
SIGNAL \U_9_rtlc2_106_dec_11|d[8]~_wirecell_combout\ : std_logic;
SIGNAL \U_9_reg_counter_8_~q\ : std_logic;
SIGNAL \U_9_rtlc2_106_dec_11|nx58272z2\ : std_logic;
SIGNAL \U_9_reg_counter_9_~q\ : std_logic;
SIGNAL \U_9_rtlc2_106_dec_11|nx38412z2\ : std_logic;
SIGNAL \U_9_rtlc2_106_dec_11|d[10]~_wirecell_combout\ : std_logic;
SIGNAL \U_9_reg_counter_10_~q\ : std_logic;
SIGNAL \U_9_rtlc2_106_dec_11|nx61512z2\ : std_logic;
SIGNAL \U_9_rtlc2_106_dec_11|d[11]~_wirecell_combout\ : std_logic;
SIGNAL \U_9_reg_counter_11_~q\ : std_logic;
SIGNAL \U_9_rtlc2_106_dec_11|nx62554z2\ : std_logic;
SIGNAL \U_9_reg_counter_12_~q\ : std_logic;
SIGNAL \U_9_rtlc2_106_dec_11|nx34130z2\ : std_logic;
SIGNAL \U_9_reg_counter_13_~q\ : std_logic;
SIGNAL \U_9_rtlc2_106_dec_11|nx47737z2\ : std_logic;
SIGNAL \U_9_reg_counter_14_~q\ : std_logic;
SIGNAL \U_9_rtlc2_106_dec_11|nx16589z2\ : std_logic;
SIGNAL \U_9_rtlc2_106_dec_11|d[16]~_wirecell_combout\ : std_logic;
SIGNAL \U_9_reg_counter_16_~q\ : std_logic;
SIGNAL \U_9_rtlc2_106_dec_11|nx14559z2\ : std_logic;
SIGNAL nx33324z20 : std_logic;
SIGNAL \U_9_reg_counter_19_~q\ : std_logic;
SIGNAL \U_9_rtlc2_106_dec_11|nx63764z2\ : std_logic;
SIGNAL \U_9_rtlc2_106_dec_11|d[17]~_wirecell_combout\ : std_logic;
SIGNAL \U_9_reg_counter_17_~q\ : std_logic;
SIGNAL \U_9_rtlc2_106_dec_11|nx36160z2\ : std_logic;
SIGNAL \U_9_reg_counter_18_~q\ : std_logic;
SIGNAL \U_9_rtlc2_106_dec_11|nx13045z2\ : std_logic;
SIGNAL \U_9_reg_counter_20_~q\ : std_logic;
SIGNAL \U_9_rtlc2_106_dec_11|nx28619z3\ : std_logic;
SIGNAL nx33324z25 : std_logic;
SIGNAL nx33324z10 : std_logic;
SIGNAL nx33324z15 : std_logic;
SIGNAL nx33324z9 : std_logic;
SIGNAL nx1541z3 : std_logic;
SIGNAL nx1541z2 : std_logic;
SIGNAL nx1541z1 : std_logic;
SIGNAL \U_9_reg_led1~q\ : std_logic;
SIGNAL \U_3_U_1_reg_tx_index_0_~0_combout\ : std_logic;
SIGNAL nx27076z1 : std_logic;
SIGNAL \U_3_U_1_reg_tx_index_1_~q\ : std_logic;
SIGNAL nx28073z1 : std_logic;
SIGNAL \U_3_U_1_reg_tx_index_2_~q\ : std_logic;
SIGNAL nx26079z3 : std_logic;
SIGNAL nx29070z1 : std_logic;
SIGNAL \U_3_U_1_reg_tx_index_3_~q\ : std_logic;
SIGNAL nx30067z2 : std_logic;
SIGNAL nx30067z1 : std_logic;
SIGNAL \U_3_U_1_reg_tx_index_4_~q\ : std_logic;
SIGNAL nx26079z2 : std_logic;
SIGNAL \U_3_U_0_reg_counter_0_~q\ : std_logic;
SIGNAL \U_3_U_0_modgen_dec_4|nx16859z2\ : std_logic;
SIGNAL \U_3_U_0_reg_counter_1_~q\ : std_logic;
SIGNAL \U_3_U_0_modgen_dec_4|nx32346z2\ : std_logic;
SIGNAL \U_3_U_0_reg_counter_2_~q\ : std_logic;
SIGNAL \U_3_U_0_modgen_dec_4|nx63494z2\ : std_logic;
SIGNAL \U_3_U_0_modgen_dec_4|d[3]~_wirecell_combout\ : std_logic;
SIGNAL \U_3_U_0_reg_counter_3_~q\ : std_logic;
SIGNAL \U_3_U_0_modgen_dec_4|nx18373z2\ : std_logic;
SIGNAL \U_3_U_0_reg_counter_4_~q\ : std_logic;
SIGNAL \U_3_U_0_modgen_dec_4|nx52761z2\ : std_logic;
SIGNAL \U_3_U_0_modgen_dec_4|d[5]~_wirecell_combout\ : std_logic;
SIGNAL \U_3_U_0_reg_counter_5_~q\ : std_logic;
SIGNAL \U_3_U_0_modgen_dec_4|nx43923z2\ : std_logic;
SIGNAL \U_3_U_0_modgen_dec_4|d[6]~_wirecell_combout\ : std_logic;
SIGNAL \U_3_U_0_reg_counter_6_~q\ : std_logic;
SIGNAL \U_3_U_0_modgen_dec_4|nx37944z2\ : std_logic;
SIGNAL \U_3_U_0_modgen_dec_4|d[7]~_wirecell_combout\ : std_logic;
SIGNAL \U_3_U_0_reg_counter_7_~q\ : std_logic;
SIGNAL \U_3_U_0_modgen_dec_4|nx6796z2\ : std_logic;
SIGNAL \U_3_U_0_modgen_dec_4|d[8]~_wirecell_combout\ : std_logic;
SIGNAL \U_3_U_0_reg_counter_8_~q\ : std_logic;
SIGNAL \U_3_U_0_modgen_dec_4|nx42409z2\ : std_logic;
SIGNAL \U_3_U_0_reg_counter_9_~q\ : std_logic;
SIGNAL \U_3_U_0_modgen_dec_4|nx8021z2\ : std_logic;
SIGNAL \U_3_U_0_modgen_dec_4|d[10]~_wirecell_combout\ : std_logic;
SIGNAL \U_3_U_0_reg_counter_10_~q\ : std_logic;
SIGNAL \U_3_U_0_modgen_dec_4|nx26367z2\ : std_logic;
SIGNAL \U_3_U_0_modgen_dec_4|d[11]~_wirecell_combout\ : std_logic;
SIGNAL \U_3_U_0_reg_counter_11_~q\ : std_logic;
SIGNAL \U_3_U_0_modgen_dec_4|nx22838z2\ : std_logic;
SIGNAL \U_3_U_0_modgen_dec_4|d[12]~_wirecell_combout\ : std_logic;
SIGNAL \U_3_U_0_reg_counter_12_~q\ : std_logic;
SIGNAL \U_3_U_0_modgen_dec_4|nx53986z2\ : std_logic;
SIGNAL \U_3_U_0_modgen_dec_4|d[13]~_wirecell_combout\ : std_logic;
SIGNAL \U_3_U_0_reg_counter_13_~q\ : std_logic;
SIGNAL \U_3_U_0_modgen_dec_4|nx12592z2\ : std_logic;
SIGNAL \U_3_U_0_modgen_dec_4|d[14]~_wirecell_combout\ : std_logic;
SIGNAL \U_3_U_0_reg_counter_14_~q\ : std_logic;
SIGNAL \U_3_U_0_modgen_dec_4|nx62554z3\ : std_logic;
SIGNAL \U_3_U_0_modgen_dec_4|d[15]~_wirecell_combout\ : std_logic;
SIGNAL \U_3_U_0_reg_counter_15_~q\ : std_logic;
SIGNAL nx48918z5 : std_logic;
SIGNAL nx48918z4 : std_logic;
SIGNAL nx48918z3 : std_logic;
SIGNAL nx48918z2 : std_logic;
SIGNAL nx48918z1 : std_logic;
SIGNAL \U_3_U_0_reg_ms_pulse~feeder_combout\ : std_logic;
SIGNAL \U_3_U_0_reg_ms_pulse~q\ : std_logic;
SIGNAL nx26079z1 : std_logic;
SIGNAL \U_3_U_1_reg_tx_index_0_~q\ : std_logic;
SIGNAL nx57888z2 : std_logic;
SIGNAL nx57888z1 : std_logic;
SIGNAL \U_3_U_1_state_fsm_4n2ss1_4_\ : std_logic;
SIGNAL \U_3_U_1_reg_state_4_~q\ : std_logic;
SIGNAL nx57888z4 : std_logic;
SIGNAL \U_3_U_1_reg_state_3_~q\ : std_logic;
SIGNAL \U_3_U_1_reg_state_0_~q\ : std_logic;
SIGNAL \U_3_U_1_reg_state_1_~feeder_combout\ : std_logic;
SIGNAL \U_3_U_1_reg_state_1_~q\ : std_logic;
SIGNAL \U_3_U_1_reg_state_2_~0_combout\ : std_logic;
SIGNAL \U_3_U_1_reg_state_2_~q\ : std_logic;
SIGNAL nx55745z2 : std_logic;
SIGNAL nx55745z4 : std_logic;
SIGNAL nx55745z1 : std_logic;
SIGNAL \U_3_U_1_reg_i2c_clk_bool~q\ : std_logic;
SIGNAL nx63422z2 : std_logic;
SIGNAL nx63422z1 : std_logic;
SIGNAL U_3_U_1_not_out_bool : std_logic;
SIGNAL \U_3_U_0_modgen_dec_4|d\ : std_logic_vector(15 DOWNTO 0);
SIGNAL U_0_U_2_output_6n1ss1 : std_logic_vector(19 DOWNTO 0);
SIGNAL \U_1_altpll_component|auto_generated|wire_pll1_clk\ : std_logic_vector(4 DOWNTO 0);
SIGNAL \U_9_rtlc2_106_dec_11|d\ : std_logic_vector(20 DOWNTO 0);
SIGNAL \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\ : std_logic;
SIGNAL \ALT_INV_U_9_reg_led1~q\ : std_logic;
SIGNAL \U_1_altpll_component|auto_generated|ALT_INV_locked~combout\ : std_logic;
SIGNAL ALT_INV_reset_int : std_logic;

BEGIN

ww_ADCDAT <= ADCDAT;
ww_ADCLRC <= ADCLRC;
ww_BCLK <= BCLK;
ww_DACLRC <= DACLRC;
ww_fpga_clk <= fpga_clk;
ww_reset <= reset;
DACDAT <= ww_DACDAT;
XTIMCLK <= ww_XTIMCLK;
hex6 <= ww_hex6;
hex7 <= ww_hex7;
led0 <= ww_led0;
led1 <= ww_led1;
led2 <= ww_led2;
led3 <= ww_led3;
vga_b <= ww_vga_b;
vga_blank <= ww_vga_blank;
vga_clk <= ww_vga_clk;
vga_g <= ww_vga_g;
vga_hsync_n <= ww_vga_hsync_n;
vga_r <= ww_vga_r;
vga_sync <= ww_vga_sync;
vga_vsync_n <= ww_vga_vsync_n;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\U_1_altpll_component|auto_generated|pll1_INCLK_bus\ <= (gnd & fpga_clk_int);

\U_1_altpll_component|auto_generated|wire_pll1_clk\(0) <= \U_1_altpll_component|auto_generated|pll1_CLK_bus\(0);
\U_1_altpll_component|auto_generated|wire_pll1_clk\(1) <= \U_1_altpll_component|auto_generated|pll1_CLK_bus\(1);
\U_1_altpll_component|auto_generated|wire_pll1_clk\(2) <= \U_1_altpll_component|auto_generated|pll1_CLK_bus\(2);
\U_1_altpll_component|auto_generated|wire_pll1_clk\(3) <= \U_1_altpll_component|auto_generated|pll1_CLK_bus\(3);
\U_1_altpll_component|auto_generated|wire_pll1_clk\(4) <= \U_1_altpll_component|auto_generated|pll1_CLK_bus\(4);

\U_1_altpll_component|auto_generated|locked~clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \U_1_altpll_component|auto_generated|locked~combout\);

\U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \U_1_altpll_component|auto_generated|wire_pll1_clk\(0));
\U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\ <= NOT \U_1_altpll_component|auto_generated|locked~clkctrl_outclk\;
\ALT_INV_U_9_reg_led1~q\ <= NOT \U_9_reg_led1~q\;
\U_1_altpll_component|auto_generated|ALT_INV_locked~combout\ <= NOT \U_1_altpll_component|auto_generated|locked~combout\;
ALT_INV_reset_int <= NOT reset_int;

-- Location: IOOBUF_X83_Y73_N2
ix29313z46006 : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => ww_led2);

-- Location: IOOBUF_X85_Y73_N23
ix29312z46006 : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => ww_led3);

-- Location: IOOBUF_X38_Y73_N9
\vga_b_triBus1_0_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => ww_vga_b(0));

-- Location: IOOBUF_X38_Y73_N2
\vga_b_triBus1_1_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => ww_vga_b(1));

-- Location: IOOBUF_X23_Y73_N2
\vga_b_triBus1_2_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => ww_vga_b(2));

-- Location: IOOBUF_X42_Y73_N9
\vga_b_triBus1_3_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => ww_vga_b(3));

-- Location: IOOBUF_X42_Y73_N2
\vga_b_triBus1_4_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => ww_vga_b(4));

-- Location: IOOBUF_X52_Y73_N16
\vga_b_triBus1_5_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => ww_vga_b(5));

-- Location: IOOBUF_X23_Y73_N9
\vga_b_triBus1_6_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => ww_vga_b(6));

-- Location: IOOBUF_X52_Y73_N23
\vga_b_triBus1_7_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => ww_vga_b(7));

-- Location: IOOBUF_X31_Y73_N9
ix54227z46006 : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => ww_vga_blank);

-- Location: IOOBUF_X47_Y73_N2
ix29599z46006 : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => ww_vga_clk);

-- Location: IOOBUF_X11_Y73_N16
\vga_g_triBus2_0_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => ww_vga_g(0));

-- Location: IOOBUF_X25_Y73_N16
\vga_g_triBus2_1_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => ww_vga_g(1));

-- Location: IOOBUF_X11_Y73_N9
\vga_g_triBus2_2_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => ww_vga_g(2));

-- Location: IOOBUF_X25_Y73_N23
\vga_g_triBus2_3_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => ww_vga_g(3));

-- Location: IOOBUF_X16_Y73_N9
\vga_g_triBus2_4_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => ww_vga_g(4));

-- Location: IOOBUF_X16_Y73_N2
\vga_g_triBus2_5_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => ww_vga_g(5));

-- Location: IOOBUF_X20_Y73_N2
\vga_g_triBus2_6_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => ww_vga_g(6));

-- Location: IOOBUF_X23_Y73_N16
\vga_g_triBus2_7_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => ww_vga_g(7));

-- Location: IOOBUF_X38_Y73_N16
ix28967z46006 : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => ww_vga_hsync_n);

-- Location: IOOBUF_X33_Y73_N2
\vga_r_triBus3_0_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => ww_vga_r(0));

-- Location: IOOBUF_X31_Y73_N2
\vga_r_triBus3_1_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => ww_vga_r(1));

-- Location: IOOBUF_X35_Y73_N23
\vga_r_triBus3_2_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => ww_vga_r(2));

-- Location: IOOBUF_X33_Y73_N9
\vga_r_triBus3_3_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => ww_vga_r(3));

-- Location: IOOBUF_X20_Y73_N9
\vga_r_triBus3_4_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => ww_vga_r(4));

-- Location: IOOBUF_X40_Y73_N9
\vga_r_triBus3_5_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => ww_vga_r(5));

-- Location: IOOBUF_X11_Y73_N23
\vga_r_triBus3_6_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => ww_vga_r(6));

-- Location: IOOBUF_X20_Y73_N16
\vga_r_triBus3_7_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => ww_vga_r(7));

-- Location: IOOBUF_X35_Y73_N16
ix35550z46006 : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => ww_vga_sync);

-- Location: IOOBUF_X54_Y73_N2
ix3291z46006 : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => ww_vga_vsync_n);

-- Location: IOOBUF_X0_Y68_N9
DACDAT_obuf : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_0_U_2_reg_output_bit~q\,
	devoe => ww_devoe,
	o => ww_DACDAT);

-- Location: IOOBUF_X0_Y61_N23
XTIMCLK_obuf : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_7_reg_XTIMCLK~q\,
	devoe => ww_devoe,
	o => ww_XTIMCLK);

-- Location: IOOBUF_X74_Y0_N23
\hex6_obuf_6_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_hex6(6));

-- Location: IOOBUF_X67_Y0_N23
\hex6_obuf_5_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => ww_hex6(5));

-- Location: IOOBUF_X67_Y0_N16
\hex6_obuf_4_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_hex6(4));

-- Location: IOOBUF_X89_Y0_N16
\hex6_obuf_3_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_hex6(3));

-- Location: IOOBUF_X65_Y0_N9
\hex6_obuf_2_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => ww_hex6(2));

-- Location: IOOBUF_X65_Y0_N2
\hex6_obuf_1_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_hex6(1));

-- Location: IOOBUF_X89_Y0_N23
\hex6_obuf_0_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_hex6(0));

-- Location: IOOBUF_X54_Y0_N23
\hex7_obuf_6_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => ww_hex7(6));

-- Location: IOOBUF_X69_Y0_N9
\hex7_obuf_5_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_hex7(5));

-- Location: IOOBUF_X67_Y0_N2
\hex7_obuf_4_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_hex7(4));

-- Location: IOOBUF_X62_Y0_N16
\hex7_obuf_3_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_hex7(3));

-- Location: IOOBUF_X62_Y0_N23
\hex7_obuf_2_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_hex7(2));

-- Location: IOOBUF_X67_Y0_N9
\hex7_obuf_1_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_hex7(1));

-- Location: IOOBUF_X74_Y0_N16
\hex7_obuf_0_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_hex7(0));

-- Location: IOOBUF_X107_Y73_N9
led0_obuf : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_1_altpll_component|auto_generated|ALT_INV_locked~combout\,
	devoe => ww_devoe,
	o => ww_led0);

-- Location: IOOBUF_X111_Y73_N9
led1_obuf : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALT_INV_U_9_reg_led1~q\,
	devoe => ww_devoe,
	o => ww_led1);

-- Location: IOOBUF_X29_Y73_N9
ix63411z46006 : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => \U_3_U_1_reg_i2c_clk_bool~q\,
	devoe => ww_devoe,
	o => I2C_clk);

-- Location: IOOBUF_X18_Y73_N23
ix63422z46006 : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => U_3_U_1_not_out_bool,
	devoe => ww_devoe,
	o => I2C_dat);

-- Location: IOIBUF_X115_Y40_N8
reset_ibuf : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_reset,
	o => reset_int);

-- Location: IOIBUF_X0_Y36_N15
fpga_clk_ibuf : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_fpga_clk,
	o => fpga_clk_int);

-- Location: PLL_1
\U_1_altpll_component|auto_generated|pll1\ : cycloneive_pll
-- pragma translate_off
GENERIC MAP (
	auto_settings => "false",
	bandwidth_type => "medium",
	c0_high => 5,
	c0_initial => 1,
	c0_low => 5,
	c0_mode => "even",
	c0_ph => 0,
	c1_high => 0,
	c1_initial => 0,
	c1_low => 0,
	c1_mode => "bypass",
	c1_ph => 0,
	c1_use_casc_in => "off",
	c2_high => 0,
	c2_initial => 0,
	c2_low => 0,
	c2_mode => "bypass",
	c2_ph => 0,
	c2_use_casc_in => "off",
	c3_high => 0,
	c3_initial => 0,
	c3_low => 0,
	c3_mode => "bypass",
	c3_ph => 0,
	c3_use_casc_in => "off",
	c4_high => 0,
	c4_initial => 0,
	c4_low => 0,
	c4_mode => "bypass",
	c4_ph => 0,
	c4_use_casc_in => "off",
	charge_pump_current_bits => 1,
	clk0_counter => "c0",
	clk0_divide_by => 10,
	clk0_duty_cycle => 50,
	clk0_multiply_by => 13,
	clk0_phase_shift => "0",
	clk1_counter => "unused",
	clk1_divide_by => 0,
	clk1_duty_cycle => 50,
	clk1_multiply_by => 0,
	clk1_phase_shift => "0",
	clk2_counter => "unused",
	clk2_divide_by => 0,
	clk2_duty_cycle => 50,
	clk2_multiply_by => 0,
	clk2_phase_shift => "0",
	clk3_counter => "unused",
	clk3_divide_by => 0,
	clk3_duty_cycle => 50,
	clk3_multiply_by => 0,
	clk3_phase_shift => "0",
	clk4_counter => "unused",
	clk4_divide_by => 0,
	clk4_duty_cycle => 50,
	clk4_multiply_by => 0,
	clk4_phase_shift => "0",
	compensate_clock => "clock0",
	inclk0_input_frequency => 20000,
	inclk1_input_frequency => 0,
	loop_filter_c_bits => 0,
	loop_filter_r_bits => 27,
	m => 13,
	m_initial => 1,
	m_ph => 0,
	n => 1,
	operation_mode => "normal",
	pfd_max => 200000,
	pfd_min => 3076,
	self_reset_on_loss_lock => "off",
	simulation_type => "functional",
	switch_over_type => "auto",
	vco_center => 1538,
	vco_divide_by => 0,
	vco_frequency_control => "auto",
	vco_max => 3333,
	vco_min => 1538,
	vco_multiply_by => 0,
	vco_phase_shift_step => 192,
	vco_post_scale => 2)
-- pragma translate_on
PORT MAP (
	areset => ALT_INV_reset_int,
	fbin => \U_1_altpll_component|auto_generated|wire_pll1_fbout\,
	inclk => \U_1_altpll_component|auto_generated|pll1_INCLK_bus\,
	locked => \U_1_altpll_component|auto_generated|wire_pll1_locked\,
	fbout => \U_1_altpll_component|auto_generated|wire_pll1_fbout\,
	clk => \U_1_altpll_component|auto_generated|pll1_CLK_bus\);

-- Location: CLKCTRL_G3
\U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl\ : cycloneive_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\);

-- Location: IOIBUF_X0_Y66_N15
DACLRC_ibuf : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_DACLRC,
	o => DACLRC_int);

-- Location: IOIBUF_X0_Y60_N15
BCLK_ibuf : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_BCLK,
	o => BCLK_int);

-- Location: LCCOMB_X56_Y40_N24
\U_1_altpll_component|auto_generated|pll_lock_sync~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_1_altpll_component|auto_generated|pll_lock_sync~feeder_combout\ = VCC

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	combout => \U_1_altpll_component|auto_generated|pll_lock_sync~feeder_combout\);

-- Location: FF_X56_Y40_N25
\U_1_altpll_component|auto_generated|pll_lock_sync\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_locked\,
	d => \U_1_altpll_component|auto_generated|pll_lock_sync~feeder_combout\,
	clrn => reset_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_1_altpll_component|auto_generated|pll_lock_sync~q\);

-- Location: LCCOMB_X56_Y40_N18
\U_1_altpll_component|auto_generated|locked\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_1_altpll_component|auto_generated|locked~combout\ = (!\U_1_altpll_component|auto_generated|pll_lock_sync~q\) # (!\U_1_altpll_component|auto_generated|wire_pll1_locked\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_1_altpll_component|auto_generated|wire_pll1_locked\,
	datad => \U_1_altpll_component|auto_generated|pll_lock_sync~q\,
	combout => \U_1_altpll_component|auto_generated|locked~combout\);

-- Location: LCCOMB_X38_Y41_N0
\U_0_U_0_reg_old_bclk~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_0_reg_old_bclk~feeder_combout\ = BCLK_int

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => BCLK_int,
	combout => \U_0_U_0_reg_old_bclk~feeder_combout\);

-- Location: CLKCTRL_G13
\U_1_altpll_component|auto_generated|locked~clkctrl\ : cycloneive_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \U_1_altpll_component|auto_generated|locked~clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \U_1_altpll_component|auto_generated|locked~clkctrl_outclk\);

-- Location: FF_X38_Y41_N1
U_0_U_0_reg_old_bclk : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_0_reg_old_bclk~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_0_reg_old_bclk~q\);

-- Location: LCCOMB_X38_Y41_N16
ix50511z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx50511z1 = (\U_1_altpll_component|auto_generated|locked~combout\ & (((\U_0_U_0_reg_bclk_pulse_fall~q\)))) # (!\U_1_altpll_component|auto_generated|locked~combout\ & (!BCLK_int & ((\U_0_U_0_reg_old_bclk~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101000111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => BCLK_int,
	datab => \U_1_altpll_component|auto_generated|locked~combout\,
	datac => \U_0_U_0_reg_bclk_pulse_fall~q\,
	datad => \U_0_U_0_reg_old_bclk~q\,
	combout => nx50511z1);

-- Location: FF_X38_Y41_N17
U_0_U_0_reg_bclk_pulse_fall : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => nx50511z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_0_reg_bclk_pulse_fall~q\);

-- Location: LCCOMB_X38_Y41_N26
ix22801z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx22801z1 = (\U_0_U_0_reg_bclk_pulse_fall~q\ & (DACLRC_int)) # (!\U_0_U_0_reg_bclk_pulse_fall~q\ & ((\U_0_U_2_reg_DACLRC_old_bit_counter~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => DACLRC_int,
	datac => \U_0_U_2_reg_DACLRC_old_bit_counter~q\,
	datad => \U_0_U_0_reg_bclk_pulse_fall~q\,
	combout => nx22801z1);

-- Location: FF_X38_Y41_N27
U_0_U_2_reg_DACLRC_old_bit_counter : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => nx22801z1,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_DACLRC_old_bit_counter~q\);

-- Location: LCCOMB_X40_Y38_N26
ix49700z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx49700z2 = \U_0_U_2_reg_DACLRC_old_bit_counter~q\ $ (DACLRC_int)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_0_U_2_reg_DACLRC_old_bit_counter~q\,
	datad => DACLRC_int,
	combout => nx49700z2);

-- Location: LCCOMB_X40_Y38_N8
ix47706z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx47706z1 = (!\U_0_U_2_reg_counter_0_~q\ & (\U_0_U_2_reg_DACLRC_old_bit_counter~q\ $ (!DACLRC_int)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100100001001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_0_U_2_reg_DACLRC_old_bit_counter~q\,
	datab => DACLRC_int,
	datac => \U_0_U_2_reg_counter_0_~q\,
	combout => nx47706z1);

-- Location: LCCOMB_X38_Y41_N28
ix47706z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx47706z3 = ((DACLRC_int $ (\U_0_U_2_reg_DACLRC_old_bit_counter~q\)) # (!\U_0_U_2_reg_counter_0_~q\)) # (!\U_0_U_2_reg_counter_4_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111110111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_0_U_2_reg_counter_4_~q\,
	datab => DACLRC_int,
	datac => \U_0_U_2_reg_DACLRC_old_bit_counter~q\,
	datad => \U_0_U_2_reg_counter_0_~q\,
	combout => nx47706z3);

-- Location: LCCOMB_X38_Y41_N6
ix47706z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx47706z2 = (\U_0_U_0_reg_bclk_pulse_fall~q\ & ((nx51694z4) # ((nx47706z3) # (!\U_0_U_2_reg_counter_1_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx51694z4,
	datab => \U_0_U_0_reg_bclk_pulse_fall~q\,
	datac => \U_0_U_2_reg_counter_1_~q\,
	datad => nx47706z3,
	combout => nx47706z2);

-- Location: FF_X40_Y38_N9
\U_0_U_2_reg_counter_0_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => nx47706z1,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx47706z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_counter_0_~q\);

-- Location: LCCOMB_X40_Y38_N10
ix48703z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx48703z1 = (\U_0_U_2_reg_DACLRC_old_bit_counter~q\ & (DACLRC_int & (\U_0_U_2_reg_counter_1_~q\ $ (\U_0_U_2_reg_counter_0_~q\)))) # (!\U_0_U_2_reg_DACLRC_old_bit_counter~q\ & (!DACLRC_int & (\U_0_U_2_reg_counter_1_~q\ $ (\U_0_U_2_reg_counter_0_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100110010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_0_U_2_reg_DACLRC_old_bit_counter~q\,
	datab => DACLRC_int,
	datac => \U_0_U_2_reg_counter_1_~q\,
	datad => \U_0_U_2_reg_counter_0_~q\,
	combout => nx48703z1);

-- Location: FF_X40_Y38_N11
\U_0_U_2_reg_counter_1_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => nx48703z1,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx47706z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_counter_1_~q\);

-- Location: LCCOMB_X40_Y38_N20
ix49700z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx49700z1 = (!nx49700z2 & (\U_0_U_2_reg_counter_2_~q\ $ (((\U_0_U_2_reg_counter_1_~q\ & \U_0_U_2_reg_counter_0_~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001010001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx49700z2,
	datab => \U_0_U_2_reg_counter_1_~q\,
	datac => \U_0_U_2_reg_counter_2_~q\,
	datad => \U_0_U_2_reg_counter_0_~q\,
	combout => nx49700z1);

-- Location: FF_X40_Y38_N21
\U_0_U_2_reg_counter_2_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => nx49700z1,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx47706z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_counter_2_~q\);

-- Location: LCCOMB_X40_Y38_N14
ix50697z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx50697z2 = (\U_0_U_2_reg_counter_2_~q\) # (!\U_0_U_2_reg_counter_1_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_0_U_2_reg_counter_2_~q\,
	datad => \U_0_U_2_reg_counter_1_~q\,
	combout => nx50697z2);

-- Location: LCCOMB_X40_Y38_N24
ix50697z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx50697z1 = (!nx49700z2 & (\U_0_U_2_reg_counter_3_~q\ $ (((!nx50697z2 & \U_0_U_2_reg_counter_0_~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000101010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx49700z2,
	datab => nx50697z2,
	datac => \U_0_U_2_reg_counter_3_~q\,
	datad => \U_0_U_2_reg_counter_0_~q\,
	combout => nx50697z1);

-- Location: FF_X40_Y38_N25
\U_0_U_2_reg_counter_3_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => nx50697z1,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx47706z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_counter_3_~q\);

-- Location: LCCOMB_X38_Y40_N4
ix51694z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx51694z4 = (\U_0_U_2_reg_counter_3_~q\) # (\U_0_U_2_reg_counter_2_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_0_U_2_reg_counter_3_~q\,
	datad => \U_0_U_2_reg_counter_2_~q\,
	combout => nx51694z4);

-- Location: LCCOMB_X40_Y38_N18
ix51694z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx51694z2 = (!\U_0_U_2_reg_counter_0_~q\) # (!\U_0_U_2_reg_counter_1_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_0_U_2_reg_counter_1_~q\,
	datad => \U_0_U_2_reg_counter_0_~q\,
	combout => nx51694z2);

-- Location: LCCOMB_X40_Y38_N4
ix51694z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx51694z1 = (!nx49700z2 & (\U_0_U_2_reg_counter_4_~q\ $ (((!nx51694z4 & !nx51694z2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000001000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx49700z2,
	datab => nx51694z4,
	datac => \U_0_U_2_reg_counter_4_~q\,
	datad => nx51694z2,
	combout => nx51694z1);

-- Location: FF_X40_Y38_N5
\U_0_U_2_reg_counter_4_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => nx51694z1,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx47706z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_counter_4_~q\);

-- Location: IOIBUF_X0_Y68_N1
ADCDAT_ibuf : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ADCDAT,
	o => ADCDAT_int);

-- Location: LCCOMB_X35_Y38_N24
\U_0_U_1_reg_sreg_0_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_1_reg_sreg_0_~feeder_combout\ = ADCDAT_int

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => ADCDAT_int,
	combout => \U_0_U_1_reg_sreg_0_~feeder_combout\);

-- Location: LCCOMB_X38_Y41_N20
ix1817z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx1817z1 = (\U_1_altpll_component|auto_generated|locked~combout\ & (((\U_0_U_0_reg_bclk_pulse~q\)))) # (!\U_1_altpll_component|auto_generated|locked~combout\ & (BCLK_int & ((!\U_0_U_0_reg_old_bclk~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => BCLK_int,
	datab => \U_1_altpll_component|auto_generated|locked~combout\,
	datac => \U_0_U_0_reg_bclk_pulse~q\,
	datad => \U_0_U_0_reg_old_bclk~q\,
	combout => nx1817z1);

-- Location: FF_X38_Y41_N21
U_0_U_0_reg_bclk_pulse : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => nx1817z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_0_reg_bclk_pulse~q\);

-- Location: FF_X35_Y38_N25
\U_0_U_1_reg_sreg_0_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_1_reg_sreg_0_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => \U_0_U_0_reg_bclk_pulse~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_1_reg_sreg_0_~q\);

-- Location: LCCOMB_X35_Y38_N18
\U_0_U_1_reg_sreg_1_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_1_reg_sreg_1_~feeder_combout\ = \U_0_U_1_reg_sreg_0_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_sreg_0_~q\,
	combout => \U_0_U_1_reg_sreg_1_~feeder_combout\);

-- Location: FF_X35_Y38_N19
\U_0_U_1_reg_sreg_1_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_1_reg_sreg_1_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => \U_0_U_0_reg_bclk_pulse~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_1_reg_sreg_1_~q\);

-- Location: LCCOMB_X35_Y38_N4
\U_0_U_1_reg_sreg_2_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_1_reg_sreg_2_~feeder_combout\ = \U_0_U_1_reg_sreg_1_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_sreg_1_~q\,
	combout => \U_0_U_1_reg_sreg_2_~feeder_combout\);

-- Location: FF_X35_Y38_N5
\U_0_U_1_reg_sreg_2_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_1_reg_sreg_2_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => \U_0_U_0_reg_bclk_pulse~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_1_reg_sreg_2_~q\);

-- Location: FF_X35_Y38_N15
\U_0_U_1_reg_sreg_3_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	asdata => \U_0_U_1_reg_sreg_2_~q\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sload => VCC,
	ena => \U_0_U_0_reg_bclk_pulse~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_1_reg_sreg_3_~q\);

-- Location: FF_X35_Y38_N17
\U_0_U_1_reg_sreg_4_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	asdata => \U_0_U_1_reg_sreg_3_~q\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sload => VCC,
	ena => \U_0_U_0_reg_bclk_pulse~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_1_reg_sreg_4_~q\);

-- Location: LCCOMB_X35_Y38_N10
\U_0_U_1_reg_sreg_5_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_1_reg_sreg_5_~feeder_combout\ = \U_0_U_1_reg_sreg_4_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_sreg_4_~q\,
	combout => \U_0_U_1_reg_sreg_5_~feeder_combout\);

-- Location: FF_X35_Y38_N11
\U_0_U_1_reg_sreg_5_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_1_reg_sreg_5_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => \U_0_U_0_reg_bclk_pulse~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_1_reg_sreg_5_~q\);

-- Location: LCCOMB_X35_Y38_N12
\U_0_U_1_reg_sreg_6_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_1_reg_sreg_6_~feeder_combout\ = \U_0_U_1_reg_sreg_5_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_sreg_5_~q\,
	combout => \U_0_U_1_reg_sreg_6_~feeder_combout\);

-- Location: FF_X35_Y38_N13
\U_0_U_1_reg_sreg_6_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_1_reg_sreg_6_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => \U_0_U_0_reg_bclk_pulse~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_1_reg_sreg_6_~q\);

-- Location: LCCOMB_X35_Y38_N22
\U_0_U_1_reg_sreg_7_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_1_reg_sreg_7_~feeder_combout\ = \U_0_U_1_reg_sreg_6_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_sreg_6_~q\,
	combout => \U_0_U_1_reg_sreg_7_~feeder_combout\);

-- Location: FF_X35_Y38_N23
\U_0_U_1_reg_sreg_7_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_1_reg_sreg_7_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => \U_0_U_0_reg_bclk_pulse~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_1_reg_sreg_7_~q\);

-- Location: FF_X35_Y38_N1
\U_0_U_1_reg_sreg_8_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	asdata => \U_0_U_1_reg_sreg_7_~q\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sload => VCC,
	ena => \U_0_U_0_reg_bclk_pulse~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_1_reg_sreg_8_~q\);

-- Location: LCCOMB_X35_Y38_N2
\U_0_U_1_reg_sreg_9_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_1_reg_sreg_9_~feeder_combout\ = \U_0_U_1_reg_sreg_8_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_sreg_8_~q\,
	combout => \U_0_U_1_reg_sreg_9_~feeder_combout\);

-- Location: FF_X35_Y38_N3
\U_0_U_1_reg_sreg_9_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_1_reg_sreg_9_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => \U_0_U_0_reg_bclk_pulse~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_1_reg_sreg_9_~q\);

-- Location: LCCOMB_X39_Y37_N0
\U_0_U_1_reg_sreg_10_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_1_reg_sreg_10_~feeder_combout\ = \U_0_U_1_reg_sreg_9_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_sreg_9_~q\,
	combout => \U_0_U_1_reg_sreg_10_~feeder_combout\);

-- Location: FF_X39_Y37_N1
\U_0_U_1_reg_sreg_10_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_1_reg_sreg_10_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => \U_0_U_0_reg_bclk_pulse~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_1_reg_sreg_10_~q\);

-- Location: LCCOMB_X39_Y37_N10
\U_0_U_1_reg_sreg_11_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_1_reg_sreg_11_~feeder_combout\ = \U_0_U_1_reg_sreg_10_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_sreg_10_~q\,
	combout => \U_0_U_1_reg_sreg_11_~feeder_combout\);

-- Location: FF_X39_Y37_N11
\U_0_U_1_reg_sreg_11_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_1_reg_sreg_11_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => \U_0_U_0_reg_bclk_pulse~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_1_reg_sreg_11_~q\);

-- Location: LCCOMB_X39_Y37_N28
\U_0_U_1_reg_sreg_12_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_1_reg_sreg_12_~feeder_combout\ = \U_0_U_1_reg_sreg_11_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_sreg_11_~q\,
	combout => \U_0_U_1_reg_sreg_12_~feeder_combout\);

-- Location: FF_X39_Y37_N29
\U_0_U_1_reg_sreg_12_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_1_reg_sreg_12_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => \U_0_U_0_reg_bclk_pulse~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_1_reg_sreg_12_~q\);

-- Location: LCCOMB_X39_Y37_N6
\U_0_U_1_reg_sreg_13_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_1_reg_sreg_13_~feeder_combout\ = \U_0_U_1_reg_sreg_12_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_sreg_12_~q\,
	combout => \U_0_U_1_reg_sreg_13_~feeder_combout\);

-- Location: FF_X39_Y37_N7
\U_0_U_1_reg_sreg_13_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_1_reg_sreg_13_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => \U_0_U_0_reg_bclk_pulse~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_1_reg_sreg_13_~q\);

-- Location: LCCOMB_X39_Y37_N16
\U_0_U_1_reg_ADC_amplitude_13_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_1_reg_ADC_amplitude_13_~feeder_combout\ = \U_0_U_1_reg_sreg_13_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_sreg_13_~q\,
	combout => \U_0_U_1_reg_ADC_amplitude_13_~feeder_combout\);

-- Location: IOIBUF_X0_Y69_N8
ADCLRC_ibuf : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_ADCLRC,
	o => ADCLRC_int);

-- Location: FF_X36_Y38_N27
U_0_U_1_reg_ADCLRC_old : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	asdata => ADCLRC_int,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sload => VCC,
	ena => \U_0_U_0_reg_bclk_pulse~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_1_reg_ADCLRC_old~q\);

-- Location: LCCOMB_X36_Y38_N12
ix30125z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx30125z1 = (!\U_0_U_1_reg_counter_0_~q\ & (\U_0_U_1_reg_ADCLRC_old~q\ $ (!ADCLRC_int)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_0_U_1_reg_ADCLRC_old~q\,
	datac => \U_0_U_1_reg_counter_0_~q\,
	datad => ADCLRC_int,
	combout => nx30125z1);

-- Location: LCCOMB_X36_Y38_N8
ix30125z49272 : cycloneive_lcell_comb
-- Equation(s):
-- nx30125z4 = (\U_0_U_1_reg_counter_3_~q\) # (!\U_0_U_1_reg_counter_2_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110101111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_0_U_1_reg_counter_3_~q\,
	datac => \U_0_U_1_reg_counter_2_~q\,
	combout => nx30125z4);

-- Location: LCCOMB_X36_Y38_N0
ix33116z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx33116z2 = ADCLRC_int $ (\U_0_U_1_reg_ADCLRC_old~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ADCLRC_int,
	datad => \U_0_U_1_reg_ADCLRC_old~q\,
	combout => nx33116z2);

-- Location: LCCOMB_X36_Y38_N2
ix34113z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx34113z1 = (!nx33116z2 & (\U_0_U_1_reg_counter_4_~q\ $ (((!nx30125z4 & !nx30125z3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011100001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx30125z4,
	datab => nx30125z3,
	datac => \U_0_U_1_reg_counter_4_~q\,
	datad => nx33116z2,
	combout => nx34113z1);

-- Location: FF_X36_Y38_N3
\U_0_U_1_reg_counter_4_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => nx34113z1,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx30125z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_1_reg_counter_4_~q\);

-- Location: LCCOMB_X36_Y38_N26
ix30125z49273 : cycloneive_lcell_comb
-- Equation(s):
-- \a_4_\ = (ADCLRC_int $ (\U_0_U_1_reg_ADCLRC_old~q\)) # (!\U_0_U_1_reg_counter_4_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => ADCLRC_int,
	datac => \U_0_U_1_reg_ADCLRC_old~q\,
	datad => \U_0_U_1_reg_counter_4_~q\,
	combout => \a_4_\);

-- Location: LCCOMB_X36_Y38_N20
ix30125z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx30125z2 = (\U_0_U_0_reg_bclk_pulse~q\ & ((\a_4_\) # ((nx30125z3) # (nx30125z4))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \a_4_\,
	datab => nx30125z3,
	datac => nx30125z4,
	datad => \U_0_U_0_reg_bclk_pulse~q\,
	combout => nx30125z2);

-- Location: FF_X36_Y38_N13
\U_0_U_1_reg_counter_0_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => nx30125z1,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx30125z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_1_reg_counter_0_~q\);

-- Location: LCCOMB_X36_Y38_N22
ix31122z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx31122z1 = (\U_0_U_1_reg_counter_0_~q\ & (!\U_0_U_1_reg_counter_1_~q\ & (ADCLRC_int $ (!\U_0_U_1_reg_ADCLRC_old~q\)))) # (!\U_0_U_1_reg_counter_0_~q\ & (\U_0_U_1_reg_counter_1_~q\ & (ADCLRC_int $ (!\U_0_U_1_reg_ADCLRC_old~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100100000010010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_0_U_1_reg_counter_0_~q\,
	datab => ADCLRC_int,
	datac => \U_0_U_1_reg_counter_1_~q\,
	datad => \U_0_U_1_reg_ADCLRC_old~q\,
	combout => nx31122z1);

-- Location: FF_X36_Y38_N23
\U_0_U_1_reg_counter_1_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => nx31122z1,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx30125z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_1_reg_counter_1_~q\);

-- Location: LCCOMB_X36_Y38_N14
ix30125z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx30125z3 = (\U_0_U_1_reg_counter_1_~q\) # (!\U_0_U_1_reg_counter_0_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010111110101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_0_U_1_reg_counter_0_~q\,
	datac => \U_0_U_1_reg_counter_1_~q\,
	combout => nx30125z3);

-- Location: LCCOMB_X36_Y38_N4
ix32119z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx32119z1 = (ADCLRC_int & (\U_0_U_1_reg_ADCLRC_old~q\ & (nx30125z3 $ (!\U_0_U_1_reg_counter_2_~q\)))) # (!ADCLRC_int & (!\U_0_U_1_reg_ADCLRC_old~q\ & (nx30125z3 $ (!\U_0_U_1_reg_counter_2_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000001001000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => ADCLRC_int,
	datab => nx30125z3,
	datac => \U_0_U_1_reg_counter_2_~q\,
	datad => \U_0_U_1_reg_ADCLRC_old~q\,
	combout => nx32119z1);

-- Location: FF_X36_Y38_N5
\U_0_U_1_reg_counter_2_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => nx32119z1,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx30125z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_1_reg_counter_2_~q\);

-- Location: LCCOMB_X36_Y38_N30
ix33116z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx33116z1 = (!nx33116z2 & (\U_0_U_1_reg_counter_3_~q\ $ (((\U_0_U_1_reg_counter_2_~q\ & !nx30125z3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011010010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_0_U_1_reg_counter_2_~q\,
	datab => nx30125z3,
	datac => \U_0_U_1_reg_counter_3_~q\,
	datad => nx33116z2,
	combout => nx33116z1);

-- Location: FF_X36_Y38_N31
\U_0_U_1_reg_counter_3_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => nx33116z1,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx30125z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_1_reg_counter_3_~q\);

-- Location: LCCOMB_X36_Y38_N16
ix50152z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx50152z2 = (!\U_0_U_1_reg_counter_0_~q\ & (\U_0_U_1_reg_counter_4_~q\ & (!\U_0_U_1_reg_counter_1_~q\ & \U_0_U_0_reg_bclk_pulse~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_0_U_1_reg_counter_0_~q\,
	datab => \U_0_U_1_reg_counter_4_~q\,
	datac => \U_0_U_1_reg_counter_1_~q\,
	datad => \U_0_U_0_reg_bclk_pulse~q\,
	combout => nx50152z2);

-- Location: LCCOMB_X36_Y38_N18
ix50152z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx50152z1 = (!\U_0_U_1_reg_counter_3_~q\ & (\U_0_U_1_reg_counter_2_~q\ & nx50152z2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_0_U_1_reg_counter_3_~q\,
	datac => \U_0_U_1_reg_counter_2_~q\,
	datad => nx50152z2,
	combout => nx50152z1);

-- Location: FF_X39_Y37_N17
\U_0_U_1_reg_ADC_amplitude_13_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_1_reg_ADC_amplitude_13_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx50152z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_1_reg_ADC_amplitude_13_~q\);

-- Location: LCCOMB_X38_Y37_N8
\U_0_U_2_reg_reg_right_13_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_2_reg_reg_right_13_~feeder_combout\ = \U_0_U_1_reg_ADC_amplitude_13_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_ADC_amplitude_13_~q\,
	combout => \U_0_U_2_reg_reg_right_13_~feeder_combout\);

-- Location: FF_X38_Y38_N17
U_0_U_1_reg_ADC_channel : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	asdata => ADCLRC_int,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sload => VCC,
	ena => nx50152z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_1_reg_ADC_channel~q\);

-- Location: FF_X39_Y38_N17
U_0_U_2_reg_DAC_channel_old : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	asdata => \U_0_U_1_reg_ADC_channel~q\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_DAC_channel_old~q\);

-- Location: LCCOMB_X38_Y38_N16
ix44764z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx44764z1 = (!\U_0_U_2_reg_DAC_channel_old~q\ & \U_0_U_1_reg_ADC_channel~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_0_U_2_reg_DAC_channel_old~q\,
	datac => \U_0_U_1_reg_ADC_channel~q\,
	combout => nx44764z1);

-- Location: FF_X38_Y37_N9
\U_0_U_2_reg_reg_right_13_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_2_reg_reg_right_13_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx44764z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_reg_right_13_~q\);

-- Location: LCCOMB_X38_Y37_N26
\U_0_U_2_reg_reg_left_13_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_2_reg_reg_left_13_~feeder_combout\ = \U_0_U_1_reg_ADC_amplitude_13_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_ADC_amplitude_13_~q\,
	combout => \U_0_U_2_reg_reg_left_13_~feeder_combout\);

-- Location: LCCOMB_X39_Y38_N16
ix43027z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx43027z1 = (!\U_0_U_1_reg_ADC_channel~q\ & \U_0_U_2_reg_DAC_channel_old~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_0_U_1_reg_ADC_channel~q\,
	datac => \U_0_U_2_reg_DAC_channel_old~q\,
	combout => nx43027z1);

-- Location: FF_X38_Y37_N27
\U_0_U_2_reg_reg_left_13_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_2_reg_reg_left_13_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx43027z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_reg_left_13_~q\);

-- Location: LCCOMB_X40_Y37_N28
ix20541z49269 : cycloneive_lcell_comb
-- Equation(s):
-- U_0_U_2_output_6n1ss1(13) = (DACLRC_int & (\U_0_U_2_reg_reg_right_13_~q\)) # (!DACLRC_int & ((\U_0_U_2_reg_reg_left_13_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100010111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_0_U_2_reg_reg_right_13_~q\,
	datab => DACLRC_int,
	datac => \U_0_U_2_reg_reg_left_13_~q\,
	combout => U_0_U_2_output_6n1ss1(13));

-- Location: FF_X40_Y37_N1
U_0_U_2_reg_DACLRC_old : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	asdata => DACLRC_int,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_DACLRC_old~q\);

-- Location: LCCOMB_X40_Y37_N0
ix17550z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx17550z1 = DACLRC_int $ (\U_0_U_2_reg_DACLRC_old~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => DACLRC_int,
	datac => \U_0_U_2_reg_DACLRC_old~q\,
	combout => nx17550z1);

-- Location: FF_X40_Y37_N29
\U_0_U_2_reg_output_13_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => U_0_U_2_output_6n1ss1(13),
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx17550z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_output_13_~q\);

-- Location: LCCOMB_X39_Y37_N22
\U_0_U_1_reg_ADC_amplitude_12_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_1_reg_ADC_amplitude_12_~feeder_combout\ = \U_0_U_1_reg_sreg_12_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_sreg_12_~q\,
	combout => \U_0_U_1_reg_ADC_amplitude_12_~feeder_combout\);

-- Location: FF_X39_Y37_N23
\U_0_U_1_reg_ADC_amplitude_12_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_1_reg_ADC_amplitude_12_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx50152z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_1_reg_ADC_amplitude_12_~q\);

-- Location: LCCOMB_X38_Y37_N12
\U_0_U_2_reg_reg_right_12_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_2_reg_reg_right_12_~feeder_combout\ = \U_0_U_1_reg_ADC_amplitude_12_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_ADC_amplitude_12_~q\,
	combout => \U_0_U_2_reg_reg_right_12_~feeder_combout\);

-- Location: FF_X38_Y37_N13
\U_0_U_2_reg_reg_right_12_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_2_reg_reg_right_12_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx44764z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_reg_right_12_~q\);

-- Location: LCCOMB_X38_Y37_N30
\U_0_U_2_reg_reg_left_12_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_2_reg_reg_left_12_~feeder_combout\ = \U_0_U_1_reg_ADC_amplitude_12_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_ADC_amplitude_12_~q\,
	combout => \U_0_U_2_reg_reg_left_12_~feeder_combout\);

-- Location: FF_X38_Y37_N31
\U_0_U_2_reg_reg_left_12_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_2_reg_reg_left_12_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx43027z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_reg_left_12_~q\);

-- Location: LCCOMB_X40_Y37_N26
ix21538z49269 : cycloneive_lcell_comb
-- Equation(s):
-- U_0_U_2_output_6n1ss1(12) = (DACLRC_int & (\U_0_U_2_reg_reg_right_12_~q\)) # (!DACLRC_int & ((\U_0_U_2_reg_reg_left_12_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100010111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_0_U_2_reg_reg_right_12_~q\,
	datab => DACLRC_int,
	datac => \U_0_U_2_reg_reg_left_12_~q\,
	combout => U_0_U_2_output_6n1ss1(12));

-- Location: FF_X40_Y37_N27
\U_0_U_2_reg_output_12_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => U_0_U_2_output_6n1ss1(12),
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx17550z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_output_12_~q\);

-- Location: LCCOMB_X40_Y37_N12
ix42272z49283 : cycloneive_lcell_comb
-- Equation(s):
-- nx42272z16 = (\U_0_U_2_reg_counter_0_~q\ & (((\U_0_U_2_reg_output_12_~q\ & \U_0_U_2_reg_counter_1_~q\)))) # (!\U_0_U_2_reg_counter_0_~q\ & ((\U_0_U_2_reg_output_13_~q\) # ((!\U_0_U_2_reg_counter_1_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010001010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_0_U_2_reg_counter_0_~q\,
	datab => \U_0_U_2_reg_output_13_~q\,
	datac => \U_0_U_2_reg_output_12_~q\,
	datad => \U_0_U_2_reg_counter_1_~q\,
	combout => nx42272z16);

-- Location: LCCOMB_X39_Y37_N8
\U_0_U_1_reg_sreg_14_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_1_reg_sreg_14_~feeder_combout\ = \U_0_U_1_reg_sreg_13_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_sreg_13_~q\,
	combout => \U_0_U_1_reg_sreg_14_~feeder_combout\);

-- Location: FF_X39_Y37_N9
\U_0_U_1_reg_sreg_14_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_1_reg_sreg_14_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => \U_0_U_0_reg_bclk_pulse~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_1_reg_sreg_14_~q\);

-- Location: FF_X39_Y37_N27
\U_0_U_1_reg_sreg_15_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	asdata => \U_0_U_1_reg_sreg_14_~q\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sload => VCC,
	ena => \U_0_U_0_reg_bclk_pulse~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_1_reg_sreg_15_~q\);

-- Location: FF_X39_Y37_N21
\U_0_U_1_reg_ADC_amplitude_15_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	asdata => \U_0_U_1_reg_sreg_15_~q\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sload => VCC,
	ena => nx50152z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_1_reg_ADC_amplitude_15_~q\);

-- Location: LCCOMB_X41_Y37_N22
\U_0_U_2_reg_reg_left_15_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_2_reg_reg_left_15_~feeder_combout\ = \U_0_U_1_reg_ADC_amplitude_15_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_ADC_amplitude_15_~q\,
	combout => \U_0_U_2_reg_reg_left_15_~feeder_combout\);

-- Location: FF_X41_Y37_N23
\U_0_U_2_reg_reg_left_15_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_2_reg_reg_left_15_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx43027z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_reg_left_15_~q\);

-- Location: LCCOMB_X41_Y37_N4
\U_0_U_2_reg_reg_right_15_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_2_reg_reg_right_15_~feeder_combout\ = \U_0_U_1_reg_ADC_amplitude_15_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_ADC_amplitude_15_~q\,
	combout => \U_0_U_2_reg_reg_right_15_~feeder_combout\);

-- Location: FF_X41_Y37_N5
\U_0_U_2_reg_reg_right_15_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_2_reg_reg_right_15_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx44764z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_reg_right_15_~q\);

-- Location: LCCOMB_X40_Y37_N16
ix18547z49269 : cycloneive_lcell_comb
-- Equation(s):
-- U_0_U_2_output_6n1ss1(15) = (DACLRC_int & ((\U_0_U_2_reg_reg_right_15_~q\))) # (!DACLRC_int & (\U_0_U_2_reg_reg_left_15_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_0_U_2_reg_reg_left_15_~q\,
	datac => DACLRC_int,
	datad => \U_0_U_2_reg_reg_right_15_~q\,
	combout => U_0_U_2_output_6n1ss1(15));

-- Location: FF_X40_Y37_N17
\U_0_U_2_reg_output_15_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => U_0_U_2_output_6n1ss1(15),
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx17550z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_output_15_~q\);

-- Location: FF_X39_Y37_N19
\U_0_U_1_reg_ADC_amplitude_14_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	asdata => \U_0_U_1_reg_sreg_14_~q\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sload => VCC,
	ena => nx50152z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_1_reg_ADC_amplitude_14_~q\);

-- Location: LCCOMB_X38_Y37_N28
\U_0_U_2_reg_reg_right_14_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_2_reg_reg_right_14_~feeder_combout\ = \U_0_U_1_reg_ADC_amplitude_14_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_ADC_amplitude_14_~q\,
	combout => \U_0_U_2_reg_reg_right_14_~feeder_combout\);

-- Location: FF_X38_Y37_N29
\U_0_U_2_reg_reg_right_14_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_2_reg_reg_right_14_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx44764z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_reg_right_14_~q\);

-- Location: LCCOMB_X38_Y37_N14
\U_0_U_2_reg_reg_left_14_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_2_reg_reg_left_14_~feeder_combout\ = \U_0_U_1_reg_ADC_amplitude_14_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_ADC_amplitude_14_~q\,
	combout => \U_0_U_2_reg_reg_left_14_~feeder_combout\);

-- Location: FF_X38_Y37_N15
\U_0_U_2_reg_reg_left_14_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_2_reg_reg_left_14_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx43027z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_reg_left_14_~q\);

-- Location: LCCOMB_X40_Y37_N30
ix19544z49269 : cycloneive_lcell_comb
-- Equation(s):
-- U_0_U_2_output_6n1ss1(14) = (DACLRC_int & (\U_0_U_2_reg_reg_right_14_~q\)) # (!DACLRC_int & ((\U_0_U_2_reg_reg_left_14_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_0_U_2_reg_reg_right_14_~q\,
	datac => DACLRC_int,
	datad => \U_0_U_2_reg_reg_left_14_~q\,
	combout => U_0_U_2_output_6n1ss1(14));

-- Location: FF_X40_Y37_N31
\U_0_U_2_reg_output_14_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => U_0_U_2_output_6n1ss1(14),
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx17550z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_output_14_~q\);

-- Location: LCCOMB_X40_Y37_N22
ix42272z49282 : cycloneive_lcell_comb
-- Equation(s):
-- nx42272z15 = (nx42272z16 & ((\U_0_U_2_reg_output_15_~q\) # ((\U_0_U_2_reg_counter_1_~q\)))) # (!nx42272z16 & (((\U_0_U_2_reg_output_14_~q\ & !\U_0_U_2_reg_counter_1_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx42272z16,
	datab => \U_0_U_2_reg_output_15_~q\,
	datac => \U_0_U_2_reg_output_14_~q\,
	datad => \U_0_U_2_reg_counter_1_~q\,
	combout => nx42272z15);

-- Location: LCCOMB_X39_Y37_N24
\U_0_U_1_reg_ADC_amplitude_9_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_1_reg_ADC_amplitude_9_~feeder_combout\ = \U_0_U_1_reg_sreg_9_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_sreg_9_~q\,
	combout => \U_0_U_1_reg_ADC_amplitude_9_~feeder_combout\);

-- Location: FF_X39_Y37_N25
\U_0_U_1_reg_ADC_amplitude_9_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_1_reg_ADC_amplitude_9_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx50152z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_1_reg_ADC_amplitude_9_~q\);

-- Location: LCCOMB_X38_Y37_N4
\U_0_U_2_reg_reg_right_9_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_2_reg_reg_right_9_~feeder_combout\ = \U_0_U_1_reg_ADC_amplitude_9_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_ADC_amplitude_9_~q\,
	combout => \U_0_U_2_reg_reg_right_9_~feeder_combout\);

-- Location: FF_X38_Y37_N5
\U_0_U_2_reg_reg_right_9_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_2_reg_reg_right_9_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx44764z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_reg_right_9_~q\);

-- Location: LCCOMB_X39_Y38_N0
\U_0_U_2_reg_reg_left_9_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_2_reg_reg_left_9_~feeder_combout\ = \U_0_U_1_reg_ADC_amplitude_9_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_ADC_amplitude_9_~q\,
	combout => \U_0_U_2_reg_reg_left_9_~feeder_combout\);

-- Location: FF_X39_Y38_N1
\U_0_U_2_reg_reg_left_9_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_2_reg_reg_left_9_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx43027z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_reg_left_9_~q\);

-- Location: LCCOMB_X38_Y40_N24
ix19120z49269 : cycloneive_lcell_comb
-- Equation(s):
-- U_0_U_2_output_6n1ss1(9) = (DACLRC_int & (\U_0_U_2_reg_reg_right_9_~q\)) # (!DACLRC_int & ((\U_0_U_2_reg_reg_left_9_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_0_U_2_reg_reg_right_9_~q\,
	datac => DACLRC_int,
	datad => \U_0_U_2_reg_reg_left_9_~q\,
	combout => U_0_U_2_output_6n1ss1(9));

-- Location: FF_X38_Y40_N25
\U_0_U_2_reg_output_9_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => U_0_U_2_output_6n1ss1(9),
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx17550z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_output_9_~q\);

-- Location: LCCOMB_X35_Y38_N30
\U_0_U_1_reg_ADC_amplitude_8_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_1_reg_ADC_amplitude_8_~feeder_combout\ = \U_0_U_1_reg_sreg_8_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_sreg_8_~q\,
	combout => \U_0_U_1_reg_ADC_amplitude_8_~feeder_combout\);

-- Location: FF_X35_Y38_N31
\U_0_U_1_reg_ADC_amplitude_8_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_1_reg_ADC_amplitude_8_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx50152z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_1_reg_ADC_amplitude_8_~q\);

-- Location: FF_X38_Y37_N3
\U_0_U_2_reg_reg_right_8_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	asdata => \U_0_U_1_reg_ADC_amplitude_8_~q\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sload => VCC,
	ena => nx44764z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_reg_right_8_~q\);

-- Location: LCCOMB_X39_Y38_N6
\U_0_U_2_reg_reg_left_8_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_2_reg_reg_left_8_~feeder_combout\ = \U_0_U_1_reg_ADC_amplitude_8_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_ADC_amplitude_8_~q\,
	combout => \U_0_U_2_reg_reg_left_8_~feeder_combout\);

-- Location: FF_X39_Y38_N7
\U_0_U_2_reg_reg_left_8_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_2_reg_reg_left_8_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx43027z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_reg_left_8_~q\);

-- Location: LCCOMB_X38_Y40_N30
ix18123z49269 : cycloneive_lcell_comb
-- Equation(s):
-- U_0_U_2_output_6n1ss1(8) = (DACLRC_int & (\U_0_U_2_reg_reg_right_8_~q\)) # (!DACLRC_int & ((\U_0_U_2_reg_reg_left_8_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_0_U_2_reg_reg_right_8_~q\,
	datac => DACLRC_int,
	datad => \U_0_U_2_reg_reg_left_8_~q\,
	combout => U_0_U_2_output_6n1ss1(8));

-- Location: FF_X38_Y40_N31
\U_0_U_2_reg_output_8_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => U_0_U_2_output_6n1ss1(8),
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx17550z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_output_8_~q\);

-- Location: LCCOMB_X38_Y40_N22
ix42272z49281 : cycloneive_lcell_comb
-- Equation(s):
-- nx42272z14 = (\U_0_U_2_reg_counter_1_~q\ & ((\U_0_U_2_reg_counter_0_~q\ & ((\U_0_U_2_reg_output_8_~q\))) # (!\U_0_U_2_reg_counter_0_~q\ & (\U_0_U_2_reg_output_9_~q\)))) # (!\U_0_U_2_reg_counter_1_~q\ & (((!\U_0_U_2_reg_counter_0_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000011011101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_0_U_2_reg_counter_1_~q\,
	datab => \U_0_U_2_reg_output_9_~q\,
	datac => \U_0_U_2_reg_output_8_~q\,
	datad => \U_0_U_2_reg_counter_0_~q\,
	combout => nx42272z14);

-- Location: LCCOMB_X39_Y37_N12
\U_0_U_1_reg_ADC_amplitude_11_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_1_reg_ADC_amplitude_11_~feeder_combout\ = \U_0_U_1_reg_sreg_11_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_sreg_11_~q\,
	combout => \U_0_U_1_reg_ADC_amplitude_11_~feeder_combout\);

-- Location: FF_X39_Y37_N13
\U_0_U_1_reg_ADC_amplitude_11_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_1_reg_ADC_amplitude_11_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx50152z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_1_reg_ADC_amplitude_11_~q\);

-- Location: FF_X38_Y37_N11
\U_0_U_2_reg_reg_left_11_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	asdata => \U_0_U_1_reg_ADC_amplitude_11_~q\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sload => VCC,
	ena => nx43027z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_reg_left_11_~q\);

-- Location: FF_X38_Y37_N17
\U_0_U_2_reg_reg_right_11_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	asdata => \U_0_U_1_reg_ADC_amplitude_11_~q\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sload => VCC,
	ena => nx44764z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_reg_right_11_~q\);

-- Location: LCCOMB_X38_Y40_N20
ix22535z49269 : cycloneive_lcell_comb
-- Equation(s):
-- U_0_U_2_output_6n1ss1(11) = (DACLRC_int & ((\U_0_U_2_reg_reg_right_11_~q\))) # (!DACLRC_int & (\U_0_U_2_reg_reg_left_11_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_0_U_2_reg_reg_left_11_~q\,
	datac => DACLRC_int,
	datad => \U_0_U_2_reg_reg_right_11_~q\,
	combout => U_0_U_2_output_6n1ss1(11));

-- Location: FF_X38_Y40_N21
\U_0_U_2_reg_output_11_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => U_0_U_2_output_6n1ss1(11),
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx17550z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_output_11_~q\);

-- Location: LCCOMB_X39_Y37_N2
\U_0_U_1_reg_ADC_amplitude_10_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_1_reg_ADC_amplitude_10_~feeder_combout\ = \U_0_U_1_reg_sreg_10_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_sreg_10_~q\,
	combout => \U_0_U_1_reg_ADC_amplitude_10_~feeder_combout\);

-- Location: FF_X39_Y37_N3
\U_0_U_1_reg_ADC_amplitude_10_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_1_reg_ADC_amplitude_10_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx50152z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_1_reg_ADC_amplitude_10_~q\);

-- Location: LCCOMB_X38_Y37_N22
\U_0_U_2_reg_reg_right_10_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_2_reg_reg_right_10_~feeder_combout\ = \U_0_U_1_reg_ADC_amplitude_10_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_ADC_amplitude_10_~q\,
	combout => \U_0_U_2_reg_reg_right_10_~feeder_combout\);

-- Location: FF_X38_Y37_N23
\U_0_U_2_reg_reg_right_10_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_2_reg_reg_right_10_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx44764z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_reg_right_10_~q\);

-- Location: LCCOMB_X39_Y38_N2
\U_0_U_2_reg_reg_left_10_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_2_reg_reg_left_10_~feeder_combout\ = \U_0_U_1_reg_ADC_amplitude_10_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_ADC_amplitude_10_~q\,
	combout => \U_0_U_2_reg_reg_left_10_~feeder_combout\);

-- Location: FF_X39_Y38_N3
\U_0_U_2_reg_reg_left_10_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_2_reg_reg_left_10_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx43027z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_reg_left_10_~q\);

-- Location: LCCOMB_X38_Y40_N26
ix23532z49269 : cycloneive_lcell_comb
-- Equation(s):
-- U_0_U_2_output_6n1ss1(10) = (DACLRC_int & (\U_0_U_2_reg_reg_right_10_~q\)) # (!DACLRC_int & ((\U_0_U_2_reg_reg_left_10_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_0_U_2_reg_reg_right_10_~q\,
	datac => DACLRC_int,
	datad => \U_0_U_2_reg_reg_left_10_~q\,
	combout => U_0_U_2_output_6n1ss1(10));

-- Location: FF_X38_Y40_N27
\U_0_U_2_reg_output_10_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => U_0_U_2_output_6n1ss1(10),
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx17550z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_output_10_~q\);

-- Location: LCCOMB_X38_Y40_N16
ix42272z49280 : cycloneive_lcell_comb
-- Equation(s):
-- nx42272z13 = (nx42272z14 & ((\U_0_U_2_reg_output_11_~q\) # ((\U_0_U_2_reg_counter_1_~q\)))) # (!nx42272z14 & (((!\U_0_U_2_reg_counter_1_~q\ & \U_0_U_2_reg_output_10_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx42272z14,
	datab => \U_0_U_2_reg_output_11_~q\,
	datac => \U_0_U_2_reg_counter_1_~q\,
	datad => \U_0_U_2_reg_output_10_~q\,
	combout => nx42272z13);

-- Location: LCCOMB_X38_Y38_N6
\U_0_U_1_reg_ADC_amplitude_3_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_1_reg_ADC_amplitude_3_~feeder_combout\ = \U_0_U_1_reg_sreg_3_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_sreg_3_~q\,
	combout => \U_0_U_1_reg_ADC_amplitude_3_~feeder_combout\);

-- Location: FF_X38_Y38_N7
\U_0_U_1_reg_ADC_amplitude_3_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_1_reg_ADC_amplitude_3_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx50152z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_1_reg_ADC_amplitude_3_~q\);

-- Location: LCCOMB_X38_Y38_N30
\U_0_U_2_reg_reg_right_3_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_2_reg_reg_right_3_~feeder_combout\ = \U_0_U_1_reg_ADC_amplitude_3_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_ADC_amplitude_3_~q\,
	combout => \U_0_U_2_reg_reg_right_3_~feeder_combout\);

-- Location: FF_X38_Y38_N31
\U_0_U_2_reg_reg_right_3_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_2_reg_reg_right_3_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx44764z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_reg_right_3_~q\);

-- Location: FF_X39_Y38_N9
\U_0_U_2_reg_reg_left_3_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	asdata => \U_0_U_1_reg_ADC_amplitude_3_~q\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sload => VCC,
	ena => nx43027z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_reg_left_3_~q\);

-- Location: LCCOMB_X38_Y40_N12
ix13138z49269 : cycloneive_lcell_comb
-- Equation(s):
-- U_0_U_2_output_6n1ss1(3) = (DACLRC_int & (\U_0_U_2_reg_reg_right_3_~q\)) # (!DACLRC_int & ((\U_0_U_2_reg_reg_left_3_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_0_U_2_reg_reg_right_3_~q\,
	datac => DACLRC_int,
	datad => \U_0_U_2_reg_reg_left_3_~q\,
	combout => U_0_U_2_output_6n1ss1(3));

-- Location: FF_X38_Y40_N13
\U_0_U_2_reg_output_3_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => U_0_U_2_output_6n1ss1(3),
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx17550z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_output_3_~q\);

-- Location: FF_X38_Y38_N1
\U_0_U_1_reg_ADC_amplitude_0_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	asdata => \U_0_U_1_reg_sreg_0_~q\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sload => VCC,
	ena => nx50152z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_1_reg_ADC_amplitude_0_~q\);

-- Location: LCCOMB_X38_Y38_N8
\U_0_U_2_reg_reg_right_0_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_2_reg_reg_right_0_~feeder_combout\ = \U_0_U_1_reg_ADC_amplitude_0_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_ADC_amplitude_0_~q\,
	combout => \U_0_U_2_reg_reg_right_0_~feeder_combout\);

-- Location: FF_X38_Y38_N9
\U_0_U_2_reg_reg_right_0_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_2_reg_reg_right_0_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx44764z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_reg_right_0_~q\);

-- Location: FF_X39_Y38_N27
\U_0_U_2_reg_reg_left_0_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	asdata => \U_0_U_1_reg_ADC_amplitude_0_~q\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sload => VCC,
	ena => nx43027z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_reg_left_0_~q\);

-- Location: LCCOMB_X38_Y40_N6
ix10147z49269 : cycloneive_lcell_comb
-- Equation(s):
-- U_0_U_2_output_6n1ss1(0) = (DACLRC_int & (\U_0_U_2_reg_reg_right_0_~q\)) # (!DACLRC_int & ((\U_0_U_2_reg_reg_left_0_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_0_U_2_reg_reg_right_0_~q\,
	datab => \U_0_U_2_reg_reg_left_0_~q\,
	datac => DACLRC_int,
	combout => U_0_U_2_output_6n1ss1(0));

-- Location: FF_X38_Y40_N7
\U_0_U_2_reg_output_0_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => U_0_U_2_output_6n1ss1(0),
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx17550z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_output_0_~q\);

-- Location: LCCOMB_X38_Y38_N18
\U_0_U_1_reg_ADC_amplitude_1_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_1_reg_ADC_amplitude_1_~feeder_combout\ = \U_0_U_1_reg_sreg_1_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_sreg_1_~q\,
	combout => \U_0_U_1_reg_ADC_amplitude_1_~feeder_combout\);

-- Location: FF_X38_Y38_N19
\U_0_U_1_reg_ADC_amplitude_1_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_1_reg_ADC_amplitude_1_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx50152z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_1_reg_ADC_amplitude_1_~q\);

-- Location: LCCOMB_X38_Y38_N26
\U_0_U_2_reg_reg_right_1_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_2_reg_reg_right_1_~feeder_combout\ = \U_0_U_1_reg_ADC_amplitude_1_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_ADC_amplitude_1_~q\,
	combout => \U_0_U_2_reg_reg_right_1_~feeder_combout\);

-- Location: FF_X38_Y38_N27
\U_0_U_2_reg_reg_right_1_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_2_reg_reg_right_1_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx44764z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_reg_right_1_~q\);

-- Location: LCCOMB_X39_Y38_N20
\U_0_U_2_reg_reg_left_1_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_2_reg_reg_left_1_~feeder_combout\ = \U_0_U_1_reg_ADC_amplitude_1_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_ADC_amplitude_1_~q\,
	combout => \U_0_U_2_reg_reg_left_1_~feeder_combout\);

-- Location: FF_X39_Y38_N21
\U_0_U_2_reg_reg_left_1_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_2_reg_reg_left_1_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx43027z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_reg_left_1_~q\);

-- Location: LCCOMB_X38_Y40_N0
ix11144z49269 : cycloneive_lcell_comb
-- Equation(s):
-- U_0_U_2_output_6n1ss1(1) = (DACLRC_int & (\U_0_U_2_reg_reg_right_1_~q\)) # (!DACLRC_int & ((\U_0_U_2_reg_reg_left_1_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_0_U_2_reg_reg_right_1_~q\,
	datac => DACLRC_int,
	datad => \U_0_U_2_reg_reg_left_1_~q\,
	combout => U_0_U_2_output_6n1ss1(1));

-- Location: FF_X38_Y40_N1
\U_0_U_2_reg_output_1_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => U_0_U_2_output_6n1ss1(1),
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx17550z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_output_1_~q\);

-- Location: LCCOMB_X38_Y40_N8
ix42272z49277 : cycloneive_lcell_comb
-- Equation(s):
-- nx42272z10 = (\U_0_U_2_reg_counter_1_~q\ & ((\U_0_U_2_reg_counter_0_~q\ & (\U_0_U_2_reg_output_0_~q\)) # (!\U_0_U_2_reg_counter_0_~q\ & ((\U_0_U_2_reg_output_1_~q\))))) # (!\U_0_U_2_reg_counter_1_~q\ & (((!\U_0_U_2_reg_counter_0_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000011001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_0_U_2_reg_output_0_~q\,
	datab => \U_0_U_2_reg_output_1_~q\,
	datac => \U_0_U_2_reg_counter_1_~q\,
	datad => \U_0_U_2_reg_counter_0_~q\,
	combout => nx42272z10);

-- Location: FF_X38_Y38_N5
\U_0_U_1_reg_ADC_amplitude_2_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	asdata => \U_0_U_1_reg_sreg_2_~q\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sload => VCC,
	ena => nx50152z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_1_reg_ADC_amplitude_2_~q\);

-- Location: FF_X38_Y38_N21
\U_0_U_2_reg_reg_right_2_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	asdata => \U_0_U_1_reg_ADC_amplitude_2_~q\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sload => VCC,
	ena => nx44764z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_reg_right_2_~q\);

-- Location: FF_X39_Y38_N23
\U_0_U_2_reg_reg_left_2_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	asdata => \U_0_U_1_reg_ADC_amplitude_2_~q\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sload => VCC,
	ena => nx43027z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_reg_left_2_~q\);

-- Location: LCCOMB_X38_Y40_N18
ix12141z49269 : cycloneive_lcell_comb
-- Equation(s):
-- U_0_U_2_output_6n1ss1(2) = (DACLRC_int & (\U_0_U_2_reg_reg_right_2_~q\)) # (!DACLRC_int & ((\U_0_U_2_reg_reg_left_2_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_0_U_2_reg_reg_right_2_~q\,
	datac => DACLRC_int,
	datad => \U_0_U_2_reg_reg_left_2_~q\,
	combout => U_0_U_2_output_6n1ss1(2));

-- Location: FF_X38_Y40_N19
\U_0_U_2_reg_output_2_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => U_0_U_2_output_6n1ss1(2),
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx17550z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_output_2_~q\);

-- Location: LCCOMB_X38_Y40_N10
ix42272z49276 : cycloneive_lcell_comb
-- Equation(s):
-- nx42272z9 = (nx42272z10 & ((\U_0_U_2_reg_output_3_~q\) # ((\U_0_U_2_reg_counter_1_~q\)))) # (!nx42272z10 & (((!\U_0_U_2_reg_counter_1_~q\ & \U_0_U_2_reg_output_2_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100101111001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_0_U_2_reg_output_3_~q\,
	datab => nx42272z10,
	datac => \U_0_U_2_reg_counter_1_~q\,
	datad => \U_0_U_2_reg_output_2_~q\,
	combout => nx42272z9);

-- Location: LCCOMB_X35_Y38_N28
\U_0_U_1_reg_ADC_amplitude_6_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_1_reg_ADC_amplitude_6_~feeder_combout\ = \U_0_U_1_reg_sreg_6_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_sreg_6_~q\,
	combout => \U_0_U_1_reg_ADC_amplitude_6_~feeder_combout\);

-- Location: FF_X35_Y38_N29
\U_0_U_1_reg_ADC_amplitude_6_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_1_reg_ADC_amplitude_6_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx50152z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_1_reg_ADC_amplitude_6_~q\);

-- Location: LCCOMB_X38_Y37_N6
\U_0_U_2_reg_reg_right_6_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_2_reg_reg_right_6_~feeder_combout\ = \U_0_U_1_reg_ADC_amplitude_6_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_ADC_amplitude_6_~q\,
	combout => \U_0_U_2_reg_reg_right_6_~feeder_combout\);

-- Location: FF_X38_Y37_N7
\U_0_U_2_reg_reg_right_6_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_2_reg_reg_right_6_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx44764z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_reg_right_6_~q\);

-- Location: LCCOMB_X38_Y37_N24
\U_0_U_2_reg_reg_left_6_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_2_reg_reg_left_6_~feeder_combout\ = \U_0_U_1_reg_ADC_amplitude_6_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_ADC_amplitude_6_~q\,
	combout => \U_0_U_2_reg_reg_left_6_~feeder_combout\);

-- Location: FF_X38_Y37_N25
\U_0_U_2_reg_reg_left_6_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_2_reg_reg_left_6_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx43027z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_reg_left_6_~q\);

-- Location: LCCOMB_X40_Y37_N6
ix16129z49269 : cycloneive_lcell_comb
-- Equation(s):
-- U_0_U_2_output_6n1ss1(6) = (DACLRC_int & (\U_0_U_2_reg_reg_right_6_~q\)) # (!DACLRC_int & ((\U_0_U_2_reg_reg_left_6_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_0_U_2_reg_reg_right_6_~q\,
	datac => DACLRC_int,
	datad => \U_0_U_2_reg_reg_left_6_~q\,
	combout => U_0_U_2_output_6n1ss1(6));

-- Location: FF_X40_Y37_N7
\U_0_U_2_reg_output_6_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => U_0_U_2_output_6n1ss1(6),
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx17550z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_output_6_~q\);

-- Location: LCCOMB_X35_Y38_N8
\U_0_U_1_reg_ADC_amplitude_4_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_1_reg_ADC_amplitude_4_~feeder_combout\ = \U_0_U_1_reg_sreg_4_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_sreg_4_~q\,
	combout => \U_0_U_1_reg_ADC_amplitude_4_~feeder_combout\);

-- Location: FF_X35_Y38_N9
\U_0_U_1_reg_ADC_amplitude_4_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_1_reg_ADC_amplitude_4_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx50152z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_1_reg_ADC_amplitude_4_~q\);

-- Location: LCCOMB_X38_Y37_N18
\U_0_U_2_reg_reg_right_4_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_2_reg_reg_right_4_~feeder_combout\ = \U_0_U_1_reg_ADC_amplitude_4_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_ADC_amplitude_4_~q\,
	combout => \U_0_U_2_reg_reg_right_4_~feeder_combout\);

-- Location: FF_X38_Y37_N19
\U_0_U_2_reg_reg_right_4_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_2_reg_reg_right_4_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx44764z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_reg_right_4_~q\);

-- Location: LCCOMB_X39_Y38_N18
\U_0_U_2_reg_reg_left_4_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_2_reg_reg_left_4_~feeder_combout\ = \U_0_U_1_reg_ADC_amplitude_4_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_ADC_amplitude_4_~q\,
	combout => \U_0_U_2_reg_reg_left_4_~feeder_combout\);

-- Location: FF_X39_Y38_N19
\U_0_U_2_reg_reg_left_4_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_2_reg_reg_left_4_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx43027z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_reg_left_4_~q\);

-- Location: LCCOMB_X40_Y37_N10
ix14135z49269 : cycloneive_lcell_comb
-- Equation(s):
-- U_0_U_2_output_6n1ss1(4) = (DACLRC_int & (\U_0_U_2_reg_reg_right_4_~q\)) # (!DACLRC_int & ((\U_0_U_2_reg_reg_left_4_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_0_U_2_reg_reg_right_4_~q\,
	datab => \U_0_U_2_reg_reg_left_4_~q\,
	datac => DACLRC_int,
	combout => U_0_U_2_output_6n1ss1(4));

-- Location: FF_X40_Y37_N11
\U_0_U_2_reg_output_4_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => U_0_U_2_output_6n1ss1(4),
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx17550z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_output_4_~q\);

-- Location: LCCOMB_X35_Y38_N26
\U_0_U_1_reg_ADC_amplitude_5_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_1_reg_ADC_amplitude_5_~feeder_combout\ = \U_0_U_1_reg_sreg_5_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_sreg_5_~q\,
	combout => \U_0_U_1_reg_ADC_amplitude_5_~feeder_combout\);

-- Location: FF_X35_Y38_N27
\U_0_U_1_reg_ADC_amplitude_5_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_1_reg_ADC_amplitude_5_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx50152z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_1_reg_ADC_amplitude_5_~q\);

-- Location: FF_X39_Y38_N29
\U_0_U_2_reg_reg_left_5_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	asdata => \U_0_U_1_reg_ADC_amplitude_5_~q\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sload => VCC,
	ena => nx43027z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_reg_left_5_~q\);

-- Location: LCCOMB_X38_Y37_N20
\U_0_U_2_reg_reg_right_5_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_2_reg_reg_right_5_~feeder_combout\ = \U_0_U_1_reg_ADC_amplitude_5_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_ADC_amplitude_5_~q\,
	combout => \U_0_U_2_reg_reg_right_5_~feeder_combout\);

-- Location: FF_X38_Y37_N21
\U_0_U_2_reg_reg_right_5_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_2_reg_reg_right_5_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx44764z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_reg_right_5_~q\);

-- Location: LCCOMB_X40_Y37_N20
ix15132z49269 : cycloneive_lcell_comb
-- Equation(s):
-- U_0_U_2_output_6n1ss1(5) = (DACLRC_int & ((\U_0_U_2_reg_reg_right_5_~q\))) # (!DACLRC_int & (\U_0_U_2_reg_reg_left_5_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100101011001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_0_U_2_reg_reg_left_5_~q\,
	datab => \U_0_U_2_reg_reg_right_5_~q\,
	datac => DACLRC_int,
	combout => U_0_U_2_output_6n1ss1(5));

-- Location: FF_X40_Y37_N21
\U_0_U_2_reg_output_5_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => U_0_U_2_output_6n1ss1(5),
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx17550z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_output_5_~q\);

-- Location: LCCOMB_X40_Y37_N24
ix42272z49279 : cycloneive_lcell_comb
-- Equation(s):
-- nx42272z12 = (\U_0_U_2_reg_counter_0_~q\ & (\U_0_U_2_reg_output_4_~q\ & ((\U_0_U_2_reg_counter_1_~q\)))) # (!\U_0_U_2_reg_counter_0_~q\ & (((\U_0_U_2_reg_output_5_~q\) # (!\U_0_U_2_reg_counter_1_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_0_U_2_reg_output_4_~q\,
	datab => \U_0_U_2_reg_output_5_~q\,
	datac => \U_0_U_2_reg_counter_0_~q\,
	datad => \U_0_U_2_reg_counter_1_~q\,
	combout => nx42272z12);

-- Location: FF_X36_Y37_N9
\U_0_U_1_reg_ADC_amplitude_7_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	asdata => \U_0_U_1_reg_sreg_7_~q\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sload => VCC,
	ena => nx50152z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_1_reg_ADC_amplitude_7_~q\);

-- Location: LCCOMB_X41_Y37_N18
\U_0_U_2_reg_reg_left_7_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_2_reg_reg_left_7_~feeder_combout\ = \U_0_U_1_reg_ADC_amplitude_7_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_ADC_amplitude_7_~q\,
	combout => \U_0_U_2_reg_reg_left_7_~feeder_combout\);

-- Location: FF_X41_Y37_N19
\U_0_U_2_reg_reg_left_7_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_2_reg_reg_left_7_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx43027z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_reg_left_7_~q\);

-- Location: LCCOMB_X41_Y37_N24
\U_0_U_2_reg_reg_right_7_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_2_reg_reg_right_7_~feeder_combout\ = \U_0_U_1_reg_ADC_amplitude_7_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_ADC_amplitude_7_~q\,
	combout => \U_0_U_2_reg_reg_right_7_~feeder_combout\);

-- Location: FF_X41_Y37_N25
\U_0_U_2_reg_reg_right_7_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_2_reg_reg_right_7_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx44764z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_reg_right_7_~q\);

-- Location: LCCOMB_X40_Y37_N8
ix17126z49269 : cycloneive_lcell_comb
-- Equation(s):
-- U_0_U_2_output_6n1ss1(7) = (DACLRC_int & ((\U_0_U_2_reg_reg_right_7_~q\))) # (!DACLRC_int & (\U_0_U_2_reg_reg_left_7_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_0_U_2_reg_reg_left_7_~q\,
	datac => DACLRC_int,
	datad => \U_0_U_2_reg_reg_right_7_~q\,
	combout => U_0_U_2_output_6n1ss1(7));

-- Location: FF_X40_Y37_N9
\U_0_U_2_reg_output_7_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => U_0_U_2_output_6n1ss1(7),
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx17550z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_output_7_~q\);

-- Location: LCCOMB_X40_Y37_N2
ix42272z49278 : cycloneive_lcell_comb
-- Equation(s):
-- nx42272z11 = (nx42272z12 & (((\U_0_U_2_reg_output_7_~q\) # (\U_0_U_2_reg_counter_1_~q\)))) # (!nx42272z12 & (\U_0_U_2_reg_output_6_~q\ & ((!\U_0_U_2_reg_counter_1_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_0_U_2_reg_output_6_~q\,
	datab => nx42272z12,
	datac => \U_0_U_2_reg_output_7_~q\,
	datad => \U_0_U_2_reg_counter_1_~q\,
	combout => nx42272z11);

-- Location: LCCOMB_X38_Y40_N28
ix42272z49275 : cycloneive_lcell_comb
-- Equation(s):
-- nx42272z8 = (\U_0_U_2_reg_counter_3_~q\ & (((\U_0_U_2_reg_counter_2_~q\)))) # (!\U_0_U_2_reg_counter_3_~q\ & ((\U_0_U_2_reg_counter_2_~q\ & ((nx42272z11))) # (!\U_0_U_2_reg_counter_2_~q\ & (nx42272z9))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx42272z9,
	datab => nx42272z11,
	datac => \U_0_U_2_reg_counter_3_~q\,
	datad => \U_0_U_2_reg_counter_2_~q\,
	combout => nx42272z8);

-- Location: LCCOMB_X38_Y40_N2
ix42272z49274 : cycloneive_lcell_comb
-- Equation(s):
-- nx42272z7 = (\U_0_U_2_reg_counter_3_~q\ & ((nx42272z8 & (nx42272z15)) # (!nx42272z8 & ((nx42272z13))))) # (!\U_0_U_2_reg_counter_3_~q\ & (((nx42272z8))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx42272z15,
	datab => nx42272z13,
	datac => \U_0_U_2_reg_counter_3_~q\,
	datad => nx42272z8,
	combout => nx42272z7);

-- Location: FF_X39_Y37_N15
\U_0_U_1_reg_sreg_16_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	asdata => \U_0_U_1_reg_sreg_15_~q\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sload => VCC,
	ena => \U_0_U_0_reg_bclk_pulse~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_1_reg_sreg_16_~q\);

-- Location: FF_X38_Y38_N25
\U_0_U_1_reg_ADC_amplitude_16_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	asdata => \U_0_U_1_reg_sreg_16_~q\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sload => VCC,
	ena => nx50152z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_1_reg_ADC_amplitude_16_~q\);

-- Location: FF_X38_Y37_N1
\U_0_U_2_reg_reg_right_16_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	asdata => \U_0_U_1_reg_ADC_amplitude_16_~q\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sload => VCC,
	ena => nx44764z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_reg_right_16_~q\);

-- Location: LCCOMB_X39_Y38_N10
\U_0_U_2_reg_reg_left_16_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_2_reg_reg_left_16_~feeder_combout\ = \U_0_U_1_reg_ADC_amplitude_16_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_ADC_amplitude_16_~q\,
	combout => \U_0_U_2_reg_reg_left_16_~feeder_combout\);

-- Location: FF_X39_Y38_N11
\U_0_U_2_reg_reg_left_16_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_2_reg_reg_left_16_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx43027z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_reg_left_16_~q\);

-- Location: LCCOMB_X40_Y38_N6
ix17550z49269 : cycloneive_lcell_comb
-- Equation(s):
-- U_0_U_2_output_6n1ss1(16) = (DACLRC_int & (\U_0_U_2_reg_reg_right_16_~q\)) # (!DACLRC_int & ((\U_0_U_2_reg_reg_left_16_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => DACLRC_int,
	datac => \U_0_U_2_reg_reg_right_16_~q\,
	datad => \U_0_U_2_reg_reg_left_16_~q\,
	combout => U_0_U_2_output_6n1ss1(16));

-- Location: FF_X40_Y38_N7
\U_0_U_2_reg_output_16_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => U_0_U_2_output_6n1ss1(16),
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx17550z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_output_16_~q\);

-- Location: FF_X36_Y38_N25
\U_0_U_1_reg_sreg_17_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	asdata => \U_0_U_1_reg_sreg_16_~q\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sload => VCC,
	ena => \U_0_U_0_reg_bclk_pulse~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_1_reg_sreg_17_~q\);

-- Location: LCCOMB_X38_Y38_N2
\U_0_U_1_reg_ADC_amplitude_17_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_1_reg_ADC_amplitude_17_~feeder_combout\ = \U_0_U_1_reg_sreg_17_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_sreg_17_~q\,
	combout => \U_0_U_1_reg_ADC_amplitude_17_~feeder_combout\);

-- Location: FF_X38_Y38_N3
\U_0_U_1_reg_ADC_amplitude_17_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_1_reg_ADC_amplitude_17_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx50152z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_1_reg_ADC_amplitude_17_~q\);

-- Location: LCCOMB_X38_Y38_N10
\U_0_U_2_reg_reg_right_17_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_2_reg_reg_right_17_~feeder_combout\ = \U_0_U_1_reg_ADC_amplitude_17_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_ADC_amplitude_17_~q\,
	combout => \U_0_U_2_reg_reg_right_17_~feeder_combout\);

-- Location: FF_X38_Y38_N11
\U_0_U_2_reg_reg_right_17_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_2_reg_reg_right_17_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx44764z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_reg_right_17_~q\);

-- Location: LCCOMB_X39_Y38_N12
\U_0_U_2_reg_reg_left_17_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_2_reg_reg_left_17_~feeder_combout\ = \U_0_U_1_reg_ADC_amplitude_17_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_ADC_amplitude_17_~q\,
	combout => \U_0_U_2_reg_reg_left_17_~feeder_combout\);

-- Location: FF_X39_Y38_N13
\U_0_U_2_reg_reg_left_17_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_2_reg_reg_left_17_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx43027z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_reg_left_17_~q\);

-- Location: LCCOMB_X40_Y38_N28
ix16553z49269 : cycloneive_lcell_comb
-- Equation(s):
-- U_0_U_2_output_6n1ss1(17) = (DACLRC_int & (\U_0_U_2_reg_reg_right_17_~q\)) # (!DACLRC_int & ((\U_0_U_2_reg_reg_left_17_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_0_U_2_reg_reg_right_17_~q\,
	datab => DACLRC_int,
	datad => \U_0_U_2_reg_reg_left_17_~q\,
	combout => U_0_U_2_output_6n1ss1(17));

-- Location: FF_X40_Y38_N29
\U_0_U_2_reg_output_17_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => U_0_U_2_output_6n1ss1(17),
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx17550z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_output_17_~q\);

-- Location: LCCOMB_X40_Y38_N0
ix42272z49273 : cycloneive_lcell_comb
-- Equation(s):
-- nx42272z5 = (\U_0_U_2_reg_counter_1_~q\ & ((\U_0_U_2_reg_counter_0_~q\ & (\U_0_U_2_reg_output_16_~q\)) # (!\U_0_U_2_reg_counter_0_~q\ & ((\U_0_U_2_reg_output_17_~q\))))) # (!\U_0_U_2_reg_counter_1_~q\ & (((!\U_0_U_2_reg_counter_0_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000011001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_0_U_2_reg_output_16_~q\,
	datab => \U_0_U_2_reg_output_17_~q\,
	datac => \U_0_U_2_reg_counter_1_~q\,
	datad => \U_0_U_2_reg_counter_0_~q\,
	combout => nx42272z5);

-- Location: LCCOMB_X36_Y38_N10
\U_0_U_1_reg_sreg_18_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_1_reg_sreg_18_~feeder_combout\ = \U_0_U_1_reg_sreg_17_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_sreg_17_~q\,
	combout => \U_0_U_1_reg_sreg_18_~feeder_combout\);

-- Location: FF_X36_Y38_N11
\U_0_U_1_reg_sreg_18_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_1_reg_sreg_18_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => \U_0_U_0_reg_bclk_pulse~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_1_reg_sreg_18_~q\);

-- Location: FF_X38_Y38_N13
\U_0_U_1_reg_ADC_amplitude_18_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	asdata => \U_0_U_1_reg_sreg_18_~q\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sload => VCC,
	ena => nx50152z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_1_reg_ADC_amplitude_18_~q\);

-- Location: LCCOMB_X38_Y38_N28
\U_0_U_2_reg_reg_right_18_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_2_reg_reg_right_18_~feeder_combout\ = \U_0_U_1_reg_ADC_amplitude_18_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_ADC_amplitude_18_~q\,
	combout => \U_0_U_2_reg_reg_right_18_~feeder_combout\);

-- Location: FF_X38_Y38_N29
\U_0_U_2_reg_reg_right_18_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_2_reg_reg_right_18_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx44764z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_reg_right_18_~q\);

-- Location: LCCOMB_X39_Y38_N14
\U_0_U_2_reg_reg_left_18_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_2_reg_reg_left_18_~feeder_combout\ = \U_0_U_1_reg_ADC_amplitude_18_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_ADC_amplitude_18_~q\,
	combout => \U_0_U_2_reg_reg_left_18_~feeder_combout\);

-- Location: FF_X39_Y38_N15
\U_0_U_2_reg_reg_left_18_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_2_reg_reg_left_18_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx43027z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_reg_left_18_~q\);

-- Location: LCCOMB_X40_Y38_N30
ix15556z49269 : cycloneive_lcell_comb
-- Equation(s):
-- U_0_U_2_output_6n1ss1(18) = (DACLRC_int & (\U_0_U_2_reg_reg_right_18_~q\)) # (!DACLRC_int & ((\U_0_U_2_reg_reg_left_18_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => DACLRC_int,
	datac => \U_0_U_2_reg_reg_right_18_~q\,
	datad => \U_0_U_2_reg_reg_left_18_~q\,
	combout => U_0_U_2_output_6n1ss1(18));

-- Location: FF_X40_Y38_N31
\U_0_U_2_reg_output_18_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => U_0_U_2_output_6n1ss1(18),
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx17550z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_output_18_~q\);

-- Location: LCCOMB_X36_Y38_N28
\U_0_U_1_reg_sreg_19_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_1_reg_sreg_19_~feeder_combout\ = \U_0_U_1_reg_sreg_18_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_sreg_18_~q\,
	combout => \U_0_U_1_reg_sreg_19_~feeder_combout\);

-- Location: FF_X36_Y38_N29
\U_0_U_1_reg_sreg_19_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_1_reg_sreg_19_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => \U_0_U_0_reg_bclk_pulse~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_1_reg_sreg_19_~q\);

-- Location: LCCOMB_X38_Y38_N14
\U_0_U_1_reg_ADC_amplitude_19_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_1_reg_ADC_amplitude_19_~feeder_combout\ = \U_0_U_1_reg_sreg_19_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_sreg_19_~q\,
	combout => \U_0_U_1_reg_ADC_amplitude_19_~feeder_combout\);

-- Location: FF_X38_Y38_N15
\U_0_U_1_reg_ADC_amplitude_19_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_1_reg_ADC_amplitude_19_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx50152z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_1_reg_ADC_amplitude_19_~q\);

-- Location: FF_X38_Y38_N23
\U_0_U_2_reg_reg_right_19_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	asdata => \U_0_U_1_reg_ADC_amplitude_19_~q\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sload => VCC,
	ena => nx44764z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_reg_right_19_~q\);

-- Location: LCCOMB_X39_Y38_N24
\U_0_U_2_reg_reg_left_19_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_0_U_2_reg_reg_left_19_~feeder_combout\ = \U_0_U_1_reg_ADC_amplitude_19_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_0_U_1_reg_ADC_amplitude_19_~q\,
	combout => \U_0_U_2_reg_reg_left_19_~feeder_combout\);

-- Location: FF_X39_Y38_N25
\U_0_U_2_reg_reg_left_19_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_0_U_2_reg_reg_left_19_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx43027z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_reg_left_19_~q\);

-- Location: LCCOMB_X40_Y38_N16
ix14559z49269 : cycloneive_lcell_comb
-- Equation(s):
-- U_0_U_2_output_6n1ss1(19) = (DACLRC_int & (\U_0_U_2_reg_reg_right_19_~q\)) # (!DACLRC_int & ((\U_0_U_2_reg_reg_left_19_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => DACLRC_int,
	datac => \U_0_U_2_reg_reg_right_19_~q\,
	datad => \U_0_U_2_reg_reg_left_19_~q\,
	combout => U_0_U_2_output_6n1ss1(19));

-- Location: FF_X40_Y38_N17
\U_0_U_2_reg_output_19_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => U_0_U_2_output_6n1ss1(19),
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx17550z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_output_19_~q\);

-- Location: LCCOMB_X40_Y38_N2
ix42272z49272 : cycloneive_lcell_comb
-- Equation(s):
-- nx42272z4 = (\U_0_U_2_reg_counter_1_~q\ & (nx42272z5)) # (!\U_0_U_2_reg_counter_1_~q\ & ((nx42272z5 & ((\U_0_U_2_reg_output_19_~q\))) # (!nx42272z5 & (\U_0_U_2_reg_output_18_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_0_U_2_reg_counter_1_~q\,
	datab => nx42272z5,
	datac => \U_0_U_2_reg_output_18_~q\,
	datad => \U_0_U_2_reg_output_19_~q\,
	combout => nx42272z4);

-- Location: LCCOMB_X40_Y38_N12
ix42272z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx42272z3 = (\U_0_U_2_reg_counter_3_~q\ & (((\U_0_U_2_reg_output_19_~q\)))) # (!\U_0_U_2_reg_counter_3_~q\ & ((\U_0_U_2_reg_counter_2_~q\ & ((\U_0_U_2_reg_output_19_~q\))) # (!\U_0_U_2_reg_counter_2_~q\ & (nx42272z4))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx42272z4,
	datab => \U_0_U_2_reg_output_19_~q\,
	datac => \U_0_U_2_reg_counter_3_~q\,
	datad => \U_0_U_2_reg_counter_2_~q\,
	combout => nx42272z3);

-- Location: LCCOMB_X38_Y41_N24
ix42272z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx42272z2 = (\U_0_U_2_reg_counter_4_~q\ & (nx42272z7)) # (!\U_0_U_2_reg_counter_4_~q\ & ((nx42272z3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_0_U_2_reg_counter_4_~q\,
	datac => nx42272z7,
	datad => nx42272z3,
	combout => nx42272z2);

-- Location: LCCOMB_X38_Y41_N18
ix42272z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx42272z1 = (\U_1_altpll_component|auto_generated|locked~combout\ & (((\U_0_U_2_reg_output_bit~q\)))) # (!\U_1_altpll_component|auto_generated|locked~combout\ & ((\U_0_U_0_reg_bclk_pulse_fall~q\ & (nx42272z2)) # (!\U_0_U_0_reg_bclk_pulse_fall~q\ & 
-- ((\U_0_U_2_reg_output_bit~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx42272z2,
	datab => \U_1_altpll_component|auto_generated|locked~combout\,
	datac => \U_0_U_2_reg_output_bit~q\,
	datad => \U_0_U_0_reg_bclk_pulse_fall~q\,
	combout => nx42272z1);

-- Location: FF_X38_Y41_N19
U_0_U_2_reg_output_bit : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => nx42272z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_0_U_2_reg_output_bit~q\);

-- Location: LCCOMB_X1_Y61_N10
\U_7_reg_counter~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_7_reg_counter~0_combout\ = !\U_7_reg_counter~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_7_reg_counter~q\,
	combout => \U_7_reg_counter~0_combout\);

-- Location: FF_X1_Y61_N11
U_7_reg_counter : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_7_reg_counter~0_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_7_reg_counter~q\);

-- Location: LCCOMB_X1_Y61_N16
ix18425z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx18425z1 = \U_7_reg_XTIMCLK~q\ $ (\U_7_reg_counter~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_7_reg_XTIMCLK~q\,
	datad => \U_7_reg_counter~q\,
	combout => nx18425z1);

-- Location: FF_X1_Y61_N17
U_7_reg_XTIMCLK : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => nx18425z1,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_7_reg_XTIMCLK~q\);

-- Location: LCCOMB_X38_Y41_N30
\U_9_reg_prev_bclk~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_9_reg_prev_bclk~0_combout\ = !BCLK_int

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => BCLK_int,
	combout => \U_9_reg_prev_bclk~0_combout\);

-- Location: FF_X38_Y41_N31
U_9_reg_prev_bclk : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_9_reg_prev_bclk~0_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_9_reg_prev_bclk~q\);

-- Location: LCCOMB_X38_Y41_N2
ix33324z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx33324z2 = (\U_9_reg_prev_bclk~q\ & BCLK_int)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_9_reg_prev_bclk~q\,
	datac => BCLK_int,
	combout => nx33324z2);

-- Location: FF_X39_Y42_N13
\U_9_reg_counter_0_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_9_rtlc2_106_dec_11|d\(0),
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx33324z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_9_reg_counter_0_~q\);

-- Location: LCCOMB_X39_Y42_N12
\U_9_rtlc2_106_dec_11|ix54_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_9_rtlc2_106_dec_11|d\(0) = \U_9_reg_counter_0_~q\ $ (VCC)
-- \U_9_rtlc2_106_dec_11|nx13532z2\ = CARRY(\U_9_reg_counter_0_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_9_reg_counter_0_~q\,
	datad => VCC,
	combout => \U_9_rtlc2_106_dec_11|d\(0),
	cout => \U_9_rtlc2_106_dec_11|nx13532z2\);

-- Location: FF_X39_Y42_N21
\U_9_reg_counter_4_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_9_rtlc2_106_dec_11|d\(4),
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sclr => nx33324z4,
	ena => nx33324z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_9_reg_counter_4_~q\);

-- Location: LCCOMB_X39_Y42_N14
\U_9_rtlc2_106_dec_11|ix58_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_9_rtlc2_106_dec_11|d\(1) = (\U_9_reg_counter_1_~q\ & (\U_9_rtlc2_106_dec_11|nx13532z2\ & VCC)) # (!\U_9_reg_counter_1_~q\ & (!\U_9_rtlc2_106_dec_11|nx13532z2\))
-- \U_9_rtlc2_106_dec_11|nx2799z2\ = CARRY((!\U_9_reg_counter_1_~q\ & !\U_9_rtlc2_106_dec_11|nx13532z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_9_reg_counter_1_~q\,
	datad => VCC,
	cin => \U_9_rtlc2_106_dec_11|nx13532z2\,
	combout => \U_9_rtlc2_106_dec_11|d\(1),
	cout => \U_9_rtlc2_106_dec_11|nx2799z2\);

-- Location: FF_X39_Y42_N15
\U_9_reg_counter_1_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_9_rtlc2_106_dec_11|d\(1),
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sclr => nx33324z4,
	ena => nx33324z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_9_reg_counter_1_~q\);

-- Location: LCCOMB_X39_Y42_N16
\U_9_rtlc2_106_dec_11|ix62_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_9_rtlc2_106_dec_11|d\(2) = (\U_9_reg_counter_2_~q\ & ((GND) # (!\U_9_rtlc2_106_dec_11|nx2799z2\))) # (!\U_9_reg_counter_2_~q\ & (\U_9_rtlc2_106_dec_11|nx2799z2\ $ (GND)))
-- \U_9_rtlc2_106_dec_11|nx28349z2\ = CARRY((\U_9_reg_counter_2_~q\) # (!\U_9_rtlc2_106_dec_11|nx2799z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_9_reg_counter_2_~q\,
	datad => VCC,
	cin => \U_9_rtlc2_106_dec_11|nx2799z2\,
	combout => \U_9_rtlc2_106_dec_11|d\(2),
	cout => \U_9_rtlc2_106_dec_11|nx28349z2\);

-- Location: FF_X39_Y42_N17
\U_9_reg_counter_2_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_9_rtlc2_106_dec_11|d\(2),
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sclr => nx33324z4,
	ena => nx33324z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_9_reg_counter_2_~q\);

-- Location: LCCOMB_X39_Y42_N18
\U_9_rtlc2_106_dec_11|ix66_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_9_rtlc2_106_dec_11|d\(3) = (\U_9_reg_counter_3_~q\ & (\U_9_rtlc2_106_dec_11|nx28349z2\ & VCC)) # (!\U_9_reg_counter_3_~q\ & (!\U_9_rtlc2_106_dec_11|nx28349z2\))
-- \U_9_rtlc2_106_dec_11|nx12018z2\ = CARRY((!\U_9_reg_counter_3_~q\ & !\U_9_rtlc2_106_dec_11|nx28349z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_9_reg_counter_3_~q\,
	datad => VCC,
	cin => \U_9_rtlc2_106_dec_11|nx28349z2\,
	combout => \U_9_rtlc2_106_dec_11|d\(3),
	cout => \U_9_rtlc2_106_dec_11|nx12018z2\);

-- Location: FF_X39_Y42_N19
\U_9_reg_counter_3_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_9_rtlc2_106_dec_11|d\(3),
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sclr => nx33324z4,
	ena => nx33324z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_9_reg_counter_3_~q\);

-- Location: LCCOMB_X39_Y42_N20
\U_9_rtlc2_106_dec_11|ix70_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_9_rtlc2_106_dec_11|d\(4) = (\U_9_reg_counter_4_~q\ & ((GND) # (!\U_9_rtlc2_106_dec_11|nx12018z2\))) # (!\U_9_reg_counter_4_~q\ & (\U_9_rtlc2_106_dec_11|nx12018z2\ $ (GND)))
-- \U_9_rtlc2_106_dec_11|nx22370z2\ = CARRY((\U_9_reg_counter_4_~q\) # (!\U_9_rtlc2_106_dec_11|nx12018z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_9_reg_counter_4_~q\,
	datad => VCC,
	cin => \U_9_rtlc2_106_dec_11|nx12018z2\,
	combout => \U_9_rtlc2_106_dec_11|d\(4),
	cout => \U_9_rtlc2_106_dec_11|nx22370z2\);

-- Location: LCCOMB_X39_Y42_N8
ix33324z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx33324z5 = (!\U_9_rtlc2_106_dec_11|d\(4) & (!\U_9_rtlc2_106_dec_11|d\(1) & (!\U_9_rtlc2_106_dec_11|d\(3) & !\U_9_rtlc2_106_dec_11|d\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_9_rtlc2_106_dec_11|d\(4),
	datab => \U_9_rtlc2_106_dec_11|d\(1),
	datac => \U_9_rtlc2_106_dec_11|d\(3),
	datad => \U_9_rtlc2_106_dec_11|d\(2),
	combout => nx33324z5);

-- Location: LCCOMB_X39_Y42_N2
ix33324z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx33324z4 = (!\U_9_rtlc2_106_dec_11|d\(0) & (nx33324z5 & nx33324z9))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_9_rtlc2_106_dec_11|d\(0),
	datab => nx33324z5,
	datac => nx33324z9,
	combout => nx33324z4);

-- Location: FF_X39_Y41_N11
\U_9_reg_counter_15_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_9_rtlc2_106_dec_11|d\(15),
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sclr => nx33324z4,
	ena => nx33324z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_9_reg_counter_15_~q\);

-- Location: LCCOMB_X39_Y42_N22
\U_9_rtlc2_106_dec_11|ix74_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_9_rtlc2_106_dec_11|d\(5) = (\U_9_reg_counter_5_~q\ & (\U_9_rtlc2_106_dec_11|nx22370z2\ & VCC)) # (!\U_9_reg_counter_5_~q\ & (!\U_9_rtlc2_106_dec_11|nx22370z2\))
-- \U_9_rtlc2_106_dec_11|nx56758z2\ = CARRY((!\U_9_reg_counter_5_~q\ & !\U_9_rtlc2_106_dec_11|nx22370z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_9_reg_counter_5_~q\,
	datad => VCC,
	cin => \U_9_rtlc2_106_dec_11|nx22370z2\,
	combout => \U_9_rtlc2_106_dec_11|d\(5),
	cout => \U_9_rtlc2_106_dec_11|nx56758z2\);

-- Location: FF_X39_Y42_N23
\U_9_reg_counter_5_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_9_rtlc2_106_dec_11|d\(5),
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sclr => nx33324z4,
	ena => nx33324z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_9_reg_counter_5_~q\);

-- Location: LCCOMB_X39_Y42_N24
\U_9_rtlc2_106_dec_11|ix78_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_9_rtlc2_106_dec_11|d\(6) = (\U_9_reg_counter_6_~q\ & (\U_9_rtlc2_106_dec_11|nx56758z2\ $ (GND))) # (!\U_9_reg_counter_6_~q\ & ((GND) # (!\U_9_rtlc2_106_dec_11|nx56758z2\)))
-- \U_9_rtlc2_106_dec_11|nx57983z2\ = CARRY((!\U_9_rtlc2_106_dec_11|nx56758z2\) # (!\U_9_reg_counter_6_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010101011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_9_reg_counter_6_~q\,
	datad => VCC,
	cin => \U_9_rtlc2_106_dec_11|nx56758z2\,
	combout => \U_9_rtlc2_106_dec_11|d\(6),
	cout => \U_9_rtlc2_106_dec_11|nx57983z2\);

-- Location: LCCOMB_X39_Y42_N10
\U_9_rtlc2_106_dec_11|d[6]~_wirecell\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_9_rtlc2_106_dec_11|d[6]~_wirecell_combout\ = !\U_9_rtlc2_106_dec_11|d\(6)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_9_rtlc2_106_dec_11|d\(6),
	combout => \U_9_rtlc2_106_dec_11|d[6]~_wirecell_combout\);

-- Location: FF_X39_Y42_N11
\U_9_reg_counter_6_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_9_rtlc2_106_dec_11|d[6]~_wirecell_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sclr => nx33324z4,
	ena => nx33324z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_9_reg_counter_6_~q\);

-- Location: LCCOMB_X39_Y42_N26
\U_9_rtlc2_106_dec_11|ix82_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_9_rtlc2_106_dec_11|d\(7) = (\U_9_reg_counter_7_~q\ & (\U_9_rtlc2_106_dec_11|nx57983z2\ & VCC)) # (!\U_9_reg_counter_7_~q\ & (!\U_9_rtlc2_106_dec_11|nx57983z2\))
-- \U_9_rtlc2_106_dec_11|nx41941z2\ = CARRY((!\U_9_reg_counter_7_~q\ & !\U_9_rtlc2_106_dec_11|nx57983z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_9_reg_counter_7_~q\,
	datad => VCC,
	cin => \U_9_rtlc2_106_dec_11|nx57983z2\,
	combout => \U_9_rtlc2_106_dec_11|d\(7),
	cout => \U_9_rtlc2_106_dec_11|nx41941z2\);

-- Location: FF_X39_Y42_N27
\U_9_reg_counter_7_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_9_rtlc2_106_dec_11|d\(7),
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sclr => nx33324z4,
	ena => nx33324z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_9_reg_counter_7_~q\);

-- Location: LCCOMB_X39_Y42_N28
\U_9_rtlc2_106_dec_11|ix86_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_9_rtlc2_106_dec_11|d\(8) = (\U_9_reg_counter_8_~q\ & (\U_9_rtlc2_106_dec_11|nx41941z2\ $ (GND))) # (!\U_9_reg_counter_8_~q\ & ((GND) # (!\U_9_rtlc2_106_dec_11|nx41941z2\)))
-- \U_9_rtlc2_106_dec_11|nx58272z2\ = CARRY((!\U_9_rtlc2_106_dec_11|nx41941z2\) # (!\U_9_reg_counter_8_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_9_reg_counter_8_~q\,
	datad => VCC,
	cin => \U_9_rtlc2_106_dec_11|nx41941z2\,
	combout => \U_9_rtlc2_106_dec_11|d\(8),
	cout => \U_9_rtlc2_106_dec_11|nx58272z2\);

-- Location: LCCOMB_X39_Y42_N4
\U_9_rtlc2_106_dec_11|d[8]~_wirecell\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_9_rtlc2_106_dec_11|d[8]~_wirecell_combout\ = !\U_9_rtlc2_106_dec_11|d\(8)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_9_rtlc2_106_dec_11|d\(8),
	combout => \U_9_rtlc2_106_dec_11|d[8]~_wirecell_combout\);

-- Location: FF_X39_Y42_N5
\U_9_reg_counter_8_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_9_rtlc2_106_dec_11|d[8]~_wirecell_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sclr => nx33324z4,
	ena => nx33324z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_9_reg_counter_8_~q\);

-- Location: LCCOMB_X39_Y42_N30
\U_9_rtlc2_106_dec_11|ix90_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_9_rtlc2_106_dec_11|d\(9) = (\U_9_reg_counter_9_~q\ & (\U_9_rtlc2_106_dec_11|nx58272z2\ & VCC)) # (!\U_9_reg_counter_9_~q\ & (!\U_9_rtlc2_106_dec_11|nx58272z2\))
-- \U_9_rtlc2_106_dec_11|nx38412z2\ = CARRY((!\U_9_reg_counter_9_~q\ & !\U_9_rtlc2_106_dec_11|nx58272z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_9_reg_counter_9_~q\,
	datad => VCC,
	cin => \U_9_rtlc2_106_dec_11|nx58272z2\,
	combout => \U_9_rtlc2_106_dec_11|d\(9),
	cout => \U_9_rtlc2_106_dec_11|nx38412z2\);

-- Location: FF_X39_Y42_N31
\U_9_reg_counter_9_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_9_rtlc2_106_dec_11|d\(9),
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sclr => nx33324z4,
	ena => nx33324z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_9_reg_counter_9_~q\);

-- Location: LCCOMB_X39_Y41_N0
\U_9_rtlc2_106_dec_11|ix94_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_9_rtlc2_106_dec_11|d\(10) = (\U_9_reg_counter_10_~q\ & (\U_9_rtlc2_106_dec_11|nx38412z2\ $ (GND))) # (!\U_9_reg_counter_10_~q\ & ((GND) # (!\U_9_rtlc2_106_dec_11|nx38412z2\)))
-- \U_9_rtlc2_106_dec_11|nx61512z2\ = CARRY((!\U_9_rtlc2_106_dec_11|nx38412z2\) # (!\U_9_reg_counter_10_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010101011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_9_reg_counter_10_~q\,
	datad => VCC,
	cin => \U_9_rtlc2_106_dec_11|nx38412z2\,
	combout => \U_9_rtlc2_106_dec_11|d\(10),
	cout => \U_9_rtlc2_106_dec_11|nx61512z2\);

-- Location: LCCOMB_X39_Y41_N22
\U_9_rtlc2_106_dec_11|d[10]~_wirecell\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_9_rtlc2_106_dec_11|d[10]~_wirecell_combout\ = !\U_9_rtlc2_106_dec_11|d\(10)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_9_rtlc2_106_dec_11|d\(10),
	combout => \U_9_rtlc2_106_dec_11|d[10]~_wirecell_combout\);

-- Location: FF_X39_Y41_N23
\U_9_reg_counter_10_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_9_rtlc2_106_dec_11|d[10]~_wirecell_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sclr => nx33324z4,
	ena => nx33324z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_9_reg_counter_10_~q\);

-- Location: LCCOMB_X39_Y41_N2
\U_9_rtlc2_106_dec_11|ix98_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_9_rtlc2_106_dec_11|d\(11) = (\U_9_reg_counter_11_~q\ & (!\U_9_rtlc2_106_dec_11|nx61512z2\)) # (!\U_9_reg_counter_11_~q\ & (\U_9_rtlc2_106_dec_11|nx61512z2\ & VCC))
-- \U_9_rtlc2_106_dec_11|nx62554z2\ = CARRY((\U_9_reg_counter_11_~q\ & !\U_9_rtlc2_106_dec_11|nx61512z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101000001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_9_reg_counter_11_~q\,
	datad => VCC,
	cin => \U_9_rtlc2_106_dec_11|nx61512z2\,
	combout => \U_9_rtlc2_106_dec_11|d\(11),
	cout => \U_9_rtlc2_106_dec_11|nx62554z2\);

-- Location: LCCOMB_X38_Y41_N12
\U_9_rtlc2_106_dec_11|d[11]~_wirecell\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_9_rtlc2_106_dec_11|d[11]~_wirecell_combout\ = !\U_9_rtlc2_106_dec_11|d\(11)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_9_rtlc2_106_dec_11|d\(11),
	combout => \U_9_rtlc2_106_dec_11|d[11]~_wirecell_combout\);

-- Location: FF_X38_Y41_N13
\U_9_reg_counter_11_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_9_rtlc2_106_dec_11|d[11]~_wirecell_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sclr => nx33324z4,
	ena => nx33324z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_9_reg_counter_11_~q\);

-- Location: LCCOMB_X39_Y41_N4
\U_9_rtlc2_106_dec_11|ix102_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_9_rtlc2_106_dec_11|d\(12) = (\U_9_reg_counter_12_~q\ & ((GND) # (!\U_9_rtlc2_106_dec_11|nx62554z2\))) # (!\U_9_reg_counter_12_~q\ & (\U_9_rtlc2_106_dec_11|nx62554z2\ $ (GND)))
-- \U_9_rtlc2_106_dec_11|nx34130z2\ = CARRY((\U_9_reg_counter_12_~q\) # (!\U_9_rtlc2_106_dec_11|nx62554z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_9_reg_counter_12_~q\,
	datad => VCC,
	cin => \U_9_rtlc2_106_dec_11|nx62554z2\,
	combout => \U_9_rtlc2_106_dec_11|d\(12),
	cout => \U_9_rtlc2_106_dec_11|nx34130z2\);

-- Location: FF_X39_Y41_N5
\U_9_reg_counter_12_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_9_rtlc2_106_dec_11|d\(12),
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sclr => nx33324z4,
	ena => nx33324z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_9_reg_counter_12_~q\);

-- Location: LCCOMB_X39_Y41_N6
\U_9_rtlc2_106_dec_11|ix106_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_9_rtlc2_106_dec_11|d\(13) = (\U_9_reg_counter_13_~q\ & (\U_9_rtlc2_106_dec_11|nx34130z2\ & VCC)) # (!\U_9_reg_counter_13_~q\ & (!\U_9_rtlc2_106_dec_11|nx34130z2\))
-- \U_9_rtlc2_106_dec_11|nx47737z2\ = CARRY((!\U_9_reg_counter_13_~q\ & !\U_9_rtlc2_106_dec_11|nx34130z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_9_reg_counter_13_~q\,
	datad => VCC,
	cin => \U_9_rtlc2_106_dec_11|nx34130z2\,
	combout => \U_9_rtlc2_106_dec_11|d\(13),
	cout => \U_9_rtlc2_106_dec_11|nx47737z2\);

-- Location: FF_X39_Y41_N7
\U_9_reg_counter_13_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_9_rtlc2_106_dec_11|d\(13),
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sclr => nx33324z4,
	ena => nx33324z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_9_reg_counter_13_~q\);

-- Location: LCCOMB_X39_Y41_N8
\U_9_rtlc2_106_dec_11|ix110_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_9_rtlc2_106_dec_11|d\(14) = (\U_9_reg_counter_14_~q\ & ((GND) # (!\U_9_rtlc2_106_dec_11|nx47737z2\))) # (!\U_9_reg_counter_14_~q\ & (\U_9_rtlc2_106_dec_11|nx47737z2\ $ (GND)))
-- \U_9_rtlc2_106_dec_11|nx16589z2\ = CARRY((\U_9_reg_counter_14_~q\) # (!\U_9_rtlc2_106_dec_11|nx47737z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_9_reg_counter_14_~q\,
	datad => VCC,
	cin => \U_9_rtlc2_106_dec_11|nx47737z2\,
	combout => \U_9_rtlc2_106_dec_11|d\(14),
	cout => \U_9_rtlc2_106_dec_11|nx16589z2\);

-- Location: FF_X39_Y41_N9
\U_9_reg_counter_14_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_9_rtlc2_106_dec_11|d\(14),
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sclr => nx33324z4,
	ena => nx33324z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_9_reg_counter_14_~q\);

-- Location: LCCOMB_X39_Y41_N10
\U_9_rtlc2_106_dec_11|ix114_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_9_rtlc2_106_dec_11|d\(15) = (\U_9_reg_counter_15_~q\ & (\U_9_rtlc2_106_dec_11|nx16589z2\ & VCC)) # (!\U_9_reg_counter_15_~q\ & (!\U_9_rtlc2_106_dec_11|nx16589z2\))
-- \U_9_rtlc2_106_dec_11|nx14559z2\ = CARRY((!\U_9_reg_counter_15_~q\ & !\U_9_rtlc2_106_dec_11|nx16589z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_9_reg_counter_15_~q\,
	datad => VCC,
	cin => \U_9_rtlc2_106_dec_11|nx16589z2\,
	combout => \U_9_rtlc2_106_dec_11|d\(15),
	cout => \U_9_rtlc2_106_dec_11|nx14559z2\);

-- Location: LCCOMB_X38_Y41_N22
\U_9_rtlc2_106_dec_11|d[16]~_wirecell\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_9_rtlc2_106_dec_11|d[16]~_wirecell_combout\ = !\U_9_rtlc2_106_dec_11|d\(16)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_9_rtlc2_106_dec_11|d\(16),
	combout => \U_9_rtlc2_106_dec_11|d[16]~_wirecell_combout\);

-- Location: FF_X38_Y41_N23
\U_9_reg_counter_16_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_9_rtlc2_106_dec_11|d[16]~_wirecell_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sclr => nx33324z4,
	ena => nx33324z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_9_reg_counter_16_~q\);

-- Location: LCCOMB_X39_Y41_N12
\U_9_rtlc2_106_dec_11|ix118_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_9_rtlc2_106_dec_11|d\(16) = (\U_9_reg_counter_16_~q\ & (\U_9_rtlc2_106_dec_11|nx14559z2\ $ (GND))) # (!\U_9_reg_counter_16_~q\ & ((GND) # (!\U_9_rtlc2_106_dec_11|nx14559z2\)))
-- \U_9_rtlc2_106_dec_11|nx63764z2\ = CARRY((!\U_9_rtlc2_106_dec_11|nx14559z2\) # (!\U_9_reg_counter_16_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_9_reg_counter_16_~q\,
	datad => VCC,
	cin => \U_9_rtlc2_106_dec_11|nx14559z2\,
	combout => \U_9_rtlc2_106_dec_11|d\(16),
	cout => \U_9_rtlc2_106_dec_11|nx63764z2\);

-- Location: LCCOMB_X39_Y41_N26
ix33324z49275 : cycloneive_lcell_comb
-- Equation(s):
-- nx33324z20 = (!\U_9_rtlc2_106_dec_11|d\(15) & (!\U_9_rtlc2_106_dec_11|d\(13) & (!\U_9_rtlc2_106_dec_11|d\(14) & !\U_9_rtlc2_106_dec_11|d\(16))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_9_rtlc2_106_dec_11|d\(15),
	datab => \U_9_rtlc2_106_dec_11|d\(13),
	datac => \U_9_rtlc2_106_dec_11|d\(14),
	datad => \U_9_rtlc2_106_dec_11|d\(16),
	combout => nx33324z20);

-- Location: FF_X39_Y41_N19
\U_9_reg_counter_19_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_9_rtlc2_106_dec_11|d\(19),
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sclr => nx33324z4,
	ena => nx33324z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_9_reg_counter_19_~q\);

-- Location: LCCOMB_X39_Y41_N14
\U_9_rtlc2_106_dec_11|ix122_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_9_rtlc2_106_dec_11|d\(17) = (\U_9_reg_counter_17_~q\ & (!\U_9_rtlc2_106_dec_11|nx63764z2\)) # (!\U_9_reg_counter_17_~q\ & (\U_9_rtlc2_106_dec_11|nx63764z2\ & VCC))
-- \U_9_rtlc2_106_dec_11|nx36160z2\ = CARRY((\U_9_reg_counter_17_~q\ & !\U_9_rtlc2_106_dec_11|nx63764z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101000001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_9_reg_counter_17_~q\,
	datad => VCC,
	cin => \U_9_rtlc2_106_dec_11|nx63764z2\,
	combout => \U_9_rtlc2_106_dec_11|d\(17),
	cout => \U_9_rtlc2_106_dec_11|nx36160z2\);

-- Location: LCCOMB_X38_Y41_N8
\U_9_rtlc2_106_dec_11|d[17]~_wirecell\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_9_rtlc2_106_dec_11|d[17]~_wirecell_combout\ = !\U_9_rtlc2_106_dec_11|d\(17)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_9_rtlc2_106_dec_11|d\(17),
	combout => \U_9_rtlc2_106_dec_11|d[17]~_wirecell_combout\);

-- Location: FF_X38_Y41_N9
\U_9_reg_counter_17_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_9_rtlc2_106_dec_11|d[17]~_wirecell_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sclr => nx33324z4,
	ena => nx33324z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_9_reg_counter_17_~q\);

-- Location: LCCOMB_X39_Y41_N16
\U_9_rtlc2_106_dec_11|ix126_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_9_rtlc2_106_dec_11|d\(18) = (\U_9_reg_counter_18_~q\ & ((GND) # (!\U_9_rtlc2_106_dec_11|nx36160z2\))) # (!\U_9_reg_counter_18_~q\ & (\U_9_rtlc2_106_dec_11|nx36160z2\ $ (GND)))
-- \U_9_rtlc2_106_dec_11|nx13045z2\ = CARRY((\U_9_reg_counter_18_~q\) # (!\U_9_rtlc2_106_dec_11|nx36160z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_9_reg_counter_18_~q\,
	datad => VCC,
	cin => \U_9_rtlc2_106_dec_11|nx36160z2\,
	combout => \U_9_rtlc2_106_dec_11|d\(18),
	cout => \U_9_rtlc2_106_dec_11|nx13045z2\);

-- Location: FF_X39_Y41_N17
\U_9_reg_counter_18_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_9_rtlc2_106_dec_11|d\(18),
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sclr => nx33324z4,
	ena => nx33324z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_9_reg_counter_18_~q\);

-- Location: LCCOMB_X39_Y41_N18
\U_9_rtlc2_106_dec_11|ix130_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_9_rtlc2_106_dec_11|d\(19) = (\U_9_reg_counter_19_~q\ & (\U_9_rtlc2_106_dec_11|nx13045z2\ & VCC)) # (!\U_9_reg_counter_19_~q\ & (!\U_9_rtlc2_106_dec_11|nx13045z2\))
-- \U_9_rtlc2_106_dec_11|nx28619z3\ = CARRY((!\U_9_reg_counter_19_~q\ & !\U_9_rtlc2_106_dec_11|nx13045z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_9_reg_counter_19_~q\,
	datad => VCC,
	cin => \U_9_rtlc2_106_dec_11|nx13045z2\,
	combout => \U_9_rtlc2_106_dec_11|d\(19),
	cout => \U_9_rtlc2_106_dec_11|nx28619z3\);

-- Location: FF_X39_Y41_N21
\U_9_reg_counter_20_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_9_rtlc2_106_dec_11|d\(20),
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sclr => nx33324z4,
	ena => nx33324z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_9_reg_counter_20_~q\);

-- Location: LCCOMB_X39_Y41_N20
\U_9_rtlc2_106_dec_11|ix132_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_9_rtlc2_106_dec_11|d\(20) = \U_9_reg_counter_20_~q\ $ (\U_9_rtlc2_106_dec_11|nx28619z3\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_9_reg_counter_20_~q\,
	cin => \U_9_rtlc2_106_dec_11|nx28619z3\,
	combout => \U_9_rtlc2_106_dec_11|d\(20));

-- Location: LCCOMB_X39_Y41_N28
ix33324z49276 : cycloneive_lcell_comb
-- Equation(s):
-- nx33324z25 = (!\U_9_rtlc2_106_dec_11|d\(19) & (!\U_9_rtlc2_106_dec_11|d\(20) & (!\U_9_rtlc2_106_dec_11|d\(17) & !\U_9_rtlc2_106_dec_11|d\(18))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_9_rtlc2_106_dec_11|d\(19),
	datab => \U_9_rtlc2_106_dec_11|d\(20),
	datac => \U_9_rtlc2_106_dec_11|d\(17),
	datad => \U_9_rtlc2_106_dec_11|d\(18),
	combout => nx33324z25);

-- Location: LCCOMB_X39_Y42_N6
ix33324z49273 : cycloneive_lcell_comb
-- Equation(s):
-- nx33324z10 = (!\U_9_rtlc2_106_dec_11|d\(5) & (!\U_9_rtlc2_106_dec_11|d\(6) & (!\U_9_rtlc2_106_dec_11|d\(7) & !\U_9_rtlc2_106_dec_11|d\(8))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_9_rtlc2_106_dec_11|d\(5),
	datab => \U_9_rtlc2_106_dec_11|d\(6),
	datac => \U_9_rtlc2_106_dec_11|d\(7),
	datad => \U_9_rtlc2_106_dec_11|d\(8),
	combout => nx33324z10);

-- Location: LCCOMB_X39_Y41_N24
ix33324z49274 : cycloneive_lcell_comb
-- Equation(s):
-- nx33324z15 = (!\U_9_rtlc2_106_dec_11|d\(12) & (!\U_9_rtlc2_106_dec_11|d\(10) & (!\U_9_rtlc2_106_dec_11|d\(9) & !\U_9_rtlc2_106_dec_11|d\(11))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_9_rtlc2_106_dec_11|d\(12),
	datab => \U_9_rtlc2_106_dec_11|d\(10),
	datac => \U_9_rtlc2_106_dec_11|d\(9),
	datad => \U_9_rtlc2_106_dec_11|d\(11),
	combout => nx33324z15);

-- Location: LCCOMB_X39_Y41_N30
ix33324z49272 : cycloneive_lcell_comb
-- Equation(s):
-- nx33324z9 = (nx33324z20 & (nx33324z25 & (nx33324z10 & nx33324z15)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx33324z20,
	datab => nx33324z25,
	datac => nx33324z10,
	datad => nx33324z15,
	combout => nx33324z9);

-- Location: LCCOMB_X40_Y42_N16
ix1541z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx1541z3 = (!\U_9_rtlc2_106_dec_11|d\(4) & !\U_9_rtlc2_106_dec_11|d\(3))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_9_rtlc2_106_dec_11|d\(4),
	datad => \U_9_rtlc2_106_dec_11|d\(3),
	combout => nx1541z3);

-- Location: LCCOMB_X39_Y42_N0
ix1541z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx1541z2 = (!\U_9_rtlc2_106_dec_11|d\(0) & (!\U_9_rtlc2_106_dec_11|d\(2) & (!\U_9_rtlc2_106_dec_11|d\(1) & nx1541z3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_9_rtlc2_106_dec_11|d\(0),
	datab => \U_9_rtlc2_106_dec_11|d\(2),
	datac => \U_9_rtlc2_106_dec_11|d\(1),
	datad => nx1541z3,
	combout => nx1541z2);

-- Location: LCCOMB_X41_Y44_N0
ix1541z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx1541z1 = \U_9_reg_led1~q\ $ (((nx33324z2 & (nx33324z9 & nx1541z2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111100011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx33324z2,
	datab => nx33324z9,
	datac => \U_9_reg_led1~q\,
	datad => nx1541z2,
	combout => nx1541z1);

-- Location: FF_X41_Y44_N1
U_9_reg_led1 : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => nx1541z1,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_9_reg_led1~q\);

-- Location: LCCOMB_X41_Y40_N22
\U_3_U_1_reg_tx_index_0_~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_3_U_1_reg_tx_index_0_~0_combout\ = !\U_3_U_1_reg_tx_index_0_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_3_U_1_reg_tx_index_0_~q\,
	combout => \U_3_U_1_reg_tx_index_0_~0_combout\);

-- Location: LCCOMB_X41_Y40_N28
ix27076z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx27076z1 = (\U_3_U_1_reg_state_2_~q\ & (\U_3_U_1_reg_tx_index_0_~q\ $ (\U_3_U_1_reg_tx_index_1_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_3_U_1_reg_tx_index_0_~q\,
	datac => \U_3_U_1_reg_tx_index_1_~q\,
	datad => \U_3_U_1_reg_state_2_~q\,
	combout => nx27076z1);

-- Location: FF_X41_Y40_N29
\U_3_U_1_reg_tx_index_1_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => nx27076z1,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx26079z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_3_U_1_reg_tx_index_1_~q\);

-- Location: LCCOMB_X41_Y40_N30
ix28073z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx28073z1 = (\U_3_U_1_reg_tx_index_2_~q\ $ (((\U_3_U_1_reg_tx_index_0_~q\ & !\U_3_U_1_reg_tx_index_1_~q\)))) # (!\U_3_U_1_reg_state_2_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101001011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_3_U_1_reg_tx_index_0_~q\,
	datab => \U_3_U_1_reg_tx_index_1_~q\,
	datac => \U_3_U_1_reg_tx_index_2_~q\,
	datad => \U_3_U_1_reg_state_2_~q\,
	combout => nx28073z1);

-- Location: FF_X41_Y40_N31
\U_3_U_1_reg_tx_index_2_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => nx28073z1,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx26079z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_3_U_1_reg_tx_index_2_~q\);

-- Location: LCCOMB_X41_Y40_N6
ix26079z49272 : cycloneive_lcell_comb
-- Equation(s):
-- nx26079z3 = (!\U_3_U_1_reg_tx_index_1_~q\ & \U_3_U_1_reg_tx_index_2_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_3_U_1_reg_tx_index_1_~q\,
	datac => \U_3_U_1_reg_tx_index_2_~q\,
	combout => nx26079z3);

-- Location: LCCOMB_X41_Y40_N16
ix29070z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx29070z1 = \U_3_U_1_reg_tx_index_3_~q\ $ (((\U_3_U_1_reg_tx_index_0_~q\ & (!\U_3_U_1_reg_tx_index_1_~q\ & \U_3_U_1_reg_tx_index_2_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101001011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_3_U_1_reg_tx_index_0_~q\,
	datab => \U_3_U_1_reg_tx_index_1_~q\,
	datac => \U_3_U_1_reg_tx_index_3_~q\,
	datad => \U_3_U_1_reg_tx_index_2_~q\,
	combout => nx29070z1);

-- Location: FF_X41_Y40_N17
\U_3_U_1_reg_tx_index_3_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => nx29070z1,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx26079z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_3_U_1_reg_tx_index_3_~q\);

-- Location: LCCOMB_X41_Y40_N2
ix30067z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx30067z2 = (!\U_3_U_1_reg_tx_index_0_~q\) # (!\U_3_U_1_reg_tx_index_3_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111100111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_3_U_1_reg_tx_index_3_~q\,
	datac => \U_3_U_1_reg_tx_index_0_~q\,
	combout => nx30067z2);

-- Location: LCCOMB_X41_Y40_N12
ix30067z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx30067z1 = (\U_3_U_1_reg_tx_index_4_~q\ $ (((nx26079z3 & !nx30067z2)))) # (!\U_3_U_1_reg_state_2_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101001011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx26079z3,
	datab => nx30067z2,
	datac => \U_3_U_1_reg_tx_index_4_~q\,
	datad => \U_3_U_1_reg_state_2_~q\,
	combout => nx30067z1);

-- Location: FF_X41_Y40_N13
\U_3_U_1_reg_tx_index_4_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => nx30067z1,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx26079z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_3_U_1_reg_tx_index_4_~q\);

-- Location: LCCOMB_X41_Y40_N0
ix26079z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx26079z2 = (\U_3_U_1_reg_tx_index_4_~q\ & (\U_3_U_1_reg_tx_index_3_~q\ & (!\U_3_U_1_reg_tx_index_0_~q\ & nx26079z3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_3_U_1_reg_tx_index_4_~q\,
	datab => \U_3_U_1_reg_tx_index_3_~q\,
	datac => \U_3_U_1_reg_tx_index_0_~q\,
	datad => nx26079z3,
	combout => nx26079z2);

-- Location: LCCOMB_X41_Y34_N0
\U_3_U_0_modgen_dec_4|ix44_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_3_U_0_modgen_dec_4|d\(0) = \U_3_U_0_reg_counter_0_~q\ $ (VCC)
-- \U_3_U_0_modgen_dec_4|nx16859z2\ = CARRY(\U_3_U_0_reg_counter_0_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_3_U_0_reg_counter_0_~q\,
	datad => VCC,
	combout => \U_3_U_0_modgen_dec_4|d\(0),
	cout => \U_3_U_0_modgen_dec_4|nx16859z2\);

-- Location: FF_X41_Y34_N1
\U_3_U_0_reg_counter_0_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_3_U_0_modgen_dec_4|d\(0),
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sclr => nx48918z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_3_U_0_reg_counter_0_~q\);

-- Location: LCCOMB_X41_Y34_N2
\U_3_U_0_modgen_dec_4|ix48_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_3_U_0_modgen_dec_4|d\(1) = (\U_3_U_0_reg_counter_1_~q\ & (\U_3_U_0_modgen_dec_4|nx16859z2\ & VCC)) # (!\U_3_U_0_reg_counter_1_~q\ & (!\U_3_U_0_modgen_dec_4|nx16859z2\))
-- \U_3_U_0_modgen_dec_4|nx32346z2\ = CARRY((!\U_3_U_0_reg_counter_1_~q\ & !\U_3_U_0_modgen_dec_4|nx16859z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_3_U_0_reg_counter_1_~q\,
	datad => VCC,
	cin => \U_3_U_0_modgen_dec_4|nx16859z2\,
	combout => \U_3_U_0_modgen_dec_4|d\(1),
	cout => \U_3_U_0_modgen_dec_4|nx32346z2\);

-- Location: FF_X41_Y34_N3
\U_3_U_0_reg_counter_1_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_3_U_0_modgen_dec_4|d\(1),
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sclr => nx48918z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_3_U_0_reg_counter_1_~q\);

-- Location: LCCOMB_X41_Y34_N4
\U_3_U_0_modgen_dec_4|ix52_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_3_U_0_modgen_dec_4|d\(2) = (\U_3_U_0_reg_counter_2_~q\ & ((GND) # (!\U_3_U_0_modgen_dec_4|nx32346z2\))) # (!\U_3_U_0_reg_counter_2_~q\ & (\U_3_U_0_modgen_dec_4|nx32346z2\ $ (GND)))
-- \U_3_U_0_modgen_dec_4|nx63494z2\ = CARRY((\U_3_U_0_reg_counter_2_~q\) # (!\U_3_U_0_modgen_dec_4|nx32346z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_3_U_0_reg_counter_2_~q\,
	datad => VCC,
	cin => \U_3_U_0_modgen_dec_4|nx32346z2\,
	combout => \U_3_U_0_modgen_dec_4|d\(2),
	cout => \U_3_U_0_modgen_dec_4|nx63494z2\);

-- Location: FF_X41_Y34_N5
\U_3_U_0_reg_counter_2_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_3_U_0_modgen_dec_4|d\(2),
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sclr => nx48918z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_3_U_0_reg_counter_2_~q\);

-- Location: LCCOMB_X41_Y34_N6
\U_3_U_0_modgen_dec_4|ix56_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_3_U_0_modgen_dec_4|d\(3) = (\U_3_U_0_reg_counter_3_~q\ & (!\U_3_U_0_modgen_dec_4|nx63494z2\)) # (!\U_3_U_0_reg_counter_3_~q\ & (\U_3_U_0_modgen_dec_4|nx63494z2\ & VCC))
-- \U_3_U_0_modgen_dec_4|nx18373z2\ = CARRY((\U_3_U_0_reg_counter_3_~q\ & !\U_3_U_0_modgen_dec_4|nx63494z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_3_U_0_reg_counter_3_~q\,
	datad => VCC,
	cin => \U_3_U_0_modgen_dec_4|nx63494z2\,
	combout => \U_3_U_0_modgen_dec_4|d\(3),
	cout => \U_3_U_0_modgen_dec_4|nx18373z2\);

-- Location: LCCOMB_X42_Y34_N0
\U_3_U_0_modgen_dec_4|d[3]~_wirecell\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_3_U_0_modgen_dec_4|d[3]~_wirecell_combout\ = !\U_3_U_0_modgen_dec_4|d\(3)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_3_U_0_modgen_dec_4|d\(3),
	combout => \U_3_U_0_modgen_dec_4|d[3]~_wirecell_combout\);

-- Location: FF_X42_Y34_N1
\U_3_U_0_reg_counter_3_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_3_U_0_modgen_dec_4|d[3]~_wirecell_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sclr => nx48918z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_3_U_0_reg_counter_3_~q\);

-- Location: LCCOMB_X41_Y34_N8
\U_3_U_0_modgen_dec_4|ix60_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_3_U_0_modgen_dec_4|d\(4) = (\U_3_U_0_reg_counter_4_~q\ & ((GND) # (!\U_3_U_0_modgen_dec_4|nx18373z2\))) # (!\U_3_U_0_reg_counter_4_~q\ & (\U_3_U_0_modgen_dec_4|nx18373z2\ $ (GND)))
-- \U_3_U_0_modgen_dec_4|nx52761z2\ = CARRY((\U_3_U_0_reg_counter_4_~q\) # (!\U_3_U_0_modgen_dec_4|nx18373z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_3_U_0_reg_counter_4_~q\,
	datad => VCC,
	cin => \U_3_U_0_modgen_dec_4|nx18373z2\,
	combout => \U_3_U_0_modgen_dec_4|d\(4),
	cout => \U_3_U_0_modgen_dec_4|nx52761z2\);

-- Location: FF_X41_Y34_N9
\U_3_U_0_reg_counter_4_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_3_U_0_modgen_dec_4|d\(4),
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sclr => nx48918z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_3_U_0_reg_counter_4_~q\);

-- Location: LCCOMB_X41_Y34_N10
\U_3_U_0_modgen_dec_4|ix64_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_3_U_0_modgen_dec_4|d\(5) = (\U_3_U_0_reg_counter_5_~q\ & (!\U_3_U_0_modgen_dec_4|nx52761z2\)) # (!\U_3_U_0_reg_counter_5_~q\ & (\U_3_U_0_modgen_dec_4|nx52761z2\ & VCC))
-- \U_3_U_0_modgen_dec_4|nx43923z2\ = CARRY((\U_3_U_0_reg_counter_5_~q\ & !\U_3_U_0_modgen_dec_4|nx52761z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101000001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_3_U_0_reg_counter_5_~q\,
	datad => VCC,
	cin => \U_3_U_0_modgen_dec_4|nx52761z2\,
	combout => \U_3_U_0_modgen_dec_4|d\(5),
	cout => \U_3_U_0_modgen_dec_4|nx43923z2\);

-- Location: LCCOMB_X42_Y34_N20
\U_3_U_0_modgen_dec_4|d[5]~_wirecell\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_3_U_0_modgen_dec_4|d[5]~_wirecell_combout\ = !\U_3_U_0_modgen_dec_4|d\(5)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_3_U_0_modgen_dec_4|d\(5),
	combout => \U_3_U_0_modgen_dec_4|d[5]~_wirecell_combout\);

-- Location: FF_X42_Y34_N21
\U_3_U_0_reg_counter_5_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_3_U_0_modgen_dec_4|d[5]~_wirecell_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sclr => nx48918z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_3_U_0_reg_counter_5_~q\);

-- Location: LCCOMB_X41_Y34_N12
\U_3_U_0_modgen_dec_4|ix68_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_3_U_0_modgen_dec_4|d\(6) = (\U_3_U_0_reg_counter_6_~q\ & (\U_3_U_0_modgen_dec_4|nx43923z2\ $ (GND))) # (!\U_3_U_0_reg_counter_6_~q\ & ((GND) # (!\U_3_U_0_modgen_dec_4|nx43923z2\)))
-- \U_3_U_0_modgen_dec_4|nx37944z2\ = CARRY((!\U_3_U_0_modgen_dec_4|nx43923z2\) # (!\U_3_U_0_reg_counter_6_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010101011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_3_U_0_reg_counter_6_~q\,
	datad => VCC,
	cin => \U_3_U_0_modgen_dec_4|nx43923z2\,
	combout => \U_3_U_0_modgen_dec_4|d\(6),
	cout => \U_3_U_0_modgen_dec_4|nx37944z2\);

-- Location: LCCOMB_X42_Y34_N6
\U_3_U_0_modgen_dec_4|d[6]~_wirecell\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_3_U_0_modgen_dec_4|d[6]~_wirecell_combout\ = !\U_3_U_0_modgen_dec_4|d\(6)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_3_U_0_modgen_dec_4|d\(6),
	combout => \U_3_U_0_modgen_dec_4|d[6]~_wirecell_combout\);

-- Location: FF_X42_Y34_N7
\U_3_U_0_reg_counter_6_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_3_U_0_modgen_dec_4|d[6]~_wirecell_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sclr => nx48918z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_3_U_0_reg_counter_6_~q\);

-- Location: LCCOMB_X41_Y34_N14
\U_3_U_0_modgen_dec_4|ix72_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_3_U_0_modgen_dec_4|d\(7) = (\U_3_U_0_reg_counter_7_~q\ & (!\U_3_U_0_modgen_dec_4|nx37944z2\)) # (!\U_3_U_0_reg_counter_7_~q\ & (\U_3_U_0_modgen_dec_4|nx37944z2\ & VCC))
-- \U_3_U_0_modgen_dec_4|nx6796z2\ = CARRY((\U_3_U_0_reg_counter_7_~q\ & !\U_3_U_0_modgen_dec_4|nx37944z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_3_U_0_reg_counter_7_~q\,
	datad => VCC,
	cin => \U_3_U_0_modgen_dec_4|nx37944z2\,
	combout => \U_3_U_0_modgen_dec_4|d\(7),
	cout => \U_3_U_0_modgen_dec_4|nx6796z2\);

-- Location: LCCOMB_X42_Y34_N16
\U_3_U_0_modgen_dec_4|d[7]~_wirecell\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_3_U_0_modgen_dec_4|d[7]~_wirecell_combout\ = !\U_3_U_0_modgen_dec_4|d\(7)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_3_U_0_modgen_dec_4|d\(7),
	combout => \U_3_U_0_modgen_dec_4|d[7]~_wirecell_combout\);

-- Location: FF_X42_Y34_N17
\U_3_U_0_reg_counter_7_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_3_U_0_modgen_dec_4|d[7]~_wirecell_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sclr => nx48918z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_3_U_0_reg_counter_7_~q\);

-- Location: LCCOMB_X41_Y34_N16
\U_3_U_0_modgen_dec_4|ix76_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_3_U_0_modgen_dec_4|d\(8) = (\U_3_U_0_reg_counter_8_~q\ & (\U_3_U_0_modgen_dec_4|nx6796z2\ $ (GND))) # (!\U_3_U_0_reg_counter_8_~q\ & ((GND) # (!\U_3_U_0_modgen_dec_4|nx6796z2\)))
-- \U_3_U_0_modgen_dec_4|nx42409z2\ = CARRY((!\U_3_U_0_modgen_dec_4|nx6796z2\) # (!\U_3_U_0_reg_counter_8_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_3_U_0_reg_counter_8_~q\,
	datad => VCC,
	cin => \U_3_U_0_modgen_dec_4|nx6796z2\,
	combout => \U_3_U_0_modgen_dec_4|d\(8),
	cout => \U_3_U_0_modgen_dec_4|nx42409z2\);

-- Location: LCCOMB_X42_Y34_N28
\U_3_U_0_modgen_dec_4|d[8]~_wirecell\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_3_U_0_modgen_dec_4|d[8]~_wirecell_combout\ = !\U_3_U_0_modgen_dec_4|d\(8)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_3_U_0_modgen_dec_4|d\(8),
	combout => \U_3_U_0_modgen_dec_4|d[8]~_wirecell_combout\);

-- Location: FF_X42_Y34_N29
\U_3_U_0_reg_counter_8_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_3_U_0_modgen_dec_4|d[8]~_wirecell_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sclr => nx48918z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_3_U_0_reg_counter_8_~q\);

-- Location: LCCOMB_X41_Y34_N18
\U_3_U_0_modgen_dec_4|ix80_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_3_U_0_modgen_dec_4|d\(9) = (\U_3_U_0_reg_counter_9_~q\ & (\U_3_U_0_modgen_dec_4|nx42409z2\ & VCC)) # (!\U_3_U_0_reg_counter_9_~q\ & (!\U_3_U_0_modgen_dec_4|nx42409z2\))
-- \U_3_U_0_modgen_dec_4|nx8021z2\ = CARRY((!\U_3_U_0_reg_counter_9_~q\ & !\U_3_U_0_modgen_dec_4|nx42409z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_3_U_0_reg_counter_9_~q\,
	datad => VCC,
	cin => \U_3_U_0_modgen_dec_4|nx42409z2\,
	combout => \U_3_U_0_modgen_dec_4|d\(9),
	cout => \U_3_U_0_modgen_dec_4|nx8021z2\);

-- Location: FF_X41_Y34_N19
\U_3_U_0_reg_counter_9_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_3_U_0_modgen_dec_4|d\(9),
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sclr => nx48918z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_3_U_0_reg_counter_9_~q\);

-- Location: LCCOMB_X41_Y34_N20
\U_3_U_0_modgen_dec_4|ix84_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_3_U_0_modgen_dec_4|d\(10) = (\U_3_U_0_reg_counter_10_~q\ & (\U_3_U_0_modgen_dec_4|nx8021z2\ $ (GND))) # (!\U_3_U_0_reg_counter_10_~q\ & ((GND) # (!\U_3_U_0_modgen_dec_4|nx8021z2\)))
-- \U_3_U_0_modgen_dec_4|nx26367z2\ = CARRY((!\U_3_U_0_modgen_dec_4|nx8021z2\) # (!\U_3_U_0_reg_counter_10_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_3_U_0_reg_counter_10_~q\,
	datad => VCC,
	cin => \U_3_U_0_modgen_dec_4|nx8021z2\,
	combout => \U_3_U_0_modgen_dec_4|d\(10),
	cout => \U_3_U_0_modgen_dec_4|nx26367z2\);

-- Location: LCCOMB_X42_Y34_N14
\U_3_U_0_modgen_dec_4|d[10]~_wirecell\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_3_U_0_modgen_dec_4|d[10]~_wirecell_combout\ = !\U_3_U_0_modgen_dec_4|d\(10)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_3_U_0_modgen_dec_4|d\(10),
	combout => \U_3_U_0_modgen_dec_4|d[10]~_wirecell_combout\);

-- Location: FF_X42_Y34_N15
\U_3_U_0_reg_counter_10_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_3_U_0_modgen_dec_4|d[10]~_wirecell_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sclr => nx48918z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_3_U_0_reg_counter_10_~q\);

-- Location: LCCOMB_X41_Y34_N22
\U_3_U_0_modgen_dec_4|ix88_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_3_U_0_modgen_dec_4|d\(11) = (\U_3_U_0_reg_counter_11_~q\ & (!\U_3_U_0_modgen_dec_4|nx26367z2\)) # (!\U_3_U_0_reg_counter_11_~q\ & (\U_3_U_0_modgen_dec_4|nx26367z2\ & VCC))
-- \U_3_U_0_modgen_dec_4|nx22838z2\ = CARRY((\U_3_U_0_reg_counter_11_~q\ & !\U_3_U_0_modgen_dec_4|nx26367z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_3_U_0_reg_counter_11_~q\,
	datad => VCC,
	cin => \U_3_U_0_modgen_dec_4|nx26367z2\,
	combout => \U_3_U_0_modgen_dec_4|d\(11),
	cout => \U_3_U_0_modgen_dec_4|nx22838z2\);

-- Location: LCCOMB_X42_Y34_N24
\U_3_U_0_modgen_dec_4|d[11]~_wirecell\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_3_U_0_modgen_dec_4|d[11]~_wirecell_combout\ = !\U_3_U_0_modgen_dec_4|d\(11)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_3_U_0_modgen_dec_4|d\(11),
	combout => \U_3_U_0_modgen_dec_4|d[11]~_wirecell_combout\);

-- Location: FF_X42_Y34_N25
\U_3_U_0_reg_counter_11_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_3_U_0_modgen_dec_4|d[11]~_wirecell_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sclr => nx48918z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_3_U_0_reg_counter_11_~q\);

-- Location: LCCOMB_X41_Y34_N24
\U_3_U_0_modgen_dec_4|ix92_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_3_U_0_modgen_dec_4|d\(12) = (\U_3_U_0_reg_counter_12_~q\ & (\U_3_U_0_modgen_dec_4|nx22838z2\ $ (GND))) # (!\U_3_U_0_reg_counter_12_~q\ & ((GND) # (!\U_3_U_0_modgen_dec_4|nx22838z2\)))
-- \U_3_U_0_modgen_dec_4|nx53986z2\ = CARRY((!\U_3_U_0_modgen_dec_4|nx22838z2\) # (!\U_3_U_0_reg_counter_12_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010101011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_3_U_0_reg_counter_12_~q\,
	datad => VCC,
	cin => \U_3_U_0_modgen_dec_4|nx22838z2\,
	combout => \U_3_U_0_modgen_dec_4|d\(12),
	cout => \U_3_U_0_modgen_dec_4|nx53986z2\);

-- Location: LCCOMB_X42_Y34_N4
\U_3_U_0_modgen_dec_4|d[12]~_wirecell\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_3_U_0_modgen_dec_4|d[12]~_wirecell_combout\ = !\U_3_U_0_modgen_dec_4|d\(12)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_3_U_0_modgen_dec_4|d\(12),
	combout => \U_3_U_0_modgen_dec_4|d[12]~_wirecell_combout\);

-- Location: FF_X42_Y34_N5
\U_3_U_0_reg_counter_12_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_3_U_0_modgen_dec_4|d[12]~_wirecell_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sclr => nx48918z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_3_U_0_reg_counter_12_~q\);

-- Location: LCCOMB_X41_Y34_N26
\U_3_U_0_modgen_dec_4|ix96_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_3_U_0_modgen_dec_4|d\(13) = (\U_3_U_0_reg_counter_13_~q\ & (!\U_3_U_0_modgen_dec_4|nx53986z2\)) # (!\U_3_U_0_reg_counter_13_~q\ & (\U_3_U_0_modgen_dec_4|nx53986z2\ & VCC))
-- \U_3_U_0_modgen_dec_4|nx12592z2\ = CARRY((\U_3_U_0_reg_counter_13_~q\ & !\U_3_U_0_modgen_dec_4|nx53986z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101000001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_3_U_0_reg_counter_13_~q\,
	datad => VCC,
	cin => \U_3_U_0_modgen_dec_4|nx53986z2\,
	combout => \U_3_U_0_modgen_dec_4|d\(13),
	cout => \U_3_U_0_modgen_dec_4|nx12592z2\);

-- Location: LCCOMB_X42_Y34_N30
\U_3_U_0_modgen_dec_4|d[13]~_wirecell\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_3_U_0_modgen_dec_4|d[13]~_wirecell_combout\ = !\U_3_U_0_modgen_dec_4|d\(13)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_3_U_0_modgen_dec_4|d\(13),
	combout => \U_3_U_0_modgen_dec_4|d[13]~_wirecell_combout\);

-- Location: FF_X42_Y34_N31
\U_3_U_0_reg_counter_13_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_3_U_0_modgen_dec_4|d[13]~_wirecell_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sclr => nx48918z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_3_U_0_reg_counter_13_~q\);

-- Location: LCCOMB_X41_Y34_N28
\U_3_U_0_modgen_dec_4|ix100_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_3_U_0_modgen_dec_4|d\(14) = (\U_3_U_0_reg_counter_14_~q\ & (\U_3_U_0_modgen_dec_4|nx12592z2\ $ (GND))) # (!\U_3_U_0_reg_counter_14_~q\ & ((GND) # (!\U_3_U_0_modgen_dec_4|nx12592z2\)))
-- \U_3_U_0_modgen_dec_4|nx62554z3\ = CARRY((!\U_3_U_0_modgen_dec_4|nx12592z2\) # (!\U_3_U_0_reg_counter_14_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_3_U_0_reg_counter_14_~q\,
	datad => VCC,
	cin => \U_3_U_0_modgen_dec_4|nx12592z2\,
	combout => \U_3_U_0_modgen_dec_4|d\(14),
	cout => \U_3_U_0_modgen_dec_4|nx62554z3\);

-- Location: LCCOMB_X42_Y34_N8
\U_3_U_0_modgen_dec_4|d[14]~_wirecell\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_3_U_0_modgen_dec_4|d[14]~_wirecell_combout\ = !\U_3_U_0_modgen_dec_4|d\(14)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_3_U_0_modgen_dec_4|d\(14),
	combout => \U_3_U_0_modgen_dec_4|d[14]~_wirecell_combout\);

-- Location: FF_X42_Y34_N9
\U_3_U_0_reg_counter_14_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_3_U_0_modgen_dec_4|d[14]~_wirecell_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sclr => nx48918z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_3_U_0_reg_counter_14_~q\);

-- Location: LCCOMB_X41_Y34_N30
\U_3_U_0_modgen_dec_4|ix102_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_3_U_0_modgen_dec_4|d\(15) = \U_3_U_0_modgen_dec_4|nx62554z3\ $ (\U_3_U_0_reg_counter_15_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => \U_3_U_0_reg_counter_15_~q\,
	cin => \U_3_U_0_modgen_dec_4|nx62554z3\,
	combout => \U_3_U_0_modgen_dec_4|d\(15));

-- Location: LCCOMB_X42_Y34_N18
\U_3_U_0_modgen_dec_4|d[15]~_wirecell\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_3_U_0_modgen_dec_4|d[15]~_wirecell_combout\ = !\U_3_U_0_modgen_dec_4|d\(15)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_3_U_0_modgen_dec_4|d\(15),
	combout => \U_3_U_0_modgen_dec_4|d[15]~_wirecell_combout\);

-- Location: FF_X42_Y34_N19
\U_3_U_0_reg_counter_15_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_3_U_0_modgen_dec_4|d[15]~_wirecell_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sclr => nx48918z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_3_U_0_reg_counter_15_~q\);

-- Location: LCCOMB_X42_Y34_N12
ix48918z49273 : cycloneive_lcell_comb
-- Equation(s):
-- nx48918z5 = (\U_3_U_0_reg_counter_13_~q\ & (\U_3_U_0_reg_counter_14_~q\ & (\U_3_U_0_reg_counter_12_~q\ & \U_3_U_0_reg_counter_15_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_3_U_0_reg_counter_13_~q\,
	datab => \U_3_U_0_reg_counter_14_~q\,
	datac => \U_3_U_0_reg_counter_12_~q\,
	datad => \U_3_U_0_reg_counter_15_~q\,
	combout => nx48918z5);

-- Location: LCCOMB_X42_Y34_N2
ix48918z49272 : cycloneive_lcell_comb
-- Equation(s):
-- nx48918z4 = (\U_3_U_0_reg_counter_11_~q\ & (!\U_3_U_0_reg_counter_9_~q\ & (\U_3_U_0_reg_counter_10_~q\ & \U_3_U_0_reg_counter_8_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_3_U_0_reg_counter_11_~q\,
	datab => \U_3_U_0_reg_counter_9_~q\,
	datac => \U_3_U_0_reg_counter_10_~q\,
	datad => \U_3_U_0_reg_counter_8_~q\,
	combout => nx48918z4);

-- Location: LCCOMB_X42_Y34_N26
ix48918z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx48918z3 = (!\U_3_U_0_reg_counter_4_~q\ & (\U_3_U_0_reg_counter_7_~q\ & (\U_3_U_0_reg_counter_5_~q\ & \U_3_U_0_reg_counter_6_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_3_U_0_reg_counter_4_~q\,
	datab => \U_3_U_0_reg_counter_7_~q\,
	datac => \U_3_U_0_reg_counter_5_~q\,
	datad => \U_3_U_0_reg_counter_6_~q\,
	combout => nx48918z3);

-- Location: LCCOMB_X42_Y34_N10
ix48918z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx48918z2 = (!\U_3_U_0_reg_counter_1_~q\ & (!\U_3_U_0_reg_counter_2_~q\ & (!\U_3_U_0_reg_counter_0_~q\ & \U_3_U_0_reg_counter_3_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_3_U_0_reg_counter_1_~q\,
	datab => \U_3_U_0_reg_counter_2_~q\,
	datac => \U_3_U_0_reg_counter_0_~q\,
	datad => \U_3_U_0_reg_counter_3_~q\,
	combout => nx48918z2);

-- Location: LCCOMB_X42_Y34_N22
ix48918z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx48918z1 = (nx48918z5 & (nx48918z4 & (nx48918z3 & nx48918z2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx48918z5,
	datab => nx48918z4,
	datac => nx48918z3,
	datad => nx48918z2,
	combout => nx48918z1);

-- Location: LCCOMB_X41_Y42_N16
\U_3_U_0_reg_ms_pulse~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_3_U_0_reg_ms_pulse~feeder_combout\ = nx48918z1

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => nx48918z1,
	combout => \U_3_U_0_reg_ms_pulse~feeder_combout\);

-- Location: FF_X41_Y42_N17
U_3_U_0_reg_ms_pulse : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_3_U_0_reg_ms_pulse~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_3_U_0_reg_ms_pulse~q\);

-- Location: LCCOMB_X41_Y40_N26
ix26079z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx26079z1 = (\U_3_U_0_reg_ms_pulse~q\ & ((\U_3_U_1_reg_state_2_~q\ & (\U_3_U_1_reg_state_3_~q\)) # (!\U_3_U_1_reg_state_2_~q\ & ((nx26079z2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_3_U_1_reg_state_3_~q\,
	datab => \U_3_U_1_reg_state_2_~q\,
	datac => nx26079z2,
	datad => \U_3_U_0_reg_ms_pulse~q\,
	combout => nx26079z1);

-- Location: FF_X41_Y40_N23
\U_3_U_1_reg_tx_index_0_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_3_U_1_reg_tx_index_0_~0_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx26079z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_3_U_1_reg_tx_index_0_~q\);

-- Location: LCCOMB_X41_Y40_N8
ix57888z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx57888z2 = (!\U_3_U_1_reg_tx_index_1_~q\ & (\U_3_U_1_reg_tx_index_2_~q\ & \U_3_U_1_reg_tx_index_4_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_3_U_1_reg_tx_index_1_~q\,
	datac => \U_3_U_1_reg_tx_index_2_~q\,
	datad => \U_3_U_1_reg_tx_index_4_~q\,
	combout => nx57888z2);

-- Location: LCCOMB_X41_Y40_N10
ix57888z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx57888z1 = (!\U_3_U_1_reg_state_2_~q\ & ((\U_3_U_1_reg_tx_index_0_~q\) # ((!nx57888z2) # (!\U_3_U_1_reg_tx_index_3_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_3_U_1_reg_tx_index_0_~q\,
	datab => \U_3_U_1_reg_tx_index_3_~q\,
	datac => nx57888z2,
	datad => \U_3_U_1_reg_state_2_~q\,
	combout => nx57888z1);

-- Location: LCCOMB_X41_Y40_N20
ix58885z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \U_3_U_1_state_fsm_4n2ss1_4_\ = (!\U_3_U_1_reg_tx_index_0_~q\ & (\U_3_U_1_reg_tx_index_3_~q\ & (nx57888z2 & !\U_3_U_1_reg_state_2_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_3_U_1_reg_tx_index_0_~q\,
	datab => \U_3_U_1_reg_tx_index_3_~q\,
	datac => nx57888z2,
	datad => \U_3_U_1_reg_state_2_~q\,
	combout => \U_3_U_1_state_fsm_4n2ss1_4_\);

-- Location: FF_X41_Y40_N21
\U_3_U_1_reg_state_4_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_3_U_1_state_fsm_4n2ss1_4_\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx57888z4,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_3_U_1_reg_state_4_~q\);

-- Location: LCCOMB_X41_Y40_N14
ix57888z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx57888z4 = (!\U_3_U_1_reg_state_4_~q\ & \U_3_U_0_reg_ms_pulse~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_3_U_1_reg_state_4_~q\,
	datad => \U_3_U_0_reg_ms_pulse~q\,
	combout => nx57888z4);

-- Location: FF_X41_Y40_N11
\U_3_U_1_reg_state_3_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => nx57888z1,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx57888z4,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_3_U_1_reg_state_3_~q\);

-- Location: FF_X41_Y42_N25
\U_3_U_1_reg_state_0_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	asdata => \U_3_U_1_reg_state_3_~q\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	sload => VCC,
	ena => nx57888z4,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_3_U_1_reg_state_0_~q\);

-- Location: LCCOMB_X41_Y42_N2
\U_3_U_1_reg_state_1_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_3_U_1_reg_state_1_~feeder_combout\ = \U_3_U_1_reg_state_0_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_3_U_1_reg_state_0_~q\,
	combout => \U_3_U_1_reg_state_1_~feeder_combout\);

-- Location: FF_X41_Y42_N3
\U_3_U_1_reg_state_1_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_3_U_1_reg_state_1_~feeder_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx57888z4,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_3_U_1_reg_state_1_~q\);

-- Location: LCCOMB_X41_Y42_N6
\U_3_U_1_reg_state_2_~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_3_U_1_reg_state_2_~0_combout\ = !\U_3_U_1_reg_state_1_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_3_U_1_reg_state_1_~q\,
	combout => \U_3_U_1_reg_state_2_~0_combout\);

-- Location: FF_X41_Y42_N7
\U_3_U_1_reg_state_2_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => \U_3_U_1_reg_state_2_~0_combout\,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	ena => nx57888z4,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_3_U_1_reg_state_2_~q\);

-- Location: LCCOMB_X41_Y42_N24
ix55745z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx55745z2 = (\U_3_U_1_reg_state_2_~q\ & (\U_3_U_1_reg_state_0_~q\ & \U_3_U_0_reg_ms_pulse~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_3_U_1_reg_state_2_~q\,
	datac => \U_3_U_1_reg_state_0_~q\,
	datad => \U_3_U_0_reg_ms_pulse~q\,
	combout => nx55745z2);

-- Location: LCCOMB_X41_Y42_N10
ix55745z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx55745z4 = (\U_3_U_1_reg_state_2_~q\) # (!\U_3_U_0_reg_ms_pulse~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_3_U_1_reg_state_2_~q\,
	datad => \U_3_U_0_reg_ms_pulse~q\,
	combout => nx55745z4);

-- Location: LCCOMB_X41_Y42_N28
ix55745z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx55745z1 = (!nx55745z2 & ((nx55745z4 & ((\U_3_U_1_reg_i2c_clk_bool~q\))) # (!nx55745z4 & (!nx26079z2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000000010001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx55745z2,
	datab => nx26079z2,
	datac => \U_3_U_1_reg_i2c_clk_bool~q\,
	datad => nx55745z4,
	combout => nx55745z1);

-- Location: FF_X41_Y42_N29
U_3_U_1_reg_i2c_clk_bool : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_1_altpll_component|auto_generated|wire_pll1_clk[0]~clkctrl_outclk\,
	d => nx55745z1,
	clrn => \U_1_altpll_component|auto_generated|ALT_INV_locked~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_3_U_1_reg_i2c_clk_bool~q\);

-- Location: LCCOMB_X41_Y40_N18
ix63422z49272 : cycloneive_lcell_comb
-- Equation(s):
-- nx63422z2 = (\U_3_U_1_reg_tx_index_3_~q\ & (!\U_3_U_1_reg_tx_index_2_~q\ & (\U_3_U_1_reg_tx_index_0_~q\ $ (\U_3_U_1_reg_tx_index_1_~q\)))) # (!\U_3_U_1_reg_tx_index_3_~q\ & (\U_3_U_1_reg_tx_index_2_~q\ & (\U_3_U_1_reg_tx_index_0_~q\ $ 
-- (!\U_3_U_1_reg_tx_index_1_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010010000011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_3_U_1_reg_tx_index_0_~q\,
	datab => \U_3_U_1_reg_tx_index_3_~q\,
	datac => \U_3_U_1_reg_tx_index_2_~q\,
	datad => \U_3_U_1_reg_tx_index_1_~q\,
	combout => nx63422z2);

-- Location: LCCOMB_X41_Y40_N24
ix63422z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx63422z1 = (\U_3_U_1_reg_tx_index_0_~q\ & (\U_3_U_1_reg_tx_index_3_~q\ $ (((!\U_3_U_1_reg_tx_index_2_~q\ & \U_3_U_1_reg_tx_index_1_~q\))))) # (!\U_3_U_1_reg_tx_index_0_~q\ & (((!\U_3_U_1_reg_tx_index_2_~q\ & !\U_3_U_1_reg_tx_index_1_~q\)) # 
-- (!\U_3_U_1_reg_tx_index_3_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001001110011101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_3_U_1_reg_tx_index_0_~q\,
	datab => \U_3_U_1_reg_tx_index_3_~q\,
	datac => \U_3_U_1_reg_tx_index_2_~q\,
	datad => \U_3_U_1_reg_tx_index_1_~q\,
	combout => nx63422z1);

-- Location: LCCOMB_X41_Y40_N4
ix63422z49270 : cycloneive_lcell_comb
-- Equation(s):
-- U_3_U_1_not_out_bool = (!\U_1_altpll_component|auto_generated|locked~combout\ & ((\U_3_U_1_reg_tx_index_4_~q\ & ((!nx63422z1))) # (!\U_3_U_1_reg_tx_index_4_~q\ & (!nx63422z2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100001011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_3_U_1_reg_tx_index_4_~q\,
	datab => nx63422z2,
	datac => \U_1_altpll_component|auto_generated|locked~combout\,
	datad => nx63422z1,
	combout => U_3_U_1_not_out_bool);

-- Location: IOIBUF_X29_Y73_N8
\I2C_clk~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => I2C_clk,
	o => \I2C_clk~input_o\);

-- Location: IOIBUF_X18_Y73_N22
\I2C_dat~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => I2C_dat,
	o => \I2C_dat~input_o\);
END structure;


