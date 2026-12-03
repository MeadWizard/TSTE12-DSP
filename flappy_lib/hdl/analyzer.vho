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

-- DATE "12/01/2026 15:58:37"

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

ENTITY 	analyzer_weird IS
    PORT (
	fpga_clk : IN std_logic;
	reset : IN std_logic;
	Modifed_Amplitude_in : IN std_logic_vector(19 DOWNTO 0);
	Modified_Channel_in : IN std_logic;
	Left_Average_Audio : OUT std_logic_vector(19 DOWNTO 0);
	Right_Average_Audio : OUT std_logic_vector(19 DOWNTO 0);
	Left_Peak_Audio : OUT std_logic_vector(19 DOWNTO 0);
	Right_Peak_Audio : OUT std_logic_vector(19 DOWNTO 0)
	);
END analyzer_weird;

-- Design Ports Information
-- fpga_clk	=>  Location: PIN_D22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- reset	=>  Location: PIN_U4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Modifed_Amplitude_in[0]	=>  Location: PIN_D23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Modifed_Amplitude_in[1]	=>  Location: PIN_N21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Modifed_Amplitude_in[2]	=>  Location: PIN_B7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Modifed_Amplitude_in[3]	=>  Location: PIN_B11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Modifed_Amplitude_in[4]	=>  Location: PIN_AB18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Modifed_Amplitude_in[5]	=>  Location: PIN_AH4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Modifed_Amplitude_in[6]	=>  Location: PIN_Y7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Modifed_Amplitude_in[7]	=>  Location: PIN_W8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Modifed_Amplitude_in[8]	=>  Location: PIN_K26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Modifed_Amplitude_in[9]	=>  Location: PIN_B19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Modifed_Amplitude_in[10]	=>  Location: PIN_U3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Modifed_Amplitude_in[11]	=>  Location: PIN_AE18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Modifed_Amplitude_in[12]	=>  Location: PIN_AA8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Modifed_Amplitude_in[13]	=>  Location: PIN_A4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Modifed_Amplitude_in[14]	=>  Location: PIN_H7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Modifed_Amplitude_in[15]	=>  Location: PIN_A8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Modifed_Amplitude_in[16]	=>  Location: PIN_AE21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Modifed_Amplitude_in[17]	=>  Location: PIN_AH22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Modifed_Amplitude_in[18]	=>  Location: PIN_AH3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Modifed_Amplitude_in[19]	=>  Location: PIN_AF5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Modified_Channel_in	=>  Location: PIN_AC11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Left_Average_Audio[0]	=>  Location: PIN_AD18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Left_Average_Audio[1]	=>  Location: PIN_AF13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Left_Average_Audio[2]	=>  Location: PIN_D26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Left_Average_Audio[3]	=>  Location: PIN_F10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Left_Average_Audio[4]	=>  Location: PIN_AF23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Left_Average_Audio[5]	=>  Location: PIN_H26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Left_Average_Audio[6]	=>  Location: PIN_AC22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Left_Average_Audio[7]	=>  Location: PIN_R26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Left_Average_Audio[8]	=>  Location: PIN_AE2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Left_Average_Audio[9]	=>  Location: PIN_G9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Left_Average_Audio[10]	=>  Location: PIN_J10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Left_Average_Audio[11]	=>  Location: PIN_AB13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Left_Average_Audio[12]	=>  Location: PIN_G1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Left_Average_Audio[13]	=>  Location: PIN_AC10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Left_Average_Audio[14]	=>  Location: PIN_D19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Left_Average_Audio[15]	=>  Location: PIN_AB24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Left_Average_Audio[16]	=>  Location: PIN_AA14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Left_Average_Audio[17]	=>  Location: PIN_W7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Left_Average_Audio[18]	=>  Location: PIN_N25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Left_Average_Audio[19]	=>  Location: PIN_AA24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Right_Average_Audio[0]	=>  Location: PIN_A22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Right_Average_Audio[1]	=>  Location: PIN_AB25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Right_Average_Audio[2]	=>  Location: PIN_Y24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Right_Average_Audio[3]	=>  Location: PIN_AD14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Right_Average_Audio[4]	=>  Location: PIN_AE20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Right_Average_Audio[5]	=>  Location: PIN_J22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Right_Average_Audio[6]	=>  Location: PIN_AB6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Right_Average_Audio[7]	=>  Location: PIN_AE7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Right_Average_Audio[8]	=>  Location: PIN_AF11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Right_Average_Audio[9]	=>  Location: PIN_AD12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Right_Average_Audio[10]	=>  Location: PIN_Y17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Right_Average_Audio[11]	=>  Location: PIN_R28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Right_Average_Audio[12]	=>  Location: PIN_AF15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Right_Average_Audio[13]	=>  Location: PIN_AF7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Right_Average_Audio[14]	=>  Location: PIN_AD21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Right_Average_Audio[15]	=>  Location: PIN_D25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Right_Average_Audio[16]	=>  Location: PIN_U22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Right_Average_Audio[17]	=>  Location: PIN_AC12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Right_Average_Audio[18]	=>  Location: PIN_D9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Right_Average_Audio[19]	=>  Location: PIN_AD11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Left_Peak_Audio[0]	=>  Location: PIN_F14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Left_Peak_Audio[1]	=>  Location: PIN_D13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Left_Peak_Audio[2]	=>  Location: PIN_E21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Left_Peak_Audio[3]	=>  Location: PIN_AE23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Left_Peak_Audio[4]	=>  Location: PIN_AG21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Left_Peak_Audio[5]	=>  Location: PIN_F27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Left_Peak_Audio[6]	=>  Location: PIN_F7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Left_Peak_Audio[7]	=>  Location: PIN_AF12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Left_Peak_Audio[8]	=>  Location: PIN_AF9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Left_Peak_Audio[9]	=>  Location: PIN_V28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Left_Peak_Audio[10]	=>  Location: PIN_E7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Left_Peak_Audio[11]	=>  Location: PIN_M23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Left_Peak_Audio[12]	=>  Location: PIN_AE5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Left_Peak_Audio[13]	=>  Location: PIN_AE22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Left_Peak_Audio[14]	=>  Location: PIN_AB17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Left_Peak_Audio[15]	=>  Location: PIN_AC17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Left_Peak_Audio[16]	=>  Location: PIN_J13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Left_Peak_Audio[17]	=>  Location: PIN_AB27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Left_Peak_Audio[18]	=>  Location: PIN_AH18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Left_Peak_Audio[19]	=>  Location: PIN_R2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Right_Peak_Audio[0]	=>  Location: PIN_AE8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Right_Peak_Audio[1]	=>  Location: PIN_D8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Right_Peak_Audio[2]	=>  Location: PIN_U2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Right_Peak_Audio[3]	=>  Location: PIN_AH6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Right_Peak_Audio[4]	=>  Location: PIN_G13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Right_Peak_Audio[5]	=>  Location: PIN_J7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Right_Peak_Audio[6]	=>  Location: PIN_K25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Right_Peak_Audio[7]	=>  Location: PIN_E1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Right_Peak_Audio[8]	=>  Location: PIN_G14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Right_Peak_Audio[9]	=>  Location: PIN_AD15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Right_Peak_Audio[10]	=>  Location: PIN_AB22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Right_Peak_Audio[11]	=>  Location: PIN_C11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Right_Peak_Audio[12]	=>  Location: PIN_AB19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Right_Peak_Audio[13]	=>  Location: PIN_C3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Right_Peak_Audio[14]	=>  Location: PIN_C25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Right_Peak_Audio[15]	=>  Location: PIN_C12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Right_Peak_Audio[16]	=>  Location: PIN_AE24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Right_Peak_Audio[17]	=>  Location: PIN_V21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Right_Peak_Audio[18]	=>  Location: PIN_Y14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Right_Peak_Audio[19]	=>  Location: PIN_Y10,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF analyzer_weird IS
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
SIGNAL ww_reset : std_logic;
SIGNAL ww_Modifed_Amplitude_in : std_logic_vector(19 DOWNTO 0);
SIGNAL ww_Modified_Channel_in : std_logic;
SIGNAL ww_Left_Average_Audio : std_logic_vector(19 DOWNTO 0);
SIGNAL ww_Right_Average_Audio : std_logic_vector(19 DOWNTO 0);
SIGNAL ww_Left_Peak_Audio : std_logic_vector(19 DOWNTO 0);
SIGNAL ww_Right_Peak_Audio : std_logic_vector(19 DOWNTO 0);
SIGNAL \fpga_clk~input_o\ : std_logic;
SIGNAL \reset~input_o\ : std_logic;
SIGNAL \Modifed_Amplitude_in[0]~input_o\ : std_logic;
SIGNAL \Modifed_Amplitude_in[1]~input_o\ : std_logic;
SIGNAL \Modifed_Amplitude_in[2]~input_o\ : std_logic;
SIGNAL \Modifed_Amplitude_in[3]~input_o\ : std_logic;
SIGNAL \Modifed_Amplitude_in[4]~input_o\ : std_logic;
SIGNAL \Modifed_Amplitude_in[5]~input_o\ : std_logic;
SIGNAL \Modifed_Amplitude_in[6]~input_o\ : std_logic;
SIGNAL \Modifed_Amplitude_in[7]~input_o\ : std_logic;
SIGNAL \Modifed_Amplitude_in[8]~input_o\ : std_logic;
SIGNAL \Modifed_Amplitude_in[9]~input_o\ : std_logic;
SIGNAL \Modifed_Amplitude_in[10]~input_o\ : std_logic;
SIGNAL \Modifed_Amplitude_in[11]~input_o\ : std_logic;
SIGNAL \Modifed_Amplitude_in[12]~input_o\ : std_logic;
SIGNAL \Modifed_Amplitude_in[13]~input_o\ : std_logic;
SIGNAL \Modifed_Amplitude_in[14]~input_o\ : std_logic;
SIGNAL \Modifed_Amplitude_in[15]~input_o\ : std_logic;
SIGNAL \Modifed_Amplitude_in[16]~input_o\ : std_logic;
SIGNAL \Modifed_Amplitude_in[17]~input_o\ : std_logic;
SIGNAL \Modifed_Amplitude_in[18]~input_o\ : std_logic;
SIGNAL \Modifed_Amplitude_in[19]~input_o\ : std_logic;
SIGNAL \Modified_Channel_in~input_o\ : std_logic;
SIGNAL \Left_Average_Audio_triBus1_0_~o\ : std_logic;
SIGNAL \Left_Average_Audio_triBus1_1_~o\ : std_logic;
SIGNAL \Left_Average_Audio_triBus1_2_~o\ : std_logic;
SIGNAL \Left_Average_Audio_triBus1_3_~o\ : std_logic;
SIGNAL \Left_Average_Audio_triBus1_4_~o\ : std_logic;
SIGNAL \Left_Average_Audio_triBus1_5_~o\ : std_logic;
SIGNAL \Left_Average_Audio_triBus1_6_~o\ : std_logic;
SIGNAL \Left_Average_Audio_triBus1_7_~o\ : std_logic;
SIGNAL \Left_Average_Audio_triBus1_8_~o\ : std_logic;
SIGNAL \Left_Average_Audio_triBus1_9_~o\ : std_logic;
SIGNAL \Left_Average_Audio_triBus1_10_~o\ : std_logic;
SIGNAL \Left_Average_Audio_triBus1_11_~o\ : std_logic;
SIGNAL \Left_Average_Audio_triBus1_12_~o\ : std_logic;
SIGNAL \Left_Average_Audio_triBus1_13_~o\ : std_logic;
SIGNAL \Left_Average_Audio_triBus1_14_~o\ : std_logic;
SIGNAL \Left_Average_Audio_triBus1_15_~o\ : std_logic;
SIGNAL \Left_Average_Audio_triBus1_16_~o\ : std_logic;
SIGNAL \Left_Average_Audio_triBus1_17_~o\ : std_logic;
SIGNAL \Left_Average_Audio_triBus1_18_~o\ : std_logic;
SIGNAL \Left_Average_Audio_triBus1_19_~o\ : std_logic;
SIGNAL \Right_Average_Audio_triBus2_0_~o\ : std_logic;
SIGNAL \Right_Average_Audio_triBus2_1_~o\ : std_logic;
SIGNAL \Right_Average_Audio_triBus2_2_~o\ : std_logic;
SIGNAL \Right_Average_Audio_triBus2_3_~o\ : std_logic;
SIGNAL \Right_Average_Audio_triBus2_4_~o\ : std_logic;
SIGNAL \Right_Average_Audio_triBus2_5_~o\ : std_logic;
SIGNAL \Right_Average_Audio_triBus2_6_~o\ : std_logic;
SIGNAL \Right_Average_Audio_triBus2_7_~o\ : std_logic;
SIGNAL \Right_Average_Audio_triBus2_8_~o\ : std_logic;
SIGNAL \Right_Average_Audio_triBus2_9_~o\ : std_logic;
SIGNAL \Right_Average_Audio_triBus2_10_~o\ : std_logic;
SIGNAL \Right_Average_Audio_triBus2_11_~o\ : std_logic;
SIGNAL \Right_Average_Audio_triBus2_12_~o\ : std_logic;
SIGNAL \Right_Average_Audio_triBus2_13_~o\ : std_logic;
SIGNAL \Right_Average_Audio_triBus2_14_~o\ : std_logic;
SIGNAL \Right_Average_Audio_triBus2_15_~o\ : std_logic;
SIGNAL \Right_Average_Audio_triBus2_16_~o\ : std_logic;
SIGNAL \Right_Average_Audio_triBus2_17_~o\ : std_logic;
SIGNAL \Right_Average_Audio_triBus2_18_~o\ : std_logic;
SIGNAL \Right_Average_Audio_triBus2_19_~o\ : std_logic;
SIGNAL \Left_Peak_Audio_triBus3_0_~o\ : std_logic;
SIGNAL \Left_Peak_Audio_triBus3_1_~o\ : std_logic;
SIGNAL \Left_Peak_Audio_triBus3_2_~o\ : std_logic;
SIGNAL \Left_Peak_Audio_triBus3_3_~o\ : std_logic;
SIGNAL \Left_Peak_Audio_triBus3_4_~o\ : std_logic;
SIGNAL \Left_Peak_Audio_triBus3_5_~o\ : std_logic;
SIGNAL \Left_Peak_Audio_triBus3_6_~o\ : std_logic;
SIGNAL \Left_Peak_Audio_triBus3_7_~o\ : std_logic;
SIGNAL \Left_Peak_Audio_triBus3_8_~o\ : std_logic;
SIGNAL \Left_Peak_Audio_triBus3_9_~o\ : std_logic;
SIGNAL \Left_Peak_Audio_triBus3_10_~o\ : std_logic;
SIGNAL \Left_Peak_Audio_triBus3_11_~o\ : std_logic;
SIGNAL \Left_Peak_Audio_triBus3_12_~o\ : std_logic;
SIGNAL \Left_Peak_Audio_triBus3_13_~o\ : std_logic;
SIGNAL \Left_Peak_Audio_triBus3_14_~o\ : std_logic;
SIGNAL \Left_Peak_Audio_triBus3_15_~o\ : std_logic;
SIGNAL \Left_Peak_Audio_triBus3_16_~o\ : std_logic;
SIGNAL \Left_Peak_Audio_triBus3_17_~o\ : std_logic;
SIGNAL \Left_Peak_Audio_triBus3_18_~o\ : std_logic;
SIGNAL \Left_Peak_Audio_triBus3_19_~o\ : std_logic;
SIGNAL \Right_Peak_Audio_triBus4_0_~o\ : std_logic;
SIGNAL \Right_Peak_Audio_triBus4_1_~o\ : std_logic;
SIGNAL \Right_Peak_Audio_triBus4_2_~o\ : std_logic;
SIGNAL \Right_Peak_Audio_triBus4_3_~o\ : std_logic;
SIGNAL \Right_Peak_Audio_triBus4_4_~o\ : std_logic;
SIGNAL \Right_Peak_Audio_triBus4_5_~o\ : std_logic;
SIGNAL \Right_Peak_Audio_triBus4_6_~o\ : std_logic;
SIGNAL \Right_Peak_Audio_triBus4_7_~o\ : std_logic;
SIGNAL \Right_Peak_Audio_triBus4_8_~o\ : std_logic;
SIGNAL \Right_Peak_Audio_triBus4_9_~o\ : std_logic;
SIGNAL \Right_Peak_Audio_triBus4_10_~o\ : std_logic;
SIGNAL \Right_Peak_Audio_triBus4_11_~o\ : std_logic;
SIGNAL \Right_Peak_Audio_triBus4_12_~o\ : std_logic;
SIGNAL \Right_Peak_Audio_triBus4_13_~o\ : std_logic;
SIGNAL \Right_Peak_Audio_triBus4_14_~o\ : std_logic;
SIGNAL \Right_Peak_Audio_triBus4_15_~o\ : std_logic;
SIGNAL \Right_Peak_Audio_triBus4_16_~o\ : std_logic;
SIGNAL \Right_Peak_Audio_triBus4_17_~o\ : std_logic;
SIGNAL \Right_Peak_Audio_triBus4_18_~o\ : std_logic;
SIGNAL \Right_Peak_Audio_triBus4_19_~o\ : std_logic;

COMPONENT hard_block
    PORT (
	devoe : IN std_logic;
	devclrn : IN std_logic;
	devpor : IN std_logic);
END COMPONENT;

BEGIN

ww_fpga_clk <= fpga_clk;
ww_reset <= reset;
ww_Modifed_Amplitude_in <= Modifed_Amplitude_in;
ww_Modified_Channel_in <= Modified_Channel_in;
Left_Average_Audio <= ww_Left_Average_Audio;
Right_Average_Audio <= ww_Right_Average_Audio;
Left_Peak_Audio <= ww_Left_Peak_Audio;
Right_Peak_Audio <= ww_Right_Peak_Audio;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;
auto_generated_inst : hard_block
PORT MAP (
	devoe => ww_devoe,
	devclrn => ww_devclrn,
	devpor => ww_devpor);

-- Location: IOOBUF_X85_Y0_N9
\Left_Average_Audio_triBus1_0_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Left_Average_Audio_triBus1_0_~o\);

-- Location: IOOBUF_X42_Y0_N16
\Left_Average_Audio_triBus1_1_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Left_Average_Audio_triBus1_1_~o\);

-- Location: IOOBUF_X115_Y62_N23
\Left_Average_Audio_triBus1_2_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Left_Average_Audio_triBus1_2_~o\);

-- Location: IOOBUF_X20_Y73_N2
\Left_Average_Audio_triBus1_3_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Left_Average_Audio_triBus1_3_~o\);

-- Location: IOOBUF_X105_Y0_N9
\Left_Average_Audio_triBus1_4_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Left_Average_Audio_triBus1_4_~o\);

-- Location: IOOBUF_X115_Y58_N23
\Left_Average_Audio_triBus1_5_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Left_Average_Audio_triBus1_5_~o\);

-- Location: IOOBUF_X109_Y0_N2
\Left_Average_Audio_triBus1_6_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Left_Average_Audio_triBus1_6_~o\);

-- Location: IOOBUF_X115_Y33_N9
\Left_Average_Audio_triBus1_7_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Left_Average_Audio_triBus1_7_~o\);

-- Location: IOOBUF_X0_Y17_N16
\Left_Average_Audio_triBus1_8_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Left_Average_Audio_triBus1_8_~o\);

-- Location: IOOBUF_X13_Y73_N23
\Left_Average_Audio_triBus1_9_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Left_Average_Audio_triBus1_9_~o\);

-- Location: IOOBUF_X20_Y73_N23
\Left_Average_Audio_triBus1_10_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Left_Average_Audio_triBus1_10_~o\);

-- Location: IOOBUF_X47_Y0_N9
\Left_Average_Audio_triBus1_11_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Left_Average_Audio_triBus1_11_~o\);

-- Location: IOOBUF_X0_Y55_N16
\Left_Average_Audio_triBus1_12_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Left_Average_Audio_triBus1_12_~o\);

-- Location: IOOBUF_X38_Y0_N2
\Left_Average_Audio_triBus1_13_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Left_Average_Audio_triBus1_13_~o\);

-- Location: IOOBUF_X83_Y73_N16
\Left_Average_Audio_triBus1_14_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Left_Average_Audio_triBus1_14_~o\);

-- Location: IOOBUF_X115_Y5_N16
\Left_Average_Audio_triBus1_15_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Left_Average_Audio_triBus1_15_~o\);

-- Location: IOOBUF_X54_Y0_N23
\Left_Average_Audio_triBus1_16_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Left_Average_Audio_triBus1_16_~o\);

-- Location: IOOBUF_X0_Y12_N23
\Left_Average_Audio_triBus1_17_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Left_Average_Audio_triBus1_17_~o\);

-- Location: IOOBUF_X115_Y45_N23
\Left_Average_Audio_triBus1_18_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Left_Average_Audio_triBus1_18_~o\);

-- Location: IOOBUF_X115_Y9_N23
\Left_Average_Audio_triBus1_19_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Left_Average_Audio_triBus1_19_~o\);

-- Location: IOOBUF_X89_Y73_N9
\Right_Average_Audio_triBus2_0_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Right_Average_Audio_triBus2_0_~o\);

-- Location: IOOBUF_X115_Y16_N9
\Right_Average_Audio_triBus2_1_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Right_Average_Audio_triBus2_1_~o\);

-- Location: IOOBUF_X115_Y13_N2
\Right_Average_Audio_triBus2_2_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Right_Average_Audio_triBus2_2_~o\);

-- Location: IOOBUF_X56_Y0_N16
\Right_Average_Audio_triBus2_3_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Right_Average_Audio_triBus2_3_~o\);

-- Location: IOOBUF_X85_Y0_N23
\Right_Average_Audio_triBus2_4_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Right_Average_Audio_triBus2_4_~o\);

-- Location: IOOBUF_X115_Y67_N16
\Right_Average_Audio_triBus2_5_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Right_Average_Audio_triBus2_5_~o\);

-- Location: IOOBUF_X0_Y4_N9
\Right_Average_Audio_triBus2_6_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Right_Average_Audio_triBus2_6_~o\);

-- Location: IOOBUF_X20_Y0_N16
\Right_Average_Audio_triBus2_7_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Right_Average_Audio_triBus2_7_~o\);

-- Location: IOOBUF_X35_Y0_N16
\Right_Average_Audio_triBus2_8_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Right_Average_Audio_triBus2_8_~o\);

-- Location: IOOBUF_X47_Y0_N2
\Right_Average_Audio_triBus2_9_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Right_Average_Audio_triBus2_9_~o\);

-- Location: IOOBUF_X96_Y0_N23
\Right_Average_Audio_triBus2_10_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Right_Average_Audio_triBus2_10_~o\);

-- Location: IOOBUF_X115_Y34_N23
\Right_Average_Audio_triBus2_11_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Right_Average_Audio_triBus2_11_~o\);

-- Location: IOOBUF_X60_Y0_N2
\Right_Average_Audio_triBus2_12_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Right_Average_Audio_triBus2_12_~o\);

-- Location: IOOBUF_X20_Y0_N9
\Right_Average_Audio_triBus2_13_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Right_Average_Audio_triBus2_13_~o\);

-- Location: IOOBUF_X102_Y0_N16
\Right_Average_Audio_triBus2_14_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Right_Average_Audio_triBus2_14_~o\);

-- Location: IOOBUF_X105_Y73_N2
\Right_Average_Audio_triBus2_15_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Right_Average_Audio_triBus2_15_~o\);

-- Location: IOOBUF_X115_Y26_N16
\Right_Average_Audio_triBus2_16_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Right_Average_Audio_triBus2_16_~o\);

-- Location: IOOBUF_X45_Y0_N23
\Right_Average_Audio_triBus2_17_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Right_Average_Audio_triBus2_17_~o\);

-- Location: IOOBUF_X23_Y73_N23
\Right_Average_Audio_triBus2_18_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Right_Average_Audio_triBus2_18_~o\);

-- Location: IOOBUF_X49_Y0_N2
\Right_Average_Audio_triBus2_19_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Right_Average_Audio_triBus2_19_~o\);

-- Location: IOOBUF_X45_Y73_N2
\Left_Peak_Audio_triBus3_0_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Left_Peak_Audio_triBus3_0_~o\);

-- Location: IOOBUF_X54_Y73_N9
\Left_Peak_Audio_triBus3_1_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Left_Peak_Audio_triBus3_1_~o\);

-- Location: IOOBUF_X107_Y73_N9
\Left_Peak_Audio_triBus3_2_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Left_Peak_Audio_triBus3_2_~o\);

-- Location: IOOBUF_X105_Y0_N16
\Left_Peak_Audio_triBus3_3_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Left_Peak_Audio_triBus3_3_~o\);

-- Location: IOOBUF_X74_Y0_N9
\Left_Peak_Audio_triBus3_4_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Left_Peak_Audio_triBus3_4_~o\);

-- Location: IOOBUF_X115_Y56_N16
\Left_Peak_Audio_triBus3_5_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Left_Peak_Audio_triBus3_5_~o\);

-- Location: IOOBUF_X9_Y73_N9
\Left_Peak_Audio_triBus3_6_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Left_Peak_Audio_triBus3_6_~o\);

-- Location: IOOBUF_X33_Y0_N2
\Left_Peak_Audio_triBus3_7_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Left_Peak_Audio_triBus3_7_~o\);

-- Location: IOOBUF_X20_Y0_N2
\Left_Peak_Audio_triBus3_8_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Left_Peak_Audio_triBus3_8_~o\);

-- Location: IOOBUF_X115_Y22_N23
\Left_Peak_Audio_triBus3_9_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Left_Peak_Audio_triBus3_9_~o\);

-- Location: IOOBUF_X13_Y73_N9
\Left_Peak_Audio_triBus3_10_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Left_Peak_Audio_triBus3_10_~o\);

-- Location: IOOBUF_X115_Y40_N9
\Left_Peak_Audio_triBus3_11_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Left_Peak_Audio_triBus3_11_~o\);

-- Location: IOOBUF_X5_Y0_N23
\Left_Peak_Audio_triBus3_12_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Left_Peak_Audio_triBus3_12_~o\);

-- Location: IOOBUF_X96_Y0_N9
\Left_Peak_Audio_triBus3_13_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Left_Peak_Audio_triBus3_13_~o\);

-- Location: IOOBUF_X89_Y0_N16
\Left_Peak_Audio_triBus3_14_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Left_Peak_Audio_triBus3_14_~o\);

-- Location: IOOBUF_X74_Y0_N23
\Left_Peak_Audio_triBus3_15_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Left_Peak_Audio_triBus3_15_~o\);

-- Location: IOOBUF_X40_Y73_N2
\Left_Peak_Audio_triBus3_16_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Left_Peak_Audio_triBus3_16_~o\);

-- Location: IOOBUF_X115_Y18_N9
\Left_Peak_Audio_triBus3_17_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Left_Peak_Audio_triBus3_17_~o\);

-- Location: IOOBUF_X69_Y0_N2
\Left_Peak_Audio_triBus3_18_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Left_Peak_Audio_triBus3_18_~o\);

-- Location: IOOBUF_X0_Y35_N2
\Left_Peak_Audio_triBus3_19_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Left_Peak_Audio_triBus3_19_~o\);

-- Location: IOOBUF_X23_Y0_N23
\Right_Peak_Audio_triBus4_0_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Right_Peak_Audio_triBus4_0_~o\);

-- Location: IOOBUF_X16_Y73_N16
\Right_Peak_Audio_triBus4_1_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Right_Peak_Audio_triBus4_1_~o\);

-- Location: IOOBUF_X0_Y30_N2
\Right_Peak_Audio_triBus4_2_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Right_Peak_Audio_triBus4_2_~o\);

-- Location: IOOBUF_X11_Y0_N16
\Right_Peak_Audio_triBus4_3_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Right_Peak_Audio_triBus4_3_~o\);

-- Location: IOOBUF_X38_Y73_N16
\Right_Peak_Audio_triBus4_4_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Right_Peak_Audio_triBus4_4_~o\);

-- Location: IOOBUF_X0_Y49_N2
\Right_Peak_Audio_triBus4_5_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Right_Peak_Audio_triBus4_5_~o\);

-- Location: IOOBUF_X115_Y55_N16
\Right_Peak_Audio_triBus4_6_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Right_Peak_Audio_triBus4_6_~o\);

-- Location: IOOBUF_X0_Y61_N23
\Right_Peak_Audio_triBus4_7_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Right_Peak_Audio_triBus4_7_~o\);

-- Location: IOOBUF_X47_Y73_N16
\Right_Peak_Audio_triBus4_8_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Right_Peak_Audio_triBus4_8_~o\);

-- Location: IOOBUF_X60_Y0_N16
\Right_Peak_Audio_triBus4_9_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Right_Peak_Audio_triBus4_9_~o\);

-- Location: IOOBUF_X107_Y0_N2
\Right_Peak_Audio_triBus4_10_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Right_Peak_Audio_triBus4_10_~o\);

-- Location: IOOBUF_X23_Y73_N2
\Right_Peak_Audio_triBus4_11_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Right_Peak_Audio_triBus4_11_~o\);

-- Location: IOOBUF_X98_Y0_N23
\Right_Peak_Audio_triBus4_12_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Right_Peak_Audio_triBus4_12_~o\);

-- Location: IOOBUF_X1_Y73_N23
\Right_Peak_Audio_triBus4_13_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Right_Peak_Audio_triBus4_13_~o\);

-- Location: IOOBUF_X105_Y73_N9
\Right_Peak_Audio_triBus4_14_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Right_Peak_Audio_triBus4_14_~o\);

-- Location: IOOBUF_X52_Y73_N16
\Right_Peak_Audio_triBus4_15_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Right_Peak_Audio_triBus4_15_~o\);

-- Location: IOOBUF_X100_Y0_N16
\Right_Peak_Audio_triBus4_16_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Right_Peak_Audio_triBus4_16_~o\);

-- Location: IOOBUF_X115_Y25_N16
\Right_Peak_Audio_triBus4_17_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Right_Peak_Audio_triBus4_17_~o\);

-- Location: IOOBUF_X56_Y0_N9
\Right_Peak_Audio_triBus4_18_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Right_Peak_Audio_triBus4_18_~o\);

-- Location: IOOBUF_X7_Y0_N9
\Right_Peak_Audio_triBus4_19_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	oe => GND,
	devoe => ww_devoe,
	o => \Right_Peak_Audio_triBus4_19_~o\);

-- Location: IOIBUF_X111_Y73_N1
\fpga_clk~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_fpga_clk,
	o => \fpga_clk~input_o\);

-- Location: IOIBUF_X0_Y34_N15
\reset~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_reset,
	o => \reset~input_o\);

-- Location: IOIBUF_X100_Y73_N15
\Modifed_Amplitude_in[0]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_Modifed_Amplitude_in(0),
	o => \Modifed_Amplitude_in[0]~input_o\);

-- Location: IOIBUF_X115_Y42_N15
\Modifed_Amplitude_in[1]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_Modifed_Amplitude_in(1),
	o => \Modifed_Amplitude_in[1]~input_o\);

-- Location: IOIBUF_X29_Y73_N8
\Modifed_Amplitude_in[2]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_Modifed_Amplitude_in(2),
	o => \Modifed_Amplitude_in[2]~input_o\);

-- Location: IOIBUF_X42_Y73_N8
\Modifed_Amplitude_in[3]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_Modifed_Amplitude_in(3),
	o => \Modifed_Amplitude_in[3]~input_o\);

-- Location: IOIBUF_X98_Y0_N15
\Modifed_Amplitude_in[4]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_Modifed_Amplitude_in(4),
	o => \Modifed_Amplitude_in[4]~input_o\);

-- Location: IOIBUF_X9_Y0_N15
\Modifed_Amplitude_in[5]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_Modifed_Amplitude_in(5),
	o => \Modifed_Amplitude_in[5]~input_o\);

-- Location: IOIBUF_X0_Y11_N22
\Modifed_Amplitude_in[6]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_Modifed_Amplitude_in(6),
	o => \Modifed_Amplitude_in[6]~input_o\);

-- Location: IOIBUF_X0_Y11_N15
\Modifed_Amplitude_in[7]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_Modifed_Amplitude_in(7),
	o => \Modifed_Amplitude_in[7]~input_o\);

-- Location: IOIBUF_X115_Y55_N22
\Modifed_Amplitude_in[8]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_Modifed_Amplitude_in(8),
	o => \Modifed_Amplitude_in[8]~input_o\);

-- Location: IOIBUF_X81_Y73_N22
\Modifed_Amplitude_in[9]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_Modifed_Amplitude_in(9),
	o => \Modifed_Amplitude_in[9]~input_o\);

-- Location: IOIBUF_X0_Y34_N8
\Modifed_Amplitude_in[10]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_Modifed_Amplitude_in(10),
	o => \Modifed_Amplitude_in[10]~input_o\);

-- Location: IOIBUF_X79_Y0_N22
\Modifed_Amplitude_in[11]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_Modifed_Amplitude_in(11),
	o => \Modifed_Amplitude_in[11]~input_o\);

-- Location: IOIBUF_X18_Y0_N15
\Modifed_Amplitude_in[12]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_Modifed_Amplitude_in(12),
	o => \Modifed_Amplitude_in[12]~input_o\);

-- Location: IOIBUF_X7_Y73_N15
\Modifed_Amplitude_in[13]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_Modifed_Amplitude_in(13),
	o => \Modifed_Amplitude_in[13]~input_o\);

-- Location: IOIBUF_X0_Y68_N15
\Modifed_Amplitude_in[14]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_Modifed_Amplitude_in(14),
	o => \Modifed_Amplitude_in[14]~input_o\);

-- Location: IOIBUF_X18_Y73_N22
\Modifed_Amplitude_in[15]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_Modifed_Amplitude_in(15),
	o => \Modifed_Amplitude_in[15]~input_o\);

-- Location: IOIBUF_X85_Y0_N1
\Modifed_Amplitude_in[16]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_Modifed_Amplitude_in(16),
	o => \Modifed_Amplitude_in[16]~input_o\);

-- Location: IOIBUF_X79_Y0_N1
\Modifed_Amplitude_in[17]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_Modifed_Amplitude_in(17),
	o => \Modifed_Amplitude_in[17]~input_o\);

-- Location: IOIBUF_X5_Y0_N8
\Modifed_Amplitude_in[18]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_Modifed_Amplitude_in(18),
	o => \Modifed_Amplitude_in[18]~input_o\);

-- Location: IOIBUF_X5_Y0_N15
\Modifed_Amplitude_in[19]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_Modifed_Amplitude_in(19),
	o => \Modifed_Amplitude_in[19]~input_o\);

-- Location: IOIBUF_X49_Y0_N8
\Modified_Channel_in~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_Modified_Channel_in,
	o => \Modified_Channel_in~input_o\);

ww_Left_Average_Audio(0) <= \Left_Average_Audio_triBus1_0_~o\;

ww_Left_Average_Audio(1) <= \Left_Average_Audio_triBus1_1_~o\;

ww_Left_Average_Audio(2) <= \Left_Average_Audio_triBus1_2_~o\;

ww_Left_Average_Audio(3) <= \Left_Average_Audio_triBus1_3_~o\;

ww_Left_Average_Audio(4) <= \Left_Average_Audio_triBus1_4_~o\;

ww_Left_Average_Audio(5) <= \Left_Average_Audio_triBus1_5_~o\;

ww_Left_Average_Audio(6) <= \Left_Average_Audio_triBus1_6_~o\;

ww_Left_Average_Audio(7) <= \Left_Average_Audio_triBus1_7_~o\;

ww_Left_Average_Audio(8) <= \Left_Average_Audio_triBus1_8_~o\;

ww_Left_Average_Audio(9) <= \Left_Average_Audio_triBus1_9_~o\;

ww_Left_Average_Audio(10) <= \Left_Average_Audio_triBus1_10_~o\;

ww_Left_Average_Audio(11) <= \Left_Average_Audio_triBus1_11_~o\;

ww_Left_Average_Audio(12) <= \Left_Average_Audio_triBus1_12_~o\;

ww_Left_Average_Audio(13) <= \Left_Average_Audio_triBus1_13_~o\;

ww_Left_Average_Audio(14) <= \Left_Average_Audio_triBus1_14_~o\;

ww_Left_Average_Audio(15) <= \Left_Average_Audio_triBus1_15_~o\;

ww_Left_Average_Audio(16) <= \Left_Average_Audio_triBus1_16_~o\;

ww_Left_Average_Audio(17) <= \Left_Average_Audio_triBus1_17_~o\;

ww_Left_Average_Audio(18) <= \Left_Average_Audio_triBus1_18_~o\;

ww_Left_Average_Audio(19) <= \Left_Average_Audio_triBus1_19_~o\;

ww_Right_Average_Audio(0) <= \Right_Average_Audio_triBus2_0_~o\;

ww_Right_Average_Audio(1) <= \Right_Average_Audio_triBus2_1_~o\;

ww_Right_Average_Audio(2) <= \Right_Average_Audio_triBus2_2_~o\;

ww_Right_Average_Audio(3) <= \Right_Average_Audio_triBus2_3_~o\;

ww_Right_Average_Audio(4) <= \Right_Average_Audio_triBus2_4_~o\;

ww_Right_Average_Audio(5) <= \Right_Average_Audio_triBus2_5_~o\;

ww_Right_Average_Audio(6) <= \Right_Average_Audio_triBus2_6_~o\;

ww_Right_Average_Audio(7) <= \Right_Average_Audio_triBus2_7_~o\;

ww_Right_Average_Audio(8) <= \Right_Average_Audio_triBus2_8_~o\;

ww_Right_Average_Audio(9) <= \Right_Average_Audio_triBus2_9_~o\;

ww_Right_Average_Audio(10) <= \Right_Average_Audio_triBus2_10_~o\;

ww_Right_Average_Audio(11) <= \Right_Average_Audio_triBus2_11_~o\;

ww_Right_Average_Audio(12) <= \Right_Average_Audio_triBus2_12_~o\;

ww_Right_Average_Audio(13) <= \Right_Average_Audio_triBus2_13_~o\;

ww_Right_Average_Audio(14) <= \Right_Average_Audio_triBus2_14_~o\;

ww_Right_Average_Audio(15) <= \Right_Average_Audio_triBus2_15_~o\;

ww_Right_Average_Audio(16) <= \Right_Average_Audio_triBus2_16_~o\;

ww_Right_Average_Audio(17) <= \Right_Average_Audio_triBus2_17_~o\;

ww_Right_Average_Audio(18) <= \Right_Average_Audio_triBus2_18_~o\;

ww_Right_Average_Audio(19) <= \Right_Average_Audio_triBus2_19_~o\;

ww_Left_Peak_Audio(0) <= \Left_Peak_Audio_triBus3_0_~o\;

ww_Left_Peak_Audio(1) <= \Left_Peak_Audio_triBus3_1_~o\;

ww_Left_Peak_Audio(2) <= \Left_Peak_Audio_triBus3_2_~o\;

ww_Left_Peak_Audio(3) <= \Left_Peak_Audio_triBus3_3_~o\;

ww_Left_Peak_Audio(4) <= \Left_Peak_Audio_triBus3_4_~o\;

ww_Left_Peak_Audio(5) <= \Left_Peak_Audio_triBus3_5_~o\;

ww_Left_Peak_Audio(6) <= \Left_Peak_Audio_triBus3_6_~o\;

ww_Left_Peak_Audio(7) <= \Left_Peak_Audio_triBus3_7_~o\;

ww_Left_Peak_Audio(8) <= \Left_Peak_Audio_triBus3_8_~o\;

ww_Left_Peak_Audio(9) <= \Left_Peak_Audio_triBus3_9_~o\;

ww_Left_Peak_Audio(10) <= \Left_Peak_Audio_triBus3_10_~o\;

ww_Left_Peak_Audio(11) <= \Left_Peak_Audio_triBus3_11_~o\;

ww_Left_Peak_Audio(12) <= \Left_Peak_Audio_triBus3_12_~o\;

ww_Left_Peak_Audio(13) <= \Left_Peak_Audio_triBus3_13_~o\;

ww_Left_Peak_Audio(14) <= \Left_Peak_Audio_triBus3_14_~o\;

ww_Left_Peak_Audio(15) <= \Left_Peak_Audio_triBus3_15_~o\;

ww_Left_Peak_Audio(16) <= \Left_Peak_Audio_triBus3_16_~o\;

ww_Left_Peak_Audio(17) <= \Left_Peak_Audio_triBus3_17_~o\;

ww_Left_Peak_Audio(18) <= \Left_Peak_Audio_triBus3_18_~o\;

ww_Left_Peak_Audio(19) <= \Left_Peak_Audio_triBus3_19_~o\;

ww_Right_Peak_Audio(0) <= \Right_Peak_Audio_triBus4_0_~o\;

ww_Right_Peak_Audio(1) <= \Right_Peak_Audio_triBus4_1_~o\;

ww_Right_Peak_Audio(2) <= \Right_Peak_Audio_triBus4_2_~o\;

ww_Right_Peak_Audio(3) <= \Right_Peak_Audio_triBus4_3_~o\;

ww_Right_Peak_Audio(4) <= \Right_Peak_Audio_triBus4_4_~o\;

ww_Right_Peak_Audio(5) <= \Right_Peak_Audio_triBus4_5_~o\;

ww_Right_Peak_Audio(6) <= \Right_Peak_Audio_triBus4_6_~o\;

ww_Right_Peak_Audio(7) <= \Right_Peak_Audio_triBus4_7_~o\;

ww_Right_Peak_Audio(8) <= \Right_Peak_Audio_triBus4_8_~o\;

ww_Right_Peak_Audio(9) <= \Right_Peak_Audio_triBus4_9_~o\;

ww_Right_Peak_Audio(10) <= \Right_Peak_Audio_triBus4_10_~o\;

ww_Right_Peak_Audio(11) <= \Right_Peak_Audio_triBus4_11_~o\;

ww_Right_Peak_Audio(12) <= \Right_Peak_Audio_triBus4_12_~o\;

ww_Right_Peak_Audio(13) <= \Right_Peak_Audio_triBus4_13_~o\;

ww_Right_Peak_Audio(14) <= \Right_Peak_Audio_triBus4_14_~o\;

ww_Right_Peak_Audio(15) <= \Right_Peak_Audio_triBus4_15_~o\;

ww_Right_Peak_Audio(16) <= \Right_Peak_Audio_triBus4_16_~o\;

ww_Right_Peak_Audio(17) <= \Right_Peak_Audio_triBus4_17_~o\;

ww_Right_Peak_Audio(18) <= \Right_Peak_Audio_triBus4_18_~o\;

ww_Right_Peak_Audio(19) <= \Right_Peak_Audio_triBus4_19_~o\;
END structure;


