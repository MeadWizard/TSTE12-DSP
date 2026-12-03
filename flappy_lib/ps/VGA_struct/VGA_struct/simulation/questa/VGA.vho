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

-- DATE "11/30/2026 16:38:29"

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

ENTITY 	VGA IS
    PORT (
	average_volume_left : IN std_logic_vector(9 DOWNTO 0);
	average_volume_right : IN std_logic_vector(9 DOWNTO 0);
	clk65M : IN std_logic;
	reset_n : IN std_logic;
	vga_b : OUT std_logic_vector(7 DOWNTO 0);
	vga_blank_n : OUT std_logic;
	vga_clk : OUT std_logic;
	vga_g : OUT std_logic_vector(7 DOWNTO 0);
	vga_hsync_n : OUT std_logic;
	vga_r : OUT std_logic_vector(7 DOWNTO 0);
	vga_sync : OUT std_logic;
	vga_vsync_n : OUT std_logic
	);
END VGA;

-- Design Ports Information
-- vga_b[0]	=>  Location: PIN_H22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_b[1]	=>  Location: PIN_A22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_b[2]	=>  Location: PIN_G26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_b[3]	=>  Location: PIN_C21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_b[4]	=>  Location: PIN_E27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_b[5]	=>  Location: PIN_E19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_b[6]	=>  Location: PIN_E22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_b[7]	=>  Location: PIN_C22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_blank_n	=>  Location: PIN_M28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_clk	=>  Location: PIN_R7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_g[0]	=>  Location: PIN_B25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_g[1]	=>  Location: PIN_J22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_g[2]	=>  Location: PIN_B26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_g[3]	=>  Location: PIN_C24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_g[4]	=>  Location: PIN_B23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_g[5]	=>  Location: PIN_L25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_g[6]	=>  Location: PIN_J23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_g[7]	=>  Location: PIN_D24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_hsync_n	=>  Location: PIN_D18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_r[0]	=>  Location: PIN_D26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_r[1]	=>  Location: PIN_F26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_r[2]	=>  Location: PIN_H26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_r[3]	=>  Location: PIN_E28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_r[4]	=>  Location: PIN_L22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_r[5]	=>  Location: PIN_L21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_r[6]	=>  Location: PIN_D28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_r[7]	=>  Location: PIN_H25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_sync	=>  Location: PIN_D13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_vsync_n	=>  Location: PIN_L26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_left[9]	=>  Location: PIN_J28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_left[8]	=>  Location: PIN_J27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_left[7]	=>  Location: PIN_N21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_left[6]	=>  Location: PIN_M24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_left[5]	=>  Location: PIN_P25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_left[4]	=>  Location: PIN_N25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_left[3]	=>  Location: PIN_M27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_left[2]	=>  Location: PIN_K28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_left[1]	=>  Location: PIN_M26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_left[0]	=>  Location: PIN_L23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_right[9]	=>  Location: PIN_L27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_right[8]	=>  Location: PIN_N26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_right[7]	=>  Location: PIN_M25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_right[6]	=>  Location: PIN_K27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_right[5]	=>  Location: PIN_G28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_right[4]	=>  Location: PIN_J26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_right[3]	=>  Location: PIN_P27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_right[2]	=>  Location: PIN_J25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_right[1]	=>  Location: PIN_L24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_right[0]	=>  Location: PIN_L28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clk65M	=>  Location: PIN_J1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- reset_n	=>  Location: PIN_Y2,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF VGA IS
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
SIGNAL ww_clk65M : std_logic;
SIGNAL ww_reset_n : std_logic;
SIGNAL ww_vga_b : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_vga_blank_n : std_logic;
SIGNAL ww_vga_clk : std_logic;
SIGNAL ww_vga_g : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_vga_hsync_n : std_logic;
SIGNAL ww_vga_r : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_vga_sync : std_logic;
SIGNAL ww_vga_vsync_n : std_logic;
SIGNAL \reset_n_int~clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \clk65M_int~clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \vga_b_obuf_7_~o\ : std_logic;
SIGNAL \vga_b_obuf_6_~o\ : std_logic;
SIGNAL \vga_b_obuf_5_~o\ : std_logic;
SIGNAL \vga_b_obuf_4_~o\ : std_logic;
SIGNAL \vga_b_obuf_3_~o\ : std_logic;
SIGNAL \vga_b_obuf_2_~o\ : std_logic;
SIGNAL \vga_b_obuf_1_~o\ : std_logic;
SIGNAL \vga_b_obuf_0_~o\ : std_logic;
SIGNAL \vga_blank_n_obuf~o\ : std_logic;
SIGNAL \vga_clk_obuf~o\ : std_logic;
SIGNAL \vga_g_obuf_7_~o\ : std_logic;
SIGNAL \vga_g_obuf_6_~o\ : std_logic;
SIGNAL \vga_g_obuf_5_~o\ : std_logic;
SIGNAL \vga_g_obuf_4_~o\ : std_logic;
SIGNAL \vga_g_obuf_3_~o\ : std_logic;
SIGNAL \vga_g_obuf_2_~o\ : std_logic;
SIGNAL \vga_g_obuf_1_~o\ : std_logic;
SIGNAL \vga_g_obuf_0_~o\ : std_logic;
SIGNAL \vga_hsync_n_obuf~o\ : std_logic;
SIGNAL \vga_r_obuf_7_~o\ : std_logic;
SIGNAL \vga_r_obuf_6_~o\ : std_logic;
SIGNAL \vga_r_obuf_5_~o\ : std_logic;
SIGNAL \vga_r_obuf_4_~o\ : std_logic;
SIGNAL \vga_r_obuf_3_~o\ : std_logic;
SIGNAL \vga_r_obuf_2_~o\ : std_logic;
SIGNAL \vga_r_obuf_1_~o\ : std_logic;
SIGNAL \vga_r_obuf_0_~o\ : std_logic;
SIGNAL \vga_sync_obuf~o\ : std_logic;
SIGNAL \vga_vsync_n_obuf~o\ : std_logic;
SIGNAL clk65M_int : std_logic;
SIGNAL \clk65M_int~clkctrl_outclk\ : std_logic;
SIGNAL \inc_d_0__dup_213\ : std_logic;
SIGNAL reset_n_int : std_logic;
SIGNAL \reset_n_int~clkctrl_outclk\ : std_logic;
SIGNAL nx51781z4 : std_logic;
SIGNAL nx51781z2 : std_logic;
SIGNAL nx51781z3 : std_logic;
SIGNAL nx51781z5 : std_logic;
SIGNAL nx51781z1 : std_logic;
SIGNAL \reg_q_0__dup_11~q\ : std_logic;
SIGNAL nx43392z1 : std_logic;
SIGNAL \inc_d_1__dup_215\ : std_logic;
SIGNAL \reg_q_1__dup_10~q\ : std_logic;
SIGNAL nx37718z1 : std_logic;
SIGNAL \inc_d_2__dup_217\ : std_logic;
SIGNAL \reg_q_2__dup_9~q\ : std_logic;
SIGNAL nx53292z1 : std_logic;
SIGNAL \inc_d_3__dup_219\ : std_logic;
SIGNAL \reg_q_3__dup_8~q\ : std_logic;
SIGNAL nx3330z1 : std_logic;
SIGNAL \inc_d_4__dup_221\ : std_logic;
SIGNAL \reg_q_4__dup_7~q\ : std_logic;
SIGNAL nx48146z1 : std_logic;
SIGNAL \inc_d_5__dup_223\ : std_logic;
SIGNAL \reg_q_5__dup_6~q\ : std_logic;
SIGNAL nx32572z1 : std_logic;
SIGNAL \inc_d_6__dup_225\ : std_logic;
SIGNAL \reg_q_6__dup_5~q\ : std_logic;
SIGNAL nx16998z1 : std_logic;
SIGNAL \inc_d_7__dup_227\ : std_logic;
SIGNAL \reg_q_7__dup_4~q\ : std_logic;
SIGNAL nx64112z1 : std_logic;
SIGNAL \inc_d_8__dup_229\ : std_logic;
SIGNAL \reg_q_8__dup_3~q\ : std_logic;
SIGNAL nx14150z1 : std_logic;
SIGNAL \inc_d_9__dup_231\ : std_logic;
SIGNAL \reg_q_9__dup_2~q\ : std_logic;
SIGNAL nx47781z1 : std_logic;
SIGNAL \inc_d_10__dup_233\ : std_logic;
SIGNAL \reg_q_10__dup_1~q\ : std_logic;
SIGNAL nx55568z1 : std_logic;
SIGNAL \inc_d_11__dup_235\ : std_logic;
SIGNAL \reg_q_11__dup_0~q\ : std_logic;
SIGNAL nx41095z4 : std_logic;
SIGNAL nx41095z3 : std_logic;
SIGNAL nx41095z2 : std_logic;
SIGNAL nx41095z1 : std_logic;
SIGNAL \U_2_reg_vga_hsync_n~q\ : std_logic;
SIGNAL \inc_d_0_\ : std_logic;
SIGNAL nx23040z1 : std_logic;
SIGNAL \inc_d_4_\ : std_logic;
SIGNAL \reg_q_4_~q\ : std_logic;
SIGNAL nx58827z1 : std_logic;
SIGNAL \inc_d_5_\ : std_logic;
SIGNAL \reg_q_5_~q\ : std_logic;
SIGNAL nx37857z1 : std_logic;
SIGNAL \inc_d_6_\ : std_logic;
SIGNAL \reg_q_6_~q\ : std_logic;
SIGNAL nx21526z1 : std_logic;
SIGNAL \inc_d_7_\ : std_logic;
SIGNAL \reg_q_7_~q\ : std_logic;
SIGNAL nx12862z1 : std_logic;
SIGNAL \inc_d_8_\ : std_logic;
SIGNAL \reg_q_8_~q\ : std_logic;
SIGNAL nx47250z1 : std_logic;
SIGNAL \inc_d_9_\ : std_logic;
SIGNAL \reg_q_9_~q\ : std_logic;
SIGNAL nx40133z1 : std_logic;
SIGNAL \inc_d_10_\ : std_logic;
SIGNAL \reg_q_10_~q\ : std_logic;
SIGNAL nx55707z1 : std_logic;
SIGNAL \inc_d_11_\ : std_logic;
SIGNAL \reg_q_11_~q\ : std_logic;
SIGNAL nx57253z4 : std_logic;
SIGNAL nx57253z3 : std_logic;
SIGNAL nx57253z6 : std_logic;
SIGNAL nx57253z5 : std_logic;
SIGNAL nx57253z2 : std_logic;
SIGNAL \reg_q_0_~q\ : std_logic;
SIGNAL nx27063z1 : std_logic;
SIGNAL \inc_d_1_\ : std_logic;
SIGNAL \reg_q_1_~q\ : std_logic;
SIGNAL nx39256z1 : std_logic;
SIGNAL \inc_d_2_\ : std_logic;
SIGNAL \reg_q_2_~q\ : std_logic;
SIGNAL nx57428z1 : std_logic;
SIGNAL \inc_d_3_\ : std_logic;
SIGNAL \reg_q_3_~q\ : std_logic;
SIGNAL nx29450z67 : std_logic;
SIGNAL nx30502z1 : std_logic;
SIGNAL nx18703z1 : std_logic;
SIGNAL nx49851z1 : std_logic;
SIGNAL nx50073z1 : std_logic;
SIGNAL nx868z1 : std_logic;
SIGNAL nx37671z3 : std_logic;
SIGNAL nx37671z4 : std_logic;
SIGNAL nx37671z5 : std_logic;
SIGNAL nx37671z6 : std_logic;
SIGNAL \U_5_rtlc2_1678_inc_23|nx53431z2\ : std_logic;
SIGNAL \U_5_rtlc2_1678_inc_23|nx28436z2\ : std_logic;
SIGNAL \U_5_rtlc2_1678_inc_23|nx62824z2\ : std_logic;
SIGNAL nx30280z1 : std_logic;
SIGNAL nx37671z2 : std_logic;
SIGNAL \U_5_rtlc2_1678_inc_23|nx51917z2\ : std_logic;
SIGNAL nx45854z1 : std_logic;
SIGNAL nx37671z1 : std_logic;
SIGNAL \U_5_rtlc2_1678_inc_23|nx1955z3\ : std_logic;
SIGNAL nx29450z65 : std_logic;
SIGNAL nx29450z66 : std_logic;
SIGNAL nx29450z62 : std_logic;
SIGNAL nx29450z57 : std_logic;
SIGNAL nx29450z56 : std_logic;
SIGNAL nx29450z68 : std_logic;
SIGNAL nx29450z54 : std_logic;
SIGNAL nx29450z77 : std_logic;
SIGNAL nx29450z75 : std_logic;
SIGNAL nx29450z74 : std_logic;
SIGNAL nx29450z73 : std_logic;
SIGNAL nx29450z72 : std_logic;
SIGNAL nx29450z71 : std_logic;
SIGNAL nx29450z79 : std_logic;
SIGNAL nx29450z78 : std_logic;
SIGNAL nx29450z70 : std_logic;
SIGNAL nx29450z53 : std_logic;
SIGNAL nx29450z83 : std_logic;
SIGNAL nx29450z82 : std_logic;
SIGNAL nx29450z81 : std_logic;
SIGNAL nx29450z84 : std_logic;
SIGNAL nx29450z80 : std_logic;
SIGNAL nx29450z4 : std_logic;
SIGNAL nx29450z9 : std_logic;
SIGNAL nx29450z11 : std_logic;
SIGNAL nx29450z10 : std_logic;
SIGNAL nx29450z8 : std_logic;
SIGNAL nx29450z7 : std_logic;
SIGNAL nx29450z6 : std_logic;
SIGNAL nx29450z13 : std_logic;
SIGNAL nx29450z14 : std_logic;
SIGNAL nx29450z12 : std_logic;
SIGNAL \a_4_\ : std_logic;
SIGNAL nx29450z5 : std_logic;
SIGNAL nx29450z3 : std_logic;
SIGNAL nx29450z52 : std_logic;
SIGNAL nx29450z117 : std_logic;
SIGNAL nx29450z109 : std_logic;
SIGNAL nx29450z115 : std_logic;
SIGNAL nx29450z116 : std_logic;
SIGNAL nx29450z114 : std_logic;
SIGNAL nx29450z113 : std_logic;
SIGNAL nx29450z112 : std_logic;
SIGNAL nx29450z111 : std_logic;
SIGNAL nx29450z110 : std_logic;
SIGNAL nx29450z108 : std_logic;
SIGNAL nx29450z107 : std_logic;
SIGNAL nx29450z106 : std_logic;
SIGNAL nx29450z105 : std_logic;
SIGNAL nx29450z104 : std_logic;
SIGNAL nx29450z103 : std_logic;
SIGNAL nx29450z102 : std_logic;
SIGNAL nx29450z118 : std_logic;
SIGNAL nx29450z96 : std_logic;
SIGNAL nx29450z95 : std_logic;
SIGNAL nx29450z94 : std_logic;
SIGNAL nx29450z93 : std_logic;
SIGNAL nx29450z92 : std_logic;
SIGNAL nx29450z91 : std_logic;
SIGNAL nx29450z90 : std_logic;
SIGNAL nx29450z89 : std_logic;
SIGNAL nx29450z88 : std_logic;
SIGNAL nx29450z87 : std_logic;
SIGNAL nx29450z17 : std_logic;
SIGNAL nx29450z18 : std_logic;
SIGNAL nx29450z16 : std_logic;
SIGNAL nx29450z24 : std_logic;
SIGNAL nx29450z23 : std_logic;
SIGNAL nx29450z20 : std_logic;
SIGNAL nx29450z22 : std_logic;
SIGNAL nx29450z21 : std_logic;
SIGNAL nx29450z19 : std_logic;
SIGNAL nx29450z15 : std_logic;
SIGNAL nx29450z25 : std_logic;
SIGNAL nx60324z1 : std_logic;
SIGNAL nx36360z1 : std_logic;
SIGNAL nx45507z1 : std_logic;
SIGNAL nx14359z1 : std_logic;
SIGNAL nx34846z1 : std_logic;
SIGNAL nx65078z1 : std_logic;
SIGNAL nx33930z1 : std_logic;
SIGNAL nx299z1 : std_logic;
SIGNAL nx61930z2 : std_logic;
SIGNAL nx28299z2 : std_logic;
SIGNAL nx52811z2 : std_logic;
SIGNAL nx2849z2 : std_logic;
SIGNAL nx18423z2 : std_logic;
SIGNAL nx31539z2 : std_logic;
SIGNAL nx63444z2 : std_logic;
SIGNAL nx47870z2 : std_logic;
SIGNAL nx32296z2 : std_logic;
SIGNAL nx48814z1 : std_logic;
SIGNAL nx64388z1 : std_logic;
SIGNAL nx64258z1 : std_logic;
SIGNAL nx29450z97 : std_logic;
SIGNAL nx29450z101 : std_logic;
SIGNAL nx29450z100 : std_logic;
SIGNAL nx29450z99 : std_logic;
SIGNAL nx29450z98 : std_logic;
SIGNAL nx29450z86 : std_logic;
SIGNAL nx29450z51 : std_logic;
SIGNAL nx29450z2 : std_logic;
SIGNAL nx29450z30 : std_logic;
SIGNAL nx29450z29 : std_logic;
SIGNAL nx29450z28 : std_logic;
SIGNAL nx29450z41 : std_logic;
SIGNAL nx29450z47 : std_logic;
SIGNAL nx29450z43 : std_logic;
SIGNAL nx29450z44 : std_logic;
SIGNAL nx29450z45 : std_logic;
SIGNAL nx29450z33 : std_logic;
SIGNAL nx29450z46 : std_logic;
SIGNAL nx29450z42 : std_logic;
SIGNAL nx29450z37 : std_logic;
SIGNAL nx29450z36 : std_logic;
SIGNAL nx29450z40 : std_logic;
SIGNAL nx29450z39 : std_logic;
SIGNAL nx29450z38 : std_logic;
SIGNAL nx29450z35 : std_logic;
SIGNAL nx29450z34 : std_logic;
SIGNAL nx29450z32 : std_logic;
SIGNAL nx29450z50 : std_logic;
SIGNAL nx29450z49 : std_logic;
SIGNAL nx58891z1 : std_logic;
SIGNAL nx37793z1 : std_logic;
SIGNAL nx21462z1 : std_logic;
SIGNAL nx12926z1 : std_logic;
SIGNAL nx36279z1 : std_logic;
SIGNAL nx1891z1 : std_logic;
SIGNAL nx32497z1 : std_logic;
SIGNAL nx64402z1 : std_logic;
SIGNAL nx29021z2 : std_logic;
SIGNAL nx60926z2 : std_logic;
SIGNAL nx20184z2 : std_logic;
SIGNAL nx35758z2 : std_logic;
SIGNAL nx51332z2 : std_logic;
SIGNAL nx64166z2 : std_logic;
SIGNAL nx30535z2 : std_logic;
SIGNAL nx14961z2 : std_logic;
SIGNAL nx613z2 : std_logic;
SIGNAL nx16187z1 : std_logic;
SIGNAL nx31761z1 : std_logic;
SIGNAL nx37859z1 : std_logic;
SIGNAL nx29450z48 : std_logic;
SIGNAL nx29450z31 : std_logic;
SIGNAL nx29450z27 : std_logic;
SIGNAL nx29450z26 : std_logic;
SIGNAL nx29450z1 : std_logic;
SIGNAL \U_5_reg_vga_rgb_0_~q\ : std_logic;
SIGNAL \U_7_reg_vga_b_0_~q\ : std_logic;
SIGNAL nx55169z1 : std_logic;
SIGNAL nx55169z7 : std_logic;
SIGNAL nx55169z6 : std_logic;
SIGNAL nx55169z5 : std_logic;
SIGNAL nx55169z4 : std_logic;
SIGNAL nx55169z3 : std_logic;
SIGNAL nx55169z2 : std_logic;
SIGNAL \U_4_lat_vblank~combout\ : std_logic;
SIGNAL \U_2_reg_hblank~0_combout\ : std_logic;
SIGNAL \U_2_reg_hblank~q\ : std_logic;
SIGNAL nx48927z1 : std_logic;
SIGNAL \U_1_reg_vga_blank_n~q\ : std_logic;
SIGNAL nx21474z3 : std_logic;
SIGNAL nx21474z2 : std_logic;
SIGNAL nx21474z1 : std_logic;
SIGNAL \U_5_reg_vga_rgb_8_~q\ : std_logic;
SIGNAL \U_7_reg_vga_g_0_~feeder_combout\ : std_logic;
SIGNAL \U_7_reg_vga_g_0_~q\ : std_logic;
SIGNAL nx22449z3 : std_logic;
SIGNAL nx22449z2 : std_logic;
SIGNAL nx22449z1 : std_logic;
SIGNAL \U_5_reg_vga_rgb_16_~q\ : std_logic;
SIGNAL \U_7_reg_vga_r_0_~feeder_combout\ : std_logic;
SIGNAL \U_7_reg_vga_r_0_~q\ : std_logic;
SIGNAL nx7884z2 : std_logic;
SIGNAL nx7884z3 : std_logic;
SIGNAL nx7884z1 : std_logic;
SIGNAL nx7884z6 : std_logic;
SIGNAL nx7884z5 : std_logic;
SIGNAL nx7884z4 : std_logic;
SIGNAL \U_4_lat_vga_vsync_n~combout\ : std_logic;
SIGNAL U_5_rtlc2n4610 : std_logic_vector(9 DOWNTO 1);
SIGNAL average_volume_right_int : std_logic_vector(9 DOWNTO 0);
SIGNAL U_5_rtlc2n4643 : std_logic_vector(9 DOWNTO 1);
SIGNAL average_volume_left_int : std_logic_vector(9 DOWNTO 0);
SIGNAL \U_5_rtlc2_1678_inc_23|d\ : std_logic_vector(5 DOWNTO 0);
SIGNAL U_5_rtlc2n4798 : std_logic_vector(4 DOWNTO 1);
SIGNAL \ALT_INV_U_2_reg_vga_hsync_n~q\ : std_logic;
SIGNAL ALT_INV_clk65M_int : std_logic;

COMPONENT hard_block
    PORT (
	devoe : IN std_logic;
	devclrn : IN std_logic;
	devpor : IN std_logic);
END COMPONENT;

BEGIN

ww_average_volume_left <= average_volume_left;
ww_average_volume_right <= average_volume_right;
ww_clk65M <= clk65M;
ww_reset_n <= reset_n;
vga_b <= ww_vga_b;
vga_blank_n <= ww_vga_blank_n;
vga_clk <= ww_vga_clk;
vga_g <= ww_vga_g;
vga_hsync_n <= ww_vga_hsync_n;
vga_r <= ww_vga_r;
vga_sync <= ww_vga_sync;
vga_vsync_n <= ww_vga_vsync_n;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\reset_n_int~clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & reset_n_int);

\clk65M_int~clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & clk65M_int);
\ALT_INV_U_2_reg_vga_hsync_n~q\ <= NOT \U_2_reg_vga_hsync_n~q\;
ALT_INV_clk65M_int <= NOT clk65M_int;
auto_generated_inst : hard_block
PORT MAP (
	devoe => ww_devoe,
	devclrn => ww_devclrn,
	devpor => ww_devpor);

-- Location: IOOBUF_X96_Y73_N16
\vga_b_obuf_7_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_7_reg_vga_b_0_~q\,
	devoe => ww_devoe,
	o => \vga_b_obuf_7_~o\);

-- Location: IOOBUF_X111_Y73_N9
\vga_b_obuf_6_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_7_reg_vga_b_0_~q\,
	devoe => ww_devoe,
	o => \vga_b_obuf_6_~o\);

-- Location: IOOBUF_X94_Y73_N9
\vga_b_obuf_5_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_7_reg_vga_b_0_~q\,
	devoe => ww_devoe,
	o => \vga_b_obuf_5_~o\);

-- Location: IOOBUF_X115_Y57_N16
\vga_b_obuf_4_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_7_reg_vga_b_0_~q\,
	devoe => ww_devoe,
	o => \vga_b_obuf_4_~o\);

-- Location: IOOBUF_X91_Y73_N16
\vga_b_obuf_3_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_7_reg_vga_b_0_~q\,
	devoe => ww_devoe,
	o => \vga_b_obuf_3_~o\);

-- Location: IOOBUF_X115_Y66_N23
\vga_b_obuf_2_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_7_reg_vga_b_0_~q\,
	devoe => ww_devoe,
	o => \vga_b_obuf_2_~o\);

-- Location: IOOBUF_X89_Y73_N9
\vga_b_obuf_1_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_7_reg_vga_b_0_~q\,
	devoe => ww_devoe,
	o => \vga_b_obuf_1_~o\);

-- Location: IOOBUF_X115_Y69_N2
\vga_b_obuf_0_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_7_reg_vga_b_0_~q\,
	devoe => ww_devoe,
	o => \vga_b_obuf_0_~o\);

-- Location: IOOBUF_X115_Y45_N16
vga_blank_n_obuf : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_1_reg_vga_blank_n~q\,
	devoe => ww_devoe,
	o => \vga_blank_n_obuf~o\);

-- Location: IOOBUF_X0_Y35_N16
vga_clk_obuf : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => ALT_INV_clk65M_int,
	devoe => ww_devoe,
	o => \vga_clk_obuf~o\);

-- Location: IOOBUF_X98_Y73_N23
\vga_g_obuf_7_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_7_reg_vga_g_0_~q\,
	devoe => ww_devoe,
	o => \vga_g_obuf_7_~o\);

-- Location: IOOBUF_X115_Y63_N2
\vga_g_obuf_6_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_7_reg_vga_g_0_~q\,
	devoe => ww_devoe,
	o => \vga_g_obuf_6_~o\);

-- Location: IOOBUF_X115_Y54_N16
\vga_g_obuf_5_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_7_reg_vga_g_0_~q\,
	devoe => ww_devoe,
	o => \vga_g_obuf_5_~o\);

-- Location: IOOBUF_X102_Y73_N9
\vga_g_obuf_4_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_7_reg_vga_g_0_~q\,
	devoe => ww_devoe,
	o => \vga_g_obuf_4_~o\);

-- Location: IOOBUF_X98_Y73_N16
\vga_g_obuf_3_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_7_reg_vga_g_0_~q\,
	devoe => ww_devoe,
	o => \vga_g_obuf_3_~o\);

-- Location: IOOBUF_X113_Y73_N9
\vga_g_obuf_2_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_7_reg_vga_g_0_~q\,
	devoe => ww_devoe,
	o => \vga_g_obuf_2_~o\);

-- Location: IOOBUF_X115_Y67_N16
\vga_g_obuf_1_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_7_reg_vga_g_0_~q\,
	devoe => ww_devoe,
	o => \vga_g_obuf_1_~o\);

-- Location: IOOBUF_X107_Y73_N2
\vga_g_obuf_0_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_7_reg_vga_g_0_~q\,
	devoe => ww_devoe,
	o => \vga_g_obuf_0_~o\);

-- Location: IOOBUF_X85_Y73_N2
vga_hsync_n_obuf : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALT_INV_U_2_reg_vga_hsync_n~q\,
	devoe => ww_devoe,
	o => \vga_hsync_n_obuf~o\);

-- Location: IOOBUF_X115_Y58_N16
\vga_r_obuf_7_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_7_reg_vga_r_0_~q\,
	devoe => ww_devoe,
	o => \vga_r_obuf_7_~o\);

-- Location: IOOBUF_X115_Y60_N16
\vga_r_obuf_6_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_7_reg_vga_r_0_~q\,
	devoe => ww_devoe,
	o => \vga_r_obuf_6_~o\);

-- Location: IOOBUF_X115_Y62_N9
\vga_r_obuf_5_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_7_reg_vga_r_0_~q\,
	devoe => ww_devoe,
	o => \vga_r_obuf_5_~o\);

-- Location: IOOBUF_X115_Y62_N16
\vga_r_obuf_4_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_7_reg_vga_r_0_~q\,
	devoe => ww_devoe,
	o => \vga_r_obuf_4_~o\);

-- Location: IOOBUF_X115_Y57_N23
\vga_r_obuf_3_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_7_reg_vga_r_0_~q\,
	devoe => ww_devoe,
	o => \vga_r_obuf_3_~o\);

-- Location: IOOBUF_X115_Y58_N23
\vga_r_obuf_2_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_7_reg_vga_r_0_~q\,
	devoe => ww_devoe,
	o => \vga_r_obuf_2_~o\);

-- Location: IOOBUF_X115_Y59_N16
\vga_r_obuf_1_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_7_reg_vga_r_0_~q\,
	devoe => ww_devoe,
	o => \vga_r_obuf_1_~o\);

-- Location: IOOBUF_X115_Y62_N23
\vga_r_obuf_0_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_7_reg_vga_r_0_~q\,
	devoe => ww_devoe,
	o => \vga_r_obuf_0_~o\);

-- Location: IOOBUF_X54_Y73_N9
vga_sync_obuf : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \vga_sync_obuf~o\);

-- Location: IOOBUF_X115_Y50_N2
vga_vsync_n_obuf : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_4_lat_vga_vsync_n~combout\,
	devoe => ww_devoe,
	o => \vga_vsync_n_obuf~o\);

-- Location: IOIBUF_X0_Y36_N8
clk65M_ibuf : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_clk65M,
	o => clk65M_int);

-- Location: CLKCTRL_G2
\clk65M_int~clkctrl\ : cycloneive_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \clk65M_int~clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \clk65M_int~clkctrl_outclk\);

-- Location: LCCOMB_X88_Y45_N4
ix191_fadd : cycloneive_lcell_comb
-- Equation(s):
-- \inc_d_0__dup_213\ = \reg_q_0__dup_11~q\ $ (VCC)
-- nx43392z1 = CARRY(\reg_q_0__dup_11~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_0__dup_11~q\,
	datad => VCC,
	combout => \inc_d_0__dup_213\,
	cout => nx43392z1);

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

-- Location: LCCOMB_X89_Y45_N4
ix51781z49272 : cycloneive_lcell_comb
-- Equation(s):
-- nx51781z4 = (!\reg_q_11__dup_0~q\ & (!\reg_q_9__dup_2~q\ & (\reg_q_6__dup_5~q\ & \reg_q_10__dup_1~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_11__dup_0~q\,
	datab => \reg_q_9__dup_2~q\,
	datac => \reg_q_6__dup_5~q\,
	datad => \reg_q_10__dup_1~q\,
	combout => nx51781z4);

-- Location: LCCOMB_X88_Y45_N2
ix51781z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx51781z2 = (!\reg_q_4__dup_7~q\ & (!\reg_q_5__dup_6~q\ & (!\reg_q_2__dup_9~q\ & !\reg_q_3__dup_8~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_4__dup_7~q\,
	datab => \reg_q_5__dup_6~q\,
	datac => \reg_q_2__dup_9~q\,
	datad => \reg_q_3__dup_8~q\,
	combout => nx51781z2);

-- Location: LCCOMB_X88_Y45_N28
ix51781z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx51781z3 = (!\reg_q_0__dup_11~q\ & !\reg_q_1__dup_10~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \reg_q_0__dup_11~q\,
	datad => \reg_q_1__dup_10~q\,
	combout => nx51781z3);

-- Location: LCCOMB_X88_Y45_N0
ix51781z49273 : cycloneive_lcell_comb
-- Equation(s):
-- nx51781z5 = (!\reg_q_7__dup_4~q\ & \reg_q_8__dup_3~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_7__dup_4~q\,
	datad => \reg_q_8__dup_3~q\,
	combout => nx51781z5);

-- Location: LCCOMB_X88_Y45_N30
ix51781z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx51781z1 = (nx51781z4 & (nx51781z2 & (nx51781z3 & nx51781z5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx51781z4,
	datab => nx51781z2,
	datac => nx51781z3,
	datad => nx51781z5,
	combout => nx51781z1);

-- Location: FF_X88_Y45_N5
\reg_q_0__dup_11\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \inc_d_0__dup_213\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sclr => nx51781z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_q_0__dup_11~q\);

-- Location: LCCOMB_X88_Y45_N6
ix193_fadd : cycloneive_lcell_comb
-- Equation(s):
-- \inc_d_1__dup_215\ = (\reg_q_1__dup_10~q\ & (!nx43392z1)) # (!\reg_q_1__dup_10~q\ & ((nx43392z1) # (GND)))
-- nx37718z1 = CARRY((!nx43392z1) # (!\reg_q_1__dup_10~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_1__dup_10~q\,
	datad => VCC,
	cin => nx43392z1,
	combout => \inc_d_1__dup_215\,
	cout => nx37718z1);

-- Location: FF_X88_Y45_N7
\reg_q_1__dup_10\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \inc_d_1__dup_215\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sclr => nx51781z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_q_1__dup_10~q\);

-- Location: LCCOMB_X88_Y45_N8
ix195_fadd : cycloneive_lcell_comb
-- Equation(s):
-- \inc_d_2__dup_217\ = (\reg_q_2__dup_9~q\ & (nx37718z1 $ (GND))) # (!\reg_q_2__dup_9~q\ & (!nx37718z1 & VCC))
-- nx53292z1 = CARRY((\reg_q_2__dup_9~q\ & !nx37718z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_2__dup_9~q\,
	datad => VCC,
	cin => nx37718z1,
	combout => \inc_d_2__dup_217\,
	cout => nx53292z1);

-- Location: FF_X88_Y45_N9
\reg_q_2__dup_9\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \inc_d_2__dup_217\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sclr => nx51781z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_q_2__dup_9~q\);

-- Location: LCCOMB_X88_Y45_N10
ix197_fadd : cycloneive_lcell_comb
-- Equation(s):
-- \inc_d_3__dup_219\ = (\reg_q_3__dup_8~q\ & (!nx53292z1)) # (!\reg_q_3__dup_8~q\ & ((nx53292z1) # (GND)))
-- nx3330z1 = CARRY((!nx53292z1) # (!\reg_q_3__dup_8~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_3__dup_8~q\,
	datad => VCC,
	cin => nx53292z1,
	combout => \inc_d_3__dup_219\,
	cout => nx3330z1);

-- Location: FF_X88_Y45_N11
\reg_q_3__dup_8\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \inc_d_3__dup_219\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sclr => nx51781z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_q_3__dup_8~q\);

-- Location: LCCOMB_X88_Y45_N12
ix199_fadd : cycloneive_lcell_comb
-- Equation(s):
-- \inc_d_4__dup_221\ = (\reg_q_4__dup_7~q\ & (nx3330z1 $ (GND))) # (!\reg_q_4__dup_7~q\ & (!nx3330z1 & VCC))
-- nx48146z1 = CARRY((\reg_q_4__dup_7~q\ & !nx3330z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_4__dup_7~q\,
	datad => VCC,
	cin => nx3330z1,
	combout => \inc_d_4__dup_221\,
	cout => nx48146z1);

-- Location: FF_X88_Y45_N13
\reg_q_4__dup_7\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \inc_d_4__dup_221\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sclr => nx51781z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_q_4__dup_7~q\);

-- Location: LCCOMB_X88_Y45_N14
ix201_fadd : cycloneive_lcell_comb
-- Equation(s):
-- \inc_d_5__dup_223\ = (\reg_q_5__dup_6~q\ & (!nx48146z1)) # (!\reg_q_5__dup_6~q\ & ((nx48146z1) # (GND)))
-- nx32572z1 = CARRY((!nx48146z1) # (!\reg_q_5__dup_6~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_5__dup_6~q\,
	datad => VCC,
	cin => nx48146z1,
	combout => \inc_d_5__dup_223\,
	cout => nx32572z1);

-- Location: FF_X88_Y45_N15
\reg_q_5__dup_6\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \inc_d_5__dup_223\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sclr => nx51781z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_q_5__dup_6~q\);

-- Location: LCCOMB_X88_Y45_N16
ix203_fadd : cycloneive_lcell_comb
-- Equation(s):
-- \inc_d_6__dup_225\ = (\reg_q_6__dup_5~q\ & (nx32572z1 $ (GND))) # (!\reg_q_6__dup_5~q\ & (!nx32572z1 & VCC))
-- nx16998z1 = CARRY((\reg_q_6__dup_5~q\ & !nx32572z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_6__dup_5~q\,
	datad => VCC,
	cin => nx32572z1,
	combout => \inc_d_6__dup_225\,
	cout => nx16998z1);

-- Location: FF_X88_Y45_N17
\reg_q_6__dup_5\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \inc_d_6__dup_225\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sclr => nx51781z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_q_6__dup_5~q\);

-- Location: LCCOMB_X88_Y45_N18
ix205_fadd : cycloneive_lcell_comb
-- Equation(s):
-- \inc_d_7__dup_227\ = (\reg_q_7__dup_4~q\ & (!nx16998z1)) # (!\reg_q_7__dup_4~q\ & ((nx16998z1) # (GND)))
-- nx64112z1 = CARRY((!nx16998z1) # (!\reg_q_7__dup_4~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_7__dup_4~q\,
	datad => VCC,
	cin => nx16998z1,
	combout => \inc_d_7__dup_227\,
	cout => nx64112z1);

-- Location: FF_X88_Y45_N19
\reg_q_7__dup_4\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \inc_d_7__dup_227\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sclr => nx51781z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_q_7__dup_4~q\);

-- Location: LCCOMB_X88_Y45_N20
ix207_fadd : cycloneive_lcell_comb
-- Equation(s):
-- \inc_d_8__dup_229\ = (\reg_q_8__dup_3~q\ & (nx64112z1 $ (GND))) # (!\reg_q_8__dup_3~q\ & (!nx64112z1 & VCC))
-- nx14150z1 = CARRY((\reg_q_8__dup_3~q\ & !nx64112z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_8__dup_3~q\,
	datad => VCC,
	cin => nx64112z1,
	combout => \inc_d_8__dup_229\,
	cout => nx14150z1);

-- Location: FF_X88_Y45_N21
\reg_q_8__dup_3\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \inc_d_8__dup_229\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sclr => nx51781z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_q_8__dup_3~q\);

-- Location: LCCOMB_X88_Y45_N22
ix209_fadd : cycloneive_lcell_comb
-- Equation(s):
-- \inc_d_9__dup_231\ = (\reg_q_9__dup_2~q\ & (!nx14150z1)) # (!\reg_q_9__dup_2~q\ & ((nx14150z1) # (GND)))
-- nx47781z1 = CARRY((!nx14150z1) # (!\reg_q_9__dup_2~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_9__dup_2~q\,
	datad => VCC,
	cin => nx14150z1,
	combout => \inc_d_9__dup_231\,
	cout => nx47781z1);

-- Location: FF_X88_Y45_N23
\reg_q_9__dup_2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \inc_d_9__dup_231\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sclr => nx51781z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_q_9__dup_2~q\);

-- Location: LCCOMB_X88_Y45_N24
ix211_fadd : cycloneive_lcell_comb
-- Equation(s):
-- \inc_d_10__dup_233\ = (\reg_q_10__dup_1~q\ & (nx47781z1 $ (GND))) # (!\reg_q_10__dup_1~q\ & (!nx47781z1 & VCC))
-- nx55568z1 = CARRY((\reg_q_10__dup_1~q\ & !nx47781z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_10__dup_1~q\,
	datad => VCC,
	cin => nx47781z1,
	combout => \inc_d_10__dup_233\,
	cout => nx55568z1);

-- Location: FF_X88_Y45_N25
\reg_q_10__dup_1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \inc_d_10__dup_233\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sclr => nx51781z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_q_10__dup_1~q\);

-- Location: LCCOMB_X88_Y45_N26
ix212_fadd : cycloneive_lcell_comb
-- Equation(s):
-- \inc_d_11__dup_235\ = \reg_q_11__dup_0~q\ $ (nx55568z1)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_11__dup_0~q\,
	cin => nx55568z1,
	combout => \inc_d_11__dup_235\);

-- Location: FF_X88_Y45_N27
\reg_q_11__dup_0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \inc_d_11__dup_235\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sclr => nx51781z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_q_11__dup_0~q\);

-- Location: LCCOMB_X88_Y46_N12
ix41095z49272 : cycloneive_lcell_comb
-- Equation(s):
-- nx41095z4 = (\reg_q_8__dup_3~q\) # (\reg_q_9__dup_2~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_8__dup_3~q\,
	datac => \reg_q_9__dup_2~q\,
	combout => nx41095z4);

-- Location: LCCOMB_X88_Y46_N24
ix41095z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx41095z3 = (!\reg_q_6__dup_5~q\ & !\reg_q_5__dup_6~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001100000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_6__dup_5~q\,
	datac => \reg_q_5__dup_6~q\,
	combout => nx41095z3);

-- Location: LCCOMB_X88_Y46_N18
ix41095z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx41095z2 = (\reg_q_7__dup_4~q\ & (((!nx41095z3)))) # (!\reg_q_7__dup_4~q\ & (nx41095z3 & ((!\reg_q_3__dup_8~q\) # (!\reg_q_4__dup_7~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_4__dup_7~q\,
	datab => \reg_q_7__dup_4~q\,
	datac => \reg_q_3__dup_8~q\,
	datad => nx41095z3,
	combout => nx41095z2);

-- Location: LCCOMB_X87_Y46_N0
ix41095z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx41095z1 = (!\reg_q_11__dup_0~q\ & (\reg_q_10__dup_1~q\ & (!nx41095z4 & !nx41095z2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_11__dup_0~q\,
	datab => \reg_q_10__dup_1~q\,
	datac => nx41095z4,
	datad => nx41095z2,
	combout => nx41095z1);

-- Location: FF_X87_Y46_N1
U_2_reg_vga_hsync_n : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => nx41095z1,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_2_reg_vga_hsync_n~q\);

-- Location: LCCOMB_X87_Y46_N4
ix2_fadd : cycloneive_lcell_comb
-- Equation(s):
-- \inc_d_0_\ = \reg_q_0_~q\ $ (VCC)
-- nx27063z1 = CARRY(\reg_q_0_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_0_~q\,
	datad => VCC,
	combout => \inc_d_0_\,
	cout => nx27063z1);

-- Location: LCCOMB_X87_Y46_N10
ix14_fadd : cycloneive_lcell_comb
-- Equation(s):
-- \inc_d_3_\ = (\reg_q_3_~q\ & (!nx57428z1)) # (!\reg_q_3_~q\ & ((nx57428z1) # (GND)))
-- nx23040z1 = CARRY((!nx57428z1) # (!\reg_q_3_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_3_~q\,
	datad => VCC,
	cin => nx57428z1,
	combout => \inc_d_3_\,
	cout => nx23040z1);

-- Location: LCCOMB_X87_Y46_N12
ix18_fadd : cycloneive_lcell_comb
-- Equation(s):
-- \inc_d_4_\ = (\reg_q_4_~q\ & (nx23040z1 $ (GND))) # (!\reg_q_4_~q\ & (!nx23040z1 & VCC))
-- nx58827z1 = CARRY((\reg_q_4_~q\ & !nx23040z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_4_~q\,
	datad => VCC,
	cin => nx23040z1,
	combout => \inc_d_4_\,
	cout => nx58827z1);

-- Location: FF_X87_Y46_N13
\reg_q_4_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_U_2_reg_vga_hsync_n~q\,
	d => \inc_d_4_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sclr => nx57253z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_q_4_~q\);

-- Location: LCCOMB_X87_Y46_N14
ix22_fadd : cycloneive_lcell_comb
-- Equation(s):
-- \inc_d_5_\ = (\reg_q_5_~q\ & (!nx58827z1)) # (!\reg_q_5_~q\ & ((nx58827z1) # (GND)))
-- nx37857z1 = CARRY((!nx58827z1) # (!\reg_q_5_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_5_~q\,
	datad => VCC,
	cin => nx58827z1,
	combout => \inc_d_5_\,
	cout => nx37857z1);

-- Location: FF_X87_Y46_N15
\reg_q_5_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_U_2_reg_vga_hsync_n~q\,
	d => \inc_d_5_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sclr => nx57253z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_q_5_~q\);

-- Location: LCCOMB_X87_Y46_N16
ix26_fadd : cycloneive_lcell_comb
-- Equation(s):
-- \inc_d_6_\ = (\reg_q_6_~q\ & (nx37857z1 $ (GND))) # (!\reg_q_6_~q\ & (!nx37857z1 & VCC))
-- nx21526z1 = CARRY((\reg_q_6_~q\ & !nx37857z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_6_~q\,
	datad => VCC,
	cin => nx37857z1,
	combout => \inc_d_6_\,
	cout => nx21526z1);

-- Location: FF_X87_Y46_N17
\reg_q_6_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_U_2_reg_vga_hsync_n~q\,
	d => \inc_d_6_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sclr => nx57253z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_q_6_~q\);

-- Location: LCCOMB_X87_Y46_N18
ix30_fadd : cycloneive_lcell_comb
-- Equation(s):
-- \inc_d_7_\ = (\reg_q_7_~q\ & (!nx21526z1)) # (!\reg_q_7_~q\ & ((nx21526z1) # (GND)))
-- nx12862z1 = CARRY((!nx21526z1) # (!\reg_q_7_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_7_~q\,
	datad => VCC,
	cin => nx21526z1,
	combout => \inc_d_7_\,
	cout => nx12862z1);

-- Location: FF_X87_Y46_N19
\reg_q_7_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_U_2_reg_vga_hsync_n~q\,
	d => \inc_d_7_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sclr => nx57253z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_q_7_~q\);

-- Location: LCCOMB_X87_Y46_N20
ix34_fadd : cycloneive_lcell_comb
-- Equation(s):
-- \inc_d_8_\ = (\reg_q_8_~q\ & (nx12862z1 $ (GND))) # (!\reg_q_8_~q\ & (!nx12862z1 & VCC))
-- nx47250z1 = CARRY((\reg_q_8_~q\ & !nx12862z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_8_~q\,
	datad => VCC,
	cin => nx12862z1,
	combout => \inc_d_8_\,
	cout => nx47250z1);

-- Location: FF_X86_Y46_N31
\reg_q_8_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_U_2_reg_vga_hsync_n~q\,
	asdata => \inc_d_8_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sclr => nx57253z2,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_q_8_~q\);

-- Location: LCCOMB_X87_Y46_N22
ix38_fadd : cycloneive_lcell_comb
-- Equation(s):
-- \inc_d_9_\ = (\reg_q_9_~q\ & (!nx47250z1)) # (!\reg_q_9_~q\ & ((nx47250z1) # (GND)))
-- nx40133z1 = CARRY((!nx47250z1) # (!\reg_q_9_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_9_~q\,
	datad => VCC,
	cin => nx47250z1,
	combout => \inc_d_9_\,
	cout => nx40133z1);

-- Location: FF_X87_Y46_N23
\reg_q_9_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_U_2_reg_vga_hsync_n~q\,
	d => \inc_d_9_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sclr => nx57253z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_q_9_~q\);

-- Location: LCCOMB_X87_Y46_N24
ix53_fadd : cycloneive_lcell_comb
-- Equation(s):
-- \inc_d_10_\ = (\reg_q_10_~q\ & (nx40133z1 $ (GND))) # (!\reg_q_10_~q\ & (!nx40133z1 & VCC))
-- nx55707z1 = CARRY((\reg_q_10_~q\ & !nx40133z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_10_~q\,
	datad => VCC,
	cin => nx40133z1,
	combout => \inc_d_10_\,
	cout => nx55707z1);

-- Location: FF_X87_Y46_N25
\reg_q_10_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_U_2_reg_vga_hsync_n~q\,
	d => \inc_d_10_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sclr => nx57253z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_q_10_~q\);

-- Location: LCCOMB_X87_Y46_N26
ix55_fadd : cycloneive_lcell_comb
-- Equation(s):
-- \inc_d_11_\ = \reg_q_11_~q\ $ (nx55707z1)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_11_~q\,
	cin => nx55707z1,
	combout => \inc_d_11_\);

-- Location: FF_X87_Y46_N27
\reg_q_11_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_U_2_reg_vga_hsync_n~q\,
	d => \inc_d_11_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sclr => nx57253z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_q_11_~q\);

-- Location: LCCOMB_X86_Y46_N10
ix57253z49272 : cycloneive_lcell_comb
-- Equation(s):
-- nx57253z4 = (!\reg_q_10_~q\ & !\reg_q_11_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \reg_q_10_~q\,
	datad => \reg_q_11_~q\,
	combout => nx57253z4);

-- Location: LCCOMB_X89_Y46_N20
ix57253z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx57253z3 = (\reg_q_0_~q\ & (!\reg_q_1_~q\ & (\reg_q_8_~q\ & \reg_q_9_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_0_~q\,
	datab => \reg_q_1_~q\,
	datac => \reg_q_8_~q\,
	datad => \reg_q_9_~q\,
	combout => nx57253z3);

-- Location: LCCOMB_X86_Y46_N26
ix57253z49274 : cycloneive_lcell_comb
-- Equation(s):
-- nx57253z6 = (!\reg_q_7_~q\ & !\reg_q_6_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_7_~q\,
	datad => \reg_q_6_~q\,
	combout => nx57253z6);

-- Location: LCCOMB_X90_Y46_N0
ix57253z49273 : cycloneive_lcell_comb
-- Equation(s):
-- nx57253z5 = (!\reg_q_4_~q\ & (!\reg_q_3_~q\ & (\reg_q_5_~q\ & \reg_q_2_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_4_~q\,
	datab => \reg_q_3_~q\,
	datac => \reg_q_5_~q\,
	datad => \reg_q_2_~q\,
	combout => nx57253z5);

-- Location: LCCOMB_X89_Y46_N22
ix57253z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx57253z2 = (nx57253z4 & (nx57253z3 & (nx57253z6 & nx57253z5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx57253z4,
	datab => nx57253z3,
	datac => nx57253z6,
	datad => nx57253z5,
	combout => nx57253z2);

-- Location: FF_X87_Y46_N5
\reg_q_0_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_U_2_reg_vga_hsync_n~q\,
	d => \inc_d_0_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sclr => nx57253z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_q_0_~q\);

-- Location: LCCOMB_X87_Y46_N6
ix6_fadd : cycloneive_lcell_comb
-- Equation(s):
-- \inc_d_1_\ = (\reg_q_1_~q\ & (!nx27063z1)) # (!\reg_q_1_~q\ & ((nx27063z1) # (GND)))
-- nx39256z1 = CARRY((!nx27063z1) # (!\reg_q_1_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_1_~q\,
	datad => VCC,
	cin => nx27063z1,
	combout => \inc_d_1_\,
	cout => nx39256z1);

-- Location: FF_X87_Y46_N7
\reg_q_1_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_U_2_reg_vga_hsync_n~q\,
	d => \inc_d_1_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sclr => nx57253z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_q_1_~q\);

-- Location: LCCOMB_X87_Y46_N8
ix10_fadd : cycloneive_lcell_comb
-- Equation(s):
-- \inc_d_2_\ = (\reg_q_2_~q\ & (nx39256z1 $ (GND))) # (!\reg_q_2_~q\ & (!nx39256z1 & VCC))
-- nx57428z1 = CARRY((\reg_q_2_~q\ & !nx39256z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_2_~q\,
	datad => VCC,
	cin => nx39256z1,
	combout => \inc_d_2_\,
	cout => nx57428z1);

-- Location: FF_X87_Y46_N9
\reg_q_2_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_U_2_reg_vga_hsync_n~q\,
	d => \inc_d_2_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sclr => nx57253z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_q_2_~q\);

-- Location: FF_X87_Y46_N11
\reg_q_3_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_U_2_reg_vga_hsync_n~q\,
	d => \inc_d_3_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sclr => nx57253z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_q_3_~q\);

-- Location: LCCOMB_X89_Y47_N26
ix29450z49329 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z67 = \reg_q_3_~q\ $ (((!\reg_q_2_~q\ & !\reg_q_1_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010100101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_3_~q\,
	datac => \reg_q_2_~q\,
	datad => \reg_q_1_~q\,
	combout => nx29450z67);

-- Location: LCCOMB_X87_Y45_N16
U_5_rtlc_275_sub_28_ix15_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx30502z1 = CARRY((\reg_q_1__dup_10~q\) # (\reg_q_2__dup_9~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_1__dup_10~q\,
	datab => \reg_q_2__dup_9~q\,
	datad => VCC,
	cout => nx30502z1);

-- Location: LCCOMB_X87_Y45_N18
U_5_rtlc_275_sub_28_ix17_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx18703z1 = CARRY((!\reg_q_3__dup_8~q\ & !nx30502z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_3__dup_8~q\,
	datad => VCC,
	cin => nx30502z1,
	cout => nx18703z1);

-- Location: LCCOMB_X87_Y45_N20
U_5_rtlc_275_sub_28_ix21_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx37671z6 = (\reg_q_4__dup_7~q\ & (nx18703z1 $ (GND))) # (!\reg_q_4__dup_7~q\ & (!nx18703z1 & VCC))
-- nx49851z1 = CARRY((\reg_q_4__dup_7~q\ & !nx18703z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_4__dup_7~q\,
	datad => VCC,
	cin => nx18703z1,
	combout => nx37671z6,
	cout => nx49851z1);

-- Location: LCCOMB_X87_Y45_N22
U_5_rtlc_275_sub_28_ix25_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx37671z5 = (\reg_q_5__dup_6~q\ & (!nx49851z1)) # (!\reg_q_5__dup_6~q\ & ((nx49851z1) # (GND)))
-- nx50073z1 = CARRY((!nx49851z1) # (!\reg_q_5__dup_6~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_5__dup_6~q\,
	datad => VCC,
	cin => nx49851z1,
	combout => nx37671z5,
	cout => nx50073z1);

-- Location: LCCOMB_X87_Y45_N24
U_5_rtlc_275_sub_28_ix29_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx37671z4 = (\reg_q_6__dup_5~q\ & ((GND) # (!nx50073z1))) # (!\reg_q_6__dup_5~q\ & (nx50073z1 $ (GND)))
-- nx868z1 = CARRY((\reg_q_6__dup_5~q\) # (!nx50073z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_6__dup_5~q\,
	datad => VCC,
	cin => nx50073z1,
	combout => nx37671z4,
	cout => nx868z1);

-- Location: LCCOMB_X87_Y45_N26
U_5_rtlc_275_sub_28_ix33_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx37671z3 = (\reg_q_7__dup_4~q\ & (nx868z1 & VCC)) # (!\reg_q_7__dup_4~q\ & (!nx868z1))
-- nx30280z1 = CARRY((!\reg_q_7__dup_4~q\ & !nx868z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_7__dup_4~q\,
	datad => VCC,
	cin => nx868z1,
	combout => nx37671z3,
	cout => nx30280z1);

-- Location: LCCOMB_X87_Y44_N0
\U_5_rtlc2_1678_inc_23|ix24_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_rtlc2_1678_inc_23|d\(0) = nx37671z6 $ (VCC)
-- \U_5_rtlc2_1678_inc_23|nx53431z2\ = CARRY(nx37671z6)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx37671z6,
	datad => VCC,
	combout => \U_5_rtlc2_1678_inc_23|d\(0),
	cout => \U_5_rtlc2_1678_inc_23|nx53431z2\);

-- Location: LCCOMB_X87_Y44_N2
\U_5_rtlc2_1678_inc_23|ix28_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_rtlc2_1678_inc_23|d\(1) = (nx37671z5 & (!\U_5_rtlc2_1678_inc_23|nx53431z2\)) # (!nx37671z5 & ((\U_5_rtlc2_1678_inc_23|nx53431z2\) # (GND)))
-- \U_5_rtlc2_1678_inc_23|nx28436z2\ = CARRY((!\U_5_rtlc2_1678_inc_23|nx53431z2\) # (!nx37671z5))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx37671z5,
	datad => VCC,
	cin => \U_5_rtlc2_1678_inc_23|nx53431z2\,
	combout => \U_5_rtlc2_1678_inc_23|d\(1),
	cout => \U_5_rtlc2_1678_inc_23|nx28436z2\);

-- Location: LCCOMB_X87_Y44_N4
\U_5_rtlc2_1678_inc_23|ix32_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_rtlc2_1678_inc_23|d\(2) = (nx37671z4 & (\U_5_rtlc2_1678_inc_23|nx28436z2\ $ (GND))) # (!nx37671z4 & (!\U_5_rtlc2_1678_inc_23|nx28436z2\ & VCC))
-- \U_5_rtlc2_1678_inc_23|nx62824z2\ = CARRY((nx37671z4 & !\U_5_rtlc2_1678_inc_23|nx28436z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx37671z4,
	datad => VCC,
	cin => \U_5_rtlc2_1678_inc_23|nx28436z2\,
	combout => \U_5_rtlc2_1678_inc_23|d\(2),
	cout => \U_5_rtlc2_1678_inc_23|nx62824z2\);

-- Location: LCCOMB_X87_Y44_N6
\U_5_rtlc2_1678_inc_23|ix36_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_rtlc2_1678_inc_23|d\(3) = (nx37671z3 & (!\U_5_rtlc2_1678_inc_23|nx62824z2\)) # (!nx37671z3 & ((\U_5_rtlc2_1678_inc_23|nx62824z2\) # (GND)))
-- \U_5_rtlc2_1678_inc_23|nx51917z2\ = CARRY((!\U_5_rtlc2_1678_inc_23|nx62824z2\) # (!nx37671z3))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx37671z3,
	datad => VCC,
	cin => \U_5_rtlc2_1678_inc_23|nx62824z2\,
	combout => \U_5_rtlc2_1678_inc_23|d\(3),
	cout => \U_5_rtlc2_1678_inc_23|nx51917z2\);

-- Location: LCCOMB_X87_Y45_N28
U_5_rtlc_275_sub_28_ix37_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx37671z2 = (\reg_q_8__dup_3~q\ & ((GND) # (!nx30280z1))) # (!\reg_q_8__dup_3~q\ & (nx30280z1 $ (GND)))
-- nx45854z1 = CARRY((\reg_q_8__dup_3~q\) # (!nx30280z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_8__dup_3~q\,
	datad => VCC,
	cin => nx30280z1,
	combout => nx37671z2,
	cout => nx45854z1);

-- Location: LCCOMB_X87_Y44_N8
\U_5_rtlc2_1678_inc_23|ix40_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_rtlc2_1678_inc_23|d\(4) = (nx37671z2 & (\U_5_rtlc2_1678_inc_23|nx51917z2\ $ (GND))) # (!nx37671z2 & (!\U_5_rtlc2_1678_inc_23|nx51917z2\ & VCC))
-- \U_5_rtlc2_1678_inc_23|nx1955z3\ = CARRY((nx37671z2 & !\U_5_rtlc2_1678_inc_23|nx51917z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx37671z2,
	datad => VCC,
	cin => \U_5_rtlc2_1678_inc_23|nx51917z2\,
	combout => \U_5_rtlc2_1678_inc_23|d\(4),
	cout => \U_5_rtlc2_1678_inc_23|nx1955z3\);

-- Location: LCCOMB_X87_Y45_N30
U_5_rtlc_275_sub_28_ix39_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx37671z1 = nx45854z1 $ (!\reg_q_9__dup_2~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => \reg_q_9__dup_2~q\,
	cin => nx45854z1,
	combout => nx37671z1);

-- Location: LCCOMB_X87_Y44_N10
\U_5_rtlc2_1678_inc_23|ix42_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_rtlc2_1678_inc_23|d\(5) = nx37671z1 $ (\U_5_rtlc2_1678_inc_23|nx1955z3\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx37671z1,
	cin => \U_5_rtlc2_1678_inc_23|nx1955z3\,
	combout => \U_5_rtlc2_1678_inc_23|d\(5));

-- Location: LCCOMB_X87_Y44_N26
ix29450z49327 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z65 = (!\U_5_rtlc2_1678_inc_23|d\(5) & (\U_5_rtlc2_1678_inc_23|d\(1) $ (((\U_5_rtlc2_1678_inc_23|d\(3) & \U_5_rtlc2_1678_inc_23|d\(4))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_5_rtlc2_1678_inc_23|d\(3),
	datab => \U_5_rtlc2_1678_inc_23|d\(1),
	datac => \U_5_rtlc2_1678_inc_23|d\(4),
	datad => \U_5_rtlc2_1678_inc_23|d\(5),
	combout => nx29450z65);

-- Location: LCCOMB_X87_Y44_N28
ix29450z49328 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z66 = (\U_5_rtlc2_1678_inc_23|d\(0) & !\U_5_rtlc2_1678_inc_23|d\(5))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_5_rtlc2_1678_inc_23|d\(0),
	datad => \U_5_rtlc2_1678_inc_23|d\(5),
	combout => nx29450z66);

-- Location: LCCOMB_X87_Y44_N22
ix29450z49326 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z62 = (!\U_5_rtlc2_1678_inc_23|d\(5) & (\U_5_rtlc2_1678_inc_23|d\(1) & ((!\U_5_rtlc2_1678_inc_23|d\(3)) # (!\U_5_rtlc2_1678_inc_23|d\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_5_rtlc2_1678_inc_23|d\(5),
	datab => \U_5_rtlc2_1678_inc_23|d\(0),
	datac => \U_5_rtlc2_1678_inc_23|d\(1),
	datad => \U_5_rtlc2_1678_inc_23|d\(3),
	combout => nx29450z62);

-- Location: LCCOMB_X87_Y44_N12
ix29450z49325 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z57 = (\U_5_rtlc2_1678_inc_23|d\(5) & (!\U_5_rtlc2_1678_inc_23|d\(0) & (!\U_5_rtlc2_1678_inc_23|d\(1) & !\U_5_rtlc2_1678_inc_23|d\(3)))) # (!\U_5_rtlc2_1678_inc_23|d\(5) & (((\U_5_rtlc2_1678_inc_23|d\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000001010010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_5_rtlc2_1678_inc_23|d\(5),
	datab => \U_5_rtlc2_1678_inc_23|d\(0),
	datac => \U_5_rtlc2_1678_inc_23|d\(1),
	datad => \U_5_rtlc2_1678_inc_23|d\(3),
	combout => nx29450z57);

-- Location: LCCOMB_X87_Y44_N24
ix29450z49324 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z56 = (!\U_5_rtlc2_1678_inc_23|d\(2) & ((\U_5_rtlc2_1678_inc_23|d\(4) & (nx29450z62)) # (!\U_5_rtlc2_1678_inc_23|d\(4) & ((nx29450z57)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101100001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx29450z62,
	datab => \U_5_rtlc2_1678_inc_23|d\(4),
	datac => \U_5_rtlc2_1678_inc_23|d\(2),
	datad => nx29450z57,
	combout => nx29450z56);

-- Location: LCCOMB_X88_Y44_N16
ix29450z49323 : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc2n4798(1) = nx29450z66 $ (((!nx29450z56 & ((!\U_5_rtlc2_1678_inc_23|d\(2)) # (!nx29450z65)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010010011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx29450z65,
	datab => nx29450z66,
	datac => \U_5_rtlc2_1678_inc_23|d\(2),
	datad => nx29450z56,
	combout => U_5_rtlc2n4798(1));

-- Location: LCCOMB_X89_Y47_N28
ix29450z49330 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z68 = \reg_q_2_~q\ $ (!\reg_q_1_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \reg_q_2_~q\,
	datad => \reg_q_1_~q\,
	combout => nx29450z68);

-- Location: LCCOMB_X88_Y44_N2
ix29450z49322 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z54 = (nx29450z66) # ((nx29450z67 & (U_5_rtlc2n4798(1) $ (!nx29450z68))) # (!nx29450z67 & ((!nx29450z68) # (!U_5_rtlc2n4798(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110010111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx29450z67,
	datab => U_5_rtlc2n4798(1),
	datac => nx29450z68,
	datad => nx29450z66,
	combout => nx29450z54);

-- Location: LCCOMB_X88_Y44_N10
ix29450z49339 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z77 = (nx29450z66) # ((nx29450z56) # ((nx29450z65 & \U_5_rtlc2_1678_inc_23|d\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx29450z65,
	datab => nx29450z66,
	datac => \U_5_rtlc2_1678_inc_23|d\(2),
	datad => nx29450z56,
	combout => nx29450z77);

-- Location: LCCOMB_X87_Y44_N18
ix29450z49337 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z75 = ((!\U_5_rtlc2_1678_inc_23|d\(2) & ((!\U_5_rtlc2_1678_inc_23|d\(0)) # (!\U_5_rtlc2_1678_inc_23|d\(1))))) # (!\U_5_rtlc2_1678_inc_23|d\(4))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011011100111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_5_rtlc2_1678_inc_23|d\(1),
	datab => \U_5_rtlc2_1678_inc_23|d\(4),
	datac => \U_5_rtlc2_1678_inc_23|d\(2),
	datad => \U_5_rtlc2_1678_inc_23|d\(0),
	combout => nx29450z75);

-- Location: LCCOMB_X88_Y44_N0
ix29450z49336 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z74 = (nx29450z75 & (\U_5_rtlc2_1678_inc_23|d\(3) & !\U_5_rtlc2_1678_inc_23|d\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx29450z75,
	datac => \U_5_rtlc2_1678_inc_23|d\(3),
	datad => \U_5_rtlc2_1678_inc_23|d\(5),
	combout => nx29450z74);

-- Location: LCCOMB_X87_Y44_N16
ix29450z49335 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z73 = (!\U_5_rtlc2_1678_inc_23|d\(1) & (!\U_5_rtlc2_1678_inc_23|d\(4) & (!\U_5_rtlc2_1678_inc_23|d\(2) & !\U_5_rtlc2_1678_inc_23|d\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_5_rtlc2_1678_inc_23|d\(1),
	datab => \U_5_rtlc2_1678_inc_23|d\(4),
	datac => \U_5_rtlc2_1678_inc_23|d\(2),
	datad => \U_5_rtlc2_1678_inc_23|d\(0),
	combout => nx29450z73);

-- Location: LCCOMB_X87_Y44_N30
ix29450z49334 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z72 = (\U_5_rtlc2_1678_inc_23|d\(2) & (((\U_5_rtlc2_1678_inc_23|d\(1)) # (!\U_5_rtlc2_1678_inc_23|d\(4))) # (!\U_5_rtlc2_1678_inc_23|d\(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000001110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_5_rtlc2_1678_inc_23|d\(3),
	datab => \U_5_rtlc2_1678_inc_23|d\(4),
	datac => \U_5_rtlc2_1678_inc_23|d\(2),
	datad => \U_5_rtlc2_1678_inc_23|d\(1),
	combout => nx29450z72);

-- Location: LCCOMB_X88_Y44_N14
ix29450z49333 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z71 = (\U_5_rtlc2_1678_inc_23|d\(5) & (nx29450z73 & ((!\U_5_rtlc2_1678_inc_23|d\(3))))) # (!\U_5_rtlc2_1678_inc_23|d\(5) & (((nx29450z72))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx29450z73,
	datab => nx29450z72,
	datac => \U_5_rtlc2_1678_inc_23|d\(3),
	datad => \U_5_rtlc2_1678_inc_23|d\(5),
	combout => nx29450z71);

-- Location: LCCOMB_X87_Y44_N20
ix29450z49341 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z79 = (\U_5_rtlc2_1678_inc_23|d\(4) & (!\U_5_rtlc2_1678_inc_23|d\(2) & ((!\U_5_rtlc2_1678_inc_23|d\(0)) # (!\U_5_rtlc2_1678_inc_23|d\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_5_rtlc2_1678_inc_23|d\(1),
	datab => \U_5_rtlc2_1678_inc_23|d\(4),
	datac => \U_5_rtlc2_1678_inc_23|d\(2),
	datad => \U_5_rtlc2_1678_inc_23|d\(0),
	combout => nx29450z79);

-- Location: LCCOMB_X87_Y44_N14
ix29450z49340 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z78 = (\U_5_rtlc2_1678_inc_23|d\(5)) # ((\U_5_rtlc2_1678_inc_23|d\(3) & (!nx29450z79)) # (!\U_5_rtlc2_1678_inc_23|d\(3) & ((!\U_5_rtlc2_1678_inc_23|d\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100100111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_5_rtlc2_1678_inc_23|d\(3),
	datab => nx29450z79,
	datac => \U_5_rtlc2_1678_inc_23|d\(4),
	datad => \U_5_rtlc2_1678_inc_23|d\(5),
	combout => nx29450z78);

-- Location: LCCOMB_X88_Y44_N4
ix29450z49338 : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc2n4798(4) = nx29450z78 $ ((((!nx29450z71) # (!nx29450z74)) # (!nx29450z77)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000001111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx29450z77,
	datab => nx29450z74,
	datac => nx29450z71,
	datad => nx29450z78,
	combout => U_5_rtlc2n4798(4));

-- Location: LCCOMB_X88_Y44_N12
ix29450z49332 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z70 = (nx29450z65 & ((\U_5_rtlc2_1678_inc_23|d\(2)) # ((\U_5_rtlc2_1678_inc_23|d\(0) & !\U_5_rtlc2_1678_inc_23|d\(5))))) # (!nx29450z65 & (((\U_5_rtlc2_1678_inc_23|d\(0) & !\U_5_rtlc2_1678_inc_23|d\(5)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100011111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx29450z65,
	datab => \U_5_rtlc2_1678_inc_23|d\(2),
	datac => \U_5_rtlc2_1678_inc_23|d\(0),
	datad => \U_5_rtlc2_1678_inc_23|d\(5),
	combout => nx29450z70);

-- Location: LCCOMB_X89_Y44_N24
ix29450z49331 : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc2n4798(3) = nx29450z74 $ (((nx29450z71 & ((nx29450z56) # (nx29450z70)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx29450z71,
	datab => nx29450z56,
	datac => nx29450z74,
	datad => nx29450z70,
	combout => U_5_rtlc2n4798(3));

-- Location: LCCOMB_X89_Y44_N26
ix29450z49321 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z53 = ((nx29450z54 & !U_5_rtlc2n4798(3))) # (!U_5_rtlc2n4798(4))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111110101111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx29450z54,
	datac => U_5_rtlc2n4798(4),
	datad => U_5_rtlc2n4798(3),
	combout => nx29450z53);

-- Location: LCCOMB_X88_Y44_N24
ix29450z49345 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z83 = (!U_5_rtlc2n4798(1) & ((nx29450z67 & (nx29450z68 & !nx29450z66)) # (!nx29450z67 & (!nx29450z68))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100100001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx29450z67,
	datab => U_5_rtlc2n4798(1),
	datac => nx29450z68,
	datad => nx29450z66,
	combout => nx29450z83);

-- Location: LCCOMB_X88_Y44_N22
ix29450z49344 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z82 = (U_5_rtlc2n4798(1)) # (nx29450z67 $ (((!nx29450z68 & nx29450z66))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110111101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx29450z67,
	datab => U_5_rtlc2n4798(1),
	datac => nx29450z68,
	datad => nx29450z66,
	combout => nx29450z82);

-- Location: LCCOMB_X88_Y44_N18
ix29450z49343 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z81 = (U_5_rtlc2n4798(4) & (nx29450z83 & ((U_5_rtlc2n4798(3))))) # (!U_5_rtlc2n4798(4) & (((nx29450z82))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => U_5_rtlc2n4798(4),
	datab => nx29450z83,
	datac => nx29450z82,
	datad => U_5_rtlc2n4798(3),
	combout => nx29450z81);

-- Location: LCCOMB_X88_Y44_N20
ix29450z49346 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z84 = (nx29450z67 & (U_5_rtlc2n4798(1) $ (((!nx29450z66) # (!nx29450z68))))) # (!nx29450z67 & (((nx29450z66) # (!nx29450z68)) # (!U_5_rtlc2n4798(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101011100110111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx29450z67,
	datab => U_5_rtlc2n4798(1),
	datac => nx29450z68,
	datad => nx29450z66,
	combout => nx29450z84);

-- Location: LCCOMB_X88_Y44_N6
ix29450z49342 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z80 = (nx29450z81) # ((!U_5_rtlc2n4798(3) & ((nx29450z84) # (!U_5_rtlc2n4798(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011111101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => U_5_rtlc2n4798(4),
	datab => nx29450z81,
	datac => nx29450z84,
	datad => U_5_rtlc2n4798(3),
	combout => nx29450z80);

-- Location: LCCOMB_X89_Y46_N10
ix29450z49272 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z4 = (!\reg_q_7_~q\ & (!\reg_q_8_~q\ & !\reg_q_9_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_7_~q\,
	datac => \reg_q_8_~q\,
	datad => \reg_q_9_~q\,
	combout => nx29450z4);

-- Location: LCCOMB_X88_Y46_N14
ix29450z49278 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z9 = (\reg_q_6__dup_5~q\) # ((\reg_q_8__dup_3~q\) # (\reg_q_7__dup_4~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_6__dup_5~q\,
	datac => \reg_q_8__dup_3~q\,
	datad => \reg_q_7__dup_4~q\,
	combout => nx29450z9);

-- Location: LCCOMB_X88_Y46_N8
ix29450z49280 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z11 = (!\reg_q_3__dup_8~q\ & !\reg_q_2__dup_9~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \reg_q_3__dup_8~q\,
	datad => \reg_q_2__dup_9~q\,
	combout => nx29450z11);

-- Location: LCCOMB_X88_Y46_N26
ix29450z49279 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z10 = (\reg_q_4__dup_7~q\ & (\reg_q_5__dup_6~q\ & ((\reg_q_1__dup_10~q\) # (!nx29450z11))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_4__dup_7~q\,
	datab => \reg_q_1__dup_10~q\,
	datac => \reg_q_5__dup_6~q\,
	datad => nx29450z11,
	combout => nx29450z10);

-- Location: LCCOMB_X89_Y46_N6
ix29450z49277 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z8 = (\reg_q_11__dup_0~q\) # (\reg_q_10__dup_1~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \reg_q_11__dup_0~q\,
	datad => \reg_q_10__dup_1~q\,
	combout => nx29450z8);

-- Location: LCCOMB_X89_Y46_N0
ix29450z49276 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z7 = (!nx29450z8 & (((!nx29450z9 & !nx29450z10)) # (!\reg_q_9__dup_2~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000110111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx29450z9,
	datab => \reg_q_9__dup_2~q\,
	datac => nx29450z10,
	datad => nx29450z8,
	combout => nx29450z7);

-- Location: LCCOMB_X87_Y46_N30
ix29450z49274 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z6 = (!\reg_q_3_~q\ & (!\reg_q_2_~q\ & !\reg_q_1_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_3_~q\,
	datac => \reg_q_2_~q\,
	datad => \reg_q_1_~q\,
	combout => nx29450z6);

-- Location: LCCOMB_X88_Y46_N20
ix29450z49282 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z13 = ((\reg_q_4_~q\ & (!nx29450z6 & \reg_q_5_~q\))) # (!nx57253z6)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_4_~q\,
	datab => nx29450z6,
	datac => nx57253z6,
	datad => \reg_q_5_~q\,
	combout => nx29450z13);

-- Location: LCCOMB_X88_Y46_N22
ix29450z49283 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z14 = (\reg_q_6__dup_5~q\) # (\reg_q_7__dup_4~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_6__dup_5~q\,
	datad => \reg_q_7__dup_4~q\,
	combout => nx29450z14);

-- Location: LCCOMB_X88_Y46_N16
ix29450z49281 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z12 = (nx29450z13 & ((nx29450z10) # ((nx29450z14) # (nx41095z4))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx29450z10,
	datab => nx29450z13,
	datac => nx29450z14,
	datad => nx41095z4,
	combout => nx29450z12);

-- Location: LCCOMB_X87_Y46_N2
ix29450z49275 : cycloneive_lcell_comb
-- Equation(s):
-- \a_4_\ = (\reg_q_5_~q\) # (\reg_q_4_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \reg_q_5_~q\,
	datad => \reg_q_4_~q\,
	combout => \a_4_\);

-- Location: LCCOMB_X89_Y46_N28
ix29450z49273 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z5 = (nx57253z4 & (((!\a_4_\ & nx29450z6)) # (!\reg_q_6_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx57253z4,
	datab => \a_4_\,
	datac => \reg_q_6_~q\,
	datad => nx29450z6,
	combout => nx29450z5);

-- Location: LCCOMB_X89_Y46_N18
ix29450z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z3 = (nx29450z4 & (nx29450z7 & (nx29450z12 & nx29450z5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx29450z4,
	datab => nx29450z7,
	datac => nx29450z12,
	datad => nx29450z5,
	combout => nx29450z3);

-- Location: LCCOMB_X89_Y44_N20
ix29450z49347 : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc2n4798(2) = nx29450z71 $ (((nx29450z56) # (nx29450z70)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010101100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx29450z71,
	datab => nx29450z56,
	datad => nx29450z70,
	combout => U_5_rtlc2n4798(2));

-- Location: LCCOMB_X89_Y44_N22
ix29450z49320 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z52 = (nx29450z3 & ((U_5_rtlc2n4798(2) & (nx29450z53)) # (!U_5_rtlc2n4798(2) & ((nx29450z80)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx29450z53,
	datab => nx29450z80,
	datac => nx29450z3,
	datad => U_5_rtlc2n4798(2),
	combout => nx29450z52);

-- Location: LCCOMB_X89_Y44_N10
ix29450z49378 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z117 = (nx29450z3 & (nx29450z71 $ (((!nx29450z56 & !nx29450z70)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx29450z71,
	datab => nx29450z56,
	datac => nx29450z3,
	datad => nx29450z70,
	combout => nx29450z117);

-- Location: LCCOMB_X89_Y44_N28
ix29450z49370 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z109 = (\reg_q_3__dup_8~q\ & (!\reg_q_1__dup_10~q\ & !\reg_q_2__dup_9~q\)) # (!\reg_q_3__dup_8~q\ & (\reg_q_1__dup_10~q\ & \reg_q_2__dup_9~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_3__dup_8~q\,
	datac => \reg_q_1__dup_10~q\,
	datad => \reg_q_2__dup_9~q\,
	combout => nx29450z109);

-- Location: LCCOMB_X90_Y44_N10
ix29450z49376 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z115 = ((U_5_rtlc2n4798(1) & ((nx29450z67) # (!nx29450z66)))) # (!nx29450z68)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101100111011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => U_5_rtlc2n4798(1),
	datab => nx29450z68,
	datac => nx29450z66,
	datad => nx29450z67,
	combout => nx29450z115);

-- Location: LCCOMB_X90_Y44_N20
ix29450z49377 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z116 = (!U_5_rtlc2n4798(1) & ((nx29450z67) # (nx29450z68 $ (!nx29450z66))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010101000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => U_5_rtlc2n4798(1),
	datab => nx29450z68,
	datac => nx29450z66,
	datad => nx29450z67,
	combout => nx29450z116);

-- Location: LCCOMB_X90_Y44_N22
ix29450z49375 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z114 = (U_5_rtlc2n4798(3) & ((nx29450z116))) # (!U_5_rtlc2n4798(3) & (nx29450z115))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx29450z115,
	datab => U_5_rtlc2n4798(3),
	datad => nx29450z116,
	combout => nx29450z114);

-- Location: LCCOMB_X90_Y44_N14
ix29450z49374 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z113 = (nx29450z66 & (((nx29450z68 & !nx29450z67)) # (!U_5_rtlc2n4798(1)))) # (!nx29450z66 & (((nx29450z68 & nx29450z67))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101110011010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => U_5_rtlc2n4798(1),
	datab => nx29450z68,
	datac => nx29450z66,
	datad => nx29450z67,
	combout => nx29450z113);

-- Location: LCCOMB_X90_Y44_N28
ix29450z49373 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z112 = (U_5_rtlc2n4798(1) & (nx29450z68 $ (((!nx29450z67))))) # (!U_5_rtlc2n4798(1) & ((nx29450z68 & (!nx29450z66)) # (!nx29450z68 & ((nx29450z66) # (!nx29450z67)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001110000110111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => U_5_rtlc2n4798(1),
	datab => nx29450z68,
	datac => nx29450z66,
	datad => nx29450z67,
	combout => nx29450z112);

-- Location: LCCOMB_X90_Y44_N16
ix29450z49372 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z111 = (U_5_rtlc2n4798(3) & (nx29450z113)) # (!U_5_rtlc2n4798(3) & ((nx29450z112)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => U_5_rtlc2n4798(3),
	datac => nx29450z113,
	datad => nx29450z112,
	combout => nx29450z111);

-- Location: LCCOMB_X89_Y44_N8
ix29450z49371 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z110 = (U_5_rtlc2n4798(4) & (nx29450z114)) # (!U_5_rtlc2n4798(4) & ((nx29450z111)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx29450z114,
	datac => U_5_rtlc2n4798(4),
	datad => nx29450z111,
	combout => nx29450z110);

-- Location: LCCOMB_X90_Y44_N2
ix29450z49369 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z108 = (!U_5_rtlc2n4798(3) & ((U_5_rtlc2n4798(1) & (nx29450z68 $ (nx29450z67))) # (!U_5_rtlc2n4798(1) & (nx29450z68 & nx29450z67))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => U_5_rtlc2n4798(1),
	datab => nx29450z68,
	datac => nx29450z67,
	datad => U_5_rtlc2n4798(3),
	combout => nx29450z108);

-- Location: LCCOMB_X90_Y44_N30
ix29450z49368 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z107 = (U_5_rtlc2n4798(1) & (nx29450z68 $ (((!nx29450z67) # (!nx29450z66))))) # (!U_5_rtlc2n4798(1) & ((nx29450z68 & ((!nx29450z67))) # (!nx29450z68 & (nx29450z66 & nx29450z67))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001001001100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => U_5_rtlc2n4798(1),
	datab => nx29450z68,
	datac => nx29450z66,
	datad => nx29450z67,
	combout => nx29450z107);

-- Location: LCCOMB_X90_Y44_N12
ix29450z49367 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z106 = (nx29450z68 & ((nx29450z67 & ((nx29450z66))) # (!nx29450z67 & (!U_5_rtlc2n4798(1))))) # (!nx29450z68 & (nx29450z67 $ (((nx29450z66) # (!U_5_rtlc2n4798(1))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001001110101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => U_5_rtlc2n4798(1),
	datab => nx29450z68,
	datac => nx29450z66,
	datad => nx29450z67,
	combout => nx29450z106);

-- Location: LCCOMB_X90_Y44_N24
ix29450z49366 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z105 = (U_5_rtlc2n4798(3) & (nx29450z107)) # (!U_5_rtlc2n4798(3) & ((nx29450z106)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => U_5_rtlc2n4798(3),
	datac => nx29450z107,
	datad => nx29450z106,
	combout => nx29450z105);

-- Location: LCCOMB_X89_Y44_N2
ix29450z49365 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z104 = (U_5_rtlc2n4798(4) & (nx29450z108)) # (!U_5_rtlc2n4798(4) & ((nx29450z105)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx29450z108,
	datac => U_5_rtlc2n4798(4),
	datad => nx29450z105,
	combout => nx29450z104);

-- Location: LCCOMB_X89_Y44_N6
ix29450z49364 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z103 = (nx29450z109 & (nx29450z104 & (nx29450z3 & U_5_rtlc2n4798(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx29450z109,
	datab => nx29450z104,
	datac => nx29450z3,
	datad => U_5_rtlc2n4798(2),
	combout => nx29450z103);

-- Location: LCCOMB_X89_Y44_N4
ix29450z49363 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z102 = (nx29450z103) # ((nx29450z117 & (nx29450z109 & nx29450z110)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx29450z117,
	datab => nx29450z109,
	datac => nx29450z110,
	datad => nx29450z103,
	combout => nx29450z102);

-- Location: LCCOMB_X89_Y45_N26
ix29450z49379 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z118 = (!\reg_q_3__dup_8~q\ & (\reg_q_1__dup_10~q\ $ (\reg_q_2__dup_9~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010101010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_3__dup_8~q\,
	datac => \reg_q_1__dup_10~q\,
	datad => \reg_q_2__dup_9~q\,
	combout => nx29450z118);

-- Location: LCCOMB_X90_Y44_N8
ix29450z49358 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z96 = (!U_5_rtlc2n4798(1) & ((nx29450z68 & (!nx29450z66)) # (!nx29450z68 & ((!nx29450z67)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => U_5_rtlc2n4798(1),
	datab => nx29450z68,
	datac => nx29450z66,
	datad => nx29450z67,
	combout => nx29450z96);

-- Location: LCCOMB_X90_Y44_N6
ix29450z49357 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z95 = (U_5_rtlc2n4798(1) & ((nx29450z67 & ((nx29450z66))) # (!nx29450z67 & (!nx29450z68)))) # (!U_5_rtlc2n4798(1) & ((nx29450z68) # ((nx29450z66))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010001110110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => U_5_rtlc2n4798(1),
	datab => nx29450z68,
	datac => nx29450z66,
	datad => nx29450z67,
	combout => nx29450z95);

-- Location: LCCOMB_X90_Y44_N18
ix29450z49356 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z94 = (U_5_rtlc2n4798(3) & (nx29450z96)) # (!U_5_rtlc2n4798(3) & ((nx29450z95)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => U_5_rtlc2n4798(3),
	datac => nx29450z96,
	datad => nx29450z95,
	combout => nx29450z94);

-- Location: LCCOMB_X90_Y44_N26
ix29450z49355 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z93 = (U_5_rtlc2n4798(1) & ((nx29450z68 & ((nx29450z67))) # (!nx29450z68 & (nx29450z66)))) # (!U_5_rtlc2n4798(1) & ((nx29450z68 $ (!nx29450z67)) # (!nx29450z66)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110100110101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => U_5_rtlc2n4798(1),
	datab => nx29450z68,
	datac => nx29450z66,
	datad => nx29450z67,
	combout => nx29450z93);

-- Location: LCCOMB_X90_Y44_N0
ix29450z49354 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z92 = (U_5_rtlc2n4798(1) & (nx29450z68 $ (nx29450z66 $ (nx29450z67)))) # (!U_5_rtlc2n4798(1) & ((nx29450z68) # ((nx29450z66) # (nx29450z67))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101011101111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => U_5_rtlc2n4798(1),
	datab => nx29450z68,
	datac => nx29450z66,
	datad => nx29450z67,
	combout => nx29450z92);

-- Location: LCCOMB_X90_Y44_N4
ix29450z49353 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z91 = (U_5_rtlc2n4798(3) & (nx29450z93)) # (!U_5_rtlc2n4798(3) & ((nx29450z92)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => U_5_rtlc2n4798(3),
	datac => nx29450z93,
	datad => nx29450z92,
	combout => nx29450z91);

-- Location: LCCOMB_X89_Y44_N12
ix29450z49352 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z90 = (U_5_rtlc2n4798(4) & (nx29450z94)) # (!U_5_rtlc2n4798(4) & ((nx29450z91)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx29450z94,
	datac => U_5_rtlc2n4798(4),
	datad => nx29450z91,
	combout => nx29450z90);

-- Location: LCCOMB_X89_Y44_N18
ix29450z49351 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z89 = (\reg_q_3__dup_8~q\ & (\reg_q_1__dup_10~q\ $ (\reg_q_2__dup_9~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_3__dup_8~q\,
	datac => \reg_q_1__dup_10~q\,
	datad => \reg_q_2__dup_9~q\,
	combout => nx29450z89);

-- Location: LCCOMB_X89_Y44_N30
ix29450z49350 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z88 = (nx29450z90 & (!U_5_rtlc2n4798(2) & (nx29450z3 & nx29450z89)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx29450z90,
	datab => U_5_rtlc2n4798(2),
	datac => nx29450z3,
	datad => nx29450z89,
	combout => nx29450z88);

-- Location: LCCOMB_X89_Y44_N0
ix29450z49349 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z87 = (nx29450z3 & (U_5_rtlc2n4798(2) & (\reg_q_1__dup_10~q\ $ (\reg_q_2__dup_9~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_1__dup_10~q\,
	datab => \reg_q_2__dup_9~q\,
	datac => nx29450z3,
	datad => U_5_rtlc2n4798(2),
	combout => nx29450z87);

-- Location: LCCOMB_X89_Y45_N24
ix29450z49286 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z17 = (!\reg_q_7__dup_4~q\ & (\reg_q_6__dup_5~q\ & \reg_q_5__dup_6~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_7__dup_4~q\,
	datac => \reg_q_6__dup_5~q\,
	datad => \reg_q_5__dup_6~q\,
	combout => nx29450z17);

-- Location: LCCOMB_X89_Y45_N10
ix29450z49287 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z18 = (\reg_q_2__dup_9~q\) # ((\reg_q_1__dup_10~q\ & \reg_q_0__dup_11~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_1__dup_10~q\,
	datac => \reg_q_0__dup_11~q\,
	datad => \reg_q_2__dup_9~q\,
	combout => nx29450z18);

-- Location: LCCOMB_X89_Y45_N28
ix29450z49285 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z16 = (nx29450z17 & ((\reg_q_4__dup_7~q\) # ((\reg_q_3__dup_8~q\ & nx29450z18))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_3__dup_8~q\,
	datab => nx29450z17,
	datac => \reg_q_4__dup_7~q\,
	datad => nx29450z18,
	combout => nx29450z16);

-- Location: LCCOMB_X89_Y45_N6
ix29450z49293 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z24 = ((!\reg_q_2__dup_9~q\) # (!\reg_q_1__dup_10~q\)) # (!\reg_q_3__dup_8~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_3__dup_8~q\,
	datac => \reg_q_1__dup_10~q\,
	datad => \reg_q_2__dup_9~q\,
	combout => nx29450z24);

-- Location: LCCOMB_X89_Y45_N8
ix29450z49292 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z23 = ((!\reg_q_5__dup_6~q\ & (!\reg_q_4__dup_7~q\ & nx29450z24))) # (!\reg_q_6__dup_5~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_5__dup_6~q\,
	datab => \reg_q_4__dup_7~q\,
	datac => \reg_q_6__dup_5~q\,
	datad => nx29450z24,
	combout => nx29450z23);

-- Location: LCCOMB_X89_Y46_N12
ix29450z49289 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z20 = (\reg_q_8__dup_3~q\ & (!\reg_q_9__dup_2~q\ & (!\reg_q_11__dup_0~q\ & !\reg_q_10__dup_1~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_8__dup_3~q\,
	datab => \reg_q_9__dup_2~q\,
	datac => \reg_q_11__dup_0~q\,
	datad => \reg_q_10__dup_1~q\,
	combout => nx29450z20);

-- Location: LCCOMB_X89_Y46_N14
ix29450z49291 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z22 = (\reg_q_6_~q\) # (\reg_q_0_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_6_~q\,
	datac => \reg_q_0_~q\,
	combout => nx29450z22);

-- Location: LCCOMB_X89_Y46_N24
ix29450z49290 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z21 = (\reg_q_7_~q\ & ((\a_4_\) # ((nx29450z22) # (!nx29450z6))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010100010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_7_~q\,
	datab => \a_4_\,
	datac => nx29450z22,
	datad => nx29450z6,
	combout => nx29450z21);

-- Location: LCCOMB_X89_Y46_N26
ix29450z49288 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z19 = (nx29450z20 & ((nx29450z21) # ((\reg_q_8_~q\) # (\reg_q_9_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx29450z20,
	datab => nx29450z21,
	datac => \reg_q_8_~q\,
	datad => \reg_q_9_~q\,
	combout => nx29450z19);

-- Location: LCCOMB_X89_Y45_N2
ix29450z49284 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z15 = (nx29450z19 & ((nx29450z16) # ((\reg_q_7__dup_4~q\ & nx29450z23))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_7__dup_4~q\,
	datab => nx29450z16,
	datac => nx29450z23,
	datad => nx29450z19,
	combout => nx29450z15);

-- Location: LCCOMB_X89_Y46_N4
ix29450z49294 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z25 = (nx57253z4 & (((!\reg_q_7_~q\ & !\reg_q_8_~q\)) # (!\reg_q_9_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_7_~q\,
	datab => \reg_q_8_~q\,
	datac => nx57253z4,
	datad => \reg_q_9_~q\,
	combout => nx29450z25);

-- Location: IOIBUF_X115_Y48_N8
\average_volume_right_ibuf_9_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_average_volume_right(9),
	o => average_volume_right_int(9));

-- Location: IOIBUF_X115_Y44_N1
\average_volume_right_ibuf_8_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_average_volume_right(8),
	o => average_volume_right_int(8));

-- Location: IOIBUF_X115_Y47_N22
\average_volume_right_ibuf_7_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_average_volume_right(7),
	o => average_volume_right_int(7));

-- Location: IOIBUF_X115_Y50_N8
\average_volume_right_ibuf_6_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_average_volume_right(6),
	o => average_volume_right_int(6));

-- Location: IOIBUF_X115_Y52_N8
\average_volume_right_ibuf_5_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_average_volume_right(5),
	o => average_volume_right_int(5));

-- Location: IOIBUF_X115_Y51_N8
\average_volume_right_ibuf_4_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_average_volume_right(4),
	o => average_volume_right_int(4));

-- Location: IOIBUF_X115_Y44_N8
\average_volume_right_ibuf_3_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_average_volume_right(3),
	o => average_volume_right_int(3));

-- Location: IOIBUF_X115_Y51_N1
\average_volume_right_ibuf_2_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_average_volume_right(2),
	o => average_volume_right_int(2));

-- Location: IOIBUF_X115_Y48_N1
\average_volume_right_ibuf_1_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_average_volume_right(1),
	o => average_volume_right_int(1));

-- Location: IOIBUF_X115_Y47_N15
\average_volume_right_ibuf_0_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_average_volume_right(0),
	o => average_volume_right_int(0));

-- Location: LCCOMB_X114_Y47_N14
U_5_rtlc2_1665_sub_6_ix31_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc2n4610(1) = (average_volume_right_int(1) & (!average_volume_right_int(0) & VCC)) # (!average_volume_right_int(1) & (average_volume_right_int(0) $ (GND)))
-- nx60324z1 = CARRY((!average_volume_right_int(1) & !average_volume_right_int(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011000010001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => average_volume_right_int(1),
	datab => average_volume_right_int(0),
	datad => VCC,
	combout => U_5_rtlc2n4610(1),
	cout => nx60324z1);

-- Location: LCCOMB_X114_Y47_N16
U_5_rtlc2_1665_sub_6_ix35_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc2n4610(2) = (average_volume_right_int(2) & ((nx60324z1) # (GND))) # (!average_volume_right_int(2) & (!nx60324z1))
-- nx36360z1 = CARRY((average_volume_right_int(2)) # (!nx60324z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010110101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => average_volume_right_int(2),
	datad => VCC,
	cin => nx60324z1,
	combout => U_5_rtlc2n4610(2),
	cout => nx36360z1);

-- Location: LCCOMB_X114_Y47_N18
U_5_rtlc2_1665_sub_6_ix39_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc2n4610(3) = (average_volume_right_int(3) & (!nx36360z1 & VCC)) # (!average_volume_right_int(3) & (nx36360z1 $ (GND)))
-- nx45507z1 = CARRY((!average_volume_right_int(3) & !nx36360z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101000000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => average_volume_right_int(3),
	datad => VCC,
	cin => nx36360z1,
	combout => U_5_rtlc2n4610(3),
	cout => nx45507z1);

-- Location: LCCOMB_X114_Y47_N20
U_5_rtlc2_1665_sub_6_ix43_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc2n4610(4) = (average_volume_right_int(4) & ((nx45507z1) # (GND))) # (!average_volume_right_int(4) & (!nx45507z1))
-- nx14359z1 = CARRY((average_volume_right_int(4)) # (!nx45507z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001111001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => average_volume_right_int(4),
	datad => VCC,
	cin => nx45507z1,
	combout => U_5_rtlc2n4610(4),
	cout => nx14359z1);

-- Location: LCCOMB_X114_Y47_N22
U_5_rtlc2_1665_sub_6_ix47_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc2n4610(5) = (average_volume_right_int(5) & (!nx14359z1 & VCC)) # (!average_volume_right_int(5) & (nx14359z1 $ (GND)))
-- nx34846z1 = CARRY((!average_volume_right_int(5) & !nx14359z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => average_volume_right_int(5),
	datad => VCC,
	cin => nx14359z1,
	combout => U_5_rtlc2n4610(5),
	cout => nx34846z1);

-- Location: LCCOMB_X114_Y47_N24
U_5_rtlc2_1665_sub_6_ix51_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc2n4610(6) = (average_volume_right_int(6) & ((nx34846z1) # (GND))) # (!average_volume_right_int(6) & (!nx34846z1))
-- nx65078z1 = CARRY((average_volume_right_int(6)) # (!nx34846z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001111001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => average_volume_right_int(6),
	datad => VCC,
	cin => nx34846z1,
	combout => U_5_rtlc2n4610(6),
	cout => nx65078z1);

-- Location: LCCOMB_X114_Y47_N26
U_5_rtlc2_1665_sub_6_ix55_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc2n4610(7) = (average_volume_right_int(7) & (nx65078z1 $ (GND))) # (!average_volume_right_int(7) & ((GND) # (!nx65078z1)))
-- nx33930z1 = CARRY((!nx65078z1) # (!average_volume_right_int(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010101011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => average_volume_right_int(7),
	datad => VCC,
	cin => nx65078z1,
	combout => U_5_rtlc2n4610(7),
	cout => nx33930z1);

-- Location: LCCOMB_X114_Y47_N28
U_5_rtlc2_1665_sub_6_ix59_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc2n4610(8) = (average_volume_right_int(8) & ((nx33930z1) # (GND))) # (!average_volume_right_int(8) & (!nx33930z1))
-- nx299z1 = CARRY((average_volume_right_int(8)) # (!nx33930z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001111001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => average_volume_right_int(8),
	datad => VCC,
	cin => nx33930z1,
	combout => U_5_rtlc2n4610(8),
	cout => nx299z1);

-- Location: LCCOMB_X114_Y47_N30
U_5_rtlc2_1665_sub_6_ix61_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc2n4610(9) = nx299z1 $ (!average_volume_right_int(9))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => average_volume_right_int(9),
	cin => nx299z1,
	combout => U_5_rtlc2n4610(9));

-- Location: LCCOMB_X89_Y47_N0
U_5_rtlc2_1666_gt_7_ix27_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx61930z2 = CARRY((\reg_q_0_~q\ & !average_volume_right_int(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_0_~q\,
	datab => average_volume_right_int(0),
	datad => VCC,
	cout => nx61930z2);

-- Location: LCCOMB_X89_Y47_N2
U_5_rtlc2_1666_gt_7_ix29_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx28299z2 = CARRY((\reg_q_1_~q\ & (U_5_rtlc2n4610(1) & !nx61930z2)) # (!\reg_q_1_~q\ & ((U_5_rtlc2n4610(1)) # (!nx61930z2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_1_~q\,
	datab => U_5_rtlc2n4610(1),
	datad => VCC,
	cin => nx61930z2,
	cout => nx28299z2);

-- Location: LCCOMB_X89_Y47_N4
U_5_rtlc2_1666_gt_7_ix31_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx52811z2 = CARRY((\reg_q_2_~q\ & ((!nx28299z2) # (!U_5_rtlc2n4610(2)))) # (!\reg_q_2_~q\ & (!U_5_rtlc2n4610(2) & !nx28299z2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_2_~q\,
	datab => U_5_rtlc2n4610(2),
	datad => VCC,
	cin => nx28299z2,
	cout => nx52811z2);

-- Location: LCCOMB_X89_Y47_N6
U_5_rtlc2_1666_gt_7_ix33_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx2849z2 = CARRY((\reg_q_3_~q\ & (U_5_rtlc2n4610(3) & !nx52811z2)) # (!\reg_q_3_~q\ & ((U_5_rtlc2n4610(3)) # (!nx52811z2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_3_~q\,
	datab => U_5_rtlc2n4610(3),
	datad => VCC,
	cin => nx52811z2,
	cout => nx2849z2);

-- Location: LCCOMB_X89_Y47_N8
U_5_rtlc2_1666_gt_7_ix35_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx18423z2 = CARRY((U_5_rtlc2n4610(4) & (\reg_q_4_~q\ & !nx2849z2)) # (!U_5_rtlc2n4610(4) & ((\reg_q_4_~q\) # (!nx2849z2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => U_5_rtlc2n4610(4),
	datab => \reg_q_4_~q\,
	datad => VCC,
	cin => nx2849z2,
	cout => nx18423z2);

-- Location: LCCOMB_X89_Y47_N10
U_5_rtlc2_1666_gt_7_ix37_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx31539z2 = CARRY((\reg_q_5_~q\ & (U_5_rtlc2n4610(5) & !nx18423z2)) # (!\reg_q_5_~q\ & ((U_5_rtlc2n4610(5)) # (!nx18423z2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_5_~q\,
	datab => U_5_rtlc2n4610(5),
	datad => VCC,
	cin => nx18423z2,
	cout => nx31539z2);

-- Location: LCCOMB_X89_Y47_N12
U_5_rtlc2_1666_gt_7_ix39_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx63444z2 = CARRY((U_5_rtlc2n4610(6) & (\reg_q_6_~q\ & !nx31539z2)) # (!U_5_rtlc2n4610(6) & ((\reg_q_6_~q\) # (!nx31539z2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => U_5_rtlc2n4610(6),
	datab => \reg_q_6_~q\,
	datad => VCC,
	cin => nx31539z2,
	cout => nx63444z2);

-- Location: LCCOMB_X89_Y47_N14
U_5_rtlc2_1666_gt_7_ix41_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx47870z2 = CARRY((U_5_rtlc2n4610(7) & ((!nx63444z2) # (!\reg_q_7_~q\))) # (!U_5_rtlc2n4610(7) & (!\reg_q_7_~q\ & !nx63444z2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => U_5_rtlc2n4610(7),
	datab => \reg_q_7_~q\,
	datad => VCC,
	cin => nx63444z2,
	cout => nx47870z2);

-- Location: LCCOMB_X89_Y47_N16
U_5_rtlc2_1666_gt_7_ix43_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx32296z2 = CARRY((\reg_q_8_~q\ & ((!nx47870z2) # (!U_5_rtlc2n4610(8)))) # (!\reg_q_8_~q\ & (!U_5_rtlc2n4610(8) & !nx47870z2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_8_~q\,
	datab => U_5_rtlc2n4610(8),
	datad => VCC,
	cin => nx47870z2,
	cout => nx32296z2);

-- Location: LCCOMB_X89_Y47_N18
U_5_rtlc2_1666_gt_7_ix45_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx48814z1 = CARRY((\reg_q_9_~q\ & (U_5_rtlc2n4610(9) & !nx32296z2)) # (!\reg_q_9_~q\ & ((U_5_rtlc2n4610(9)) # (!nx32296z2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_9_~q\,
	datab => U_5_rtlc2n4610(9),
	datad => VCC,
	cin => nx32296z2,
	cout => nx48814z1);

-- Location: LCCOMB_X89_Y47_N20
U_5_rtlc2_1666_gt_7_ix47_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx64388z1 = CARRY((\reg_q_10_~q\) # (!nx48814z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_10_~q\,
	datad => VCC,
	cin => nx48814z1,
	cout => nx64388z1);

-- Location: LCCOMB_X89_Y47_N22
U_5_rtlc2_1666_gt_7_ix49_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx64258z1 = CARRY((!\reg_q_11_~q\ & !nx64388z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_11_~q\,
	datad => VCC,
	cin => nx64388z1,
	cout => nx64258z1);

-- Location: LCCOMB_X89_Y47_N24
ix366_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z97 = (nx29450z15 & (!nx64258z1 & nx29450z25))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000000000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx29450z15,
	datad => nx29450z25,
	cin => nx64258z1,
	combout => nx29450z97);

-- Location: LCCOMB_X88_Y44_N28
ix29450z49362 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z101 = ((nx29450z66) # ((!nx29450z67 & nx29450z68))) # (!U_5_rtlc2n4798(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111101110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx29450z67,
	datab => U_5_rtlc2n4798(1),
	datac => nx29450z68,
	datad => nx29450z66,
	combout => nx29450z101);

-- Location: LCCOMB_X88_Y44_N8
ix29450z49361 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z100 = (nx29450z68 & ((nx29450z66 & (nx29450z67)) # (!nx29450z66 & ((U_5_rtlc2n4798(1)))))) # (!nx29450z68 & (((U_5_rtlc2n4798(1))) # (!nx29450z67)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110111001101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx29450z67,
	datab => U_5_rtlc2n4798(1),
	datac => nx29450z68,
	datad => nx29450z66,
	combout => nx29450z100);

-- Location: LCCOMB_X88_Y44_N26
ix29450z49360 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z99 = (!nx29450z74 & ((nx29450z78 & ((nx29450z100))) # (!nx29450z78 & (nx29450z54))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx29450z78,
	datab => nx29450z54,
	datac => nx29450z100,
	datad => nx29450z74,
	combout => nx29450z99);

-- Location: LCCOMB_X88_Y44_N30
ix29450z49359 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z98 = (nx29450z99) # ((nx29450z78 & (nx29450z101 & U_5_rtlc2n4798(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx29450z78,
	datab => nx29450z101,
	datac => nx29450z99,
	datad => U_5_rtlc2n4798(3),
	combout => nx29450z98);

-- Location: LCCOMB_X89_Y44_N16
ix29450z49348 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z86 = (nx29450z88) # ((nx29450z97) # ((nx29450z87 & nx29450z98)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx29450z88,
	datab => nx29450z87,
	datac => nx29450z97,
	datad => nx29450z98,
	combout => nx29450z86);

-- Location: LCCOMB_X89_Y44_N14
ix29450z49319 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z51 = (nx29450z102) # ((nx29450z86) # ((nx29450z52 & nx29450z118)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx29450z52,
	datab => nx29450z102,
	datac => nx29450z118,
	datad => nx29450z86,
	combout => nx29450z51);

-- Location: LCCOMB_X90_Y47_N0
ix29450z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z2 = (\reg_q_1_~q\ & (!nx29450z3 & ((!nx29450z25) # (!nx29450z15))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx29450z15,
	datab => \reg_q_1_~q\,
	datac => nx29450z3,
	datad => nx29450z25,
	combout => nx29450z2);

-- Location: LCCOMB_X89_Y45_N20
ix29450z49299 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z30 = ((!\reg_q_3__dup_8~q\ & ((!\reg_q_2__dup_9~q\) # (!\reg_q_1__dup_10~q\)))) # (!\reg_q_4__dup_7~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011011101110111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_3__dup_8~q\,
	datab => \reg_q_4__dup_7~q\,
	datac => \reg_q_1__dup_10~q\,
	datad => \reg_q_2__dup_9~q\,
	combout => nx29450z30);

-- Location: LCCOMB_X89_Y45_N30
ix29450z49298 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z29 = ((!\reg_q_5__dup_6~q\ & (!\reg_q_6__dup_5~q\ & nx29450z30))) # (!\reg_q_7__dup_4~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011011100110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_5__dup_6~q\,
	datab => \reg_q_7__dup_4~q\,
	datac => \reg_q_6__dup_5~q\,
	datad => nx29450z30,
	combout => nx29450z29);

-- Location: LCCOMB_X89_Y46_N30
ix29450z49297 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z28 = (nx29450z29 & ((nx29450z21) # ((\reg_q_8_~q\) # (\reg_q_9_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx29450z29,
	datab => nx29450z21,
	datac => \reg_q_8_~q\,
	datad => \reg_q_9_~q\,
	combout => nx29450z28);

-- Location: LCCOMB_X90_Y45_N10
ix29450z49310 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z41 = (!\reg_q_10__dup_1~q\ & (!\reg_q_9__dup_2~q\ & !\reg_q_11__dup_0~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_10__dup_1~q\,
	datab => \reg_q_9__dup_2~q\,
	datac => \reg_q_11__dup_0~q\,
	combout => nx29450z41);

-- Location: LCCOMB_X89_Y46_N2
ix29450z49316 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z47 = (\reg_q_9_~q\) # ((\reg_q_8_~q\) # (nx29450z21))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_9_~q\,
	datac => \reg_q_8_~q\,
	datad => nx29450z21,
	combout => nx29450z47);

-- Location: LCCOMB_X88_Y46_N10
ix29450z49312 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z43 = (\reg_q_7__dup_4~q\ & !\reg_q_8__dup_3~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_7__dup_4~q\,
	datac => \reg_q_8__dup_3~q\,
	combout => nx29450z43);

-- Location: LCCOMB_X88_Y46_N28
ix29450z49313 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z44 = (!\reg_q_4__dup_7~q\ & (!\reg_q_7__dup_4~q\ & (!\reg_q_3__dup_8~q\ & nx41095z4)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_4__dup_7~q\,
	datab => \reg_q_7__dup_4~q\,
	datac => \reg_q_3__dup_8~q\,
	datad => nx41095z4,
	combout => nx29450z44);

-- Location: LCCOMB_X88_Y46_N30
ix29450z49314 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z45 = (!\reg_q_6__dup_5~q\ & (!\reg_q_5__dup_6~q\ & ((!\reg_q_1__dup_10~q\) # (!\reg_q_2__dup_9~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_2__dup_9~q\,
	datab => \reg_q_6__dup_5~q\,
	datac => \reg_q_5__dup_6~q\,
	datad => \reg_q_1__dup_10~q\,
	combout => nx29450z45);

-- Location: LCCOMB_X89_Y45_N0
ix29450z49302 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z33 = (\reg_q_3__dup_8~q\) # ((\reg_q_2__dup_9~q\) # ((\reg_q_1__dup_10~q\ & \reg_q_0__dup_11~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_3__dup_8~q\,
	datab => \reg_q_1__dup_10~q\,
	datac => \reg_q_0__dup_11~q\,
	datad => \reg_q_2__dup_9~q\,
	combout => nx29450z33);

-- Location: LCCOMB_X88_Y46_N0
ix29450z49315 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z46 = (\reg_q_6__dup_5~q\) # ((\reg_q_5__dup_6~q\ & ((\reg_q_4__dup_7~q\) # (nx29450z33))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_4__dup_7~q\,
	datab => \reg_q_6__dup_5~q\,
	datac => \reg_q_5__dup_6~q\,
	datad => nx29450z33,
	combout => nx29450z46);

-- Location: LCCOMB_X88_Y46_N2
ix29450z49311 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z42 = (nx29450z43 & ((nx29450z46) # ((nx29450z44 & nx29450z45)))) # (!nx29450z43 & (nx29450z44 & (nx29450z45)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx29450z43,
	datab => nx29450z44,
	datac => nx29450z45,
	datad => nx29450z46,
	combout => nx29450z42);

-- Location: LCCOMB_X89_Y45_N18
ix29450z49306 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z37 = (((!\reg_q_2__dup_9~q\) # (!\reg_q_1__dup_10~q\)) # (!\reg_q_4__dup_7~q\)) # (!\reg_q_3__dup_8~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_3__dup_8~q\,
	datab => \reg_q_4__dup_7~q\,
	datac => \reg_q_1__dup_10~q\,
	datad => \reg_q_2__dup_9~q\,
	combout => nx29450z37);

-- Location: LCCOMB_X89_Y45_N12
ix29450z49305 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z36 = (nx51781z5 & (((nx29450z37 & !\reg_q_5__dup_6~q\)) # (!\reg_q_6__dup_5~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101010001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx51781z5,
	datab => nx29450z37,
	datac => \reg_q_6__dup_5~q\,
	datad => \reg_q_5__dup_6~q\,
	combout => nx29450z36);

-- Location: LCCOMB_X89_Y45_N16
ix29450z49309 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z40 = (\reg_q_5__dup_6~q\ & ((\reg_q_2__dup_9~q\) # ((\reg_q_1__dup_10~q\ & \reg_q_0__dup_11~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_5__dup_6~q\,
	datab => \reg_q_1__dup_10~q\,
	datac => \reg_q_0__dup_11~q\,
	datad => \reg_q_2__dup_9~q\,
	combout => nx29450z40);

-- Location: LCCOMB_X89_Y45_N14
ix29450z49308 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z39 = (!\reg_q_3__dup_8~q\) # (!\reg_q_4__dup_7~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \reg_q_4__dup_7~q\,
	datad => \reg_q_3__dup_8~q\,
	combout => nx29450z39);

-- Location: LCCOMB_X90_Y45_N6
ix29450z49307 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z38 = (nx29450z40 & (\reg_q_6__dup_5~q\ & (!\reg_q_8__dup_3~q\ & !nx29450z39)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx29450z40,
	datab => \reg_q_6__dup_5~q\,
	datac => \reg_q_8__dup_3~q\,
	datad => nx29450z39,
	combout => nx29450z38);

-- Location: LCCOMB_X90_Y45_N16
ix29450z49304 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z35 = (\reg_q_9__dup_2~q\ & (!nx29450z8 & ((nx29450z36) # (nx29450z38))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx29450z36,
	datab => \reg_q_9__dup_2~q\,
	datac => nx29450z8,
	datad => nx29450z38,
	combout => nx29450z35);

-- Location: LCCOMB_X90_Y45_N4
ix29450z49303 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z34 = (nx29450z47 & ((nx29450z35) # ((nx29450z41 & nx29450z42))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx29450z41,
	datab => nx29450z47,
	datac => nx29450z42,
	datad => nx29450z35,
	combout => nx29450z34);

-- Location: LCCOMB_X89_Y46_N8
ix29450z49301 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z32 = (nx29450z9) # ((\reg_q_5__dup_6~q\ & (nx29450z33 & \reg_q_4__dup_7~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_5__dup_6~q\,
	datab => nx29450z33,
	datac => \reg_q_4__dup_7~q\,
	datad => nx29450z9,
	combout => nx29450z32);

-- Location: LCCOMB_X90_Y45_N24
ix29450z49318 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z50 = (!\reg_q_8__dup_3~q\ & (\reg_q_9__dup_2~q\ & (!nx29450z8 & nx29450z32)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_8__dup_3~q\,
	datab => \reg_q_9__dup_2~q\,
	datac => nx29450z8,
	datad => nx29450z32,
	combout => nx29450z50);

-- Location: LCCOMB_X90_Y45_N2
ix29450z49317 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z49 = (nx29450z25 & ((nx29450z34) # ((nx29450z28 & nx29450z50))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010100010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx29450z25,
	datab => nx29450z28,
	datac => nx29450z34,
	datad => nx29450z50,
	combout => nx29450z49);

-- Location: IOIBUF_X115_Y37_N8
\average_volume_left_ibuf_9_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_average_volume_left(9),
	o => average_volume_left_int(9));

-- Location: IOIBUF_X115_Y37_N1
\average_volume_left_ibuf_8_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_average_volume_left(8),
	o => average_volume_left_int(8));

-- Location: IOIBUF_X115_Y42_N15
\average_volume_left_ibuf_7_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_average_volume_left(7),
	o => average_volume_left_int(7));

-- Location: IOIBUF_X115_Y41_N1
\average_volume_left_ibuf_6_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_average_volume_left(6),
	o => average_volume_left_int(6));

-- Location: IOIBUF_X115_Y41_N8
\average_volume_left_ibuf_5_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_average_volume_left(5),
	o => average_volume_left_int(5));

-- Location: IOIBUF_X115_Y45_N22
\average_volume_left_ibuf_4_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_average_volume_left(4),
	o => average_volume_left_int(4));

-- Location: IOIBUF_X115_Y46_N8
\average_volume_left_ibuf_3_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_average_volume_left(3),
	o => average_volume_left_int(3));

-- Location: IOIBUF_X115_Y49_N1
\average_volume_left_ibuf_2_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_average_volume_left(2),
	o => average_volume_left_int(2));

-- Location: IOIBUF_X115_Y46_N1
\average_volume_left_ibuf_1_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_average_volume_left(1),
	o => average_volume_left_int(1));

-- Location: IOIBUF_X115_Y49_N8
\average_volume_left_ibuf_0_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_average_volume_left(0),
	o => average_volume_left_int(0));

-- Location: LCCOMB_X111_Y46_N6
U_5_rtlc2_1653_sub_4_ix31_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc2n4643(1) = (average_volume_left_int(1) & (!average_volume_left_int(0) & VCC)) # (!average_volume_left_int(1) & (average_volume_left_int(0) $ (GND)))
-- nx58891z1 = CARRY((!average_volume_left_int(1) & !average_volume_left_int(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011000010001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => average_volume_left_int(1),
	datab => average_volume_left_int(0),
	datad => VCC,
	combout => U_5_rtlc2n4643(1),
	cout => nx58891z1);

-- Location: LCCOMB_X111_Y46_N8
U_5_rtlc2_1653_sub_4_ix35_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc2n4643(2) = (average_volume_left_int(2) & ((nx58891z1) # (GND))) # (!average_volume_left_int(2) & (!nx58891z1))
-- nx37793z1 = CARRY((average_volume_left_int(2)) # (!nx58891z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010110101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => average_volume_left_int(2),
	datad => VCC,
	cin => nx58891z1,
	combout => U_5_rtlc2n4643(2),
	cout => nx37793z1);

-- Location: LCCOMB_X111_Y46_N10
U_5_rtlc2_1653_sub_4_ix39_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc2n4643(3) = (average_volume_left_int(3) & (!nx37793z1 & VCC)) # (!average_volume_left_int(3) & (nx37793z1 $ (GND)))
-- nx21462z1 = CARRY((!average_volume_left_int(3) & !nx37793z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => average_volume_left_int(3),
	datad => VCC,
	cin => nx37793z1,
	combout => U_5_rtlc2n4643(3),
	cout => nx21462z1);

-- Location: LCCOMB_X111_Y46_N12
U_5_rtlc2_1653_sub_4_ix43_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc2n4643(4) = (average_volume_left_int(4) & ((nx21462z1) # (GND))) # (!average_volume_left_int(4) & (!nx21462z1))
-- nx12926z1 = CARRY((average_volume_left_int(4)) # (!nx21462z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010110101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => average_volume_left_int(4),
	datad => VCC,
	cin => nx21462z1,
	combout => U_5_rtlc2n4643(4),
	cout => nx12926z1);

-- Location: LCCOMB_X111_Y46_N14
U_5_rtlc2_1653_sub_4_ix47_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc2n4643(5) = (average_volume_left_int(5) & (!nx12926z1 & VCC)) # (!average_volume_left_int(5) & (nx12926z1 $ (GND)))
-- nx36279z1 = CARRY((!average_volume_left_int(5) & !nx12926z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => average_volume_left_int(5),
	datad => VCC,
	cin => nx12926z1,
	combout => U_5_rtlc2n4643(5),
	cout => nx36279z1);

-- Location: LCCOMB_X111_Y46_N16
U_5_rtlc2_1653_sub_4_ix51_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc2n4643(6) = (average_volume_left_int(6) & ((nx36279z1) # (GND))) # (!average_volume_left_int(6) & (!nx36279z1))
-- nx1891z1 = CARRY((average_volume_left_int(6)) # (!nx36279z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001111001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => average_volume_left_int(6),
	datad => VCC,
	cin => nx36279z1,
	combout => U_5_rtlc2n4643(6),
	cout => nx1891z1);

-- Location: LCCOMB_X111_Y46_N18
U_5_rtlc2_1653_sub_4_ix55_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc2n4643(7) = (average_volume_left_int(7) & (nx1891z1 $ (GND))) # (!average_volume_left_int(7) & ((GND) # (!nx1891z1)))
-- nx32497z1 = CARRY((!nx1891z1) # (!average_volume_left_int(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010101011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => average_volume_left_int(7),
	datad => VCC,
	cin => nx1891z1,
	combout => U_5_rtlc2n4643(7),
	cout => nx32497z1);

-- Location: LCCOMB_X111_Y46_N20
U_5_rtlc2_1653_sub_4_ix59_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc2n4643(8) = (average_volume_left_int(8) & ((nx32497z1) # (GND))) # (!average_volume_left_int(8) & (!nx32497z1))
-- nx64402z1 = CARRY((average_volume_left_int(8)) # (!nx32497z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010110101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => average_volume_left_int(8),
	datad => VCC,
	cin => nx32497z1,
	combout => U_5_rtlc2n4643(8),
	cout => nx64402z1);

-- Location: LCCOMB_X111_Y46_N22
U_5_rtlc2_1653_sub_4_ix61_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc2n4643(9) = nx64402z1 $ (!average_volume_left_int(9))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => average_volume_left_int(9),
	cin => nx64402z1,
	combout => U_5_rtlc2n4643(9));

-- Location: LCCOMB_X90_Y46_N6
U_5_rtlc2_1654_gt_5_ix27_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx29021z2 = CARRY((\reg_q_0_~q\ & !average_volume_left_int(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_0_~q\,
	datab => average_volume_left_int(0),
	datad => VCC,
	cout => nx29021z2);

-- Location: LCCOMB_X90_Y46_N8
U_5_rtlc2_1654_gt_5_ix29_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx60926z2 = CARRY((\reg_q_1_~q\ & (U_5_rtlc2n4643(1) & !nx29021z2)) # (!\reg_q_1_~q\ & ((U_5_rtlc2n4643(1)) # (!nx29021z2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_1_~q\,
	datab => U_5_rtlc2n4643(1),
	datad => VCC,
	cin => nx29021z2,
	cout => nx60926z2);

-- Location: LCCOMB_X90_Y46_N10
U_5_rtlc2_1654_gt_5_ix31_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx20184z2 = CARRY((\reg_q_2_~q\ & ((!nx60926z2) # (!U_5_rtlc2n4643(2)))) # (!\reg_q_2_~q\ & (!U_5_rtlc2n4643(2) & !nx60926z2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_2_~q\,
	datab => U_5_rtlc2n4643(2),
	datad => VCC,
	cin => nx60926z2,
	cout => nx20184z2);

-- Location: LCCOMB_X90_Y46_N12
U_5_rtlc2_1654_gt_5_ix33_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx35758z2 = CARRY((U_5_rtlc2n4643(3) & ((!nx20184z2) # (!\reg_q_3_~q\))) # (!U_5_rtlc2n4643(3) & (!\reg_q_3_~q\ & !nx20184z2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => U_5_rtlc2n4643(3),
	datab => \reg_q_3_~q\,
	datad => VCC,
	cin => nx20184z2,
	cout => nx35758z2);

-- Location: LCCOMB_X90_Y46_N14
U_5_rtlc2_1654_gt_5_ix35_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx51332z2 = CARRY((\reg_q_4_~q\ & ((!nx35758z2) # (!U_5_rtlc2n4643(4)))) # (!\reg_q_4_~q\ & (!U_5_rtlc2n4643(4) & !nx35758z2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_4_~q\,
	datab => U_5_rtlc2n4643(4),
	datad => VCC,
	cin => nx35758z2,
	cout => nx51332z2);

-- Location: LCCOMB_X90_Y46_N16
U_5_rtlc2_1654_gt_5_ix37_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx64166z2 = CARRY((U_5_rtlc2n4643(5) & ((!nx51332z2) # (!\reg_q_5_~q\))) # (!U_5_rtlc2n4643(5) & (!\reg_q_5_~q\ & !nx51332z2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => U_5_rtlc2n4643(5),
	datab => \reg_q_5_~q\,
	datad => VCC,
	cin => nx51332z2,
	cout => nx64166z2);

-- Location: LCCOMB_X90_Y46_N18
U_5_rtlc2_1654_gt_5_ix39_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx30535z2 = CARRY((\reg_q_6_~q\ & ((!nx64166z2) # (!U_5_rtlc2n4643(6)))) # (!\reg_q_6_~q\ & (!U_5_rtlc2n4643(6) & !nx64166z2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_6_~q\,
	datab => U_5_rtlc2n4643(6),
	datad => VCC,
	cin => nx64166z2,
	cout => nx30535z2);

-- Location: LCCOMB_X90_Y46_N20
U_5_rtlc2_1654_gt_5_ix41_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx14961z2 = CARRY((\reg_q_7_~q\ & (U_5_rtlc2n4643(7) & !nx30535z2)) # (!\reg_q_7_~q\ & ((U_5_rtlc2n4643(7)) # (!nx30535z2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_7_~q\,
	datab => U_5_rtlc2n4643(7),
	datad => VCC,
	cin => nx30535z2,
	cout => nx14961z2);

-- Location: LCCOMB_X90_Y46_N22
U_5_rtlc2_1654_gt_5_ix43_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx613z2 = CARRY((\reg_q_8_~q\ & ((!nx14961z2) # (!U_5_rtlc2n4643(8)))) # (!\reg_q_8_~q\ & (!U_5_rtlc2n4643(8) & !nx14961z2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_8_~q\,
	datab => U_5_rtlc2n4643(8),
	datad => VCC,
	cin => nx14961z2,
	cout => nx613z2);

-- Location: LCCOMB_X90_Y46_N24
U_5_rtlc2_1654_gt_5_ix45_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx16187z1 = CARRY((U_5_rtlc2n4643(9) & ((!nx613z2) # (!\reg_q_9_~q\))) # (!U_5_rtlc2n4643(9) & (!\reg_q_9_~q\ & !nx613z2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => U_5_rtlc2n4643(9),
	datab => \reg_q_9_~q\,
	datad => VCC,
	cin => nx613z2,
	cout => nx16187z1);

-- Location: LCCOMB_X90_Y46_N26
U_5_rtlc2_1654_gt_5_ix47_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx31761z1 = CARRY((\reg_q_10_~q\) # (!nx16187z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_10_~q\,
	datad => VCC,
	cin => nx16187z1,
	cout => nx31761z1);

-- Location: LCCOMB_X90_Y46_N28
U_5_rtlc2_1654_gt_5_ix49_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx37859z1 = CARRY((!\reg_q_11_~q\ & !nx31761z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_11_~q\,
	datad => VCC,
	cin => nx31761z1,
	cout => nx37859z1);

-- Location: LCCOMB_X90_Y46_N30
U_5_rtlc2_1654_gt_5_ix49_fadd_buf : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z48 = !nx37859z1

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => nx37859z1,
	combout => nx29450z48);

-- Location: LCCOMB_X90_Y45_N26
ix29450z49300 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z31 = (!\reg_q_10__dup_1~q\ & (\reg_q_9__dup_2~q\ & !\reg_q_11__dup_0~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_10__dup_1~q\,
	datab => \reg_q_9__dup_2~q\,
	datac => \reg_q_11__dup_0~q\,
	combout => nx29450z31);

-- Location: LCCOMB_X90_Y45_N12
ix29450z49296 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z27 = (!\reg_q_8__dup_3~q\ & (nx29450z28 & (nx29450z31 & nx29450z32)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_8__dup_3~q\,
	datab => nx29450z28,
	datac => nx29450z31,
	datad => nx29450z32,
	combout => nx29450z27);

-- Location: LCCOMB_X90_Y45_N22
ix29450z49295 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z26 = (nx29450z48 & (nx29450z25 & ((nx29450z34) # (nx29450z27))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx29450z48,
	datab => nx29450z25,
	datac => nx29450z34,
	datad => nx29450z27,
	combout => nx29450z26);

-- Location: LCCOMB_X90_Y47_N26
ix29450z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z1 = (nx29450z51) # ((nx29450z26) # ((nx29450z2 & !nx29450z49)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx29450z51,
	datab => nx29450z2,
	datac => nx29450z49,
	datad => nx29450z26,
	combout => nx29450z1);

-- Location: FF_X90_Y47_N27
\U_5_reg_vga_rgb_0_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => nx29450z1,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_vga_rgb_0_~q\);

-- Location: FF_X90_Y47_N9
\U_7_reg_vga_b_0_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	asdata => \U_5_reg_vga_rgb_0_~q\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_7_reg_vga_b_0_~q\);

-- Location: LCCOMB_X86_Y46_N30
ix55169z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx55169z1 = (((\reg_q_8_~q\ & \reg_q_9_~q\)) # (!reset_n_int)) # (!nx57253z4)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111011101110111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx57253z4,
	datab => reset_n_int,
	datac => \reg_q_8_~q\,
	datad => \reg_q_9_~q\,
	combout => nx55169z1);

-- Location: LCCOMB_X87_Y46_N28
ix55169z49275 : cycloneive_lcell_comb
-- Equation(s):
-- nx55169z7 = (\reg_q_11_~q\) # ((\reg_q_10_~q\) # ((\reg_q_5_~q\) # (\reg_q_4_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_11_~q\,
	datab => \reg_q_10_~q\,
	datac => \reg_q_5_~q\,
	datad => \reg_q_4_~q\,
	combout => nx55169z7);

-- Location: LCCOMB_X86_Y46_N4
ix55169z49274 : cycloneive_lcell_comb
-- Equation(s):
-- nx55169z6 = ((nx57253z6 & (nx29450z6 & !nx55169z7))) # (!reset_n_int)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001110110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx57253z6,
	datab => reset_n_int,
	datac => nx29450z6,
	datad => nx55169z7,
	combout => nx55169z6);

-- Location: LCCOMB_X86_Y46_N14
ix55169z49273 : cycloneive_lcell_comb
-- Equation(s):
-- nx55169z5 = (\reg_q_2_~q\) # (\reg_q_3_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \reg_q_2_~q\,
	datad => \reg_q_3_~q\,
	combout => nx55169z5);

-- Location: LCCOMB_X86_Y46_N22
ix55169z49272 : cycloneive_lcell_comb
-- Equation(s):
-- nx55169z4 = (!\reg_q_0_~q\ & (!nx55169z5 & (nx57253z6 & !\a_4_\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_0_~q\,
	datab => nx55169z5,
	datac => nx57253z6,
	datad => \a_4_\,
	combout => nx55169z4);

-- Location: LCCOMB_X86_Y46_N2
ix55169z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx55169z3 = (\reg_q_8_~q\ & \reg_q_9_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \reg_q_8_~q\,
	datad => \reg_q_9_~q\,
	combout => nx55169z3);

-- Location: LCCOMB_X86_Y46_N0
ix55169z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx55169z2 = (nx55169z6) # ((nx57253z4 & ((nx55169z4) # (!nx55169z3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110011101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx57253z4,
	datab => nx55169z6,
	datac => nx55169z4,
	datad => nx55169z3,
	combout => nx55169z2);

-- Location: LCCOMB_X86_Y46_N24
U_4_lat_vblank : cycloneive_lcell_comb
-- Equation(s):
-- \U_4_lat_vblank~combout\ = (nx55169z2 & (nx55169z1)) # (!nx55169z2 & ((\U_4_lat_vblank~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx55169z1,
	datab => \U_4_lat_vblank~combout\,
	datad => nx55169z2,
	combout => \U_4_lat_vblank~combout\);

-- Location: LCCOMB_X90_Y45_N28
\U_2_reg_hblank~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_2_reg_hblank~0_combout\ = !nx29450z8

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => nx29450z8,
	combout => \U_2_reg_hblank~0_combout\);

-- Location: FF_X90_Y45_N29
U_2_reg_hblank : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_2_reg_hblank~0_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_2_reg_hblank~q\);

-- Location: LCCOMB_X90_Y45_N0
ix48927z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx48927z1 = (!\U_4_lat_vblank~combout\ & \U_2_reg_hblank~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_4_lat_vblank~combout\,
	datad => \U_2_reg_hblank~q\,
	combout => nx48927z1);

-- Location: FF_X90_Y45_N1
U_1_reg_vga_blank_n : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => nx48927z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_1_reg_vga_blank_n~q\);

-- Location: LCCOMB_X90_Y47_N12
ix21474z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx21474z3 = (\reg_q_0_~q\ & !\reg_q_1_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \reg_q_0_~q\,
	datad => \reg_q_1_~q\,
	combout => nx21474z3);

-- Location: LCCOMB_X90_Y47_N6
ix21474z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx21474z2 = (!nx29450z3 & (nx21474z3 & ((!nx29450z15) # (!nx29450z25))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx29450z25,
	datab => nx29450z3,
	datac => nx29450z15,
	datad => nx21474z3,
	combout => nx21474z2);

-- Location: LCCOMB_X90_Y47_N24
ix21474z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx21474z1 = (nx29450z26) # ((nx29450z51) # ((nx21474z2 & !nx29450z49)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx29450z26,
	datab => nx21474z2,
	datac => nx29450z49,
	datad => nx29450z51,
	combout => nx21474z1);

-- Location: FF_X90_Y47_N25
\U_5_reg_vga_rgb_8_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => nx21474z1,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_vga_rgb_8_~q\);

-- Location: LCCOMB_X90_Y47_N2
\U_7_reg_vga_g_0_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_7_reg_vga_g_0_~feeder_combout\ = \U_5_reg_vga_rgb_8_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_5_reg_vga_rgb_8_~q\,
	combout => \U_7_reg_vga_g_0_~feeder_combout\);

-- Location: FF_X90_Y47_N3
\U_7_reg_vga_g_0_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_7_reg_vga_g_0_~feeder_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_7_reg_vga_g_0_~q\);

-- Location: LCCOMB_X90_Y47_N10
ix22449z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx22449z3 = \reg_q_0_~q\ $ (!\reg_q_1_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \reg_q_0_~q\,
	datad => \reg_q_1_~q\,
	combout => nx22449z3);

-- Location: LCCOMB_X90_Y47_N20
ix22449z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx22449z2 = (!nx29450z3 & (nx22449z3 & ((!nx29450z15) # (!nx29450z25))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx29450z25,
	datab => nx29450z3,
	datac => nx29450z15,
	datad => nx22449z3,
	combout => nx22449z2);

-- Location: LCCOMB_X90_Y47_N22
ix22449z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx22449z1 = (nx29450z51) # ((nx29450z26) # ((nx22449z2 & !nx29450z49)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx29450z51,
	datab => nx22449z2,
	datac => nx29450z49,
	datad => nx29450z26,
	combout => nx22449z1);

-- Location: FF_X90_Y47_N23
\U_5_reg_vga_rgb_16_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => nx22449z1,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_vga_rgb_16_~q\);

-- Location: LCCOMB_X114_Y57_N24
\U_7_reg_vga_r_0_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_7_reg_vga_r_0_~feeder_combout\ = \U_5_reg_vga_rgb_16_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_5_reg_vga_rgb_16_~q\,
	combout => \U_7_reg_vga_r_0_~feeder_combout\);

-- Location: FF_X114_Y57_N25
\U_7_reg_vga_r_0_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_7_reg_vga_r_0_~feeder_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_7_reg_vga_r_0_~q\);

-- Location: LCCOMB_X86_Y46_N20
ix7884z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx7884z2 = (((\reg_q_0_~q\ & \reg_q_3_~q\)) # (!nx55169z3)) # (!reset_n_int)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011001111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_0_~q\,
	datab => reset_n_int,
	datac => \reg_q_3_~q\,
	datad => nx55169z3,
	combout => nx7884z2);

-- Location: LCCOMB_X89_Y46_N16
ix7884z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx7884z3 = (\reg_q_3_~q\ & ((\reg_q_1_~q\) # ((\reg_q_2_~q\)))) # (!\reg_q_3_~q\ & (!\reg_q_2_~q\ & ((!\reg_q_0_~q\) # (!\reg_q_1_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010011101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_3_~q\,
	datab => \reg_q_1_~q\,
	datac => \reg_q_0_~q\,
	datad => \reg_q_2_~q\,
	combout => nx7884z3);

-- Location: LCCOMB_X86_Y46_N6
ix7884z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx7884z1 = ((nx7884z2) # ((nx7884z3) # (nx55169z7))) # (!nx57253z6)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx57253z6,
	datab => nx7884z2,
	datac => nx7884z3,
	datad => nx55169z7,
	combout => nx7884z1);

-- Location: LCCOMB_X86_Y46_N8
ix7884z49274 : cycloneive_lcell_comb
-- Equation(s):
-- nx7884z6 = (!\reg_q_4_~q\ & (!\reg_q_5_~q\ & (nx57253z6 & nx57253z4)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_4_~q\,
	datab => \reg_q_5_~q\,
	datac => nx57253z6,
	datad => nx57253z4,
	combout => nx7884z6);

-- Location: LCCOMB_X86_Y46_N18
ix7884z49273 : cycloneive_lcell_comb
-- Equation(s):
-- nx7884z5 = (\reg_q_0_~q\ & \reg_q_1_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_0_~q\,
	datad => \reg_q_1_~q\,
	combout => nx7884z5);

-- Location: LCCOMB_X86_Y46_N28
ix7884z49272 : cycloneive_lcell_comb
-- Equation(s):
-- nx7884z4 = (nx55169z5) # ((nx7884z2) # ((nx7884z5) # (!nx7884z6)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111101111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx55169z5,
	datab => nx7884z2,
	datac => nx7884z6,
	datad => nx7884z5,
	combout => nx7884z4);

-- Location: LCCOMB_X86_Y46_N16
U_4_lat_vga_vsync_n : cycloneive_lcell_comb
-- Equation(s):
-- \U_4_lat_vga_vsync_n~combout\ = (nx7884z4 & (nx7884z1)) # (!nx7884z4 & ((\U_4_lat_vga_vsync_n~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx7884z1,
	datab => \U_4_lat_vga_vsync_n~combout\,
	datad => nx7884z4,
	combout => \U_4_lat_vga_vsync_n~combout\);

ww_vga_b(0) <= \vga_b_obuf_0_~o\;

ww_vga_b(1) <= \vga_b_obuf_1_~o\;

ww_vga_b(2) <= \vga_b_obuf_2_~o\;

ww_vga_b(3) <= \vga_b_obuf_3_~o\;

ww_vga_b(4) <= \vga_b_obuf_4_~o\;

ww_vga_b(5) <= \vga_b_obuf_5_~o\;

ww_vga_b(6) <= \vga_b_obuf_6_~o\;

ww_vga_b(7) <= \vga_b_obuf_7_~o\;

ww_vga_blank_n <= \vga_blank_n_obuf~o\;

ww_vga_clk <= \vga_clk_obuf~o\;

ww_vga_g(0) <= \vga_g_obuf_0_~o\;

ww_vga_g(1) <= \vga_g_obuf_1_~o\;

ww_vga_g(2) <= \vga_g_obuf_2_~o\;

ww_vga_g(3) <= \vga_g_obuf_3_~o\;

ww_vga_g(4) <= \vga_g_obuf_4_~o\;

ww_vga_g(5) <= \vga_g_obuf_5_~o\;

ww_vga_g(6) <= \vga_g_obuf_6_~o\;

ww_vga_g(7) <= \vga_g_obuf_7_~o\;

ww_vga_hsync_n <= \vga_hsync_n_obuf~o\;

ww_vga_r(0) <= \vga_r_obuf_0_~o\;

ww_vga_r(1) <= \vga_r_obuf_1_~o\;

ww_vga_r(2) <= \vga_r_obuf_2_~o\;

ww_vga_r(3) <= \vga_r_obuf_3_~o\;

ww_vga_r(4) <= \vga_r_obuf_4_~o\;

ww_vga_r(5) <= \vga_r_obuf_5_~o\;

ww_vga_r(6) <= \vga_r_obuf_6_~o\;

ww_vga_r(7) <= \vga_r_obuf_7_~o\;

ww_vga_sync <= \vga_sync_obuf~o\;

ww_vga_vsync_n <= \vga_vsync_n_obuf~o\;
END structure;


