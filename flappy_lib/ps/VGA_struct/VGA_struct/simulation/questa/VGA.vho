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

-- DATE "12/07/2026 18:16:06"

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
	balance_setting : IN std_logic_vector(3 DOWNTO 0);
	clk65M : IN std_logic;
	reset_n : IN std_logic;
	vga_background_magic : IN std_logic;
	vga_next_background : IN std_logic;
	volume_setting : IN std_logic_vector(3 DOWNTO 0);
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
-- vga_b[0]	=>  Location: PIN_D15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_b[1]	=>  Location: PIN_D13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_b[2]	=>  Location: PIN_G18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_b[3]	=>  Location: PIN_H16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_b[4]	=>  Location: PIN_C14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_b[5]	=>  Location: PIN_F17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_b[6]	=>  Location: PIN_F15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_b[7]	=>  Location: PIN_E17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_blank_n	=>  Location: PIN_D17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_clk	=>  Location: PIN_R7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_g[0]	=>  Location: PIN_C16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_g[1]	=>  Location: PIN_A17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_g[2]	=>  Location: PIN_H15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_g[3]	=>  Location: PIN_E24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_g[4]	=>  Location: PIN_B11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_g[5]	=>  Location: PIN_G19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_g[6]	=>  Location: PIN_F12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_g[7]	=>  Location: PIN_C13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_hsync_n	=>  Location: PIN_A12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_r[0]	=>  Location: PIN_G22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_r[1]	=>  Location: PIN_H19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_r[2]	=>  Location: PIN_G1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_r[3]	=>  Location: PIN_J15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_r[4]	=>  Location: PIN_J12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_r[5]	=>  Location: PIN_C17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_r[6]	=>  Location: PIN_E12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_r[7]	=>  Location: PIN_A10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_sync	=>  Location: PIN_AD5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_vsync_n	=>  Location: PIN_AG17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_left[9]	=>  Location: PIN_J28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_left[8]	=>  Location: PIN_J27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_left[7]	=>  Location: PIN_J14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_left[6]	=>  Location: PIN_G14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_left[5]	=>  Location: PIN_C12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_left[4]	=>  Location: PIN_D14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_left[3]	=>  Location: PIN_D12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_left[2]	=>  Location: PIN_J13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_left[1]	=>  Location: PIN_A11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_left[0]	=>  Location: PIN_B10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_right[9]	=>  Location: PIN_J17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_right[8]	=>  Location: PIN_J19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_right[7]	=>  Location: PIN_D16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_right[6]	=>  Location: PIN_G15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_right[5]	=>  Location: PIN_J16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_right[4]	=>  Location: PIN_C15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_right[3]	=>  Location: PIN_B17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_right[2]	=>  Location: PIN_G21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_right[1]	=>  Location: PIN_H21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- average_volume_right[0]	=>  Location: PIN_H13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- balance_setting[3]	=>  Location: PIN_A18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- balance_setting[2]	=>  Location: PIN_G16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- balance_setting[1]	=>  Location: PIN_G20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- balance_setting[0]	=>  Location: PIN_H17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clk65M	=>  Location: PIN_J1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- reset_n	=>  Location: PIN_Y2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_background_magic	=>  Location: PIN_E15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- vga_next_background	=>  Location: PIN_C18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- volume_setting[3]	=>  Location: PIN_E14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- volume_setting[2]	=>  Location: PIN_H14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- volume_setting[1]	=>  Location: PIN_F14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- volume_setting[0]	=>  Location: PIN_G13,	 I/O Standard: 2.5 V,	 Current Strength: Default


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
SIGNAL ww_balance_setting : std_logic_vector(3 DOWNTO 0);
SIGNAL ww_clk65M : std_logic;
SIGNAL ww_reset_n : std_logic;
SIGNAL ww_vga_background_magic : std_logic;
SIGNAL ww_vga_next_background : std_logic;
SIGNAL ww_volume_setting : std_logic_vector(3 DOWNTO 0);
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
SIGNAL \inc_d_0__dup_790\ : std_logic;
SIGNAL reset_n_int : std_logic;
SIGNAL \reset_n_int~clkctrl_outclk\ : std_logic;
SIGNAL nx51600z1 : std_logic;
SIGNAL \inc_d_7__dup_804\ : std_logic;
SIGNAL \reg_q_7__dup_4~q\ : std_logic;
SIGNAL nx50729z3 : std_logic;
SIGNAL nx50729z5 : std_logic;
SIGNAL nx63898z1 : std_logic;
SIGNAL \inc_d_8__dup_806\ : std_logic;
SIGNAL \reg_q_8__dup_3~q\ : std_logic;
SIGNAL nx48324z1 : std_logic;
SIGNAL \inc_d_9__dup_808\ : std_logic;
SIGNAL \reg_q_9__dup_2~q\ : std_logic;
SIGNAL nx32750z1 : std_logic;
SIGNAL \inc_d_10__dup_810\ : std_logic;
SIGNAL \reg_q_10__dup_1~q\ : std_logic;
SIGNAL nx24963z1 : std_logic;
SIGNAL \inc_d_11__dup_812\ : std_logic;
SIGNAL \reg_q_11__dup_0~q\ : std_logic;
SIGNAL nx50729z2 : std_logic;
SIGNAL nx50729z1 : std_logic;
SIGNAL \reg_q_0__dup_11~q\ : std_logic;
SIGNAL nx5635z1 : std_logic;
SIGNAL \inc_d_1__dup_792\ : std_logic;
SIGNAL \reg_q_1__dup_10~q\ : std_logic;
SIGNAL nx44327z1 : std_logic;
SIGNAL \inc_d_2__dup_794\ : std_logic;
SIGNAL \reg_q_2__dup_9~q\ : std_logic;
SIGNAL nx28753z1 : std_logic;
SIGNAL \inc_d_3__dup_796\ : std_logic;
SIGNAL \reg_q_3__dup_8~q\ : std_logic;
SIGNAL nx13179z1 : std_logic;
SIGNAL \inc_d_4__dup_798\ : std_logic;
SIGNAL \reg_q_4__dup_7~q\ : std_logic;
SIGNAL nx2395z1 : std_logic;
SIGNAL \inc_d_5__dup_800\ : std_logic;
SIGNAL \reg_q_5__dup_6~q\ : std_logic;
SIGNAL nx36026z1 : std_logic;
SIGNAL \inc_d_6__dup_802\ : std_logic;
SIGNAL \reg_q_6__dup_5~q\ : std_logic;
SIGNAL nx41095z3 : std_logic;
SIGNAL nx41095z6 : std_logic;
SIGNAL nx41095z5 : std_logic;
SIGNAL nx41095z4 : std_logic;
SIGNAL nx41095z2 : std_logic;
SIGNAL nx41095z1 : std_logic;
SIGNAL \U_2_reg_vga_hsync_n~q\ : std_logic;
SIGNAL \inc_d_0_\ : std_logic;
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
SIGNAL nx52268z6 : std_logic;
SIGNAL nx52268z5 : std_logic;
SIGNAL nx52268z4 : std_logic;
SIGNAL nx55707z1 : std_logic;
SIGNAL \inc_d_11_\ : std_logic;
SIGNAL \reg_q_11_~q\ : std_logic;
SIGNAL nx52268z3 : std_logic;
SIGNAL nx52268z2 : std_logic;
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
SIGNAL nx23040z1 : std_logic;
SIGNAL \inc_d_4_\ : std_logic;
SIGNAL \reg_q_4_~q\ : std_logic;
SIGNAL nx58827z1 : std_logic;
SIGNAL \inc_d_5_\ : std_logic;
SIGNAL \reg_q_5_~q\ : std_logic;
SIGNAL nx22471z54 : std_logic;
SIGNAL nx22471z53 : std_logic;
SIGNAL nx22471z66 : std_logic;
SIGNAL nx22471z18 : std_logic;
SIGNAL nx22471z111 : std_logic;
SIGNAL nx22471z61 : std_logic;
SIGNAL nx22471z60 : std_logic;
SIGNAL nx22471z6 : std_logic;
SIGNAL nx22471z59 : std_logic;
SIGNAL nx22471z110 : std_logic;
SIGNAL nx22471z109 : std_logic;
SIGNAL nx22471z107 : std_logic;
SIGNAL nx22471z108 : std_logic;
SIGNAL nx22471z33 : std_logic;
SIGNAL nx22471z72 : std_logic;
SIGNAL nx22471z71 : std_logic;
SIGNAL nx22471z70 : std_logic;
SIGNAL nx22471z69 : std_logic;
SIGNAL nx22471z68 : std_logic;
SIGNAL nx22471z67 : std_logic;
SIGNAL nx22471z64 : std_logic;
SIGNAL nx22471z106 : std_logic;
SIGNAL nx22471z105 : std_logic;
SIGNAL nx22471z21 : std_logic;
SIGNAL nx22471z22 : std_logic;
SIGNAL nx22471z85 : std_logic;
SIGNAL nx22471z32 : std_logic;
SIGNAL nx22471z31 : std_logic;
SIGNAL nx22471z30 : std_logic;
SIGNAL nx22471z37 : std_logic;
SIGNAL nx22471z87 : std_logic;
SIGNAL nx22471z57 : std_logic;
SIGNAL nx22471z86 : std_logic;
SIGNAL nx22471z84 : std_logic;
SIGNAL nx22471z9 : std_logic;
SIGNAL nx22471z90 : std_logic;
SIGNAL nx22471z91 : std_logic;
SIGNAL nx22471z89 : std_logic;
SIGNAL nx22471z56 : std_logic;
SIGNAL nx22471z93 : std_logic;
SIGNAL nx22471z92 : std_logic;
SIGNAL nx22471z88 : std_logic;
SIGNAL nx22471z19 : std_logic;
SIGNAL nx22471z29 : std_logic;
SIGNAL nx22471z98 : std_logic;
SIGNAL nx22471z97 : std_logic;
SIGNAL nx22471z96 : std_logic;
SIGNAL nx22471z95 : std_logic;
SIGNAL nx22471z94 : std_logic;
SIGNAL nx22471z83 : std_logic;
SIGNAL nx22471z104 : std_logic;
SIGNAL nx22471z103 : std_logic;
SIGNAL nx22471z102 : std_logic;
SIGNAL nx22471z36 : std_logic;
SIGNAL nx22471z101 : std_logic;
SIGNAL nx22471z100 : std_logic;
SIGNAL nx22471z99 : std_logic;
SIGNAL nx22471z82 : std_logic;
SIGNAL nx22471z42 : std_logic;
SIGNAL nx22471z44 : std_logic;
SIGNAL nx22471z43 : std_logic;
SIGNAL nx22471z41 : std_logic;
SIGNAL nx22471z49 : std_logic;
SIGNAL nx22471z48 : std_logic;
SIGNAL nx22471z47 : std_logic;
SIGNAL nx22471z46 : std_logic;
SIGNAL nx22471z45 : std_logic;
SIGNAL nx22471z40 : std_logic;
SIGNAL nx22471z39 : std_logic;
SIGNAL nx22471z17 : std_logic;
SIGNAL nx22471z23 : std_logic;
SIGNAL nx22471z20 : std_logic;
SIGNAL nx22471z16 : std_logic;
SIGNAL nx22471z25 : std_logic;
SIGNAL nx22471z24 : std_logic;
SIGNAL nx22471z15 : std_logic;
SIGNAL nx22471z14 : std_logic;
SIGNAL nx22471z13 : std_logic;
SIGNAL nx22471z5 : std_logic;
SIGNAL nx22471z8 : std_logic;
SIGNAL nx22471z7 : std_logic;
SIGNAL nx22471z11 : std_logic;
SIGNAL nx22471z12 : std_logic;
SIGNAL nx22471z10 : std_logic;
SIGNAL nx22471z4 : std_logic;
SIGNAL nx22471z38 : std_logic;
SIGNAL nx22471z35 : std_logic;
SIGNAL nx22471z34 : std_logic;
SIGNAL nx22471z28 : std_logic;
SIGNAL nx22471z27 : std_logic;
SIGNAL nx22471z26 : std_logic;
SIGNAL nx22471z3 : std_logic;
SIGNAL nx22471z76 : std_logic;
SIGNAL nx22471z77 : std_logic;
SIGNAL nx22471z75 : std_logic;
SIGNAL nx22471z55 : std_logic;
SIGNAL nx22471z79 : std_logic;
SIGNAL nx22471z81 : std_logic;
SIGNAL nx22471z80 : std_logic;
SIGNAL nx22471z78 : std_logic;
SIGNAL nx22471z74 : std_logic;
SIGNAL nx22471z73 : std_logic;
SIGNAL nx22471z65 : std_logic;
SIGNAL nx22471z63 : std_logic;
SIGNAL nx22471z62 : std_logic;
SIGNAL nx22471z58 : std_logic;
SIGNAL nx22471z52 : std_logic;
SIGNAL nx22471z51 : std_logic;
SIGNAL nx22471z50 : std_logic;
SIGNAL nx22471z2 : std_logic;
SIGNAL nx26134z1 : std_logic;
SIGNAL nx23071z1 : std_logic;
SIGNAL nx54219z1 : std_logic;
SIGNAL nx45705z1 : std_logic;
SIGNAL nx3500z1 : std_logic;
SIGNAL nx34648z1 : std_logic;
SIGNAL nx47219z1 : std_logic;
SIGNAL nx12327z1 : std_logic;
SIGNAL nx26483z2 : std_logic;
SIGNAL nx42814z2 : std_logic;
SIGNAL nx53870z2 : std_logic;
SIGNAL nx46054z2 : std_logic;
SIGNAL nx62385z2 : std_logic;
SIGNAL nx34299z2 : std_logic;
SIGNAL nx17968z2 : std_logic;
SIGNAL nx16420z2 : std_logic;
SIGNAL nx38712z1 : std_logic;
SIGNAL nx43349z1 : std_logic;
SIGNAL nx22944z1 : std_logic;
SIGNAL nx7370z1 : std_logic;
SIGNAL nx8204z1 : std_logic;
SIGNAL nx23778z1 : std_logic;
SIGNAL nx57409z1 : std_logic;
SIGNAL nx58089z1 : std_logic;
SIGNAL nx42515z1 : std_logic;
SIGNAL nx26941z1 : std_logic;
SIGNAL nx54169z1 : std_logic;
SIGNAL nx54169z2 : std_logic;
SIGNAL nx26941z2 : std_logic;
SIGNAL nx42515z2 : std_logic;
SIGNAL nx58089z2 : std_logic;
SIGNAL nx57409z2 : std_logic;
SIGNAL nx23778z2 : std_logic;
SIGNAL nx8204z2 : std_logic;
SIGNAL nx7370z2 : std_logic;
SIGNAL nx22944z2 : std_logic;
SIGNAL nx38518z1 : std_logic;
SIGNAL nx6613z1 : std_logic;
SIGNAL nx43349z2 : std_logic;
SIGNAL nx38167z1 : std_logic;
SIGNAL nx22471z190 : std_logic;
SIGNAL nx22471z170 : std_logic;
SIGNAL nx22471z171 : std_logic;
SIGNAL \U_5_rtlc_2674_sub_143|nx7466z1\ : std_logic;
SIGNAL \U_5_rtlc_2674_sub_143|nx8865z1\ : std_logic;
SIGNAL \U_5_rtlc_2674_sub_143|nx43253z1\ : std_logic;
SIGNAL \U_5_rtlc_2674_sub_143|nx37857z2\ : std_logic;
SIGNAL nx22471z172 : std_logic;
SIGNAL nx22471z169 : std_logic;
SIGNAL nx22471z179 : std_logic;
SIGNAL nx22471z174 : std_logic;
SIGNAL nx22471z176 : std_logic;
SIGNAL nx22471z178 : std_logic;
SIGNAL nx22471z177 : std_logic;
SIGNAL nx22471z163 : std_logic;
SIGNAL nx22471z173 : std_logic;
SIGNAL nx22471z168 : std_logic;
SIGNAL nx22471z167 : std_logic;
SIGNAL nx22471z175 : std_logic;
SIGNAL nx22471z162 : std_logic;
SIGNAL nx22471z181 : std_logic;
SIGNAL nx22471z180 : std_logic;
SIGNAL nx22471z161 : std_logic;
SIGNAL nx22471z189 : std_logic;
SIGNAL nx22471z188 : std_logic;
SIGNAL nx22471z187 : std_logic;
SIGNAL nx22471z186 : std_logic;
SIGNAL nx22471z185 : std_logic;
SIGNAL nx22471z184 : std_logic;
SIGNAL nx22471z183 : std_logic;
SIGNAL nx22471z182 : std_logic;
SIGNAL nx22471z160 : std_logic;
SIGNAL nx22471z137 : std_logic;
SIGNAL nx22471z136 : std_logic;
SIGNAL nx22471z140 : std_logic;
SIGNAL nx22471z142 : std_logic;
SIGNAL nx22471z141 : std_logic;
SIGNAL nx22471z139 : std_logic;
SIGNAL nx22471z143 : std_logic;
SIGNAL nx22471z144 : std_logic;
SIGNAL nx22471z138 : std_logic;
SIGNAL nx22471z133 : std_logic;
SIGNAL nx22471z134 : std_logic;
SIGNAL nx22471z135 : std_logic;
SIGNAL nx22471z132 : std_logic;
SIGNAL \U_5_rtlc5_7539_sub_45|nx8865z1\ : std_logic;
SIGNAL \U_5_rtlc5_7539_sub_45|nx58827z1\ : std_logic;
SIGNAL \U_5_rtlc5_7539_sub_45|nx43253z1\ : std_logic;
SIGNAL \U_5_rtlc5_7539_sub_45|nx37857z2\ : std_logic;
SIGNAL nx22471z120 : std_logic;
SIGNAL nx22471z158 : std_logic;
SIGNAL nx22471z121 : std_logic;
SIGNAL nx22471z157 : std_logic;
SIGNAL nx22471z156 : std_logic;
SIGNAL nx22471z155 : std_logic;
SIGNAL nx22471z147 : std_logic;
SIGNAL nx22471z146 : std_logic;
SIGNAL nx22471z150 : std_logic;
SIGNAL nx22471z149 : std_logic;
SIGNAL nx22471z152 : std_logic;
SIGNAL nx22471z153 : std_logic;
SIGNAL nx22471z151 : std_logic;
SIGNAL nx22471z154 : std_logic;
SIGNAL nx22471z148 : std_logic;
SIGNAL nx22471z145 : std_logic;
SIGNAL nx22471z131 : std_logic;
SIGNAL nx22471z130 : std_logic;
SIGNAL nx47484z1 : std_logic;
SIGNAL nx1721z1 : std_logic;
SIGNAL nx32667z1 : std_logic;
SIGNAL nx1519z1 : std_logic;
SIGNAL nx33424z1 : std_logic;
SIGNAL nx22471z285 : std_logic;
SIGNAL nx22471z280 : std_logic;
SIGNAL nx22471z281 : std_logic;
SIGNAL nx22471z282 : std_logic;
SIGNAL nx22471z284 : std_logic;
SIGNAL nx22471z227 : std_logic;
SIGNAL nx22471z283 : std_logic;
SIGNAL nx22471z279 : std_logic;
SIGNAL nx22471z286 : std_logic;
SIGNAL nx22471z278 : std_logic;
SIGNAL nx22471z319 : std_logic;
SIGNAL nx22471z320 : std_logic;
SIGNAL nx22471z289 : std_logic;
SIGNAL nx22471z290 : std_logic;
SIGNAL nx22471z292 : std_logic;
SIGNAL nx22471z293 : std_logic;
SIGNAL nx22471z291 : std_logic;
SIGNAL nx22471z288 : std_logic;
SIGNAL nx22471z318 : std_logic;
SIGNAL nx22471z316 : std_logic;
SIGNAL nx22471z317 : std_logic;
SIGNAL nx22471z315 : std_logic;
SIGNAL nx22471z297 : std_logic;
SIGNAL nx22471z296 : std_logic;
SIGNAL nx22471z314 : std_logic;
SIGNAL nx22471z295 : std_logic;
SIGNAL nx22471z257 : std_logic;
SIGNAL nx22471z312 : std_logic;
SIGNAL nx22471z323 : std_logic;
SIGNAL nx22471z324 : std_logic;
SIGNAL nx22471z322 : std_logic;
SIGNAL nx22471z321 : std_logic;
SIGNAL nx22471z313 : std_logic;
SIGNAL nx22471z301 : std_logic;
SIGNAL nx22471z300 : std_logic;
SIGNAL nx22471z299 : std_logic;
SIGNAL nx22471z304 : std_logic;
SIGNAL nx22471z303 : std_logic;
SIGNAL nx22471z302 : std_logic;
SIGNAL nx22471z298 : std_logic;
SIGNAL nx22471z287 : std_logic;
SIGNAL nx22471z277 : std_logic;
SIGNAL nx22471z276 : std_logic;
SIGNAL nx22471z294 : std_logic;
SIGNAL nx22471z275 : std_logic;
SIGNAL nx22471z311 : std_logic;
SIGNAL nx22471z310 : std_logic;
SIGNAL nx22471z309 : std_logic;
SIGNAL nx22471z308 : std_logic;
SIGNAL nx22471z307 : std_logic;
SIGNAL nx22471z306 : std_logic;
SIGNAL nx22471z305 : std_logic;
SIGNAL nx22471z274 : std_logic;
SIGNAL nx22471z272 : std_logic;
SIGNAL nx22471z273 : std_logic;
SIGNAL nx65337z1 : std_logic;
SIGNAL nx49897z1 : std_logic;
SIGNAL nx24918z2 : std_logic;
SIGNAL nx24918z1 : std_logic;
SIGNAL nx822z1 : std_logic;
SIGNAL nx30326z1 : std_logic;
SIGNAL nx51541z1 : std_logic;
SIGNAL nx20393z1 : std_logic;
SIGNAL nx51541z2 : std_logic;
SIGNAL nx30326z2 : std_logic;
SIGNAL nx822z2 : std_logic;
SIGNAL nx24918z3 : std_logic;
SIGNAL nx49897z2 : std_logic;
SIGNAL nx42179z1 : std_logic;
SIGNAL nx65337z2 : std_logic;
SIGNAL nx32104z2 : std_logic;
SIGNAL nx32104z1 : std_logic;
SIGNAL nx16530z1 : std_logic;
SIGNAL nx956z1 : std_logic;
SIGNAL nx14618z1 : std_logic;
SIGNAL nx30192z1 : std_logic;
SIGNAL nx63823z1 : std_logic;
SIGNAL nx51675z1 : std_logic;
SIGNAL nx36101z1 : std_logic;
SIGNAL nx28678z1 : std_logic;
SIGNAL nx4953z1 : std_logic;
SIGNAL nx20527z1 : std_logic;
SIGNAL nx36101z2 : std_logic;
SIGNAL nx51675z2 : std_logic;
SIGNAL nx63823z2 : std_logic;
SIGNAL nx30192z2 : std_logic;
SIGNAL nx14618z2 : std_logic;
SIGNAL nx956z2 : std_logic;
SIGNAL nx16530z2 : std_logic;
SIGNAL nx32104z3 : std_logic;
SIGNAL nx65337z3 : std_logic;
SIGNAL nx39557z1 : std_logic;
SIGNAL nx60054z1 : std_logic;
SIGNAL nx60054z2 : std_logic;
SIGNAL nx60054z3 : std_logic;
SIGNAL nx60054z4 : std_logic;
SIGNAL \U_5_rtlc_6041_inc_155|nx61218z2\ : std_logic;
SIGNAL \U_5_rtlc_6041_inc_155|nx20649z2\ : std_logic;
SIGNAL \U_5_rtlc_6041_inc_155|nx55037z2\ : std_logic;
SIGNAL \U_5_rtlc_6041_inc_155|nx59704z2\ : std_logic;
SIGNAL \U_5_rtlc_6041_inc_155|nx25316z2\ : std_logic;
SIGNAL \U_5_rtlc_6041_inc_155|nx9072z3\ : std_logic;
SIGNAL \U_5_rtlc_6041_inc_155|nx10068z1\ : std_logic;
SIGNAL \U_5_rtlc_6041_inc_155|cout\ : std_logic;
SIGNAL nx19095z2 : std_logic;
SIGNAL nx15293z2 : std_logic;
SIGNAL nx15855z2 : std_logic;
SIGNAL nx65060z2 : std_logic;
SIGNAL nx34864z2 : std_logic;
SIGNAL nx14341z2 : std_logic;
SIGNAL nx22737z1 : std_logic;
SIGNAL nx22592z1 : std_logic;
SIGNAL nx38166z1 : std_logic;
SIGNAL nx59275z1 : std_logic;
SIGNAL nx43701z1 : std_logic;
SIGNAL nx28127z1 : std_logic;
SIGNAL nx52983z1 : std_logic;
SIGNAL nx3021z1 : std_logic;
SIGNAL nx36652z1 : std_logic;
SIGNAL nx36652z2 : std_logic;
SIGNAL nx3021z2 : std_logic;
SIGNAL nx52983z2 : std_logic;
SIGNAL nx28127z2 : std_logic;
SIGNAL nx43701z2 : std_logic;
SIGNAL nx59275z2 : std_logic;
SIGNAL nx38166z2 : std_logic;
SIGNAL nx22592z2 : std_logic;
SIGNAL nx39557z2 : std_logic;
SIGNAL nx22471z114 : std_logic;
SIGNAL nx22471z123 : std_logic;
SIGNAL nx22471z122 : std_logic;
SIGNAL nx22471z119 : std_logic;
SIGNAL nx22471z118 : std_logic;
SIGNAL nx22471z117 : std_logic;
SIGNAL nx22471z116 : std_logic;
SIGNAL nx22471z128 : std_logic;
SIGNAL nx22471z127 : std_logic;
SIGNAL nx22471z126 : std_logic;
SIGNAL nx22471z125 : std_logic;
SIGNAL nx22471z124 : std_logic;
SIGNAL nx22471z115 : std_logic;
SIGNAL nx56260z1 : std_logic;
SIGNAL nx58481z1 : std_logic;
SIGNAL nx24093z1 : std_logic;
SIGNAL nx10295z1 : std_logic;
SIGNAL nx26626z1 : std_logic;
SIGNAL nx4522z1 : std_logic;
SIGNAL nx11809z1 : std_logic;
SIGNAL nx61771z1 : std_logic;
SIGNAL nx24102z2 : std_logic;
SIGNAL nx57733z2 : std_logic;
SIGNAL nx57765z2 : std_logic;
SIGNAL nx42191z2 : std_logic;
SIGNAL nx26617z2 : std_logic;
SIGNAL nx54493z2 : std_logic;
SIGNAL nx22588z2 : std_logic;
SIGNAL nx38162z2 : std_logic;
SIGNAL nx53736z2 : std_logic;
SIGNAL nx61762z1 : std_logic;
SIGNAL nx46188z1 : std_logic;
SIGNAL nx1904z1 : std_logic;
SIGNAL nx22471z129 : std_logic;
SIGNAL nx22471z113 : std_logic;
SIGNAL nx52825z1 : std_logic;
SIGNAL nx36494z1 : std_logic;
SIGNAL nx63430z1 : std_logic;
SIGNAL nx22471z216 : std_logic;
SIGNAL nx33254z1 : std_logic;
SIGNAL nx1349z1 : std_logic;
SIGNAL nx22471z222 : std_logic;
SIGNAL nx22471z217 : std_logic;
SIGNAL nx22471z241 : std_logic;
SIGNAL nx22471z218 : std_logic;
SIGNAL nx22471z221 : std_logic;
SIGNAL nx22471z232 : std_logic;
SIGNAL nx22471z225 : std_logic;
SIGNAL nx22471z224 : std_logic;
SIGNAL nx22471z231 : std_logic;
SIGNAL nx22471z236 : std_logic;
SIGNAL nx22471z235 : std_logic;
SIGNAL nx22471z234 : std_logic;
SIGNAL nx22471z233 : std_logic;
SIGNAL nx22471z226 : std_logic;
SIGNAL nx22471z223 : std_logic;
SIGNAL nx22471z220 : std_logic;
SIGNAL nx22471z215 : std_logic;
SIGNAL nx22471z219 : std_logic;
SIGNAL nx22471z230 : std_logic;
SIGNAL nx22471z239 : std_logic;
SIGNAL nx22471z237 : std_logic;
SIGNAL nx22471z228 : std_logic;
SIGNAL nx22471z213 : std_logic;
SIGNAL nx22471z212 : std_logic;
SIGNAL nx22471z211 : std_logic;
SIGNAL nx22471z252 : std_logic;
SIGNAL nx22471z251 : std_logic;
SIGNAL nx22471z250 : std_logic;
SIGNAL nx22471z254 : std_logic;
SIGNAL nx22471z253 : std_logic;
SIGNAL nx22471z256 : std_logic;
SIGNAL nx22471z255 : std_logic;
SIGNAL nx22471z249 : std_logic;
SIGNAL nx22471z248 : std_logic;
SIGNAL nx22471z247 : std_logic;
SIGNAL nx22471z246 : std_logic;
SIGNAL nx22471z245 : std_logic;
SIGNAL nx22471z244 : std_logic;
SIGNAL nx22471z243 : std_logic;
SIGNAL nx22471z242 : std_logic;
SIGNAL nx22471z210 : std_logic;
SIGNAL nx47784z1 : std_logic;
SIGNAL nx34083z1 : std_logic;
SIGNAL nx62601z1 : std_logic;
SIGNAL nx28213z1 : std_logic;
SIGNAL nx53654z1 : std_logic;
SIGNAL nx22506z1 : std_logic;
SIGNAL nx26699z1 : std_logic;
SIGNAL nx42273z1 : std_logic;
SIGNAL nx25535z2 : std_logic;
SIGNAL nx59166z2 : std_logic;
SIGNAL nx9204z2 : std_logic;
SIGNAL nx40758z2 : std_logic;
SIGNAL nx25184z2 : std_logic;
SIGNAL nx9610z2 : std_logic;
SIGNAL nx24021z2 : std_logic;
SIGNAL nx39595z2 : std_logic;
SIGNAL nx55169z2 : std_logic;
SIGNAL nx60329z1 : std_logic;
SIGNAL nx44755z1 : std_logic;
SIGNAL nx16519z1 : std_logic;
SIGNAL nx22471z209 : std_logic;
SIGNAL nx22471z208 : std_logic;
SIGNAL nx22471z207 : std_logic;
SIGNAL nx22471z206 : std_logic;
SIGNAL nx22471z205 : std_logic;
SIGNAL nx22471z204 : std_logic;
SIGNAL nx22471z203 : std_logic;
SIGNAL nx22471z202 : std_logic;
SIGNAL nx22471z201 : std_logic;
SIGNAL nx22471z200 : std_logic;
SIGNAL nx22471z199 : std_logic;
SIGNAL nx22471z198 : std_logic;
SIGNAL nx22471z197 : std_logic;
SIGNAL nx22471z196 : std_logic;
SIGNAL nx22471z195 : std_logic;
SIGNAL nx22471z194 : std_logic;
SIGNAL nx22471z193 : std_logic;
SIGNAL nx22471z192 : std_logic;
SIGNAL nx22471z271 : std_logic;
SIGNAL nx22471z263 : std_logic;
SIGNAL nx22471z261 : std_logic;
SIGNAL nx22471z262 : std_logic;
SIGNAL nx22471z260 : std_logic;
SIGNAL nx22471z259 : std_logic;
SIGNAL nx22471z269 : std_logic;
SIGNAL nx22471z270 : std_logic;
SIGNAL nx22471z268 : std_logic;
SIGNAL nx22471z267 : std_logic;
SIGNAL nx22471z266 : std_logic;
SIGNAL nx22471z265 : std_logic;
SIGNAL nx22471z264 : std_logic;
SIGNAL nx22471z258 : std_logic;
SIGNAL nx22471z191 : std_logic;
SIGNAL nx22471z112 : std_logic;
SIGNAL \U_8_x3_2_\ : std_logic;
SIGNAL \U_8_reg_x_2_~q\ : std_logic;
SIGNAL \U_8_x3_15_\ : std_logic;
SIGNAL \U_8_reg_x_15_~q\ : std_logic;
SIGNAL \U_8_x3_8_\ : std_logic;
SIGNAL \U_8_reg_x_8_~q\ : std_logic;
SIGNAL \NOT_U_8_x3_1_\ : std_logic;
SIGNAL \U_8_reg_x_1_~q\ : std_logic;
SIGNAL \NOT_U_8_x3_3_\ : std_logic;
SIGNAL \U_8_reg_x_3_~q\ : std_logic;
SIGNAL \U_8_x3_7_\ : std_logic;
SIGNAL \U_8_reg_x_7_~q\ : std_logic;
SIGNAL \U_8_x3_0_\ : std_logic;
SIGNAL \U_8_reg_x_0_~q\ : std_logic;
SIGNAL \U_8_x3_13_\ : std_logic;
SIGNAL \U_8_reg_x_13_~q\ : std_logic;
SIGNAL \NOT_U_8_x3_6_\ : std_logic;
SIGNAL \U_8_reg_x_6_~q\ : std_logic;
SIGNAL nx59601z3 : std_logic;
SIGNAL nx58604z2 : std_logic;
SIGNAL nx57607z2 : std_logic;
SIGNAL nx55611z1 : std_logic;
SIGNAL \NOT_U_8_x3_38_\ : std_logic;
SIGNAL \U_8_reg_x_38_~q\ : std_logic;
SIGNAL \U_8_x3_59_\ : std_logic;
SIGNAL \U_8_reg_x_59_~q\ : std_logic;
SIGNAL \NOT_U_8_x3_52_\ : std_logic;
SIGNAL \U_8_reg_x_52_~q\ : std_logic;
SIGNAL nx42648z1 : std_logic;
SIGNAL \U_8_x3_45_\ : std_logic;
SIGNAL \U_8_reg_x_45_~q\ : std_logic;
SIGNAL nx58604z1 : std_logic;
SIGNAL nx43645z1 : std_logic;
SIGNAL \NOT_U_8_x3_58_\ : std_logic;
SIGNAL \U_8_reg_x_58_~q\ : std_logic;
SIGNAL \U_8_x3_51_\ : std_logic;
SIGNAL \U_8_reg_x_51_~q\ : std_logic;
SIGNAL nx51623z1 : std_logic;
SIGNAL \NOT_U_8_x3_44_\ : std_logic;
SIGNAL \U_8_reg_x_44_~q\ : std_logic;
SIGNAL \U_8_x3_57_\ : std_logic;
SIGNAL \U_8_reg_x_57_~q\ : std_logic;
SIGNAL \NOT_U_8_x3_50_\ : std_logic;
SIGNAL \U_8_reg_x_50_~q\ : std_logic;
SIGNAL nx52620z1 : std_logic;
SIGNAL \U_8_x3_43_\ : std_logic;
SIGNAL \U_8_reg_x_43_~q\ : std_logic;
SIGNAL nx33673z1 : std_logic;
SIGNAL \NOT_U_8_x3_60_\ : std_logic;
SIGNAL \U_8_reg_x_60_~q\ : std_logic;
SIGNAL nx41651z1 : std_logic;
SIGNAL nx60598z3 : std_logic;
SIGNAL \NOT_U_8_x3_36_\ : std_logic;
SIGNAL \U_8_reg_x_36_~q\ : std_logic;
SIGNAL nx60598z1 : std_logic;
SIGNAL \NOT_U_8_x3_53_\ : std_logic;
SIGNAL \U_8_reg_x_53_~q\ : std_logic;
SIGNAL nx30682z1 : std_logic;
SIGNAL \NOT_U_8_x3_63_\ : std_logic;
SIGNAL \U_8_reg_x_63_~q\ : std_logic;
SIGNAL \U_8_x3_56_\ : std_logic;
SIGNAL \U_8_reg_x_56_~q\ : std_logic;
SIGNAL nx46638z1 : std_logic;
SIGNAL \NOT_U_8_x3_49_\ : std_logic;
SIGNAL \U_8_reg_x_49_~q\ : std_logic;
SIGNAL nx31679z1 : std_logic;
SIGNAL \U_8_x3_62_\ : std_logic;
SIGNAL \U_8_reg_x_62_~q\ : std_logic;
SIGNAL \NOT_U_8_x3_55_\ : std_logic;
SIGNAL \U_8_reg_x_55_~q\ : std_logic;
SIGNAL nx47635z1 : std_logic;
SIGNAL \U_8_x3_48_\ : std_logic;
SIGNAL \U_8_reg_x_48_~q\ : std_logic;
SIGNAL nx54614z1 : std_logic;
SIGNAL \NOT_U_8_x3_41_\ : std_logic;
SIGNAL \U_8_reg_x_41_~q\ : std_logic;
SIGNAL nx32676z1 : std_logic;
SIGNAL \NOT_U_8_x3_61_\ : std_logic;
SIGNAL \U_8_reg_x_61_~q\ : std_logic;
SIGNAL \U_8_x3_54_\ : std_logic;
SIGNAL \U_8_reg_x_54_~q\ : std_logic;
SIGNAL nx48632z1 : std_logic;
SIGNAL \NOT_U_8_x3_47_\ : std_logic;
SIGNAL \U_8_reg_x_47_~q\ : std_logic;
SIGNAL nx37663z1 : std_logic;
SIGNAL \U_8_x3_40_\ : std_logic;
SIGNAL \U_8_reg_x_40_~q\ : std_logic;
SIGNAL nx63589z1 : std_logic;
SIGNAL \NOT_U_8_x3_33_\ : std_logic;
SIGNAL \U_8_reg_x_33_~q\ : std_logic;
SIGNAL \U_8_x3_46_\ : std_logic;
SIGNAL \U_8_reg_x_46_~q\ : std_logic;
SIGNAL nx57607z1 : std_logic;
SIGNAL \NOT_U_8_x3_39_\ : std_logic;
SIGNAL \U_8_reg_x_39_~q\ : std_logic;
SIGNAL nx64586z1 : std_logic;
SIGNAL \U_8_x3_32_\ : std_logic;
SIGNAL \U_8_reg_x_32_~q\ : std_logic;
SIGNAL nx7028z1 : std_logic;
SIGNAL \NOT_U_8_x3_25_\ : std_logic;
SIGNAL \U_8_reg_x_25_~q\ : std_logic;
SIGNAL nx47z1 : std_logic;
SIGNAL \NOT_U_8_x3_31_\ : std_logic;
SIGNAL \U_8_reg_x_31_~q\ : std_logic;
SIGNAL nx59601z1 : std_logic;
SIGNAL \U_8_x3_37_\ : std_logic;
SIGNAL \U_8_reg_x_37_~q\ : std_logic;
SIGNAL nx1044z1 : std_logic;
SIGNAL \NOT_U_8_x3_30_\ : std_logic;
SIGNAL \U_8_reg_x_30_~q\ : std_logic;
SIGNAL nx9022z1 : std_logic;
SIGNAL \NOT_U_8_x3_23_\ : std_logic;
SIGNAL \U_8_reg_x_23_~q\ : std_logic;
SIGNAL nx49629z1 : std_logic;
SIGNAL \U_8_x3_29_\ : std_logic;
SIGNAL \U_8_reg_x_29_~q\ : std_logic;
SIGNAL nx53617z1 : std_logic;
SIGNAL nx53617z3 : std_logic;
SIGNAL \NOT_U_8_x3_42_\ : std_logic;
SIGNAL \U_8_reg_x_42_~q\ : std_logic;
SIGNAL nx61595z1 : std_logic;
SIGNAL \U_8_x3_5_\ : std_logic;
SIGNAL \U_8_reg_x_5_~q\ : std_logic;
SIGNAL \U_8_x3_35_\ : std_logic;
SIGNAL \U_8_reg_x_35_~q\ : std_logic;
SIGNAL nx50626z1 : std_logic;
SIGNAL \NOT_U_8_x3_28_\ : std_logic;
SIGNAL \U_8_reg_x_28_~q\ : std_logic;
SIGNAL nx11016z1 : std_logic;
SIGNAL \NOT_U_8_x3_4_\ : std_logic;
SIGNAL \U_8_reg_x_4_~q\ : std_logic;
SIGNAL \U_8_x3_21_\ : std_logic;
SIGNAL \U_8_reg_x_21_~q\ : std_logic;
SIGNAL \NOT_U_8_x3_14_\ : std_logic;
SIGNAL \U_8_reg_x_14_~q\ : std_logic;
SIGNAL nx8025z1 : std_logic;
SIGNAL \U_8_x3_24_\ : std_logic;
SIGNAL \U_8_reg_x_24_~q\ : std_logic;
SIGNAL nx62592z1 : std_logic;
SIGNAL \U_8_x3_34_\ : std_logic;
SIGNAL \U_8_reg_x_34_~q\ : std_logic;
SIGNAL nx5034z1 : std_logic;
SIGNAL \U_8_x3_27_\ : std_logic;
SIGNAL \U_8_reg_x_27_~q\ : std_logic;
SIGNAL nx12013z1 : std_logic;
SIGNAL \NOT_U_8_x3_20_\ : std_logic;
SIGNAL \U_8_reg_x_20_~q\ : std_logic;
SIGNAL nx6031z1 : std_logic;
SIGNAL \U_8_x3_26_\ : std_logic;
SIGNAL \U_8_reg_x_26_~q\ : std_logic;
SIGNAL nx14009z1 : std_logic;
SIGNAL \U_8_x3_19_\ : std_logic;
SIGNAL \U_8_reg_x_19_~q\ : std_logic;
SIGNAL \NOT_U_8_x3_12_\ : std_logic;
SIGNAL \U_8_reg_x_12_~q\ : std_logic;
SIGNAL nx15006z1 : std_logic;
SIGNAL \U_8_x3_18_\ : std_logic;
SIGNAL \U_8_reg_x_18_~q\ : std_logic;
SIGNAL \NOT_U_8_x3_11_\ : std_logic;
SIGNAL \U_8_reg_x_11_~q\ : std_logic;
SIGNAL nx16003z1 : std_logic;
SIGNAL \NOT_U_8_x3_17_\ : std_logic;
SIGNAL \U_8_reg_x_17_~q\ : std_logic;
SIGNAL \U_8_x3_10_\ : std_logic;
SIGNAL \U_8_reg_x_10_~q\ : std_logic;
SIGNAL \NOT_U_8_x3_16_\ : std_logic;
SIGNAL \U_8_reg_x_16_~q\ : std_logic;
SIGNAL \NOT_U_8_x3_9_\ : std_logic;
SIGNAL \U_8_reg_x_9_~q\ : std_logic;
SIGNAL nx10019z1 : std_logic;
SIGNAL \NOT_U_8_x3_22_\ : std_logic;
SIGNAL \U_8_reg_x_22_~q\ : std_logic;
SIGNAL nx40313z1 : std_logic;
SIGNAL nx56371z1 : std_logic;
SIGNAL nx21983z1 : std_logic;
SIGNAL nx59884z2 : std_logic;
SIGNAL nx36800z1 : std_logic;
SIGNAL nx20469z1 : std_logic;
SIGNAL nx21491z2 : std_logic;
SIGNAL nx9657z2 : std_logic;
SIGNAL nx40805z2 : std_logic;
SIGNAL nx41062z2 : std_logic;
SIGNAL nx9914z2 : std_logic;
SIGNAL nx39291z2 : std_logic;
SIGNAL nx29493z1 : std_logic;
SIGNAL nx54865z2 : std_logic;
SIGNAL nx22471z334 : std_logic;
SIGNAL nx22471z340 : std_logic;
SIGNAL vga_next_background_int : std_logic;
SIGNAL nx48711z1 : std_logic;
SIGNAL \U_5_modgen_counter_bg_state_reg_q_0_~q\ : std_logic;
SIGNAL nx49708z1 : std_logic;
SIGNAL \U_5_modgen_counter_bg_state_reg_q_1_~q\ : std_logic;
SIGNAL nx50705z1 : std_logic;
SIGNAL \U_5_modgen_counter_bg_state_reg_q_2_~q\ : std_logic;
SIGNAL nx22471z339 : std_logic;
SIGNAL nx22471z333 : std_logic;
SIGNAL nx22471z332 : std_logic;
SIGNAL nx22471z327 : std_logic;
SIGNAL nx22471z331 : std_logic;
SIGNAL nx22471z330 : std_logic;
SIGNAL nx22471z329 : std_logic;
SIGNAL \U_5_reg_random_sample_22_~0_combout\ : std_logic;
SIGNAL vga_background_magic_int : std_logic;
SIGNAL \U_5_reg_random_sample_22_~q\ : std_logic;
SIGNAL \U_5_reg_random_sample_7_~q\ : std_logic;
SIGNAL \U_5_reg_random_sample_37_~q\ : std_logic;
SIGNAL \U_5_reg_random_sample_52_~0_combout\ : std_logic;
SIGNAL \U_5_reg_random_sample_52_~q\ : std_logic;
SIGNAL nx22471z345 : std_logic;
SIGNAL \U_5_random_lines_bg_7_\ : std_logic;
SIGNAL nx22471z328 : std_logic;
SIGNAL nx22471z326 : std_logic;
SIGNAL nx22471z325 : std_logic;
SIGNAL \U_5_vga_rgb_5n15ss1_7_\ : std_logic;
SIGNAL nx22471z1 : std_logic;
SIGNAL \U_5_reg_vga_rgb_7_~q\ : std_logic;
SIGNAL \U_7_reg_vga_b_7_~feeder_combout\ : std_logic;
SIGNAL \U_7_reg_vga_b_7_~q\ : std_logic;
SIGNAL \U_5_reg_random_sample_6_~0_combout\ : std_logic;
SIGNAL \U_5_reg_random_sample_6_~q\ : std_logic;
SIGNAL \U_5_reg_random_sample_21_~q\ : std_logic;
SIGNAL \U_5_reg_random_sample_51_~q\ : std_logic;
SIGNAL \U_5_reg_random_sample_36_~0_combout\ : std_logic;
SIGNAL \U_5_reg_random_sample_36_~q\ : std_logic;
SIGNAL nx23468z4 : std_logic;
SIGNAL \U_5_random_lines_bg_6_\ : std_logic;
SIGNAL nx23468z3 : std_logic;
SIGNAL nx23468z2 : std_logic;
SIGNAL \U_5_vga_rgb_5n15ss1_6_\ : std_logic;
SIGNAL nx23468z1 : std_logic;
SIGNAL \U_5_reg_vga_rgb_6_~q\ : std_logic;
SIGNAL \U_7_reg_vga_b_6_~feeder_combout\ : std_logic;
SIGNAL \U_7_reg_vga_b_6_~q\ : std_logic;
SIGNAL \U_5_reg_random_sample_20_~0_combout\ : std_logic;
SIGNAL \U_5_reg_random_sample_20_~q\ : std_logic;
SIGNAL \U_5_reg_random_sample_5_~q\ : std_logic;
SIGNAL \U_5_reg_random_sample_35_~q\ : std_logic;
SIGNAL \U_5_reg_random_sample_50_~0_combout\ : std_logic;
SIGNAL \U_5_reg_random_sample_50_~q\ : std_logic;
SIGNAL nx24465z4 : std_logic;
SIGNAL \U_5_random_lines_bg_5_\ : std_logic;
SIGNAL nx24465z3 : std_logic;
SIGNAL nx24465z2 : std_logic;
SIGNAL \U_5_vga_rgb_5n15ss1_5_\ : std_logic;
SIGNAL nx24465z1 : std_logic;
SIGNAL \U_5_reg_vga_rgb_5_~q\ : std_logic;
SIGNAL \U_7_reg_vga_b_5_~feeder_combout\ : std_logic;
SIGNAL \U_7_reg_vga_b_5_~q\ : std_logic;
SIGNAL \U_5_reg_random_sample_4_~0_combout\ : std_logic;
SIGNAL \U_5_reg_random_sample_4_~q\ : std_logic;
SIGNAL \U_5_reg_random_sample_49_~0_combout\ : std_logic;
SIGNAL \U_5_reg_random_sample_49_~q\ : std_logic;
SIGNAL \U_5_reg_random_sample_34_~q\ : std_logic;
SIGNAL nx25462z4 : std_logic;
SIGNAL \U_5_reg_random_sample_19_~q\ : std_logic;
SIGNAL \U_5_random_lines_bg_4_\ : std_logic;
SIGNAL nx25462z3 : std_logic;
SIGNAL nx25462z2 : std_logic;
SIGNAL \U_5_vga_rgb_5n15ss1_4_\ : std_logic;
SIGNAL nx25462z1 : std_logic;
SIGNAL \U_5_reg_vga_rgb_4_~q\ : std_logic;
SIGNAL \U_7_reg_vga_b_4_~feeder_combout\ : std_logic;
SIGNAL \U_7_reg_vga_b_4_~q\ : std_logic;
SIGNAL \U_5_reg_random_sample_33_~0_combout\ : std_logic;
SIGNAL \U_5_reg_random_sample_33_~q\ : std_logic;
SIGNAL \U_5_reg_random_sample_48_~q\ : std_logic;
SIGNAL nx26459z4 : std_logic;
SIGNAL \U_5_reg_random_sample_18_~q\ : std_logic;
SIGNAL \U_5_reg_random_sample_3_~0_combout\ : std_logic;
SIGNAL \U_5_reg_random_sample_3_~q\ : std_logic;
SIGNAL \U_5_random_lines_bg_3_\ : std_logic;
SIGNAL nx26459z3 : std_logic;
SIGNAL nx26459z2 : std_logic;
SIGNAL \U_5_vga_rgb_5n15ss1_3_\ : std_logic;
SIGNAL nx26459z1 : std_logic;
SIGNAL \U_5_reg_vga_rgb_3_~q\ : std_logic;
SIGNAL \U_7_reg_vga_b_3_~feeder_combout\ : std_logic;
SIGNAL \U_7_reg_vga_b_3_~q\ : std_logic;
SIGNAL nx27456z5 : std_logic;
SIGNAL \U_5_reg_random_sample_2_~q\ : std_logic;
SIGNAL nx27456z4 : std_logic;
SIGNAL nx27456z3 : std_logic;
SIGNAL nx27456z2 : std_logic;
SIGNAL nx27456z1 : std_logic;
SIGNAL \U_5_reg_vga_rgb_2_~q\ : std_logic;
SIGNAL \U_7_reg_vga_b_2_~feeder_combout\ : std_logic;
SIGNAL \U_7_reg_vga_b_2_~q\ : std_logic;
SIGNAL \U_5_reg_random_sample_1_~0_combout\ : std_logic;
SIGNAL \U_5_reg_random_sample_1_~q\ : std_logic;
SIGNAL nx28453z2 : std_logic;
SIGNAL nx28453z3 : std_logic;
SIGNAL nx28453z1 : std_logic;
SIGNAL \U_5_reg_vga_rgb_1_~q\ : std_logic;
SIGNAL \U_7_reg_vga_b_1_~q\ : std_logic;
SIGNAL nx29450z3 : std_logic;
SIGNAL \U_5_reg_random_sample_0_~q\ : std_logic;
SIGNAL nx29450z2 : std_logic;
SIGNAL nx29450z1 : std_logic;
SIGNAL \U_5_reg_vga_rgb_0_~q\ : std_logic;
SIGNAL \U_7_reg_vga_b_0_~q\ : std_logic;
SIGNAL nx55169z3 : std_logic;
SIGNAL nx55169z5 : std_logic;
SIGNAL nx55169z4 : std_logic;
SIGNAL \U_4_lat_vblank~combout\ : std_logic;
SIGNAL \U_2_reg_hblank~0_combout\ : std_logic;
SIGNAL \U_2_reg_hblank~q\ : std_logic;
SIGNAL nx48927z1 : std_logic;
SIGNAL \U_1_reg_vga_blank_n~q\ : std_logic;
SIGNAL \U_5_reg_random_sample_12_~0_combout\ : std_logic;
SIGNAL \U_5_reg_random_sample_12_~q\ : std_logic;
SIGNAL \U_5_reg_random_sample_27_~q\ : std_logic;
SIGNAL \U_5_reg_random_sample_57_~q\ : std_logic;
SIGNAL \U_5_reg_random_sample_42_~0_combout\ : std_logic;
SIGNAL \U_5_reg_random_sample_42_~q\ : std_logic;
SIGNAL nx21452z5 : std_logic;
SIGNAL \U_5_random_lines_bg_15_\ : std_logic;
SIGNAL \U_5_reg_random_sample_15_~q\ : std_logic;
SIGNAL nx21452z3 : std_logic;
SIGNAL nx21452z2 : std_logic;
SIGNAL nx21452z4 : std_logic;
SIGNAL \U_5_vga_rgb_5n15ss1_15_\ : std_logic;
SIGNAL nx21452z1 : std_logic;
SIGNAL \U_5_reg_vga_rgb_15_~q\ : std_logic;
SIGNAL \U_7_reg_vga_g_7_~feeder_combout\ : std_logic;
SIGNAL \U_7_reg_vga_g_7_~q\ : std_logic;
SIGNAL \U_5_reg_random_sample_14_~0_combout\ : std_logic;
SIGNAL \U_5_reg_random_sample_14_~q\ : std_logic;
SIGNAL nx20455z2 : std_logic;
SIGNAL \U_5_reg_random_sample_41_~0_combout\ : std_logic;
SIGNAL \U_5_reg_random_sample_41_~q\ : std_logic;
SIGNAL \U_5_reg_random_sample_56_~q\ : std_logic;
SIGNAL nx20455z4 : std_logic;
SIGNAL \U_5_reg_random_sample_26_~q\ : std_logic;
SIGNAL \U_5_reg_random_sample_11_~0_combout\ : std_logic;
SIGNAL \U_5_reg_random_sample_11_~q\ : std_logic;
SIGNAL \U_5_random_lines_bg_14_\ : std_logic;
SIGNAL nx20455z3 : std_logic;
SIGNAL \U_5_vga_rgb_5n15ss1_14_\ : std_logic;
SIGNAL nx20455z1 : std_logic;
SIGNAL \U_5_reg_vga_rgb_14_~q\ : std_logic;
SIGNAL \U_7_reg_vga_g_6_~feeder_combout\ : std_logic;
SIGNAL \U_7_reg_vga_g_6_~q\ : std_logic;
SIGNAL nx19458z3 : std_logic;
SIGNAL \U_5_reg_random_sample_25_~0_combout\ : std_logic;
SIGNAL \U_5_reg_random_sample_25_~q\ : std_logic;
SIGNAL \U_5_reg_random_sample_55_~0_combout\ : std_logic;
SIGNAL \U_5_reg_random_sample_55_~q\ : std_logic;
SIGNAL \U_5_reg_random_sample_40_~q\ : std_logic;
SIGNAL nx19458z4 : std_logic;
SIGNAL \U_5_reg_random_sample_10_~q\ : std_logic;
SIGNAL \U_5_random_lines_bg_13_\ : std_logic;
SIGNAL \U_5_reg_random_sample_13_~q\ : std_logic;
SIGNAL nx19458z2 : std_logic;
SIGNAL \U_5_vga_rgb_5n15ss1_13_\ : std_logic;
SIGNAL nx19458z1 : std_logic;
SIGNAL \U_5_reg_vga_rgb_13_~q\ : std_logic;
SIGNAL \U_7_reg_vga_g_5_~feeder_combout\ : std_logic;
SIGNAL \U_7_reg_vga_g_5_~q\ : std_logic;
SIGNAL nx18461z2 : std_logic;
SIGNAL nx18461z3 : std_logic;
SIGNAL \U_5_reg_random_sample_39_~0_combout\ : std_logic;
SIGNAL \U_5_reg_random_sample_39_~q\ : std_logic;
SIGNAL \U_5_reg_random_sample_54_~q\ : std_logic;
SIGNAL nx18461z4 : std_logic;
SIGNAL \U_5_reg_random_sample_24_~q\ : std_logic;
SIGNAL \U_5_reg_random_sample_9_~0_combout\ : std_logic;
SIGNAL \U_5_reg_random_sample_9_~q\ : std_logic;
SIGNAL \U_5_random_lines_bg_12_\ : std_logic;
SIGNAL \U_5_vga_rgb_5n15ss1_12_\ : std_logic;
SIGNAL nx18461z1 : std_logic;
SIGNAL \U_5_reg_vga_rgb_12_~q\ : std_logic;
SIGNAL \U_7_reg_vga_g_4_~q\ : std_logic;
SIGNAL nx17464z2 : std_logic;
SIGNAL nx17464z3 : std_logic;
SIGNAL \U_5_reg_random_sample_38_~0_combout\ : std_logic;
SIGNAL \U_5_reg_random_sample_38_~q\ : std_logic;
SIGNAL \U_5_reg_random_sample_53_~0_combout\ : std_logic;
SIGNAL \U_5_reg_random_sample_53_~q\ : std_logic;
SIGNAL nx17464z4 : std_logic;
SIGNAL \U_5_reg_random_sample_23_~0_combout\ : std_logic;
SIGNAL \U_5_reg_random_sample_23_~q\ : std_logic;
SIGNAL \U_5_reg_random_sample_8_~q\ : std_logic;
SIGNAL \U_5_random_lines_bg_11_\ : std_logic;
SIGNAL \U_5_vga_rgb_5n15ss1_11_\ : std_logic;
SIGNAL nx17464z1 : std_logic;
SIGNAL \U_5_reg_vga_rgb_11_~q\ : std_logic;
SIGNAL \U_7_reg_vga_g_3_~q\ : std_logic;
SIGNAL \b_0_\ : std_logic;
SIGNAL nx16467z2 : std_logic;
SIGNAL nx16467z3 : std_logic;
SIGNAL \b_1_\ : std_logic;
SIGNAL \U_5_vga_rgb_5n15ss1_10_\ : std_logic;
SIGNAL nx16467z1 : std_logic;
SIGNAL \U_5_reg_vga_rgb_10_~q\ : std_logic;
SIGNAL \U_7_reg_vga_g_2_~feeder_combout\ : std_logic;
SIGNAL \U_7_reg_vga_g_2_~q\ : std_logic;
SIGNAL nx20477z2 : std_logic;
SIGNAL \U_5_vga_rgb_5n15ss1_9_\ : std_logic;
SIGNAL nx20477z1 : std_logic;
SIGNAL \U_5_reg_vga_rgb_9_~q\ : std_logic;
SIGNAL \U_7_reg_vga_g_1_~feeder_combout\ : std_logic;
SIGNAL \U_7_reg_vga_g_1_~q\ : std_logic;
SIGNAL nx21474z2 : std_logic;
SIGNAL \U_5_vga_rgb_5n15ss1_8_\ : std_logic;
SIGNAL nx21474z1 : std_logic;
SIGNAL \U_5_reg_vga_rgb_8_~q\ : std_logic;
SIGNAL \U_7_reg_vga_g_0_~feeder_combout\ : std_logic;
SIGNAL \U_7_reg_vga_g_0_~q\ : std_logic;
SIGNAL nx30427z6 : std_logic;
SIGNAL nx30427z3 : std_logic;
SIGNAL nx30427z5 : std_logic;
SIGNAL \U_5_reg_random_sample_17_~0_combout\ : std_logic;
SIGNAL \U_5_reg_random_sample_17_~q\ : std_logic;
SIGNAL \U_5_reg_random_sample_63_~0_combout\ : std_logic;
SIGNAL \U_5_reg_random_sample_63_~q\ : std_logic;
SIGNAL \U_5_reg_random_sample_47_~0_combout\ : std_logic;
SIGNAL \U_5_reg_random_sample_47_~q\ : std_logic;
SIGNAL nx30427z7 : std_logic;
SIGNAL \U_5_reg_random_sample_32_~q\ : std_logic;
SIGNAL \U_5_random_lines_bg_23_\ : std_logic;
SIGNAL nx30427z4 : std_logic;
SIGNAL nx30427z2 : std_logic;
SIGNAL \U_5_vga_rgb_5n15ss1_23_\ : std_logic;
SIGNAL nx30427z1 : std_logic;
SIGNAL \U_5_reg_vga_rgb_23_~q\ : std_logic;
SIGNAL \U_7_reg_vga_r_7_~feeder_combout\ : std_logic;
SIGNAL \U_7_reg_vga_r_7_~q\ : std_logic;
SIGNAL \U_5_reg_random_sample_16_~0_combout\ : std_logic;
SIGNAL \U_5_reg_random_sample_16_~q\ : std_logic;
SIGNAL \U_5_reg_random_sample_46_~q\ : std_logic;
SIGNAL \U_5_reg_random_sample_62_~feeder_combout\ : std_logic;
SIGNAL \U_5_reg_random_sample_62_~q\ : std_logic;
SIGNAL nx29430z4 : std_logic;
SIGNAL \U_5_reg_random_sample_31_~0_combout\ : std_logic;
SIGNAL \U_5_reg_random_sample_31_~q\ : std_logic;
SIGNAL \U_5_random_lines_bg_22_\ : std_logic;
SIGNAL nx29430z3 : std_logic;
SIGNAL nx29430z2 : std_logic;
SIGNAL \U_5_vga_rgb_5n15ss1_22_\ : std_logic;
SIGNAL nx29430z1 : std_logic;
SIGNAL \U_5_reg_vga_rgb_22_~q\ : std_logic;
SIGNAL \U_7_reg_vga_r_6_~feeder_combout\ : std_logic;
SIGNAL \U_7_reg_vga_r_6_~q\ : std_logic;
SIGNAL nx28433z2 : std_logic;
SIGNAL \U_5_reg_random_sample_45_~q\ : std_logic;
SIGNAL \U_5_reg_random_sample_61_~0_combout\ : std_logic;
SIGNAL \U_5_reg_random_sample_61_~q\ : std_logic;
SIGNAL nx28433z4 : std_logic;
SIGNAL \U_5_reg_random_sample_30_~0_combout\ : std_logic;
SIGNAL \U_5_reg_random_sample_30_~q\ : std_logic;
SIGNAL \U_5_random_lines_bg_21_\ : std_logic;
SIGNAL nx28433z3 : std_logic;
SIGNAL \U_5_vga_rgb_5n15ss1_21_\ : std_logic;
SIGNAL nx28433z1 : std_logic;
SIGNAL \U_5_reg_vga_rgb_21_~q\ : std_logic;
SIGNAL \U_7_reg_vga_r_5_~feeder_combout\ : std_logic;
SIGNAL \U_7_reg_vga_r_5_~q\ : std_logic;
SIGNAL nx27436z2 : std_logic;
SIGNAL \U_5_reg_random_sample_60_~0_combout\ : std_logic;
SIGNAL \U_5_reg_random_sample_60_~q\ : std_logic;
SIGNAL \U_5_reg_random_sample_44_~0_combout\ : std_logic;
SIGNAL \U_5_reg_random_sample_44_~q\ : std_logic;
SIGNAL nx27436z4 : std_logic;
SIGNAL \U_5_reg_random_sample_29_~q\ : std_logic;
SIGNAL \U_5_random_lines_bg_20_\ : std_logic;
SIGNAL nx27436z3 : std_logic;
SIGNAL \U_5_vga_rgb_5n15ss1_20_\ : std_logic;
SIGNAL nx27436z1 : std_logic;
SIGNAL \U_5_reg_vga_rgb_20_~q\ : std_logic;
SIGNAL \U_7_reg_vga_r_4_~q\ : std_logic;
SIGNAL \U_5_reg_random_sample_59_~q\ : std_logic;
SIGNAL \U_5_reg_random_sample_43_~q\ : std_logic;
SIGNAL nx25440z4 : std_logic;
SIGNAL \U_5_reg_random_sample_28_~0_combout\ : std_logic;
SIGNAL \U_5_reg_random_sample_28_~q\ : std_logic;
SIGNAL \U_5_random_lines_bg_19_\ : std_logic;
SIGNAL nx25440z3 : std_logic;
SIGNAL nx25440z2 : std_logic;
SIGNAL \U_5_vga_rgb_5n15ss1_19_\ : std_logic;
SIGNAL nx25440z1 : std_logic;
SIGNAL \U_5_reg_vga_rgb_19_~q\ : std_logic;
SIGNAL \U_7_reg_vga_r_3_~feeder_combout\ : std_logic;
SIGNAL \U_7_reg_vga_r_3_~q\ : std_logic;
SIGNAL nx24443z4 : std_logic;
SIGNAL nx24443z3 : std_logic;
SIGNAL nx24443z2 : std_logic;
SIGNAL nx24443z1 : std_logic;
SIGNAL \U_5_reg_vga_rgb_18_~q\ : std_logic;
SIGNAL \U_7_reg_vga_r_2_~feeder_combout\ : std_logic;
SIGNAL \U_7_reg_vga_r_2_~q\ : std_logic;
SIGNAL nx23446z3 : std_logic;
SIGNAL nx23446z2 : std_logic;
SIGNAL nx23446z1 : std_logic;
SIGNAL \U_5_reg_vga_rgb_17_~q\ : std_logic;
SIGNAL \U_7_reg_vga_r_1_~feeder_combout\ : std_logic;
SIGNAL \U_7_reg_vga_r_1_~q\ : std_logic;
SIGNAL nx22449z3 : std_logic;
SIGNAL nx22449z2 : std_logic;
SIGNAL nx22449z1 : std_logic;
SIGNAL \U_5_reg_vga_rgb_16_~q\ : std_logic;
SIGNAL \U_7_reg_vga_r_0_~feeder_combout\ : std_logic;
SIGNAL \U_7_reg_vga_r_0_~q\ : std_logic;
SIGNAL nx7884z2 : std_logic;
SIGNAL nx7884z4 : std_logic;
SIGNAL nx7884z3 : std_logic;
SIGNAL nx7884z1 : std_logic;
SIGNAL nx7884z5 : std_logic;
SIGNAL \U_4_lat_vga_vsync_n~combout\ : std_logic;
SIGNAL U_5_rtlc0n66 : std_logic_vector(7 DOWNTO 0);
SIGNAL U_5_rtlc0n54 : std_logic_vector(7 DOWNTO 0);
SIGNAL \U_5_rtlc_6041_inc_155|d\ : std_logic_vector(6 DOWNTO 0);
SIGNAL balance_setting_int : std_logic_vector(3 DOWNTO 0);
SIGNAL volume_setting_int : std_logic_vector(3 DOWNTO 0);
SIGNAL \U_5_rtlc_2674_sub_143|d\ : std_logic_vector(4 DOWNTO 0);
SIGNAL average_volume_left_int : std_logic_vector(9 DOWNTO 0);
SIGNAL average_volume_right_int : std_logic_vector(9 DOWNTO 0);
SIGNAL U_5_rtlc5n21760 : std_logic_vector(9 DOWNTO 1);
SIGNAL U_5_rtlc5n21793 : std_logic_vector(9 DOWNTO 1);
SIGNAL \U_5_rtlc5_7539_sub_45|d\ : std_logic_vector(4 DOWNTO 0);
SIGNAL U_5_rtlc5n23737 : std_logic_vector(9 DOWNTO 1);
SIGNAL U_5_rtlc5n22707 : std_logic_vector(4 DOWNTO 1);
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
ww_balance_setting <= balance_setting;
ww_clk65M <= clk65M;
ww_reset_n <= reset_n;
ww_vga_background_magic <= vga_background_magic;
ww_vga_next_background <= vga_next_background;
ww_volume_setting <= volume_setting;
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

-- Location: IOOBUF_X67_Y73_N23
\vga_b_obuf_7_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_7_reg_vga_b_7_~q\,
	devoe => ww_devoe,
	o => \vga_b_obuf_7_~o\);

-- Location: IOOBUF_X58_Y73_N2
\vga_b_obuf_6_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_7_reg_vga_b_6_~q\,
	devoe => ww_devoe,
	o => \vga_b_obuf_6_~o\);

-- Location: IOOBUF_X67_Y73_N16
\vga_b_obuf_5_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_7_reg_vga_b_5_~q\,
	devoe => ww_devoe,
	o => \vga_b_obuf_5_~o\);

-- Location: IOOBUF_X52_Y73_N2
\vga_b_obuf_4_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_7_reg_vga_b_4_~q\,
	devoe => ww_devoe,
	o => \vga_b_obuf_4_~o\);

-- Location: IOOBUF_X65_Y73_N23
\vga_b_obuf_3_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_7_reg_vga_b_3_~q\,
	devoe => ww_devoe,
	o => \vga_b_obuf_3_~o\);

-- Location: IOOBUF_X69_Y73_N23
\vga_b_obuf_2_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_7_reg_vga_b_2_~q\,
	devoe => ww_devoe,
	o => \vga_b_obuf_2_~o\);

-- Location: IOOBUF_X54_Y73_N9
\vga_b_obuf_1_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_7_reg_vga_b_1_~q\,
	devoe => ww_devoe,
	o => \vga_b_obuf_1_~o\);

-- Location: IOOBUF_X58_Y73_N23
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

-- Location: IOOBUF_X81_Y73_N9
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

-- Location: IOOBUF_X54_Y73_N2
\vga_g_obuf_7_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_7_reg_vga_g_7_~q\,
	devoe => ww_devoe,
	o => \vga_g_obuf_7_~o\);

-- Location: IOOBUF_X33_Y73_N9
\vga_g_obuf_6_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_7_reg_vga_g_6_~q\,
	devoe => ww_devoe,
	o => \vga_g_obuf_6_~o\);

-- Location: IOOBUF_X69_Y73_N16
\vga_g_obuf_5_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_7_reg_vga_g_5_~q\,
	devoe => ww_devoe,
	o => \vga_g_obuf_5_~o\);

-- Location: IOOBUF_X42_Y73_N9
\vga_g_obuf_4_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_7_reg_vga_g_4_~q\,
	devoe => ww_devoe,
	o => \vga_g_obuf_4_~o\);

-- Location: IOOBUF_X85_Y73_N23
\vga_g_obuf_3_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_7_reg_vga_g_3_~q\,
	devoe => ww_devoe,
	o => \vga_g_obuf_3_~o\);

-- Location: IOOBUF_X60_Y73_N16
\vga_g_obuf_2_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_7_reg_vga_g_2_~q\,
	devoe => ww_devoe,
	o => \vga_g_obuf_2_~o\);

-- Location: IOOBUF_X60_Y73_N2
\vga_g_obuf_1_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_7_reg_vga_g_1_~q\,
	devoe => ww_devoe,
	o => \vga_g_obuf_1_~o\);

-- Location: IOOBUF_X62_Y73_N16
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

-- Location: IOOBUF_X47_Y73_N2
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

-- Location: IOOBUF_X38_Y73_N2
\vga_r_obuf_7_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_7_reg_vga_r_7_~q\,
	devoe => ww_devoe,
	o => \vga_r_obuf_7_~o\);

-- Location: IOOBUF_X33_Y73_N2
\vga_r_obuf_6_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_7_reg_vga_r_6_~q\,
	devoe => ww_devoe,
	o => \vga_r_obuf_6_~o\);

-- Location: IOOBUF_X81_Y73_N2
\vga_r_obuf_5_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_7_reg_vga_r_5_~q\,
	devoe => ww_devoe,
	o => \vga_r_obuf_5_~o\);

-- Location: IOOBUF_X40_Y73_N9
\vga_r_obuf_4_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_7_reg_vga_r_4_~q\,
	devoe => ww_devoe,
	o => \vga_r_obuf_4_~o\);

-- Location: IOOBUF_X60_Y73_N23
\vga_r_obuf_3_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_7_reg_vga_r_3_~q\,
	devoe => ww_devoe,
	o => \vga_r_obuf_3_~o\);

-- Location: IOOBUF_X0_Y55_N16
\vga_r_obuf_2_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_7_reg_vga_r_2_~q\,
	devoe => ww_devoe,
	o => \vga_r_obuf_2_~o\);

-- Location: IOOBUF_X72_Y73_N2
\vga_r_obuf_1_\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_7_reg_vga_r_1_~q\,
	devoe => ww_devoe,
	o => \vga_r_obuf_1_~o\);

-- Location: IOOBUF_X72_Y73_N23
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

-- Location: IOOBUF_X1_Y0_N23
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

-- Location: IOOBUF_X62_Y0_N23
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

-- Location: LCCOMB_X67_Y54_N4
ix768_fadd : cycloneive_lcell_comb
-- Equation(s):
-- \inc_d_0__dup_790\ = \reg_q_0__dup_11~q\ $ (VCC)
-- nx5635z1 = CARRY(\reg_q_0__dup_11~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_0__dup_11~q\,
	datad => VCC,
	combout => \inc_d_0__dup_790\,
	cout => nx5635z1);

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

-- Location: LCCOMB_X67_Y54_N16
ix780_fadd : cycloneive_lcell_comb
-- Equation(s):
-- \inc_d_6__dup_802\ = (\reg_q_6__dup_5~q\ & (nx36026z1 $ (GND))) # (!\reg_q_6__dup_5~q\ & (!nx36026z1 & VCC))
-- nx51600z1 = CARRY((\reg_q_6__dup_5~q\ & !nx36026z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_6__dup_5~q\,
	datad => VCC,
	cin => nx36026z1,
	combout => \inc_d_6__dup_802\,
	cout => nx51600z1);

-- Location: LCCOMB_X67_Y54_N18
ix782_fadd : cycloneive_lcell_comb
-- Equation(s):
-- \inc_d_7__dup_804\ = (\reg_q_7__dup_4~q\ & (!nx51600z1)) # (!\reg_q_7__dup_4~q\ & ((nx51600z1) # (GND)))
-- nx63898z1 = CARRY((!nx51600z1) # (!\reg_q_7__dup_4~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_7__dup_4~q\,
	datad => VCC,
	cin => nx51600z1,
	combout => \inc_d_7__dup_804\,
	cout => nx63898z1);

-- Location: FF_X67_Y54_N19
\reg_q_7__dup_4\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \inc_d_7__dup_804\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sclr => nx50729z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_q_7__dup_4~q\);

-- Location: LCCOMB_X67_Y54_N2
ix50729z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx50729z3 = (!\reg_q_7__dup_4~q\ & (\reg_q_6__dup_5~q\ & (!\reg_q_4__dup_7~q\ & !\reg_q_5__dup_6~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_7__dup_4~q\,
	datab => \reg_q_6__dup_5~q\,
	datac => \reg_q_4__dup_7~q\,
	datad => \reg_q_5__dup_6~q\,
	combout => nx50729z3);

-- Location: LCCOMB_X67_Y54_N28
ix50729z49272 : cycloneive_lcell_comb
-- Equation(s):
-- nx50729z5 = (!\reg_q_2__dup_9~q\ & (!\reg_q_3__dup_8~q\ & (!\reg_q_0__dup_11~q\ & !\reg_q_1__dup_10~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_2__dup_9~q\,
	datab => \reg_q_3__dup_8~q\,
	datac => \reg_q_0__dup_11~q\,
	datad => \reg_q_1__dup_10~q\,
	combout => nx50729z5);

-- Location: LCCOMB_X67_Y54_N20
ix784_fadd : cycloneive_lcell_comb
-- Equation(s):
-- \inc_d_8__dup_806\ = (\reg_q_8__dup_3~q\ & (nx63898z1 $ (GND))) # (!\reg_q_8__dup_3~q\ & (!nx63898z1 & VCC))
-- nx48324z1 = CARRY((\reg_q_8__dup_3~q\ & !nx63898z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_8__dup_3~q\,
	datad => VCC,
	cin => nx63898z1,
	combout => \inc_d_8__dup_806\,
	cout => nx48324z1);

-- Location: FF_X67_Y54_N21
\reg_q_8__dup_3\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \inc_d_8__dup_806\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sclr => nx50729z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_q_8__dup_3~q\);

-- Location: LCCOMB_X67_Y54_N22
ix786_fadd : cycloneive_lcell_comb
-- Equation(s):
-- \inc_d_9__dup_808\ = (\reg_q_9__dup_2~q\ & (!nx48324z1)) # (!\reg_q_9__dup_2~q\ & ((nx48324z1) # (GND)))
-- nx32750z1 = CARRY((!nx48324z1) # (!\reg_q_9__dup_2~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_9__dup_2~q\,
	datad => VCC,
	cin => nx48324z1,
	combout => \inc_d_9__dup_808\,
	cout => nx32750z1);

-- Location: FF_X67_Y54_N23
\reg_q_9__dup_2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \inc_d_9__dup_808\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sclr => nx50729z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_q_9__dup_2~q\);

-- Location: LCCOMB_X67_Y54_N24
ix788_fadd : cycloneive_lcell_comb
-- Equation(s):
-- \inc_d_10__dup_810\ = (\reg_q_10__dup_1~q\ & (nx32750z1 $ (GND))) # (!\reg_q_10__dup_1~q\ & (!nx32750z1 & VCC))
-- nx24963z1 = CARRY((\reg_q_10__dup_1~q\ & !nx32750z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_10__dup_1~q\,
	datad => VCC,
	cin => nx32750z1,
	combout => \inc_d_10__dup_810\,
	cout => nx24963z1);

-- Location: FF_X67_Y54_N25
\reg_q_10__dup_1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \inc_d_10__dup_810\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sclr => nx50729z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_q_10__dup_1~q\);

-- Location: LCCOMB_X67_Y54_N26
ix789_fadd : cycloneive_lcell_comb
-- Equation(s):
-- \inc_d_11__dup_812\ = \reg_q_11__dup_0~q\ $ (nx24963z1)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_11__dup_0~q\,
	cin => nx24963z1,
	combout => \inc_d_11__dup_812\);

-- Location: FF_X67_Y54_N27
\reg_q_11__dup_0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \inc_d_11__dup_812\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sclr => nx50729z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_q_11__dup_0~q\);

-- Location: LCCOMB_X67_Y54_N0
ix50729z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx50729z2 = (!\reg_q_9__dup_2~q\ & (\reg_q_8__dup_3~q\ & (!\reg_q_11__dup_0~q\ & \reg_q_10__dup_1~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_9__dup_2~q\,
	datab => \reg_q_8__dup_3~q\,
	datac => \reg_q_11__dup_0~q\,
	datad => \reg_q_10__dup_1~q\,
	combout => nx50729z2);

-- Location: LCCOMB_X67_Y54_N30
ix50729z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx50729z1 = (nx50729z3 & (nx50729z5 & nx50729z2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx50729z3,
	datac => nx50729z5,
	datad => nx50729z2,
	combout => nx50729z1);

-- Location: FF_X67_Y54_N5
\reg_q_0__dup_11\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \inc_d_0__dup_790\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sclr => nx50729z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_q_0__dup_11~q\);

-- Location: LCCOMB_X67_Y54_N6
ix770_fadd : cycloneive_lcell_comb
-- Equation(s):
-- \inc_d_1__dup_792\ = (\reg_q_1__dup_10~q\ & (!nx5635z1)) # (!\reg_q_1__dup_10~q\ & ((nx5635z1) # (GND)))
-- nx44327z1 = CARRY((!nx5635z1) # (!\reg_q_1__dup_10~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_1__dup_10~q\,
	datad => VCC,
	cin => nx5635z1,
	combout => \inc_d_1__dup_792\,
	cout => nx44327z1);

-- Location: FF_X67_Y54_N7
\reg_q_1__dup_10\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \inc_d_1__dup_792\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sclr => nx50729z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_q_1__dup_10~q\);

-- Location: LCCOMB_X67_Y54_N8
ix772_fadd : cycloneive_lcell_comb
-- Equation(s):
-- \inc_d_2__dup_794\ = (\reg_q_2__dup_9~q\ & (nx44327z1 $ (GND))) # (!\reg_q_2__dup_9~q\ & (!nx44327z1 & VCC))
-- nx28753z1 = CARRY((\reg_q_2__dup_9~q\ & !nx44327z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_2__dup_9~q\,
	datad => VCC,
	cin => nx44327z1,
	combout => \inc_d_2__dup_794\,
	cout => nx28753z1);

-- Location: FF_X67_Y54_N9
\reg_q_2__dup_9\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \inc_d_2__dup_794\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sclr => nx50729z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_q_2__dup_9~q\);

-- Location: LCCOMB_X67_Y54_N10
ix774_fadd : cycloneive_lcell_comb
-- Equation(s):
-- \inc_d_3__dup_796\ = (\reg_q_3__dup_8~q\ & (!nx28753z1)) # (!\reg_q_3__dup_8~q\ & ((nx28753z1) # (GND)))
-- nx13179z1 = CARRY((!nx28753z1) # (!\reg_q_3__dup_8~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_3__dup_8~q\,
	datad => VCC,
	cin => nx28753z1,
	combout => \inc_d_3__dup_796\,
	cout => nx13179z1);

-- Location: FF_X67_Y54_N11
\reg_q_3__dup_8\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \inc_d_3__dup_796\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sclr => nx50729z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_q_3__dup_8~q\);

-- Location: LCCOMB_X67_Y54_N12
ix776_fadd : cycloneive_lcell_comb
-- Equation(s):
-- \inc_d_4__dup_798\ = (\reg_q_4__dup_7~q\ & (nx13179z1 $ (GND))) # (!\reg_q_4__dup_7~q\ & (!nx13179z1 & VCC))
-- nx2395z1 = CARRY((\reg_q_4__dup_7~q\ & !nx13179z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_4__dup_7~q\,
	datad => VCC,
	cin => nx13179z1,
	combout => \inc_d_4__dup_798\,
	cout => nx2395z1);

-- Location: FF_X67_Y54_N13
\reg_q_4__dup_7\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \inc_d_4__dup_798\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sclr => nx50729z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_q_4__dup_7~q\);

-- Location: LCCOMB_X67_Y54_N14
ix778_fadd : cycloneive_lcell_comb
-- Equation(s):
-- \inc_d_5__dup_800\ = (\reg_q_5__dup_6~q\ & (!nx2395z1)) # (!\reg_q_5__dup_6~q\ & ((nx2395z1) # (GND)))
-- nx36026z1 = CARRY((!nx2395z1) # (!\reg_q_5__dup_6~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_5__dup_6~q\,
	datad => VCC,
	cin => nx2395z1,
	combout => \inc_d_5__dup_800\,
	cout => nx36026z1);

-- Location: FF_X67_Y54_N15
\reg_q_5__dup_6\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \inc_d_5__dup_800\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sclr => nx50729z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_q_5__dup_6~q\);

-- Location: FF_X67_Y54_N17
\reg_q_6__dup_5\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \inc_d_6__dup_802\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sclr => nx50729z1,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_q_6__dup_5~q\);

-- Location: LCCOMB_X63_Y52_N26
ix41095z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx41095z3 = (\reg_q_6__dup_5~q\) # (\reg_q_5__dup_6~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_6__dup_5~q\,
	datad => \reg_q_5__dup_6~q\,
	combout => nx41095z3);

-- Location: LCCOMB_X67_Y55_N2
ix41095z49274 : cycloneive_lcell_comb
-- Equation(s):
-- nx41095z6 = (\reg_q_7__dup_4~q\) # ((\reg_q_6__dup_5~q\) # ((\reg_q_5__dup_6~q\) # (\reg_q_8__dup_3~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_7__dup_4~q\,
	datab => \reg_q_6__dup_5~q\,
	datac => \reg_q_5__dup_6~q\,
	datad => \reg_q_8__dup_3~q\,
	combout => nx41095z6);

-- Location: LCCOMB_X67_Y55_N0
ix41095z49273 : cycloneive_lcell_comb
-- Equation(s):
-- nx41095z5 = (\reg_q_3__dup_8~q\ & \reg_q_4__dup_7~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_3__dup_8~q\,
	datac => \reg_q_4__dup_7~q\,
	combout => nx41095z5);

-- Location: LCCOMB_X67_Y55_N28
ix41095z49272 : cycloneive_lcell_comb
-- Equation(s):
-- nx41095z4 = (!\reg_q_11__dup_0~q\ & (\reg_q_10__dup_1~q\ & ((nx41095z6) # (nx41095z5))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_11__dup_0~q\,
	datab => \reg_q_10__dup_1~q\,
	datac => nx41095z6,
	datad => nx41095z5,
	combout => nx41095z4);

-- Location: LCCOMB_X66_Y52_N0
ix41095z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx41095z2 = (\reg_q_8__dup_3~q\) # (\reg_q_9__dup_2~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \reg_q_8__dup_3~q\,
	datad => \reg_q_9__dup_2~q\,
	combout => nx41095z2);

-- Location: LCCOMB_X62_Y48_N6
ix41095z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx41095z1 = (nx41095z4 & (!nx41095z2 & ((!\reg_q_7__dup_4~q\) # (!nx41095z3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx41095z3,
	datab => nx41095z4,
	datac => \reg_q_7__dup_4~q\,
	datad => nx41095z2,
	combout => nx41095z1);

-- Location: FF_X62_Y48_N7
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

-- Location: LCCOMB_X62_Y48_N8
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

-- Location: LCCOMB_X62_Y48_N18
ix22_fadd : cycloneive_lcell_comb
-- Equation(s):
-- \inc_d_5_\ = (\reg_q_5_~q\ & (!nx58827z1)) # (!\reg_q_5_~q\ & ((nx58827z1) # (GND)))
-- nx37857z1 = CARRY((!nx58827z1) # (!\reg_q_5_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_5_~q\,
	datad => VCC,
	cin => nx58827z1,
	combout => \inc_d_5_\,
	cout => nx37857z1);

-- Location: LCCOMB_X62_Y48_N20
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

-- Location: FF_X63_Y48_N9
\reg_q_6_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_U_2_reg_vga_hsync_n~q\,
	asdata => \inc_d_6_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sclr => nx52268z2,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_q_6_~q\);

-- Location: LCCOMB_X62_Y48_N22
ix30_fadd : cycloneive_lcell_comb
-- Equation(s):
-- \inc_d_7_\ = (\reg_q_7_~q\ & (!nx21526z1)) # (!\reg_q_7_~q\ & ((nx21526z1) # (GND)))
-- nx12862z1 = CARRY((!nx21526z1) # (!\reg_q_7_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_7_~q\,
	datad => VCC,
	cin => nx21526z1,
	combout => \inc_d_7_\,
	cout => nx12862z1);

-- Location: FF_X62_Y48_N23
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
	sclr => nx52268z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_q_7_~q\);

-- Location: LCCOMB_X62_Y48_N24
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

-- Location: FF_X62_Y48_N25
\reg_q_8_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_U_2_reg_vga_hsync_n~q\,
	d => \inc_d_8_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sclr => nx52268z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_q_8_~q\);

-- Location: LCCOMB_X62_Y48_N26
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

-- Location: FF_X62_Y48_N27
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
	sclr => nx52268z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_q_9_~q\);

-- Location: LCCOMB_X62_Y48_N28
ix53_fadd : cycloneive_lcell_comb
-- Equation(s):
-- \inc_d_10_\ = (\reg_q_10_~q\ & (nx40133z1 $ (GND))) # (!\reg_q_10_~q\ & (!nx40133z1 & VCC))
-- nx55707z1 = CARRY((\reg_q_10_~q\ & !nx40133z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_10_~q\,
	datad => VCC,
	cin => nx40133z1,
	combout => \inc_d_10_\,
	cout => nx55707z1);

-- Location: FF_X63_Y48_N21
\reg_q_10_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_U_2_reg_vga_hsync_n~q\,
	asdata => \inc_d_10_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sclr => nx52268z2,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_q_10_~q\);

-- Location: LCCOMB_X63_Y48_N30
ix52268z49274 : cycloneive_lcell_comb
-- Equation(s):
-- nx52268z6 = (\reg_q_9_~q\ & \reg_q_8_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \reg_q_9_~q\,
	datad => \reg_q_8_~q\,
	combout => nx52268z6);

-- Location: LCCOMB_X62_Y54_N16
ix52268z49273 : cycloneive_lcell_comb
-- Equation(s):
-- nx52268z5 = (\reg_q_0_~q\ & !\reg_q_1_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \reg_q_0_~q\,
	datad => \reg_q_1_~q\,
	combout => nx52268z5);

-- Location: LCCOMB_X62_Y48_N0
ix52268z49272 : cycloneive_lcell_comb
-- Equation(s):
-- nx52268z4 = (\reg_q_2_~q\ & (nx52268z5 & (\reg_q_5_~q\ & !\reg_q_3_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_2_~q\,
	datab => nx52268z5,
	datac => \reg_q_5_~q\,
	datad => \reg_q_3_~q\,
	combout => nx52268z4);

-- Location: LCCOMB_X62_Y48_N30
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

-- Location: FF_X63_Y48_N23
\reg_q_11_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_U_2_reg_vga_hsync_n~q\,
	asdata => \inc_d_11_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sclr => nx52268z2,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_q_11_~q\);

-- Location: LCCOMB_X62_Y48_N2
ix52268z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx52268z3 = (!\reg_q_11_~q\ & (!\reg_q_6_~q\ & (!\reg_q_7_~q\ & !\reg_q_4_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_11_~q\,
	datab => \reg_q_6_~q\,
	datac => \reg_q_7_~q\,
	datad => \reg_q_4_~q\,
	combout => nx52268z3);

-- Location: LCCOMB_X62_Y48_N4
ix52268z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx52268z2 = (!\reg_q_10_~q\ & (nx52268z6 & (nx52268z4 & nx52268z3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_10_~q\,
	datab => nx52268z6,
	datac => nx52268z4,
	datad => nx52268z3,
	combout => nx52268z2);

-- Location: FF_X62_Y48_N9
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
	sclr => nx52268z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_q_0_~q\);

-- Location: LCCOMB_X62_Y48_N10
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

-- Location: FF_X63_Y48_N7
\reg_q_1_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_U_2_reg_vga_hsync_n~q\,
	asdata => \inc_d_1_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sclr => nx52268z2,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_q_1_~q\);

-- Location: LCCOMB_X62_Y48_N12
ix10_fadd : cycloneive_lcell_comb
-- Equation(s):
-- \inc_d_2_\ = (\reg_q_2_~q\ & (nx39256z1 $ (GND))) # (!\reg_q_2_~q\ & (!nx39256z1 & VCC))
-- nx57428z1 = CARRY((\reg_q_2_~q\ & !nx39256z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_2_~q\,
	datad => VCC,
	cin => nx39256z1,
	combout => \inc_d_2_\,
	cout => nx57428z1);

-- Location: FF_X63_Y48_N3
\reg_q_2_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_U_2_reg_vga_hsync_n~q\,
	asdata => \inc_d_2_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sclr => nx52268z2,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_q_2_~q\);

-- Location: LCCOMB_X62_Y48_N14
ix14_fadd : cycloneive_lcell_comb
-- Equation(s):
-- \inc_d_3_\ = (\reg_q_3_~q\ & (!nx57428z1)) # (!\reg_q_3_~q\ & ((nx57428z1) # (GND)))
-- nx23040z1 = CARRY((!nx57428z1) # (!\reg_q_3_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_3_~q\,
	datad => VCC,
	cin => nx57428z1,
	combout => \inc_d_3_\,
	cout => nx23040z1);

-- Location: FF_X63_Y48_N25
\reg_q_3_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_U_2_reg_vga_hsync_n~q\,
	asdata => \inc_d_3_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sclr => nx52268z2,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_q_3_~q\);

-- Location: LCCOMB_X62_Y48_N16
ix18_fadd : cycloneive_lcell_comb
-- Equation(s):
-- \inc_d_4_\ = (\reg_q_4_~q\ & (nx23040z1 $ (GND))) # (!\reg_q_4_~q\ & (!nx23040z1 & VCC))
-- nx58827z1 = CARRY((\reg_q_4_~q\ & !nx23040z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_4_~q\,
	datad => VCC,
	cin => nx23040z1,
	combout => \inc_d_4_\,
	cout => nx58827z1);

-- Location: FF_X63_Y48_N29
\reg_q_4_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \ALT_INV_U_2_reg_vga_hsync_n~q\,
	asdata => \inc_d_4_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sclr => nx52268z2,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_q_4_~q\);

-- Location: FF_X62_Y48_N19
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
	sclr => nx52268z2,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \reg_q_5_~q\);

-- Location: LCCOMB_X59_Y52_N0
ix22471z49321 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z54 = (\reg_q_2_~q\) # ((\reg_q_4_~q\) # (\reg_q_3_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_2_~q\,
	datac => \reg_q_4_~q\,
	datad => \reg_q_3_~q\,
	combout => nx22471z54);

-- Location: LCCOMB_X59_Y52_N2
ix22471z49320 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z53 = (((!nx22471z54 & !\reg_q_1_~q\)) # (!\reg_q_6_~q\)) # (!\reg_q_5_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111101111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_5_~q\,
	datab => nx22471z54,
	datac => \reg_q_6_~q\,
	datad => \reg_q_1_~q\,
	combout => nx22471z53);

-- Location: LCCOMB_X66_Y53_N12
ix22471z49333 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z66 = (\reg_q_4__dup_7~q\ & \reg_q_5__dup_6~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_4__dup_7~q\,
	datac => \reg_q_5__dup_6~q\,
	combout => nx22471z66);

-- Location: LCCOMB_X67_Y55_N6
ix22471z49286 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z18 = (\reg_q_9__dup_2~q\) # ((\reg_q_10__dup_1~q\) # (\reg_q_11__dup_0~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_9__dup_2~q\,
	datac => \reg_q_10__dup_1~q\,
	datad => \reg_q_11__dup_0~q\,
	combout => nx22471z18);

-- Location: LCCOMB_X66_Y53_N2
ix22471z49377 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z111 = (!nx22471z66 & (!nx22471z18 & (!\reg_q_6__dup_5~q\ & !\reg_q_7__dup_4~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z66,
	datab => nx22471z18,
	datac => \reg_q_6__dup_5~q\,
	datad => \reg_q_7__dup_4~q\,
	combout => nx22471z111);

-- Location: LCCOMB_X57_Y52_N0
ix22471z49328 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z61 = (\reg_q_8_~q\) # (\reg_q_7_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \reg_q_8_~q\,
	datad => \reg_q_7_~q\,
	combout => nx22471z61);

-- Location: LCCOMB_X57_Y52_N2
ix22471z49327 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z60 = (\reg_q_9_~q\) # ((nx22471z61) # ((\reg_q_10_~q\) # (\reg_q_11_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_9_~q\,
	datab => nx22471z61,
	datac => \reg_q_10_~q\,
	datad => \reg_q_11_~q\,
	combout => nx22471z60);

-- Location: LCCOMB_X63_Y48_N2
ix22471z49274 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z6 = (\reg_q_2_~q\) # (\reg_q_3_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \reg_q_2_~q\,
	datad => \reg_q_3_~q\,
	combout => nx22471z6);

-- Location: LCCOMB_X63_Y51_N22
ix22471z49326 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z59 = (!nx22471z60 & (((!\reg_q_1_~q\ & !nx22471z6)) # (!\reg_q_4_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000100010011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_4_~q\,
	datab => nx22471z60,
	datac => \reg_q_1_~q\,
	datad => nx22471z6,
	combout => nx22471z59);

-- Location: LCCOMB_X67_Y52_N6
ix22471z49376 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z110 = (!nx22471z53 & (\reg_q_8__dup_3~q\ & (nx22471z111 & nx22471z59)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z53,
	datab => \reg_q_8__dup_3~q\,
	datac => nx22471z111,
	datad => nx22471z59,
	combout => nx22471z110);

-- Location: LCCOMB_X66_Y51_N24
ix22471z49375 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z109 = (\reg_q_6__dup_5~q\ & \reg_q_7__dup_4~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \reg_q_6__dup_5~q\,
	datad => \reg_q_7__dup_4~q\,
	combout => nx22471z109);

-- Location: LCCOMB_X65_Y53_N20
ix22471z49373 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z107 = ((!\reg_q_3__dup_8~q\ & ((!\reg_q_2__dup_9~q\) # (!\reg_q_1__dup_10~q\)))) # (!\reg_q_4__dup_7~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001111101011111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_3__dup_8~q\,
	datab => \reg_q_1__dup_10~q\,
	datac => \reg_q_4__dup_7~q\,
	datad => \reg_q_2__dup_9~q\,
	combout => nx22471z107);

-- Location: LCCOMB_X66_Y51_N26
ix22471z49374 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z108 = (!nx41095z2 & (((!\reg_q_5__dup_6~q\ & nx22471z107)) # (!nx22471z109)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001010100010001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx41095z2,
	datab => nx22471z109,
	datac => \reg_q_5__dup_6~q\,
	datad => nx22471z107,
	combout => nx22471z108);

-- Location: LCCOMB_X63_Y48_N28
ix22471z49300 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z33 = (\reg_q_4_~q\) # (\reg_q_5_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \reg_q_4_~q\,
	datad => \reg_q_5_~q\,
	combout => nx22471z33);

-- Location: LCCOMB_X63_Y51_N6
ix22471z49339 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z72 = ((!\reg_q_1_~q\ & !\reg_q_2_~q\)) # (!\reg_q_3_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001101110111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_1_~q\,
	datab => \reg_q_3_~q\,
	datad => \reg_q_2_~q\,
	combout => nx22471z72);

-- Location: LCCOMB_X63_Y51_N8
ix22471z49338 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z71 = (!nx22471z60 & (((!nx22471z33 & nx22471z72)) # (!\reg_q_6_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001100000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z33,
	datab => nx22471z60,
	datac => \reg_q_6_~q\,
	datad => nx22471z72,
	combout => nx22471z71);

-- Location: LCCOMB_X63_Y51_N10
ix22471z49337 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z70 = (\reg_q_4_~q\ & \reg_q_5_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_4_~q\,
	datac => \reg_q_5_~q\,
	combout => nx22471z70);

-- Location: LCCOMB_X63_Y51_N0
ix22471z49336 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z69 = (\reg_q_1_~q\) # (\reg_q_2_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_1_~q\,
	datad => \reg_q_2_~q\,
	combout => nx22471z69);

-- Location: LCCOMB_X63_Y48_N4
ix22471z49335 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z68 = (\reg_q_6_~q\) # (\reg_q_7_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \reg_q_6_~q\,
	datad => \reg_q_7_~q\,
	combout => nx22471z68);

-- Location: LCCOMB_X63_Y51_N12
ix22471z49334 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z67 = (!nx22471z68 & (((!\reg_q_3_~q\) # (!nx22471z69)) # (!nx22471z70)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000011100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z70,
	datab => nx22471z69,
	datac => nx22471z68,
	datad => \reg_q_3_~q\,
	combout => nx22471z67);

-- Location: LCCOMB_X66_Y52_N2
ix22471z49331 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z64 = (\reg_q_7__dup_4~q\ & \reg_q_8__dup_3~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_7__dup_4~q\,
	datac => \reg_q_8__dup_3~q\,
	combout => nx22471z64);

-- Location: LCCOMB_X66_Y51_N6
ix22471z49372 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z106 = (!nx22471z18 & (((!nx41095z3 & nx22471z107)) # (!nx22471z64)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001010100010001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z18,
	datab => nx22471z64,
	datac => nx41095z3,
	datad => nx22471z107,
	combout => nx22471z106);

-- Location: LCCOMB_X66_Y51_N20
ix22471z49371 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z105 = (!nx22471z108 & (nx22471z71 & (!nx22471z67 & nx22471z106)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z108,
	datab => nx22471z71,
	datac => nx22471z67,
	datad => nx22471z106,
	combout => nx22471z105);

-- Location: LCCOMB_X66_Y52_N26
ix22471z49289 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z21 = (\reg_q_3__dup_8~q\) # (\reg_q_4__dup_7~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_3__dup_8~q\,
	datac => \reg_q_4__dup_7~q\,
	combout => nx22471z21);

-- Location: LCCOMB_X66_Y50_N20
U_5_rtlc_2542_sub_135_ix15_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z22 = (\reg_q_1__dup_10~q\ & \reg_q_2__dup_9~q\)
-- nx47484z1 = CARRY((\reg_q_1__dup_10~q\ & \reg_q_2__dup_9~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_1__dup_10~q\,
	datab => \reg_q_2__dup_9~q\,
	combout => nx22471z22,
	cout => nx47484z1);

-- Location: LCCOMB_X66_Y52_N28
ix22471z49352 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z85 = ((!nx22471z21 & (!nx41095z3 & !nx22471z22))) # (!nx22471z64)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z21,
	datab => nx41095z3,
	datac => nx22471z22,
	datad => nx22471z64,
	combout => nx22471z85);

-- Location: LCCOMB_X63_Y51_N20
ix22471z49299 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z32 = (\reg_q_0_~q\) # (\reg_q_1_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_0_~q\,
	datad => \reg_q_1_~q\,
	combout => nx22471z32);

-- Location: LCCOMB_X63_Y51_N14
ix22471z49298 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z31 = (nx22471z33) # ((nx22471z6) # ((\reg_q_6_~q\) # (nx22471z32)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z33,
	datab => nx22471z6,
	datac => \reg_q_6_~q\,
	datad => nx22471z32,
	combout => nx22471z31);

-- Location: LCCOMB_X63_Y52_N6
ix22471z49297 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z30 = (\reg_q_8_~q\) # ((\reg_q_9_~q\) # ((\reg_q_7_~q\ & nx22471z31)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_8_~q\,
	datab => \reg_q_7_~q\,
	datac => \reg_q_9_~q\,
	datad => nx22471z31,
	combout => nx22471z30);

-- Location: LCCOMB_X67_Y51_N12
ix22471z49304 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z37 = (!\reg_q_0__dup_11~q\ & !\reg_q_1__dup_10~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \reg_q_0__dup_11~q\,
	datad => \reg_q_1__dup_10~q\,
	combout => nx22471z37);

-- Location: LCCOMB_X67_Y51_N22
ix22471z49354 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z87 = (\reg_q_4__dup_7~q\) # ((\reg_q_3__dup_8~q\ & ((\reg_q_2__dup_9~q\) # (!nx22471z37))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_2__dup_9~q\,
	datab => \reg_q_4__dup_7~q\,
	datac => \reg_q_3__dup_8~q\,
	datad => nx22471z37,
	combout => nx22471z87);

-- Location: LCCOMB_X67_Y52_N0
ix22471z49324 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z57 = (\reg_q_6__dup_5~q\ & \reg_q_5__dup_6~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_6__dup_5~q\,
	datad => \reg_q_5__dup_6~q\,
	combout => nx22471z57);

-- Location: LCCOMB_X67_Y52_N24
ix22471z49353 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z86 = (\reg_q_8__dup_3~q\ & ((\reg_q_7__dup_4~q\) # ((nx22471z87 & nx22471z57))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z87,
	datab => nx22471z57,
	datac => \reg_q_8__dup_3~q\,
	datad => \reg_q_7__dup_4~q\,
	combout => nx22471z86);

-- Location: LCCOMB_X66_Y52_N30
ix22471z49351 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z84 = (!nx22471z18 & (nx22471z85 & (nx22471z30 & nx22471z86)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z18,
	datab => nx22471z85,
	datac => nx22471z30,
	datad => nx22471z86,
	combout => nx22471z84);

-- Location: LCCOMB_X65_Y56_N8
ix22471z49277 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z9 = (\reg_q_11__dup_0~q\) # (\reg_q_10__dup_1~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \reg_q_11__dup_0~q\,
	datad => \reg_q_10__dup_1~q\,
	combout => nx22471z9);

-- Location: LCCOMB_X65_Y53_N6
ix22471z49357 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z90 = (((!\reg_q_1__dup_10~q\ & !\reg_q_2__dup_9~q\)) # (!nx22471z66)) # (!\reg_q_3__dup_8~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111101111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_3__dup_8~q\,
	datab => \reg_q_1__dup_10~q\,
	datac => nx22471z66,
	datad => \reg_q_2__dup_9~q\,
	combout => nx22471z90);

-- Location: LCCOMB_X66_Y51_N2
ix22471z49358 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z91 = (\reg_q_8__dup_3~q\) # ((\reg_q_6__dup_5~q\) # (\reg_q_7__dup_4~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_8__dup_3~q\,
	datac => \reg_q_6__dup_5~q\,
	datad => \reg_q_7__dup_4~q\,
	combout => nx22471z91);

-- Location: LCCOMB_X66_Y51_N28
ix22471z49356 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z89 = (!nx22471z9 & (((nx22471z90 & !nx22471z91)) # (!\reg_q_9__dup_2~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010101000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z9,
	datab => nx22471z90,
	datac => \reg_q_9__dup_2~q\,
	datad => nx22471z91,
	combout => nx22471z89);

-- Location: LCCOMB_X65_Y53_N2
ix22471z49323 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z56 = (\reg_q_2__dup_9~q\ & (\reg_q_0__dup_11~q\ & \reg_q_1__dup_10~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_2__dup_9~q\,
	datab => \reg_q_0__dup_11~q\,
	datad => \reg_q_1__dup_10~q\,
	combout => nx22471z56);

-- Location: LCCOMB_X66_Y52_N16
ix22471z49360 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z93 = (\reg_q_5__dup_6~q\) # ((\reg_q_4__dup_7~q\ & ((\reg_q_3__dup_8~q\) # (nx22471z56))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_4__dup_7~q\,
	datab => \reg_q_3__dup_8~q\,
	datac => nx22471z56,
	datad => \reg_q_5__dup_6~q\,
	combout => nx22471z93);

-- Location: LCCOMB_X66_Y52_N10
ix22471z49359 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z92 = (nx22471z18) # ((nx22471z93 & (\reg_q_6__dup_5~q\ & nx22471z64)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z18,
	datab => nx22471z93,
	datac => \reg_q_6__dup_5~q\,
	datad => nx22471z64,
	combout => nx22471z92);

-- Location: LCCOMB_X66_Y52_N4
ix22471z49355 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z88 = (nx22471z30 & (nx22471z89 & nx22471z92))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx22471z30,
	datac => nx22471z89,
	datad => nx22471z92,
	combout => nx22471z88);

-- Location: LCCOMB_X63_Y48_N26
ix22471z49287 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z19 = (\reg_q_11_~q\) # (\reg_q_10_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \reg_q_11_~q\,
	datad => \reg_q_10_~q\,
	combout => nx22471z19);

-- Location: LCCOMB_X63_Y52_N28
ix22471z49296 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z29 = (!nx22471z19 & (((!\reg_q_8_~q\ & !\reg_q_7_~q\)) # (!\reg_q_9_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000011111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_8_~q\,
	datab => \reg_q_7_~q\,
	datac => \reg_q_9_~q\,
	datad => nx22471z19,
	combout => nx22471z29);

-- Location: LCCOMB_X65_Y53_N24
ix22471z49365 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z98 = (\reg_q_2__dup_9~q\) # ((\reg_q_0__dup_11~q\) # (\reg_q_1__dup_10~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_2__dup_9~q\,
	datab => \reg_q_0__dup_11~q\,
	datad => \reg_q_1__dup_10~q\,
	combout => nx22471z98);

-- Location: LCCOMB_X65_Y53_N10
ix22471z49364 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z97 = (\reg_q_6__dup_5~q\ & ((\reg_q_5__dup_6~q\) # ((nx22471z98 & nx41095z5))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_6__dup_5~q\,
	datab => nx22471z98,
	datac => nx41095z5,
	datad => \reg_q_5__dup_6~q\,
	combout => nx22471z97);

-- Location: LCCOMB_X67_Y52_N2
ix22471z49363 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z96 = (((!\reg_q_3__dup_8~q\ & !nx22471z22)) # (!nx22471z57)) # (!\reg_q_4__dup_7~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011011111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_3__dup_8~q\,
	datab => \reg_q_4__dup_7~q\,
	datac => nx22471z22,
	datad => nx22471z57,
	combout => nx22471z96);

-- Location: LCCOMB_X67_Y52_N4
ix22471z49362 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z95 = (nx22471z96 & (!nx22471z9 & (!\reg_q_8__dup_3~q\ & !\reg_q_7__dup_4~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z96,
	datab => nx22471z9,
	datac => \reg_q_8__dup_3~q\,
	datad => \reg_q_7__dup_4~q\,
	combout => nx22471z95);

-- Location: LCCOMB_X66_Y52_N6
ix22471z49361 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z94 = (\reg_q_9__dup_2~q\ & (nx22471z30 & (nx22471z97 & nx22471z95)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_9__dup_2~q\,
	datab => nx22471z30,
	datac => nx22471z97,
	datad => nx22471z95,
	combout => nx22471z94);

-- Location: LCCOMB_X66_Y52_N8
ix22471z49350 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z83 = (nx22471z29 & ((nx22471z84) # ((nx22471z88) # (nx22471z94))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z84,
	datab => nx22471z88,
	datac => nx22471z29,
	datad => nx22471z94,
	combout => nx22471z83);

-- Location: LCCOMB_X66_Y53_N16
ix22471z49370 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z104 = (\reg_q_6__dup_5~q\ & (\reg_q_5__dup_6~q\ & \reg_q_7__dup_4~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_6__dup_5~q\,
	datac => \reg_q_5__dup_6~q\,
	datad => \reg_q_7__dup_4~q\,
	combout => nx22471z104);

-- Location: LCCOMB_X66_Y52_N20
ix22471z49369 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z103 = (nx41095z2) # ((nx22471z104 & ((nx22471z21) # (nx22471z56))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z21,
	datab => nx22471z104,
	datac => nx22471z56,
	datad => nx41095z2,
	combout => nx22471z103);

-- Location: LCCOMB_X63_Y50_N14
U_5_rtlc_2757_sub_147_ix15_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z102 = (\reg_q_2__dup_9~q\ & ((\reg_q_1__dup_10~q\) # (VCC))) # (!\reg_q_2__dup_9~q\ & (\reg_q_1__dup_10~q\ & VCC))
-- nx52825z1 = CARRY((\reg_q_2__dup_9~q\ & \reg_q_1__dup_10~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_2__dup_9~q\,
	datab => \reg_q_1__dup_10~q\,
	datad => VCC,
	combout => nx22471z102,
	cout => nx52825z1);

-- Location: LCCOMB_X67_Y51_N10
ix22471z49303 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z36 = (\reg_q_4__dup_7~q\) # (\reg_q_5__dup_6~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \reg_q_4__dup_7~q\,
	datad => \reg_q_5__dup_6~q\,
	combout => nx22471z36);

-- Location: LCCOMB_X67_Y51_N8
ix22471z49368 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z101 = ((!nx22471z36 & ((!nx22471z102) # (!\reg_q_3__dup_8~q\)))) # (!\reg_q_6__dup_5~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010101111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_6__dup_5~q\,
	datab => \reg_q_3__dup_8~q\,
	datac => nx22471z102,
	datad => nx22471z36,
	combout => nx22471z101);

-- Location: LCCOMB_X66_Y52_N18
ix22471z49367 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z100 = (!nx22471z18 & (((!\reg_q_7__dup_4~q\ & nx22471z101)) # (!\reg_q_8__dup_3~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_7__dup_4~q\,
	datab => nx22471z101,
	datac => \reg_q_8__dup_3~q\,
	datad => nx22471z18,
	combout => nx22471z100);

-- Location: LCCOMB_X66_Y52_N22
ix22471z49366 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z99 = (nx22471z29 & (nx22471z103 & (nx22471z30 & nx22471z100)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z29,
	datab => nx22471z103,
	datac => nx22471z30,
	datad => nx22471z100,
	combout => nx22471z99);

-- Location: LCCOMB_X65_Y52_N18
ix22471z49349 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z82 = (nx22471z110) # ((nx22471z105) # ((nx22471z83) # (nx22471z99)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z110,
	datab => nx22471z105,
	datac => nx22471z83,
	datad => nx22471z99,
	combout => nx22471z82);

-- Location: LCCOMB_X66_Y51_N4
ix22471z49309 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z42 = (\reg_q_6_~q\ & \reg_q_7_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_6_~q\,
	datac => \reg_q_7_~q\,
	combout => nx22471z42);

-- Location: LCCOMB_X63_Y51_N16
ix22471z49311 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z44 = (\reg_q_4_~q\) # (\reg_q_3_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \reg_q_4_~q\,
	datad => \reg_q_3_~q\,
	combout => nx22471z44);

-- Location: LCCOMB_X63_Y51_N26
ix22471z49310 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z43 = (\reg_q_5_~q\) # ((nx22471z44) # ((\reg_q_2_~q\ & \reg_q_1_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_2_~q\,
	datab => \reg_q_1_~q\,
	datac => \reg_q_5_~q\,
	datad => nx22471z44,
	combout => nx22471z43);

-- Location: LCCOMB_X66_Y51_N22
ix22471z49308 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z41 = (!nx22471z19 & (!\reg_q_8_~q\ & ((!nx22471z43) # (!nx22471z42))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100010001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z19,
	datab => \reg_q_8_~q\,
	datac => nx22471z42,
	datad => nx22471z43,
	combout => nx22471z41);

-- Location: LCCOMB_X67_Y51_N18
ix22471z49316 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z49 = (\reg_q_5__dup_6~q\) # ((!nx22471z37 & (\reg_q_2__dup_9~q\ & nx41095z5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z37,
	datab => \reg_q_5__dup_6~q\,
	datac => \reg_q_2__dup_9~q\,
	datad => nx41095z5,
	combout => nx22471z49);

-- Location: LCCOMB_X66_Y51_N16
ix22471z49315 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z48 = (nx41095z2) # ((\reg_q_7__dup_4~q\ & (\reg_q_6__dup_5~q\ & nx22471z49)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx41095z2,
	datab => \reg_q_7__dup_4~q\,
	datac => \reg_q_6__dup_5~q\,
	datad => nx22471z49,
	combout => nx22471z48);

-- Location: LCCOMB_X63_Y48_N6
ix22471z49314 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z47 = (!\reg_q_0_~q\) # (!\reg_q_1_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \reg_q_1_~q\,
	datad => \reg_q_0_~q\,
	combout => nx22471z47);

-- Location: LCCOMB_X63_Y52_N24
ix22471z49313 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z46 = (\reg_q_4_~q\ & (\reg_q_5_~q\ & ((nx22471z6) # (!nx22471z47))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_4_~q\,
	datab => nx22471z47,
	datac => \reg_q_5_~q\,
	datad => nx22471z6,
	combout => nx22471z46);

-- Location: LCCOMB_X63_Y51_N28
ix22471z49312 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z45 = (\reg_q_7_~q\ & (\reg_q_9_~q\ & ((\reg_q_6_~q\) # (nx22471z46))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_7_~q\,
	datab => \reg_q_9_~q\,
	datac => \reg_q_6_~q\,
	datad => nx22471z46,
	combout => nx22471z45);

-- Location: LCCOMB_X66_Y51_N10
ix22471z49307 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z40 = (!nx22471z9 & (((!\reg_q_8__dup_3~q\ & !\reg_q_7__dup_4~q\)) # (!\reg_q_9__dup_2~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010100000111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_9__dup_2~q\,
	datab => \reg_q_8__dup_3~q\,
	datac => nx22471z9,
	datad => \reg_q_7__dup_4~q\,
	combout => nx22471z40);

-- Location: LCCOMB_X66_Y51_N18
ix22471z49306 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z39 = (nx22471z41 & (nx22471z48 & (nx22471z45 & nx22471z40)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z41,
	datab => nx22471z48,
	datac => nx22471z45,
	datad => nx22471z40,
	combout => nx22471z39);

-- Location: LCCOMB_X66_Y53_N10
ix22471z49285 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z17 = (!nx22471z19 & (!nx22471z18 & (\reg_q_8__dup_3~q\ & !\reg_q_8_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z19,
	datab => nx22471z18,
	datac => \reg_q_8__dup_3~q\,
	datad => \reg_q_8_~q\,
	combout => nx22471z17);

-- Location: LCCOMB_X66_Y53_N4
ix22471z49290 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z23 = (\reg_q_8__dup_3~q\ & (\reg_q_6__dup_5~q\ & (\reg_q_5__dup_6~q\ & \reg_q_7__dup_4~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_8__dup_3~q\,
	datab => \reg_q_6__dup_5~q\,
	datac => \reg_q_5__dup_6~q\,
	datad => \reg_q_7__dup_4~q\,
	combout => nx22471z23);

-- Location: LCCOMB_X66_Y53_N22
ix22471z49288 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z20 = (\reg_q_6_~q\ & (((!nx22471z21 & !nx22471z22)) # (!nx22471z23)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z21,
	datab => nx22471z22,
	datac => nx22471z23,
	datad => \reg_q_6_~q\,
	combout => nx22471z20);

-- Location: LCCOMB_X66_Y53_N8
ix22471z49284 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z16 = (nx22471z17 & (\reg_q_7_~q\ & (nx22471z20 & \reg_q_9_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z17,
	datab => \reg_q_7_~q\,
	datac => nx22471z20,
	datad => \reg_q_9_~q\,
	combout => nx22471z16);

-- Location: LCCOMB_X63_Y51_N24
ix22471z49292 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z25 = ((!\reg_q_0_~q\ & !\reg_q_1_~q\)) # (!\reg_q_2_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_0_~q\,
	datac => \reg_q_1_~q\,
	datad => \reg_q_2_~q\,
	combout => nx22471z25);

-- Location: LCCOMB_X63_Y51_N2
ix22471z49291 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z24 = (\reg_q_4_~q\ & (!\reg_q_5_~q\ & ((\reg_q_3_~q\) # (!nx22471z25)))) # (!\reg_q_4_~q\ & (nx22471z25 & (\reg_q_5_~q\ & !\reg_q_3_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101001000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_4_~q\,
	datab => nx22471z25,
	datac => \reg_q_5_~q\,
	datad => \reg_q_3_~q\,
	combout => nx22471z24);

-- Location: LCCOMB_X65_Y53_N8
ix22471z49283 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z15 = (\reg_q_3__dup_8~q\) # ((\reg_q_2__dup_9~q\ & \reg_q_1__dup_10~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_2__dup_9~q\,
	datac => \reg_q_3__dup_8~q\,
	datad => \reg_q_1__dup_10~q\,
	combout => nx22471z15);

-- Location: LCCOMB_X66_Y53_N0
ix22471z49282 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z14 = (\reg_q_4__dup_7~q\ & (\reg_q_6__dup_5~q\ & (\reg_q_5__dup_6~q\ & nx22471z15)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_4__dup_7~q\,
	datab => \reg_q_6__dup_5~q\,
	datac => \reg_q_5__dup_6~q\,
	datad => nx22471z15,
	combout => nx22471z14);

-- Location: LCCOMB_X66_Y53_N18
ix22471z49281 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z13 = (nx22471z16 & (nx22471z24 & ((\reg_q_7__dup_4~q\) # (nx22471z14))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_7__dup_4~q\,
	datab => nx22471z16,
	datac => nx22471z24,
	datad => nx22471z14,
	combout => nx22471z13);

-- Location: LCCOMB_X63_Y52_N12
ix22471z49273 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z5 = (\reg_q_9__dup_2~q\ & (\reg_q_8__dup_3~q\ & (nx22471z6 $ (\reg_q_4_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z6,
	datab => \reg_q_9__dup_2~q\,
	datac => \reg_q_8__dup_3~q\,
	datad => \reg_q_4_~q\,
	combout => nx22471z5);

-- Location: LCCOMB_X63_Y52_N8
ix22471z49276 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z8 = (!\reg_q_9_~q\ & (!\reg_q_10_~q\ & (!nx22471z9 & !\reg_q_11_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_9_~q\,
	datab => \reg_q_10_~q\,
	datac => nx22471z9,
	datad => \reg_q_11_~q\,
	combout => nx22471z8);

-- Location: LCCOMB_X63_Y52_N22
ix22471z49275 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z7 = (!\reg_q_8_~q\ & (\reg_q_5_~q\ & (\reg_q_6_~q\ & !\reg_q_7_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_8_~q\,
	datab => \reg_q_5_~q\,
	datac => \reg_q_6_~q\,
	datad => \reg_q_7_~q\,
	combout => nx22471z7);

-- Location: LCCOMB_X62_Y51_N8
ix22471z49279 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z11 = ((!\reg_q_4__dup_7~q\ & ((!\reg_q_3__dup_8~q\) # (!\reg_q_2__dup_9~q\)))) # (!\reg_q_5__dup_6~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111101111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_2__dup_9~q\,
	datab => \reg_q_3__dup_8~q\,
	datac => \reg_q_5__dup_6~q\,
	datad => \reg_q_4__dup_7~q\,
	combout => nx22471z11);

-- Location: LCCOMB_X67_Y51_N24
ix22471z49280 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z12 = (\reg_q_4__dup_7~q\) # ((\reg_q_5__dup_6~q\) # ((\reg_q_2__dup_9~q\ & \reg_q_3__dup_8~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_2__dup_9~q\,
	datab => \reg_q_4__dup_7~q\,
	datac => \reg_q_3__dup_8~q\,
	datad => \reg_q_5__dup_6~q\,
	combout => nx22471z12);

-- Location: LCCOMB_X66_Y51_N0
ix22471z49278 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z10 = (\reg_q_7__dup_4~q\ & (nx22471z11 & (!\reg_q_6__dup_5~q\))) # (!\reg_q_7__dup_4~q\ & (((\reg_q_6__dup_5~q\ & nx22471z12))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011100000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z11,
	datab => \reg_q_7__dup_4~q\,
	datac => \reg_q_6__dup_5~q\,
	datad => nx22471z12,
	combout => nx22471z10);

-- Location: LCCOMB_X63_Y52_N2
ix22471z49272 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z4 = (nx22471z5 & (nx22471z8 & (nx22471z7 & nx22471z10)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z5,
	datab => nx22471z8,
	datac => nx22471z7,
	datad => nx22471z10,
	combout => nx22471z4);

-- Location: LCCOMB_X67_Y51_N14
ix22471z49305 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z38 = (\reg_q_3__dup_8~q\ & \reg_q_2__dup_9~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \reg_q_3__dup_8~q\,
	datad => \reg_q_2__dup_9~q\,
	combout => nx22471z38);

-- Location: LCCOMB_X67_Y51_N0
ix22471z49302 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z35 = (\reg_q_6__dup_5~q\ & ((nx22471z36) # ((!nx22471z37 & nx22471z38))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z37,
	datab => nx22471z38,
	datac => \reg_q_6__dup_5~q\,
	datad => nx22471z36,
	combout => nx22471z35);

-- Location: LCCOMB_X66_Y52_N14
ix22471z49301 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z34 = (\reg_q_9__dup_2~q\ & (\reg_q_8__dup_3~q\ & ((\reg_q_7__dup_4~q\) # (nx22471z35))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_9__dup_2~q\,
	datab => \reg_q_8__dup_3~q\,
	datac => \reg_q_7__dup_4~q\,
	datad => nx22471z35,
	combout => nx22471z34);

-- Location: LCCOMB_X67_Y56_N0
ix22471z49295 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z28 = (\reg_q_3__dup_8~q\ & (\reg_q_4__dup_7~q\ & \reg_q_2__dup_9~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_3__dup_8~q\,
	datac => \reg_q_4__dup_7~q\,
	datad => \reg_q_2__dup_9~q\,
	combout => nx22471z28);

-- Location: LCCOMB_X66_Y52_N12
ix22471z49294 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z27 = (!nx22471z9 & (((!nx22471z28 & !nx41095z3)) # (!\reg_q_7__dup_4~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010100000111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_7__dup_4~q\,
	datab => nx22471z28,
	datac => nx22471z9,
	datad => nx41095z3,
	combout => nx22471z27);

-- Location: LCCOMB_X66_Y52_N24
ix22471z49293 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z26 = (nx22471z29 & (nx22471z34 & (nx22471z30 & nx22471z27)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z29,
	datab => nx22471z34,
	datac => nx22471z30,
	datad => nx22471z27,
	combout => nx22471z26);

-- Location: LCCOMB_X65_Y52_N8
ix22471z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z3 = (nx22471z39) # ((nx22471z13) # ((nx22471z4) # (nx22471z26)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z39,
	datab => nx22471z13,
	datac => nx22471z4,
	datad => nx22471z26,
	combout => nx22471z3);

-- Location: LCCOMB_X67_Y52_N10
ix22471z49343 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z76 = (!nx22471z53 & ((nx22471z18) # ((\reg_q_4__dup_7~q\ & nx22471z23))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z18,
	datab => \reg_q_4__dup_7~q\,
	datac => nx22471z23,
	datad => nx22471z53,
	combout => nx22471z76);

-- Location: LCCOMB_X67_Y52_N20
ix22471z49344 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z77 = ((!nx41095z3 & (!\reg_q_8__dup_3~q\ & !\reg_q_7__dup_4~q\))) # (!\reg_q_9__dup_2~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100110111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx41095z3,
	datab => \reg_q_9__dup_2~q\,
	datac => \reg_q_8__dup_3~q\,
	datad => \reg_q_7__dup_4~q\,
	combout => nx22471z77);

-- Location: LCCOMB_X67_Y52_N30
ix22471z49342 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z75 = (nx22471z76 & (nx22471z77 & (!nx22471z9 & nx22471z59)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z76,
	datab => nx22471z77,
	datac => nx22471z9,
	datad => nx22471z59,
	combout => nx22471z75);

-- Location: LCCOMB_X67_Y52_N18
ix22471z49322 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z55 = ((!\reg_q_4__dup_7~q\ & ((!nx22471z56) # (!\reg_q_3__dup_8~q\)))) # (!nx22471z57)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_3__dup_8~q\,
	datab => \reg_q_4__dup_7~q\,
	datac => nx22471z56,
	datad => nx22471z57,
	combout => nx22471z55);

-- Location: LCCOMB_X67_Y52_N8
ix22471z49346 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z79 = (!nx22471z9 & (nx22471z55 & (!\reg_q_8__dup_3~q\ & !\reg_q_7__dup_4~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z9,
	datab => nx22471z55,
	datac => \reg_q_8__dup_3~q\,
	datad => \reg_q_7__dup_4~q\,
	combout => nx22471z79);

-- Location: LCCOMB_X65_Y53_N28
ix22471z49348 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z81 = (\reg_q_2__dup_9~q\ & (\reg_q_1__dup_10~q\ & (nx41095z5 & \reg_q_0__dup_11~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_2__dup_9~q\,
	datab => \reg_q_1__dup_10~q\,
	datac => nx41095z5,
	datad => \reg_q_0__dup_11~q\,
	combout => nx22471z81);

-- Location: LCCOMB_X67_Y52_N26
ix22471z49347 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z80 = (((!nx22471z81 & !\reg_q_5__dup_6~q\)) # (!\reg_q_9__dup_2~q\)) # (!\reg_q_6__dup_5~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111011101111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_6__dup_5~q\,
	datab => \reg_q_9__dup_2~q\,
	datac => nx22471z81,
	datad => \reg_q_5__dup_6~q\,
	combout => nx22471z80);

-- Location: LCCOMB_X67_Y52_N28
ix22471z49345 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z78 = (!nx22471z53 & (nx22471z79 & (!nx22471z80 & nx22471z59)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z53,
	datab => nx22471z79,
	datac => nx22471z80,
	datad => nx22471z59,
	combout => nx22471z78);

-- Location: LCCOMB_X67_Y51_N4
ix22471z49341 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z74 = (nx22471z36) # ((\reg_q_6__dup_5~q\) # ((nx22471z38 & \reg_q_1__dup_10~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z36,
	datab => nx22471z38,
	datac => \reg_q_6__dup_5~q\,
	datad => \reg_q_1__dup_10~q\,
	combout => nx22471z74);

-- Location: LCCOMB_X66_Y51_N30
ix22471z49340 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z73 = ((!\reg_q_8__dup_3~q\ & ((!\reg_q_7__dup_4~q\) # (!nx22471z74)))) # (!\reg_q_9__dup_2~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001111100111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z74,
	datab => \reg_q_8__dup_3~q\,
	datac => \reg_q_9__dup_2~q\,
	datad => \reg_q_7__dup_4~q\,
	combout => nx22471z73);

-- Location: LCCOMB_X66_Y53_N30
ix22471z49332 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z65 = (\reg_q_6__dup_5~q\) # ((nx22471z66 & (\reg_q_1__dup_10~q\ & nx22471z38)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z66,
	datab => \reg_q_6__dup_5~q\,
	datac => \reg_q_1__dup_10~q\,
	datad => nx22471z38,
	combout => nx22471z65);

-- Location: LCCOMB_X66_Y51_N12
ix22471z49330 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z63 = (!nx22471z67 & ((nx22471z18) # ((nx22471z64 & nx22471z65))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z18,
	datab => nx22471z64,
	datac => nx22471z67,
	datad => nx22471z65,
	combout => nx22471z63);

-- Location: LCCOMB_X66_Y51_N8
ix22471z49329 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z62 = (nx22471z73 & (nx22471z71 & (!nx22471z9 & nx22471z63)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z73,
	datab => nx22471z71,
	datac => nx22471z9,
	datad => nx22471z63,
	combout => nx22471z62);

-- Location: LCCOMB_X67_Y52_N22
ix22471z49325 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z58 = (\reg_q_7__dup_4~q\) # ((\reg_q_3__dup_8~q\ & (nx22471z56 & \reg_q_4__dup_7~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_3__dup_8~q\,
	datab => \reg_q_7__dup_4~q\,
	datac => nx22471z56,
	datad => \reg_q_4__dup_7~q\,
	combout => nx22471z58);

-- Location: LCCOMB_X67_Y52_N12
ix22471z49319 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z52 = (!nx22471z53 & (\reg_q_8__dup_3~q\ & !nx22471z55))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z53,
	datac => \reg_q_8__dup_3~q\,
	datad => nx22471z55,
	combout => nx22471z52);

-- Location: LCCOMB_X67_Y52_N16
ix22471z49318 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z51 = (!nx22471z18 & (nx22471z59 & (!nx22471z58 & nx22471z52)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z18,
	datab => nx22471z59,
	datac => nx22471z58,
	datad => nx22471z52,
	combout => nx22471z51);

-- Location: LCCOMB_X67_Y52_N14
ix22471z49317 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z50 = (nx22471z75) # ((nx22471z78) # ((nx22471z62) # (nx22471z51)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z75,
	datab => nx22471z78,
	datac => nx22471z62,
	datad => nx22471z51,
	combout => nx22471z50);

-- Location: LCCOMB_X65_Y52_N28
ix22471z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z2 = (nx22471z82) # ((nx22471z3) # (nx22471z50))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx22471z82,
	datac => nx22471z3,
	datad => nx22471z50,
	combout => nx22471z2);

-- Location: IOIBUF_X45_Y73_N8
\volume_setting_ibuf_3_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_volume_setting(3),
	o => volume_setting_int(3));

-- Location: IOIBUF_X49_Y73_N15
\volume_setting_ibuf_2_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_volume_setting(2),
	o => volume_setting_int(2));

-- Location: IOIBUF_X45_Y73_N1
\volume_setting_ibuf_1_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_volume_setting(1),
	o => volume_setting_int(1));

-- Location: IOIBUF_X38_Y73_N15
\volume_setting_ibuf_0_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_volume_setting(0),
	o => volume_setting_int(0));

-- Location: LCCOMB_X52_Y55_N2
ix680_ix23_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc5n23737(1) = (volume_setting_int(0) & (volume_setting_int(1) $ (VCC))) # (!volume_setting_int(0) & (volume_setting_int(1) & VCC))
-- nx26134z1 = CARRY((volume_setting_int(0) & volume_setting_int(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => volume_setting_int(0),
	datab => volume_setting_int(1),
	datad => VCC,
	combout => U_5_rtlc5n23737(1),
	cout => nx26134z1);

-- Location: LCCOMB_X52_Y55_N4
ix680_ix27_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc5n23737(2) = (volume_setting_int(2) & ((volume_setting_int(1) & (nx26134z1 & VCC)) # (!volume_setting_int(1) & (!nx26134z1)))) # (!volume_setting_int(2) & ((volume_setting_int(1) & (!nx26134z1)) # (!volume_setting_int(1) & ((nx26134z1) # (GND)))))
-- nx23071z1 = CARRY((volume_setting_int(2) & (!volume_setting_int(1) & !nx26134z1)) # (!volume_setting_int(2) & ((!nx26134z1) # (!volume_setting_int(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => volume_setting_int(2),
	datab => volume_setting_int(1),
	datad => VCC,
	cin => nx26134z1,
	combout => U_5_rtlc5n23737(2),
	cout => nx23071z1);

-- Location: LCCOMB_X52_Y55_N6
ix680_ix31_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc5n23737(3) = ((volume_setting_int(3) $ (volume_setting_int(2) $ (!nx23071z1)))) # (GND)
-- nx54219z1 = CARRY((volume_setting_int(3) & ((volume_setting_int(2)) # (!nx23071z1))) # (!volume_setting_int(3) & (volume_setting_int(2) & !nx23071z1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => volume_setting_int(3),
	datab => volume_setting_int(2),
	datad => VCC,
	cin => nx23071z1,
	combout => U_5_rtlc5n23737(3),
	cout => nx54219z1);

-- Location: LCCOMB_X52_Y55_N8
ix680_ix35_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc5n23737(4) = (volume_setting_int(3) & ((volume_setting_int(0) & (nx54219z1 & VCC)) # (!volume_setting_int(0) & (!nx54219z1)))) # (!volume_setting_int(3) & ((volume_setting_int(0) & (!nx54219z1)) # (!volume_setting_int(0) & ((nx54219z1) # (GND)))))
-- nx45705z1 = CARRY((volume_setting_int(3) & (!volume_setting_int(0) & !nx54219z1)) # (!volume_setting_int(3) & ((!nx54219z1) # (!volume_setting_int(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => volume_setting_int(3),
	datab => volume_setting_int(0),
	datad => VCC,
	cin => nx54219z1,
	combout => U_5_rtlc5n23737(4),
	cout => nx45705z1);

-- Location: LCCOMB_X52_Y55_N10
ix680_ix39_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc5n23737(5) = ((volume_setting_int(0) $ (volume_setting_int(1) $ (!nx45705z1)))) # (GND)
-- nx3500z1 = CARRY((volume_setting_int(0) & ((volume_setting_int(1)) # (!nx45705z1))) # (!volume_setting_int(0) & (volume_setting_int(1) & !nx45705z1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => volume_setting_int(0),
	datab => volume_setting_int(1),
	datad => VCC,
	cin => nx45705z1,
	combout => U_5_rtlc5n23737(5),
	cout => nx3500z1);

-- Location: LCCOMB_X52_Y55_N12
ix680_ix43_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc5n23737(6) = (volume_setting_int(2) & ((volume_setting_int(1) & (nx3500z1 & VCC)) # (!volume_setting_int(1) & (!nx3500z1)))) # (!volume_setting_int(2) & ((volume_setting_int(1) & (!nx3500z1)) # (!volume_setting_int(1) & ((nx3500z1) # (GND)))))
-- nx34648z1 = CARRY((volume_setting_int(2) & (!volume_setting_int(1) & !nx3500z1)) # (!volume_setting_int(2) & ((!nx3500z1) # (!volume_setting_int(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => volume_setting_int(2),
	datab => volume_setting_int(1),
	datad => VCC,
	cin => nx3500z1,
	combout => U_5_rtlc5n23737(6),
	cout => nx34648z1);

-- Location: LCCOMB_X52_Y55_N14
ix680_ix47_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc5n23737(7) = ((volume_setting_int(3) $ (volume_setting_int(2) $ (!nx34648z1)))) # (GND)
-- nx47219z1 = CARRY((volume_setting_int(3) & ((volume_setting_int(2)) # (!nx34648z1))) # (!volume_setting_int(3) & (volume_setting_int(2) & !nx34648z1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => volume_setting_int(3),
	datab => volume_setting_int(2),
	datad => VCC,
	cin => nx34648z1,
	combout => U_5_rtlc5n23737(7),
	cout => nx47219z1);

-- Location: LCCOMB_X52_Y55_N16
ix680_ix51_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc5n23737(8) = (volume_setting_int(3) & (!nx47219z1)) # (!volume_setting_int(3) & ((nx47219z1) # (GND)))
-- nx12327z1 = CARRY((!nx47219z1) # (!volume_setting_int(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => volume_setting_int(3),
	datad => VCC,
	cin => nx47219z1,
	combout => U_5_rtlc5n23737(8),
	cout => nx12327z1);

-- Location: LCCOMB_X52_Y55_N18
ix680_ix51_fadd_buf : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc5n23737(9) = !nx12327z1

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => nx12327z1,
	combout => U_5_rtlc5n23737(9));

-- Location: LCCOMB_X53_Y55_N6
U_5_rtlc_6056_sub_157_ix12_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx54169z1 = (U_5_rtlc5n23737(1) & (!volume_setting_int(0) & VCC)) # (!U_5_rtlc5n23737(1) & (volume_setting_int(0) $ (GND)))
-- nx26483z2 = CARRY((!U_5_rtlc5n23737(1) & !volume_setting_int(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011000010001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => U_5_rtlc5n23737(1),
	datab => volume_setting_int(0),
	datad => VCC,
	combout => nx54169z1,
	cout => nx26483z2);

-- Location: LCCOMB_X53_Y55_N8
U_5_rtlc_6056_sub_157_ix16_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx26941z1 = (U_5_rtlc5n23737(2) & ((nx26483z2) # (GND))) # (!U_5_rtlc5n23737(2) & (!nx26483z2))
-- nx42814z2 = CARRY((U_5_rtlc5n23737(2)) # (!nx26483z2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001111001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => U_5_rtlc5n23737(2),
	datad => VCC,
	cin => nx26483z2,
	combout => nx26941z1,
	cout => nx42814z2);

-- Location: LCCOMB_X53_Y55_N10
U_5_rtlc_6056_sub_157_ix20_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx42515z1 = (U_5_rtlc5n23737(3) & (!nx42814z2 & VCC)) # (!U_5_rtlc5n23737(3) & (nx42814z2 $ (GND)))
-- nx53870z2 = CARRY((!U_5_rtlc5n23737(3) & !nx42814z2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => U_5_rtlc5n23737(3),
	datad => VCC,
	cin => nx42814z2,
	combout => nx42515z1,
	cout => nx53870z2);

-- Location: LCCOMB_X53_Y55_N12
U_5_rtlc_6056_sub_157_ix24_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx58089z1 = (U_5_rtlc5n23737(4) & ((nx53870z2) # (GND))) # (!U_5_rtlc5n23737(4) & (!nx53870z2))
-- nx46054z2 = CARRY((U_5_rtlc5n23737(4)) # (!nx53870z2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010110101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => U_5_rtlc5n23737(4),
	datad => VCC,
	cin => nx53870z2,
	combout => nx58089z1,
	cout => nx46054z2);

-- Location: LCCOMB_X53_Y55_N14
U_5_rtlc_6056_sub_157_ix28_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx57409z1 = (U_5_rtlc5n23737(5) & (!nx46054z2 & VCC)) # (!U_5_rtlc5n23737(5) & (nx46054z2 $ (GND)))
-- nx62385z2 = CARRY((!U_5_rtlc5n23737(5) & !nx46054z2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101000000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => U_5_rtlc5n23737(5),
	datad => VCC,
	cin => nx46054z2,
	combout => nx57409z1,
	cout => nx62385z2);

-- Location: LCCOMB_X53_Y55_N16
U_5_rtlc_6056_sub_157_ix32_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx23778z1 = (U_5_rtlc5n23737(6) & ((nx62385z2) # (GND))) # (!U_5_rtlc5n23737(6) & (!nx62385z2))
-- nx34299z2 = CARRY((U_5_rtlc5n23737(6)) # (!nx62385z2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010110101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => U_5_rtlc5n23737(6),
	datad => VCC,
	cin => nx62385z2,
	combout => nx23778z1,
	cout => nx34299z2);

-- Location: LCCOMB_X53_Y55_N18
U_5_rtlc_6056_sub_157_ix36_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx8204z1 = (U_5_rtlc5n23737(7) & (nx34299z2 $ (GND))) # (!U_5_rtlc5n23737(7) & ((GND) # (!nx34299z2)))
-- nx17968z2 = CARRY((!nx34299z2) # (!U_5_rtlc5n23737(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010101011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => U_5_rtlc5n23737(7),
	datad => VCC,
	cin => nx34299z2,
	combout => nx8204z1,
	cout => nx17968z2);

-- Location: LCCOMB_X53_Y55_N20
U_5_rtlc_6056_sub_157_ix40_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx7370z1 = (U_5_rtlc5n23737(8) & ((nx17968z2) # (GND))) # (!U_5_rtlc5n23737(8) & (!nx17968z2))
-- nx16420z2 = CARRY((U_5_rtlc5n23737(8)) # (!nx17968z2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010110101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => U_5_rtlc5n23737(8),
	datad => VCC,
	cin => nx17968z2,
	combout => nx7370z1,
	cout => nx16420z2);

-- Location: LCCOMB_X53_Y55_N22
U_5_rtlc_6056_sub_157_ix44_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx22944z1 = (U_5_rtlc5n23737(9) & (nx16420z2 $ (GND))) # (!U_5_rtlc5n23737(9) & ((GND) # (!nx16420z2)))
-- nx38712z1 = CARRY((!nx16420z2) # (!U_5_rtlc5n23737(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => U_5_rtlc5n23737(9),
	datad => VCC,
	cin => nx16420z2,
	combout => nx22944z1,
	cout => nx38712z1);

-- Location: LCCOMB_X53_Y55_N24
U_5_rtlc_6056_sub_157_ix44_fadd_buf : cycloneive_lcell_comb
-- Equation(s):
-- nx43349z1 = nx38712z1

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => nx38712z1,
	combout => nx43349z1);

-- Location: LCCOMB_X59_Y52_N4
U_5_rtlc5_8902_gt_56_ix28_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx54169z2 = CARRY((\reg_q_0_~q\ & !volume_setting_int(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_0_~q\,
	datab => volume_setting_int(0),
	datad => VCC,
	cout => nx54169z2);

-- Location: LCCOMB_X59_Y52_N6
U_5_rtlc5_8902_gt_56_ix30_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx26941z2 = CARRY((\reg_q_1_~q\ & (nx54169z1 & !nx54169z2)) # (!\reg_q_1_~q\ & ((nx54169z1) # (!nx54169z2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_1_~q\,
	datab => nx54169z1,
	datad => VCC,
	cin => nx54169z2,
	cout => nx26941z2);

-- Location: LCCOMB_X59_Y52_N8
U_5_rtlc5_8902_gt_56_ix32_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx42515z2 = CARRY((nx26941z1 & (\reg_q_2_~q\ & !nx26941z2)) # (!nx26941z1 & ((\reg_q_2_~q\) # (!nx26941z2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx26941z1,
	datab => \reg_q_2_~q\,
	datad => VCC,
	cin => nx26941z2,
	cout => nx42515z2);

-- Location: LCCOMB_X59_Y52_N10
U_5_rtlc5_8902_gt_56_ix34_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx58089z2 = CARRY((nx42515z1 & ((!nx42515z2) # (!\reg_q_3_~q\))) # (!nx42515z1 & (!\reg_q_3_~q\ & !nx42515z2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx42515z1,
	datab => \reg_q_3_~q\,
	datad => VCC,
	cin => nx42515z2,
	cout => nx58089z2);

-- Location: LCCOMB_X59_Y52_N12
U_5_rtlc5_8902_gt_56_ix36_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx57409z2 = CARRY((\reg_q_4_~q\ & ((!nx58089z2) # (!nx58089z1))) # (!\reg_q_4_~q\ & (!nx58089z1 & !nx58089z2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_4_~q\,
	datab => nx58089z1,
	datad => VCC,
	cin => nx58089z2,
	cout => nx57409z2);

-- Location: LCCOMB_X59_Y52_N14
U_5_rtlc5_8902_gt_56_ix38_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx23778z2 = CARRY((nx57409z1 & ((!nx57409z2) # (!\reg_q_5_~q\))) # (!nx57409z1 & (!\reg_q_5_~q\ & !nx57409z2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx57409z1,
	datab => \reg_q_5_~q\,
	datad => VCC,
	cin => nx57409z2,
	cout => nx23778z2);

-- Location: LCCOMB_X59_Y52_N16
U_5_rtlc5_8902_gt_56_ix40_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx8204z2 = CARRY((nx23778z1 & (\reg_q_6_~q\ & !nx23778z2)) # (!nx23778z1 & ((\reg_q_6_~q\) # (!nx23778z2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx23778z1,
	datab => \reg_q_6_~q\,
	datad => VCC,
	cin => nx23778z2,
	cout => nx8204z2);

-- Location: LCCOMB_X59_Y52_N18
U_5_rtlc5_8902_gt_56_ix42_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx7370z2 = CARRY((\reg_q_7_~q\ & (nx8204z1 & !nx8204z2)) # (!\reg_q_7_~q\ & ((nx8204z1) # (!nx8204z2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_7_~q\,
	datab => nx8204z1,
	datad => VCC,
	cin => nx8204z2,
	cout => nx7370z2);

-- Location: LCCOMB_X59_Y52_N20
U_5_rtlc5_8902_gt_56_ix44_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx22944z2 = CARRY((nx7370z1 & (\reg_q_8_~q\ & !nx7370z2)) # (!nx7370z1 & ((\reg_q_8_~q\) # (!nx7370z2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx7370z1,
	datab => \reg_q_8_~q\,
	datad => VCC,
	cin => nx7370z2,
	cout => nx22944z2);

-- Location: LCCOMB_X59_Y52_N22
U_5_rtlc5_8902_gt_56_ix46_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx38518z1 = CARRY((\reg_q_9_~q\ & (nx22944z1 & !nx22944z2)) # (!\reg_q_9_~q\ & ((nx22944z1) # (!nx22944z2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_9_~q\,
	datab => nx22944z1,
	datad => VCC,
	cin => nx22944z2,
	cout => nx38518z1);

-- Location: LCCOMB_X59_Y52_N24
U_5_rtlc5_8902_gt_56_ix48_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx6613z1 = CARRY((nx43349z1 & ((\reg_q_10_~q\) # (!nx38518z1))) # (!nx43349z1 & (\reg_q_10_~q\ & !nx38518z1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx43349z1,
	datab => \reg_q_10_~q\,
	datad => VCC,
	cin => nx38518z1,
	cout => nx6613z1);

-- Location: LCCOMB_X59_Y52_N26
U_5_rtlc5_8902_gt_56_ix50_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx43349z2 = CARRY((nx43349z1 & (!\reg_q_11_~q\ & !nx6613z1)) # (!nx43349z1 & ((!nx6613z1) # (!\reg_q_11_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx43349z1,
	datab => \reg_q_11_~q\,
	datad => VCC,
	cin => nx6613z1,
	cout => nx43349z2);

-- Location: LCCOMB_X59_Y52_N28
U_5_rtlc5_8902_gt_56_ix52_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx38167z1 = CARRY((nx43349z1 & !nx43349z2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx43349z1,
	datad => VCC,
	cin => nx43349z2,
	cout => nx38167z1);

-- Location: LCCOMB_X59_Y52_N30
U_5_rtlc5_8902_gt_56_ix52_fadd_buf : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z190 = !nx38167z1

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => nx38167z1,
	combout => nx22471z190);

-- Location: LCCOMB_X62_Y51_N6
ix22471z49430 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z170 = \reg_q_3_~q\ $ ((((!\reg_q_0_~q\ & !\reg_q_1_~q\)) # (!\reg_q_2_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010100001010111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_2_~q\,
	datab => \reg_q_0_~q\,
	datac => \reg_q_1_~q\,
	datad => \reg_q_3_~q\,
	combout => nx22471z170);

-- Location: LCCOMB_X62_Y51_N24
ix22471z49431 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z171 = \reg_q_2_~q\ $ (((\reg_q_0_~q\) # (\reg_q_1_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010101011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_2_~q\,
	datac => \reg_q_0_~q\,
	datad => \reg_q_1_~q\,
	combout => nx22471z171);

-- Location: LCCOMB_X62_Y51_N10
\U_5_rtlc_2674_sub_143|ix14_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_rtlc_2674_sub_143|nx7466z1\ = CARRY(\reg_q_2__dup_9~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_2__dup_9~q\,
	datad => VCC,
	cout => \U_5_rtlc_2674_sub_143|nx7466z1\);

-- Location: LCCOMB_X62_Y51_N12
\U_5_rtlc_2674_sub_143|ix16_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_rtlc_2674_sub_143|nx8865z1\ = CARRY((!\U_5_rtlc_2674_sub_143|nx7466z1\) # (!\reg_q_3__dup_8~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_3__dup_8~q\,
	datad => VCC,
	cin => \U_5_rtlc_2674_sub_143|nx7466z1\,
	cout => \U_5_rtlc_2674_sub_143|nx8865z1\);

-- Location: LCCOMB_X62_Y51_N14
\U_5_rtlc_2674_sub_143|ix20_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_rtlc_2674_sub_143|d\(2) = (\reg_q_4__dup_7~q\ & (\U_5_rtlc_2674_sub_143|nx8865z1\ $ (GND))) # (!\reg_q_4__dup_7~q\ & (!\U_5_rtlc_2674_sub_143|nx8865z1\ & VCC))
-- \U_5_rtlc_2674_sub_143|nx43253z1\ = CARRY((\reg_q_4__dup_7~q\ & !\U_5_rtlc_2674_sub_143|nx8865z1\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_4__dup_7~q\,
	datad => VCC,
	cin => \U_5_rtlc_2674_sub_143|nx8865z1\,
	combout => \U_5_rtlc_2674_sub_143|d\(2),
	cout => \U_5_rtlc_2674_sub_143|nx43253z1\);

-- Location: LCCOMB_X62_Y51_N16
\U_5_rtlc_2674_sub_143|ix24_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_rtlc_2674_sub_143|d\(3) = (\reg_q_5__dup_6~q\ & (!\U_5_rtlc_2674_sub_143|nx43253z1\)) # (!\reg_q_5__dup_6~q\ & ((\U_5_rtlc_2674_sub_143|nx43253z1\) # (GND)))
-- \U_5_rtlc_2674_sub_143|nx37857z2\ = CARRY((!\U_5_rtlc_2674_sub_143|nx43253z1\) # (!\reg_q_5__dup_6~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_5__dup_6~q\,
	datad => VCC,
	cin => \U_5_rtlc_2674_sub_143|nx43253z1\,
	combout => \U_5_rtlc_2674_sub_143|d\(3),
	cout => \U_5_rtlc_2674_sub_143|nx37857z2\);

-- Location: LCCOMB_X62_Y51_N18
\U_5_rtlc_2674_sub_143|ix26_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_rtlc_2674_sub_143|d\(4) = \reg_q_6__dup_5~q\ $ (!\U_5_rtlc_2674_sub_143|nx37857z2\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010110100101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_6__dup_5~q\,
	cin => \U_5_rtlc_2674_sub_143|nx37857z2\,
	combout => \U_5_rtlc_2674_sub_143|d\(4));

-- Location: LCCOMB_X62_Y51_N20
ix22471z49432 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z172 = \U_5_rtlc_2674_sub_143|d\(2) $ (((!\U_5_rtlc_2674_sub_143|d\(4)) # (!\U_5_rtlc_2674_sub_143|d\(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_5_rtlc_2674_sub_143|d\(3),
	datac => \U_5_rtlc_2674_sub_143|d\(2),
	datad => \U_5_rtlc_2674_sub_143|d\(4),
	combout => nx22471z172);

-- Location: LCCOMB_X62_Y51_N28
ix22471z49429 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z169 = (\U_5_rtlc_2674_sub_143|d\(2) & ((\U_5_rtlc_2674_sub_143|d\(4)))) # (!\U_5_rtlc_2674_sub_143|d\(2) & (\U_5_rtlc_2674_sub_143|d\(3) & !\U_5_rtlc_2674_sub_143|d\(4)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_5_rtlc_2674_sub_143|d\(3),
	datac => \U_5_rtlc_2674_sub_143|d\(2),
	datad => \U_5_rtlc_2674_sub_143|d\(4),
	combout => nx22471z169);

-- Location: LCCOMB_X61_Y51_N4
ix22471z49439 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z179 = (nx22471z172 & (nx22471z170 & (nx22471z171))) # (!nx22471z172 & (((!nx22471z170 & nx22471z171)) # (!nx22471z169)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000010010001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z170,
	datab => nx22471z171,
	datac => nx22471z172,
	datad => nx22471z169,
	combout => nx22471z179);

-- Location: LCCOMB_X62_Y51_N22
ix22471z49434 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z174 = (\U_5_rtlc_2674_sub_143|d\(3) & (\U_5_rtlc_2674_sub_143|d\(2) $ (!\U_5_rtlc_2674_sub_143|d\(4)))) # (!\U_5_rtlc_2674_sub_143|d\(3) & (!\U_5_rtlc_2674_sub_143|d\(2) & \U_5_rtlc_2674_sub_143|d\(4)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_5_rtlc_2674_sub_143|d\(3),
	datac => \U_5_rtlc_2674_sub_143|d\(2),
	datad => \U_5_rtlc_2674_sub_143|d\(4),
	combout => nx22471z174);

-- Location: LCCOMB_X62_Y51_N0
ix22471z49436 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z176 = (\U_5_rtlc_2674_sub_143|d\(4) & ((\U_5_rtlc_2674_sub_143|d\(3)) # (!\U_5_rtlc_2674_sub_143|d\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_5_rtlc_2674_sub_143|d\(3),
	datac => \U_5_rtlc_2674_sub_143|d\(2),
	datad => \U_5_rtlc_2674_sub_143|d\(4),
	combout => nx22471z176);

-- Location: LCCOMB_X61_Y51_N2
ix22471z49438 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z178 = (nx22471z170 & (nx22471z171 $ (((!nx22471z172 & !nx22471z169))))) # (!nx22471z170 & (((nx22471z172 & !nx22471z169)) # (!nx22471z171)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001100111010011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z170,
	datab => nx22471z171,
	datac => nx22471z172,
	datad => nx22471z169,
	combout => nx22471z178);

-- Location: LCCOMB_X61_Y51_N22
ix22471z49437 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z177 = (nx22471z176) # ((nx22471z174 & (nx22471z179)) # (!nx22471z174 & ((nx22471z178))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101111111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z179,
	datab => nx22471z174,
	datac => nx22471z176,
	datad => nx22471z178,
	combout => nx22471z177);

-- Location: LCCOMB_X62_Y51_N2
ix22471z49426 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z163 = ((!\U_5_rtlc_2674_sub_143|d\(4)) # (!\U_5_rtlc_2674_sub_143|d\(2))) # (!\U_5_rtlc_2674_sub_143|d\(3))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_5_rtlc_2674_sub_143|d\(3),
	datac => \U_5_rtlc_2674_sub_143|d\(2),
	datad => \U_5_rtlc_2674_sub_143|d\(4),
	combout => nx22471z163);

-- Location: LCCOMB_X61_Y51_N10
ix22471z49433 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z173 = (nx22471z170 & ((nx22471z171 & (!nx22471z172 & nx22471z169)) # (!nx22471z171 & (nx22471z172 $ (!nx22471z169))))) # (!nx22471z170 & (nx22471z171 $ (((nx22471z169)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011100101000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z170,
	datab => nx22471z171,
	datac => nx22471z172,
	datad => nx22471z169,
	combout => nx22471z173);

-- Location: LCCOMB_X61_Y51_N8
ix22471z49428 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z168 = (nx22471z171 & ((nx22471z170 & (!nx22471z172)) # (!nx22471z170 & ((!nx22471z169))))) # (!nx22471z171 & (nx22471z170 $ (((!nx22471z169) # (!nx22471z172)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010100101011101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z170,
	datab => nx22471z171,
	datac => nx22471z172,
	datad => nx22471z169,
	combout => nx22471z168);

-- Location: LCCOMB_X61_Y51_N20
ix22471z49427 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z167 = (nx22471z174 & (nx22471z173)) # (!nx22471z174 & ((nx22471z168)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z173,
	datac => nx22471z168,
	datad => nx22471z174,
	combout => nx22471z167);

-- Location: LCCOMB_X61_Y51_N14
ix22471z49435 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z175 = (!nx22471z174 & ((nx22471z170 & (nx22471z171 $ (nx22471z169))) # (!nx22471z170 & (nx22471z171 & nx22471z169))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000011000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z170,
	datab => nx22471z171,
	datac => nx22471z174,
	datad => nx22471z169,
	combout => nx22471z175);

-- Location: LCCOMB_X61_Y51_N24
ix22471z49425 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z162 = ((nx22471z163 & (nx22471z167)) # (!nx22471z163 & ((nx22471z175)))) # (!nx22471z176)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101111110001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z163,
	datab => nx22471z167,
	datac => nx22471z176,
	datad => nx22471z175,
	combout => nx22471z162);

-- Location: LCCOMB_X62_Y51_N26
ix22471z49441 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z181 = (nx22471z169) # (nx22471z170 $ (((!nx22471z172 & !nx22471z171))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z170,
	datab => nx22471z172,
	datac => nx22471z171,
	datad => nx22471z169,
	combout => nx22471z181);

-- Location: LCCOMB_X62_Y51_N4
ix22471z49440 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z180 = (nx22471z176 & (((nx22471z163)))) # (!nx22471z176 & (((nx22471z181)) # (!nx22471z174)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110100110001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z174,
	datab => nx22471z176,
	datac => nx22471z181,
	datad => nx22471z163,
	combout => nx22471z180);

-- Location: LCCOMB_X61_Y51_N0
ix22471z49424 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z161 = (\reg_q_2__dup_9~q\ & (((nx22471z180)))) # (!\reg_q_2__dup_9~q\ & (nx22471z177 & (nx22471z162)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z177,
	datab => nx22471z162,
	datac => \reg_q_2__dup_9~q\,
	datad => nx22471z180,
	combout => nx22471z161);

-- Location: LCCOMB_X62_Y51_N30
ix22471z49449 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z189 = \reg_q_3__dup_8~q\ $ (\reg_q_2__dup_9~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \reg_q_3__dup_8~q\,
	datad => \reg_q_2__dup_9~q\,
	combout => nx22471z189);

-- Location: LCCOMB_X61_Y51_N26
ix22471z49448 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z188 = (nx22471z170 & ((nx22471z171) # (nx22471z172 $ (nx22471z169)))) # (!nx22471z170 & ((nx22471z172 & ((!nx22471z169))) # (!nx22471z172 & (!nx22471z171))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000101111111001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z170,
	datab => nx22471z171,
	datac => nx22471z172,
	datad => nx22471z169,
	combout => nx22471z188);

-- Location: LCCOMB_X61_Y51_N16
ix22471z49447 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z187 = (nx22471z169 & (nx22471z170 $ (nx22471z171 $ (!nx22471z172)))) # (!nx22471z169 & ((nx22471z170) # ((nx22471z171) # (!nx22471z172))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100111101111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z170,
	datab => nx22471z171,
	datac => nx22471z172,
	datad => nx22471z169,
	combout => nx22471z187);

-- Location: LCCOMB_X61_Y51_N12
ix22471z49446 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z186 = (nx22471z174 & (nx22471z188)) # (!nx22471z174 & ((nx22471z187)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z188,
	datab => nx22471z187,
	datad => nx22471z174,
	combout => nx22471z186);

-- Location: LCCOMB_X61_Y51_N28
ix22471z49445 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z185 = (((!nx22471z170 & nx22471z171)) # (!nx22471z169)) # (!nx22471z172)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z170,
	datab => nx22471z171,
	datac => nx22471z172,
	datad => nx22471z169,
	combout => nx22471z185);

-- Location: LCCOMB_X61_Y51_N18
ix22471z49444 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z184 = (nx22471z171 & ((nx22471z172 & ((nx22471z169))) # (!nx22471z172 & (nx22471z170)))) # (!nx22471z171 & (((nx22471z169)) # (!nx22471z170)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101100011001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z170,
	datab => nx22471z171,
	datac => nx22471z172,
	datad => nx22471z169,
	combout => nx22471z184);

-- Location: LCCOMB_X61_Y51_N6
ix22471z49443 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z183 = (nx22471z163 & ((nx22471z174 & (nx22471z185)) # (!nx22471z174 & ((nx22471z184)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z163,
	datab => nx22471z185,
	datac => nx22471z184,
	datad => nx22471z174,
	combout => nx22471z183);

-- Location: LCCOMB_X61_Y51_N30
ix22471z49442 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z182 = (\reg_q_2__dup_9~q\ & ((nx22471z176 & ((nx22471z183))) # (!nx22471z176 & (nx22471z186))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z186,
	datab => nx22471z176,
	datac => \reg_q_2__dup_9~q\,
	datad => nx22471z183,
	combout => nx22471z182);

-- Location: LCCOMB_X65_Y52_N20
ix22471z49423 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z160 = (nx22471z13 & ((nx22471z189 & ((!nx22471z182))) # (!nx22471z189 & (!nx22471z161))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001110100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z161,
	datab => nx22471z189,
	datac => nx22471z182,
	datad => nx22471z13,
	combout => nx22471z160);

-- Location: LCCOMB_X67_Y51_N26
ix22471z49401 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z137 = (\reg_q_6__dup_5~q\ & ((\reg_q_4__dup_7~q\ & (!nx22471z38)) # (!\reg_q_4__dup_7~q\ & ((nx22471z38) # (!\reg_q_5__dup_6~q\))))) # (!\reg_q_6__dup_5~q\ & (\reg_q_4__dup_7~q\ & (nx22471z38 & \reg_q_5__dup_6~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100000101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_6__dup_5~q\,
	datab => \reg_q_4__dup_7~q\,
	datac => nx22471z38,
	datad => \reg_q_5__dup_6~q\,
	combout => nx22471z137);

-- Location: LCCOMB_X66_Y53_N14
ix22471z49400 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z136 = (\reg_q_5__dup_6~q\ & (\reg_q_6__dup_5~q\ $ (((\reg_q_4__dup_7~q\ & nx22471z38))))) # (!\reg_q_5__dup_6~q\ & (\reg_q_6__dup_5~q\ & (\reg_q_4__dup_7~q\ $ (!nx22471z38))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100011000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_4__dup_7~q\,
	datab => \reg_q_6__dup_5~q\,
	datac => \reg_q_5__dup_6~q\,
	datad => nx22471z38,
	combout => nx22471z136);

-- Location: LCCOMB_X67_Y53_N10
ix22471z49404 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z140 = (\reg_q_2_~q\ & (((nx22471z136)) # (!\reg_q_3_~q\))) # (!\reg_q_2_~q\ & ((nx22471z137 & ((nx22471z136))) # (!nx22471z137 & (!\reg_q_3_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101100100011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_2_~q\,
	datab => \reg_q_3_~q\,
	datac => nx22471z137,
	datad => nx22471z136,
	combout => nx22471z140);

-- Location: LCCOMB_X66_Y53_N24
ix22471z49406 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z142 = \reg_q_6__dup_5~q\ $ (((\reg_q_4__dup_7~q\ & (\reg_q_5__dup_6~q\ $ (!nx22471z38))) # (!\reg_q_4__dup_7~q\ & (!\reg_q_5__dup_6~q\ & nx22471z38))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100111000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_4__dup_7~q\,
	datab => \reg_q_6__dup_5~q\,
	datac => \reg_q_5__dup_6~q\,
	datad => nx22471z38,
	combout => nx22471z142);

-- Location: LCCOMB_X67_Y53_N20
ix22471z49405 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z141 = (((!\reg_q_2_~q\ & \reg_q_3_~q\)) # (!nx22471z136)) # (!nx22471z137)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_2_~q\,
	datab => \reg_q_3_~q\,
	datac => nx22471z137,
	datad => nx22471z136,
	combout => nx22471z141);

-- Location: LCCOMB_X67_Y53_N22
ix22471z49403 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z139 = (nx22471z142 & ((nx22471z141))) # (!nx22471z142 & (nx22471z140))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z140,
	datab => nx22471z142,
	datad => nx22471z141,
	combout => nx22471z139);

-- Location: LCCOMB_X67_Y53_N8
ix22471z49407 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z143 = ((\reg_q_3_~q\ & ((!nx22471z136))) # (!\reg_q_3_~q\ & ((\reg_q_2_~q\) # (nx22471z136)))) # (!nx22471z137)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111111101111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_2_~q\,
	datab => \reg_q_3_~q\,
	datac => nx22471z137,
	datad => nx22471z136,
	combout => nx22471z143);

-- Location: LCCOMB_X66_Y53_N26
ix22471z49408 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z144 = (\reg_q_4__dup_7~q\ & (\reg_q_6__dup_5~q\ & (\reg_q_5__dup_6~q\ $ (!nx22471z38)))) # (!\reg_q_4__dup_7~q\ & (!\reg_q_5__dup_6~q\ & (\reg_q_6__dup_5~q\ $ (!nx22471z38))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000010000001001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_4__dup_7~q\,
	datab => \reg_q_6__dup_5~q\,
	datac => \reg_q_5__dup_6~q\,
	datad => nx22471z38,
	combout => nx22471z144);

-- Location: LCCOMB_X67_Y53_N26
ix22471z49402 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z138 = (nx22471z144 & ((nx22471z143))) # (!nx22471z144 & (nx22471z139))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100101011001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z139,
	datab => nx22471z143,
	datac => nx22471z144,
	combout => nx22471z138);

-- Location: LCCOMB_X66_Y53_N28
ix22471z49397 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z133 = (\reg_q_4__dup_7~q\ & ((\reg_q_6__dup_5~q\ $ (!nx22471z38)) # (!\reg_q_5__dup_6~q\))) # (!\reg_q_4__dup_7~q\ & ((\reg_q_5__dup_6~q\ $ (nx22471z38)) # (!\reg_q_6__dup_5~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001111101111011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_4__dup_7~q\,
	datab => \reg_q_6__dup_5~q\,
	datac => \reg_q_5__dup_6~q\,
	datad => nx22471z38,
	combout => nx22471z133);

-- Location: LCCOMB_X65_Y53_N22
ix22471z49398 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z134 = (!\reg_q_3__dup_8~q\ & \reg_q_2__dup_9~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \reg_q_3__dup_8~q\,
	datad => \reg_q_2__dup_9~q\,
	combout => nx22471z134);

-- Location: LCCOMB_X67_Y53_N16
ix22471z49399 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z135 = (nx22471z136 & ((\reg_q_2_~q\ & ((!nx22471z137))) # (!\reg_q_2_~q\ & (!\reg_q_3_~q\)))) # (!nx22471z136 & (((nx22471z137) # (!\reg_q_3_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001101111110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_2_~q\,
	datab => \reg_q_3_~q\,
	datac => nx22471z137,
	datad => nx22471z136,
	combout => nx22471z135);

-- Location: LCCOMB_X67_Y53_N12
ix22471z49396 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z132 = (nx22471z134 & ((nx22471z133 & (nx22471z138)) # (!nx22471z133 & ((nx22471z135)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z138,
	datab => nx22471z133,
	datac => nx22471z134,
	datad => nx22471z135,
	combout => nx22471z132);

-- Location: LCCOMB_X66_Y55_N14
\U_5_rtlc5_7539_sub_45|ix18_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_rtlc5_7539_sub_45|nx8865z1\ = CARRY(\reg_q_0__dup_11~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_0__dup_11~q\,
	datad => VCC,
	cout => \U_5_rtlc5_7539_sub_45|nx8865z1\);

-- Location: LCCOMB_X66_Y55_N16
\U_5_rtlc5_7539_sub_45|ix20_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_rtlc5_7539_sub_45|nx58827z1\ = CARRY((!\U_5_rtlc5_7539_sub_45|nx8865z1\) # (!\reg_q_1__dup_10~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_1__dup_10~q\,
	datad => VCC,
	cin => \U_5_rtlc5_7539_sub_45|nx8865z1\,
	cout => \U_5_rtlc5_7539_sub_45|nx58827z1\);

-- Location: LCCOMB_X66_Y55_N18
\U_5_rtlc5_7539_sub_45|ix22_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_rtlc5_7539_sub_45|nx43253z1\ = CARRY((\reg_q_2__dup_9~q\ & !\U_5_rtlc5_7539_sub_45|nx58827z1\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_2__dup_9~q\,
	datad => VCC,
	cin => \U_5_rtlc5_7539_sub_45|nx58827z1\,
	cout => \U_5_rtlc5_7539_sub_45|nx43253z1\);

-- Location: LCCOMB_X66_Y55_N20
\U_5_rtlc5_7539_sub_45|ix24_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_rtlc5_7539_sub_45|nx37857z2\ = CARRY((!\U_5_rtlc5_7539_sub_45|nx43253z1\) # (!\reg_q_3__dup_8~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_3__dup_8~q\,
	datad => VCC,
	cin => \U_5_rtlc5_7539_sub_45|nx43253z1\,
	cout => \U_5_rtlc5_7539_sub_45|nx37857z2\);

-- Location: LCCOMB_X66_Y55_N22
\U_5_rtlc5_7539_sub_45|ix26_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_rtlc5_7539_sub_45|d\(4) = \U_5_rtlc5_7539_sub_45|nx37857z2\ $ (!\reg_q_4__dup_7~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => \reg_q_4__dup_7~q\,
	cin => \U_5_rtlc5_7539_sub_45|nx37857z2\,
	combout => \U_5_rtlc5_7539_sub_45|d\(4));

-- Location: LCCOMB_X63_Y51_N18
ix22471z49385 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z120 = \reg_q_3_~q\ $ (((!\reg_q_1_~q\ & !\reg_q_2_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010011001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_1_~q\,
	datab => \reg_q_3_~q\,
	datad => \reg_q_2_~q\,
	combout => nx22471z120);

-- Location: LCCOMB_X65_Y53_N4
ix22471z49422 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z158 = \reg_q_3__dup_8~q\ $ (((\reg_q_2__dup_9~q\ & (\reg_q_0__dup_11~q\ & \reg_q_1__dup_10~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111100011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_2__dup_9~q\,
	datab => \reg_q_0__dup_11~q\,
	datac => \reg_q_3__dup_8~q\,
	datad => \reg_q_1__dup_10~q\,
	combout => nx22471z158);

-- Location: LCCOMB_X63_Y51_N4
ix22471z49386 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z121 = \reg_q_1_~q\ $ (!\reg_q_2_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101001010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_1_~q\,
	datad => \reg_q_2_~q\,
	combout => nx22471z121);

-- Location: LCCOMB_X65_Y53_N18
ix22471z49421 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z157 = \reg_q_2__dup_9~q\ $ (((\reg_q_0__dup_11~q\ & \reg_q_1__dup_10~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_2__dup_9~q\,
	datab => \reg_q_0__dup_11~q\,
	datad => \reg_q_1__dup_10~q\,
	combout => nx22471z157);

-- Location: LCCOMB_X65_Y53_N30
ix22471z49420 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z156 = (nx22471z121 & (!nx22471z157 & ((!nx22471z158) # (!nx22471z120)))) # (!nx22471z121 & (((!nx22471z158))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001101110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z120,
	datab => nx22471z158,
	datac => nx22471z121,
	datad => nx22471z157,
	combout => nx22471z156);

-- Location: LCCOMB_X65_Y53_N0
ix22471z49419 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z155 = (nx22471z78 & ((\U_5_rtlc5_7539_sub_45|d\(4)) # (!nx22471z156)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_5_rtlc5_7539_sub_45|d\(4),
	datac => nx22471z156,
	datad => nx22471z78,
	combout => nx22471z155);

-- Location: LCCOMB_X67_Y53_N30
ix22471z49411 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z147 = (nx22471z136) # (\reg_q_3_~q\ $ (((!nx22471z137) # (!\reg_q_2_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110010011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_2_~q\,
	datab => \reg_q_3_~q\,
	datac => nx22471z137,
	datad => nx22471z136,
	combout => nx22471z147);

-- Location: LCCOMB_X67_Y53_N0
ix22471z49410 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z146 = (nx22471z133 & (((nx22471z143)) # (!nx22471z144))) # (!nx22471z133 & (((nx22471z147))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111011111000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z144,
	datab => nx22471z133,
	datac => nx22471z143,
	datad => nx22471z147,
	combout => nx22471z146);

-- Location: LCCOMB_X67_Y53_N18
ix22471z49414 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z150 = (!nx22471z142 & ((nx22471z136 & ((\reg_q_3_~q\))) # (!nx22471z136 & (!\reg_q_2_~q\ & !\reg_q_3_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010001000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z136,
	datab => nx22471z142,
	datac => \reg_q_2_~q\,
	datad => \reg_q_3_~q\,
	combout => nx22471z150);

-- Location: LCCOMB_X67_Y53_N28
ix22471z49413 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z149 = (nx22471z150) # (!nx22471z144)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => nx22471z144,
	datad => nx22471z150,
	combout => nx22471z149);

-- Location: LCCOMB_X67_Y53_N6
ix22471z49416 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z152 = (\reg_q_2_~q\ & (\reg_q_3_~q\ $ (((!nx22471z136) # (!nx22471z137))))) # (!\reg_q_2_~q\ & ((\reg_q_3_~q\ & ((!nx22471z136))) # (!\reg_q_3_~q\ & (!nx22471z137))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000001101100111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_2_~q\,
	datab => \reg_q_3_~q\,
	datac => nx22471z137,
	datad => nx22471z136,
	combout => nx22471z152);

-- Location: LCCOMB_X67_Y53_N24
ix22471z49417 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z153 = (\reg_q_3_~q\ & (nx22471z136 $ (((!nx22471z137) # (!\reg_q_2_~q\))))) # (!\reg_q_3_~q\ & (nx22471z136 & ((\reg_q_2_~q\) # (!nx22471z137))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010001101001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_2_~q\,
	datab => \reg_q_3_~q\,
	datac => nx22471z137,
	datad => nx22471z136,
	combout => nx22471z153);

-- Location: LCCOMB_X67_Y53_N2
ix22471z49415 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z151 = (nx22471z144) # ((nx22471z142 & ((nx22471z153))) # (!nx22471z142 & (nx22471z152)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z152,
	datab => nx22471z142,
	datac => nx22471z144,
	datad => nx22471z153,
	combout => nx22471z151);

-- Location: LCCOMB_X67_Y53_N4
ix22471z49418 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z154 = (nx22471z137 & (!\reg_q_2_~q\ & (!\reg_q_3_~q\))) # (!nx22471z137 & (((!\reg_q_2_~q\ & \reg_q_3_~q\)) # (!nx22471z136)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001010000011111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_2_~q\,
	datab => \reg_q_3_~q\,
	datac => nx22471z137,
	datad => nx22471z136,
	combout => nx22471z154);

-- Location: LCCOMB_X67_Y53_N14
ix22471z49412 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z148 = (nx22471z133 & (nx22471z149 & (nx22471z151))) # (!nx22471z133 & (((nx22471z154))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z149,
	datab => nx22471z151,
	datac => nx22471z154,
	datad => nx22471z133,
	combout => nx22471z148);

-- Location: LCCOMB_X65_Y53_N16
ix22471z49409 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z145 = (\reg_q_3__dup_8~q\ & (nx22471z146 & ((\reg_q_2__dup_9~q\)))) # (!\reg_q_3__dup_8~q\ & (((nx22471z148 & !\reg_q_2__dup_9~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_3__dup_8~q\,
	datab => nx22471z146,
	datac => nx22471z148,
	datad => \reg_q_2__dup_9~q\,
	combout => nx22471z145);

-- Location: LCCOMB_X65_Y53_N26
ix22471z49395 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z131 = (nx22471z155) # ((!nx22471z132 & (nx22471z4 & !nx22471z145)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z132,
	datab => nx22471z155,
	datac => nx22471z4,
	datad => nx22471z145,
	combout => nx22471z131);

-- Location: LCCOMB_X65_Y52_N6
ix22471z49394 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z130 = (nx22471z160) # ((nx22471z131) # ((nx22471z190 & nx22471z26)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z190,
	datab => nx22471z160,
	datac => nx22471z131,
	datad => nx22471z26,
	combout => nx22471z130);

-- Location: LCCOMB_X66_Y50_N22
U_5_rtlc_2542_sub_135_ix17_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx1721z1 = CARRY((!\reg_q_3__dup_8~q\ & !nx47484z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_3__dup_8~q\,
	datad => VCC,
	cin => nx47484z1,
	cout => nx1721z1);

-- Location: LCCOMB_X66_Y50_N24
U_5_rtlc_2542_sub_135_ix21_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z282 = (\reg_q_4__dup_7~q\ & (nx1721z1 $ (GND))) # (!\reg_q_4__dup_7~q\ & (!nx1721z1 & VCC))
-- nx32667z1 = CARRY((\reg_q_4__dup_7~q\ & !nx1721z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_4__dup_7~q\,
	datad => VCC,
	cin => nx1721z1,
	combout => nx22471z282,
	cout => nx32667z1);

-- Location: LCCOMB_X66_Y50_N26
U_5_rtlc_2542_sub_135_ix25_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z281 = (\reg_q_5__dup_6~q\ & (nx32667z1 & VCC)) # (!\reg_q_5__dup_6~q\ & (!nx32667z1))
-- nx1519z1 = CARRY((!\reg_q_5__dup_6~q\ & !nx32667z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_5__dup_6~q\,
	datad => VCC,
	cin => nx32667z1,
	combout => nx22471z281,
	cout => nx1519z1);

-- Location: LCCOMB_X66_Y50_N28
U_5_rtlc_2542_sub_135_ix29_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z280 = (\reg_q_6__dup_5~q\ & (nx1519z1 $ (GND))) # (!\reg_q_6__dup_5~q\ & (!nx1519z1 & VCC))
-- nx33424z1 = CARRY((\reg_q_6__dup_5~q\ & !nx1519z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_6__dup_5~q\,
	datad => VCC,
	cin => nx1519z1,
	combout => nx22471z280,
	cout => nx33424z1);

-- Location: LCCOMB_X66_Y50_N30
U_5_rtlc_2542_sub_135_ix31_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z285 = nx33424z1 $ (\reg_q_7__dup_4~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => \reg_q_7__dup_4~q\,
	cin => nx33424z1,
	combout => nx22471z285);

-- Location: LCCOMB_X66_Y50_N12
ix22471z49535 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z284 = (nx22471z285 & ((nx22471z280) # ((nx22471z282) # (!nx22471z281)))) # (!nx22471z285 & (((!nx22471z280 & nx22471z281)) # (!nx22471z282)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101011011111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z285,
	datab => nx22471z280,
	datac => nx22471z281,
	datad => nx22471z282,
	combout => nx22471z284);

-- Location: LCCOMB_X63_Y51_N30
ix22471z49481 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z227 = \reg_q_3_~q\ $ (((\reg_q_1_~q\) # (\reg_q_2_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001101100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_1_~q\,
	datab => \reg_q_3_~q\,
	datad => \reg_q_2_~q\,
	combout => nx22471z227);

-- Location: LCCOMB_X66_Y50_N10
ix22471z49534 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z283 = (!nx22471z281 & !nx22471z280)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => nx22471z281,
	datad => nx22471z280,
	combout => nx22471z283);

-- Location: LCCOMB_X66_Y50_N0
ix22471z49533 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z279 = (nx22471z280 & (!nx22471z281 & nx22471z282)) # (!nx22471z280 & (nx22471z281 & !nx22471z282))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx22471z280,
	datac => nx22471z281,
	datad => nx22471z282,
	combout => nx22471z279);

-- Location: LCCOMB_X66_Y50_N6
ix22471z49536 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z286 = nx22471z285 $ (((nx22471z280 & (nx22471z281 & nx22471z282))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110101010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z285,
	datab => nx22471z280,
	datac => nx22471z281,
	datad => nx22471z282,
	combout => nx22471z286);

-- Location: LCCOMB_X66_Y50_N8
ix22471z49532 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z278 = nx22471z284 $ (((nx22471z286 & (nx22471z283)) # (!nx22471z286 & ((nx22471z279)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101001110101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z283,
	datab => nx22471z279,
	datac => nx22471z286,
	datad => nx22471z284,
	combout => nx22471z278);

-- Location: LCCOMB_X65_Y49_N0
ix22471z49569 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z319 = (nx22471z278 & ((nx22471z227 & (!nx22471z284)) # (!nx22471z227 & ((!nx22471z121))))) # (!nx22471z278 & (((nx22471z121)) # (!nx22471z284)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100011111110101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z284,
	datab => nx22471z227,
	datac => nx22471z121,
	datad => nx22471z278,
	combout => nx22471z319);

-- Location: LCCOMB_X65_Y49_N26
ix22471z49570 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z320 = (!nx22471z278 & ((nx22471z121 & (nx22471z284)) # (!nx22471z121 & ((!nx22471z227)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010100011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z284,
	datab => nx22471z227,
	datac => nx22471z121,
	datad => nx22471z278,
	combout => nx22471z320);

-- Location: LCCOMB_X66_Y50_N2
ix22471z49539 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z289 = ((nx22471z286 & (nx22471z283)) # (!nx22471z286 & ((nx22471z279)))) # (!nx22471z284)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z283,
	datab => nx22471z279,
	datac => nx22471z286,
	datad => nx22471z284,
	combout => nx22471z289);

-- Location: LCCOMB_X66_Y50_N4
ix22471z49540 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z290 = ((nx22471z285 & ((!nx22471z282) # (!nx22471z281)))) # (!nx22471z280)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011101110111011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z285,
	datab => nx22471z280,
	datac => nx22471z281,
	datad => nx22471z282,
	combout => nx22471z290);

-- Location: LCCOMB_X66_Y50_N14
ix22471z49542 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z292 = (!nx22471z282 & (nx22471z280 $ (!nx22471z281)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx22471z280,
	datac => nx22471z281,
	datad => nx22471z282,
	combout => nx22471z292);

-- Location: LCCOMB_X66_Y50_N16
ix22471z49543 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z293 = (nx22471z280 $ (nx22471z282)) # (!nx22471z281)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111111001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx22471z280,
	datac => nx22471z281,
	datad => nx22471z282,
	combout => nx22471z293);

-- Location: LCCOMB_X67_Y49_N16
ix22471z49541 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z291 = (nx22471z286 & ((nx22471z293))) # (!nx22471z286 & (nx22471z292))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z292,
	datac => nx22471z293,
	datad => nx22471z286,
	combout => nx22471z291);

-- Location: LCCOMB_X67_Y49_N2
ix22471z49538 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z288 = nx22471z291 $ (((!nx22471z289 & !nx22471z290)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx22471z289,
	datac => nx22471z290,
	datad => nx22471z291,
	combout => nx22471z288);

-- Location: LCCOMB_X65_Y49_N12
ix22471z49568 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z318 = (nx22471z288 & ((nx22471z320))) # (!nx22471z288 & (nx22471z319))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx22471z319,
	datac => nx22471z320,
	datad => nx22471z288,
	combout => nx22471z318);

-- Location: LCCOMB_X65_Y49_N18
ix22471z49566 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z316 = (nx22471z278 & (nx22471z284 $ (nx22471z227 $ (!nx22471z121)))) # (!nx22471z278 & (((nx22471z227) # (nx22471z121)) # (!nx22471z284)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100111111101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z284,
	datab => nx22471z227,
	datac => nx22471z121,
	datad => nx22471z278,
	combout => nx22471z316);

-- Location: LCCOMB_X65_Y49_N4
ix22471z49567 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z317 = (nx22471z227 & ((nx22471z121) # (nx22471z284 $ (nx22471z278)))) # (!nx22471z227 & ((nx22471z284 & ((!nx22471z278))) # (!nx22471z284 & (!nx22471z121))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100010111101011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z284,
	datab => nx22471z227,
	datac => nx22471z121,
	datad => nx22471z278,
	combout => nx22471z317);

-- Location: LCCOMB_X65_Y49_N22
ix22471z49565 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z315 = (nx22471z288 & ((nx22471z317))) # (!nx22471z288 & (nx22471z316))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx22471z316,
	datac => nx22471z317,
	datad => nx22471z288,
	combout => nx22471z315);

-- Location: LCCOMB_X66_Y50_N18
ix22471z49547 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z297 = (!nx22471z285 & (!nx22471z280 & (nx22471z281 & nx22471z282)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z285,
	datab => nx22471z280,
	datac => nx22471z281,
	datad => nx22471z282,
	combout => nx22471z297);

-- Location: LCCOMB_X67_Y49_N14
ix22471z49546 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z296 = nx22471z297 $ (((!nx22471z289 & (!nx22471z290 & !nx22471z291))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z297,
	datab => nx22471z289,
	datac => nx22471z290,
	datad => nx22471z291,
	combout => nx22471z296);

-- Location: LCCOMB_X66_Y49_N10
ix22471z49564 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z314 = (nx22471z296 & (nx22471z318)) # (!nx22471z296 & ((nx22471z315)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z318,
	datab => nx22471z315,
	datac => nx22471z296,
	combout => nx22471z314);

-- Location: LCCOMB_X67_Y49_N12
ix22471z49545 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z295 = nx22471z290 $ (!nx22471z289)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx22471z290,
	datad => nx22471z289,
	combout => nx22471z295);

-- Location: LCCOMB_X65_Y52_N4
ix22471z49511 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z257 = \reg_q_2__dup_9~q\ $ (\reg_q_1__dup_10~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_2__dup_9~q\,
	datad => \reg_q_1__dup_10~q\,
	combout => nx22471z257);

-- Location: LCCOMB_X67_Y49_N18
ix22471z49562 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z312 = ((nx22471z227 & (nx22471z278 $ (!nx22471z121))) # (!nx22471z227 & ((!nx22471z121) # (!nx22471z278)))) # (!nx22471z284)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z227,
	datab => nx22471z278,
	datac => nx22471z121,
	datad => nx22471z284,
	combout => nx22471z312);

-- Location: LCCOMB_X67_Y49_N0
ix22471z49573 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z323 = (nx22471z121 & ((nx22471z284 & ((nx22471z278))) # (!nx22471z284 & (nx22471z227)))) # (!nx22471z121 & (((nx22471z278)) # (!nx22471z227)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110110101101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z227,
	datab => nx22471z278,
	datac => nx22471z121,
	datad => nx22471z284,
	combout => nx22471z323);

-- Location: LCCOMB_X67_Y49_N26
ix22471z49574 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z324 = (((!nx22471z227 & nx22471z121)) # (!nx22471z284)) # (!nx22471z278)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111001111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z227,
	datab => nx22471z278,
	datac => nx22471z121,
	datad => nx22471z284,
	combout => nx22471z324);

-- Location: LCCOMB_X67_Y49_N4
ix22471z49572 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z322 = (nx22471z288 & ((nx22471z324))) # (!nx22471z288 & (nx22471z323))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx22471z323,
	datac => nx22471z324,
	datad => nx22471z288,
	combout => nx22471z322);

-- Location: LCCOMB_X67_Y49_N22
ix22471z49571 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z321 = (nx22471z296 & (nx22471z312 & ((!nx22471z288)))) # (!nx22471z296 & (((nx22471z322))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z312,
	datab => nx22471z322,
	datac => nx22471z296,
	datad => nx22471z288,
	combout => nx22471z321);

-- Location: LCCOMB_X66_Y49_N4
ix22471z49563 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z313 = (!nx22471z257 & ((nx22471z295 & ((nx22471z321))) # (!nx22471z295 & (nx22471z314))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z314,
	datab => nx22471z295,
	datac => nx22471z257,
	datad => nx22471z321,
	combout => nx22471z313);

-- Location: LCCOMB_X66_Y49_N28
ix22471z49551 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z301 = (nx22471z284 & (nx22471z227 & (nx22471z121))) # (!nx22471z284 & (((!nx22471z227 & nx22471z121)) # (!nx22471z278)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100001001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z227,
	datab => nx22471z121,
	datac => nx22471z278,
	datad => nx22471z284,
	combout => nx22471z301);

-- Location: LCCOMB_X66_Y49_N2
ix22471z49550 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z300 = (nx22471z227 & (nx22471z121 $ (((!nx22471z278 & !nx22471z284))))) # (!nx22471z227 & (((!nx22471z278 & nx22471z284)) # (!nx22471z121)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001110110010011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z227,
	datab => nx22471z121,
	datac => nx22471z278,
	datad => nx22471z284,
	combout => nx22471z300);

-- Location: LCCOMB_X66_Y49_N22
ix22471z49549 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z299 = (nx22471z288 & (nx22471z301)) # (!nx22471z288 & ((nx22471z300)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx22471z301,
	datac => nx22471z288,
	datad => nx22471z300,
	combout => nx22471z299);

-- Location: LCCOMB_X66_Y49_N26
ix22471z49554 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z304 = (!nx22471z278 & ((nx22471z227) # (nx22471z121 $ (nx22471z284))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101100001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z227,
	datab => nx22471z121,
	datac => nx22471z278,
	datad => nx22471z284,
	combout => nx22471z304);

-- Location: LCCOMB_X66_Y49_N8
ix22471z49553 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z303 = ((nx22471z278 & ((nx22471z227) # (nx22471z284)))) # (!nx22471z121)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001110110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z227,
	datab => nx22471z121,
	datac => nx22471z278,
	datad => nx22471z284,
	combout => nx22471z303);

-- Location: LCCOMB_X66_Y49_N20
ix22471z49552 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z302 = (nx22471z288 & (nx22471z304)) # (!nx22471z288 & ((nx22471z303)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z304,
	datab => nx22471z303,
	datac => nx22471z288,
	combout => nx22471z302);

-- Location: LCCOMB_X66_Y49_N30
ix22471z49548 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z298 = (nx22471z295) # ((nx22471z296 & ((nx22471z302))) # (!nx22471z296 & (nx22471z299)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z299,
	datab => nx22471z295,
	datac => nx22471z296,
	datad => nx22471z302,
	combout => nx22471z298);

-- Location: LCCOMB_X66_Y49_N18
ix22471z49537 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z287 = (nx22471z227 & ((nx22471z121 & (nx22471z278 & !nx22471z284)) # (!nx22471z121 & (nx22471z278 $ (!nx22471z284))))) # (!nx22471z227 & (nx22471z121 $ ((nx22471z278))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011010010010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z227,
	datab => nx22471z121,
	datac => nx22471z278,
	datad => nx22471z284,
	combout => nx22471z287);

-- Location: LCCOMB_X66_Y49_N0
ix22471z49531 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z277 = (nx22471z121 & ((nx22471z227 & ((!nx22471z284))) # (!nx22471z227 & (!nx22471z278)))) # (!nx22471z121 & (nx22471z227 $ (((!nx22471z284) # (!nx22471z278)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010010110011101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z227,
	datab => nx22471z121,
	datac => nx22471z278,
	datad => nx22471z284,
	combout => nx22471z277);

-- Location: LCCOMB_X66_Y49_N12
ix22471z49530 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z276 = (nx22471z288 & (nx22471z287)) # (!nx22471z288 & ((nx22471z277)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx22471z287,
	datac => nx22471z288,
	datad => nx22471z277,
	combout => nx22471z276);

-- Location: LCCOMB_X66_Y49_N6
ix22471z49544 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z294 = (!nx22471z288 & ((nx22471z227 & (nx22471z121 $ (nx22471z278))) # (!nx22471z227 & (nx22471z121 & nx22471z278))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z227,
	datab => nx22471z121,
	datac => nx22471z278,
	datad => nx22471z288,
	combout => nx22471z294);

-- Location: LCCOMB_X66_Y49_N24
ix22471z49529 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z275 = ((nx22471z296 & ((nx22471z294))) # (!nx22471z296 & (nx22471z276))) # (!nx22471z295)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111100101111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z276,
	datab => nx22471z296,
	datac => nx22471z295,
	datad => nx22471z294,
	combout => nx22471z275);

-- Location: LCCOMB_X67_Y49_N20
ix22471z49561 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z311 = ((nx22471z312 & !nx22471z288)) # (!nx22471z296)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx22471z312,
	datac => nx22471z296,
	datad => nx22471z288,
	combout => nx22471z311);

-- Location: LCCOMB_X67_Y49_N30
ix22471z49560 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z310 = (nx22471z278) # (nx22471z227 $ (((!nx22471z121 & !nx22471z284))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111011101101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z227,
	datab => nx22471z278,
	datac => nx22471z121,
	datad => nx22471z284,
	combout => nx22471z310);

-- Location: LCCOMB_X67_Y49_N8
ix22471z49559 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z309 = (nx22471z296) # ((nx22471z310) # (!nx22471z288))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx22471z296,
	datac => nx22471z310,
	datad => nx22471z288,
	combout => nx22471z309);

-- Location: LCCOMB_X67_Y49_N10
ix22471z49558 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z308 = (!nx22471z278 & ((nx22471z227 & (nx22471z121 & nx22471z284)) # (!nx22471z227 & (!nx22471z121))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000100000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z227,
	datab => nx22471z278,
	datac => nx22471z121,
	datad => nx22471z284,
	combout => nx22471z308);

-- Location: LCCOMB_X67_Y49_N24
ix22471z49557 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z307 = (nx22471z227 & (nx22471z278 $ (((nx22471z284) # (!nx22471z121))))) # (!nx22471z227 & (((!nx22471z284) # (!nx22471z121)) # (!nx22471z278)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011011111010111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z227,
	datab => nx22471z278,
	datac => nx22471z121,
	datad => nx22471z284,
	combout => nx22471z307);

-- Location: LCCOMB_X67_Y49_N28
ix22471z49556 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z306 = ((nx22471z288 & (nx22471z308)) # (!nx22471z288 & ((nx22471z307)))) # (!nx22471z296)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111111001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z308,
	datab => nx22471z307,
	datac => nx22471z296,
	datad => nx22471z288,
	combout => nx22471z306);

-- Location: LCCOMB_X67_Y49_N6
ix22471z49555 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z305 = (nx22471z295 & (nx22471z311)) # (!nx22471z295 & (((nx22471z309 & nx22471z306))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z295,
	datab => nx22471z311,
	datac => nx22471z309,
	datad => nx22471z306,
	combout => nx22471z305);

-- Location: LCCOMB_X66_Y49_N16
ix22471z49528 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z274 = (nx22471z257 & (nx22471z298 & (nx22471z275))) # (!nx22471z257 & (((nx22471z305))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000111110000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z298,
	datab => nx22471z275,
	datac => nx22471z257,
	datad => nx22471z305,
	combout => nx22471z274);

-- Location: LCCOMB_X65_Y52_N24
ix22471z49526 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z272 = \reg_q_3__dup_8~q\ $ (((\reg_q_2__dup_9~q\ & \reg_q_1__dup_10~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_2__dup_9~q\,
	datab => \reg_q_3__dup_8~q\,
	datad => \reg_q_1__dup_10~q\,
	combout => nx22471z272);

-- Location: LCCOMB_X65_Y52_N12
ix22471z49527 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z273 = (nx22471z105 & ((nx22471z272 & ((!nx22471z274))) # (!nx22471z272 & (!nx22471z313))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z313,
	datab => nx22471z274,
	datac => nx22471z105,
	datad => nx22471z272,
	combout => nx22471z273);

-- Location: IOIBUF_X67_Y73_N8
\balance_setting_ibuf_0_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_balance_setting(0),
	o => balance_setting_int(0));

-- Location: IOIBUF_X74_Y73_N15
\balance_setting_ibuf_1_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_balance_setting(1),
	o => balance_setting_int(1));

-- Location: IOIBUF_X67_Y73_N1
\balance_setting_ibuf_2_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_balance_setting(2),
	o => balance_setting_int(2));

-- Location: IOIBUF_X79_Y73_N1
\balance_setting_ibuf_3_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_balance_setting(3),
	o => balance_setting_int(3));

-- Location: LCCOMB_X67_Y58_N16
ix65337z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx65337z1 = (balance_setting_int(0)) # (((balance_setting_int(2)) # (!balance_setting_int(3))) # (!balance_setting_int(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => balance_setting_int(0),
	datab => balance_setting_int(1),
	datac => balance_setting_int(2),
	datad => balance_setting_int(3),
	combout => nx65337z1);

-- Location: LCCOMB_X67_Y58_N2
ix49897z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx49897z1 = (balance_setting_int(3) & ((balance_setting_int(1) & ((!balance_setting_int(2)))) # (!balance_setting_int(1) & (!balance_setting_int(0) & balance_setting_int(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => balance_setting_int(0),
	datab => balance_setting_int(1),
	datac => balance_setting_int(2),
	datad => balance_setting_int(3),
	combout => nx49897z1);

-- Location: LCCOMB_X67_Y58_N6
ix24918z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx24918z2 = ((balance_setting_int(0) & ((balance_setting_int(1)) # (!balance_setting_int(2)))) # (!balance_setting_int(0) & ((balance_setting_int(2)) # (!balance_setting_int(1))))) # (!balance_setting_int(3))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101101111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => balance_setting_int(0),
	datab => balance_setting_int(1),
	datac => balance_setting_int(2),
	datad => balance_setting_int(3),
	combout => nx24918z2);

-- Location: LCCOMB_X67_Y58_N4
ix24918z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx24918z1 = (balance_setting_int(2) & (balance_setting_int(1) & balance_setting_int(3))) # (!balance_setting_int(2) & ((!balance_setting_int(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => balance_setting_int(1),
	datac => balance_setting_int(2),
	datad => balance_setting_int(3),
	combout => nx24918z1);

-- Location: LCCOMB_X67_Y58_N8
ix822z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx822z1 = (balance_setting_int(0) & (balance_setting_int(2) & ((balance_setting_int(3)) # (!balance_setting_int(1))))) # (!balance_setting_int(0) & ((balance_setting_int(1) & ((balance_setting_int(2)) # (balance_setting_int(3)))) # 
-- (!balance_setting_int(1) & ((!balance_setting_int(3))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010001110001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => balance_setting_int(0),
	datab => balance_setting_int(1),
	datac => balance_setting_int(2),
	datad => balance_setting_int(3),
	combout => nx822z1);

-- Location: LCCOMB_X67_Y58_N10
ix30326z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx30326z1 = balance_setting_int(3) $ (((balance_setting_int(0) & (balance_setting_int(1) $ (!balance_setting_int(2)))) # (!balance_setting_int(0) & (!balance_setting_int(1) & balance_setting_int(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110110110010010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => balance_setting_int(0),
	datab => balance_setting_int(1),
	datac => balance_setting_int(2),
	datad => balance_setting_int(3),
	combout => nx30326z1);

-- Location: LCCOMB_X67_Y58_N12
ix51541z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx51541z1 = balance_setting_int(2) $ (((!balance_setting_int(0) & balance_setting_int(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => balance_setting_int(0),
	datac => balance_setting_int(2),
	datad => balance_setting_int(1),
	combout => nx51541z1);

-- Location: LCCOMB_X67_Y58_N14
ix20393z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx20393z1 = balance_setting_int(0) $ (balance_setting_int(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => balance_setting_int(0),
	datad => balance_setting_int(1),
	combout => nx20393z1);

-- Location: LCCOMB_X67_Y58_N18
U_5_rtlc_6035_add_154_ix24_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx36101z1 = (nx20393z1 & (balance_setting_int(0) $ (VCC))) # (!nx20393z1 & (balance_setting_int(0) & VCC))
-- nx51541z2 = CARRY((nx20393z1 & balance_setting_int(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx20393z1,
	datab => balance_setting_int(0),
	datad => VCC,
	combout => nx36101z1,
	cout => nx51541z2);

-- Location: LCCOMB_X67_Y58_N20
U_5_rtlc_6035_add_154_ix28_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx51675z1 = (nx51541z1 & (nx51541z2 & VCC)) # (!nx51541z1 & (!nx51541z2))
-- nx30326z2 = CARRY((!nx51541z1 & !nx51541z2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx51541z1,
	datad => VCC,
	cin => nx51541z2,
	combout => nx51675z1,
	cout => nx30326z2);

-- Location: LCCOMB_X67_Y58_N22
U_5_rtlc_6035_add_154_ix32_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx63823z1 = (nx30326z1 & ((GND) # (!nx30326z2))) # (!nx30326z1 & (nx30326z2 $ (GND)))
-- nx822z2 = CARRY((nx30326z1) # (!nx30326z2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx30326z1,
	datad => VCC,
	cin => nx30326z2,
	combout => nx63823z1,
	cout => nx822z2);

-- Location: LCCOMB_X67_Y58_N24
U_5_rtlc_6035_add_154_ix36_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx30192z1 = (nx822z1 & (nx822z2 & VCC)) # (!nx822z1 & (!nx822z2))
-- nx24918z3 = CARRY((!nx822z1 & !nx822z2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx822z1,
	datad => VCC,
	cin => nx822z2,
	combout => nx30192z1,
	cout => nx24918z3);

-- Location: LCCOMB_X67_Y58_N26
ix1998_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx14618z1 = (nx24918z3 & ((nx24918z2 $ (!nx24918z1)))) # (!nx24918z3 & (nx24918z2 $ (nx24918z1 $ (GND))))
-- nx49897z2 = CARRY((!nx24918z3 & (nx24918z2 $ (!nx24918z1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000001001",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx24918z2,
	datab => nx24918z1,
	datad => VCC,
	cin => nx24918z3,
	combout => nx14618z1,
	cout => nx49897z2);

-- Location: LCCOMB_X67_Y58_N28
U_5_rtlc_6035_add_154_ix44_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx956z1 = (nx49897z1 & (!nx49897z2)) # (!nx49897z1 & ((nx49897z2) # (GND)))
-- nx42179z1 = CARRY((!nx49897z2) # (!nx49897z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx49897z1,
	datad => VCC,
	cin => nx49897z2,
	combout => nx956z1,
	cout => nx42179z1);

-- Location: LCCOMB_X67_Y58_N30
U_5_rtlc_6035_add_154_ix44_fadd_buf : cycloneive_lcell_comb
-- Equation(s):
-- nx65337z2 = !nx42179z1

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => nx42179z1,
	combout => nx65337z2);

-- Location: LCCOMB_X67_Y58_N0
ix32104z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx32104z2 = (balance_setting_int(3) & ((balance_setting_int(1) & (balance_setting_int(0) & !balance_setting_int(2))) # (!balance_setting_int(1) & ((balance_setting_int(2))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => balance_setting_int(0),
	datab => balance_setting_int(1),
	datac => balance_setting_int(2),
	datad => balance_setting_int(3),
	combout => nx32104z2);

-- Location: LCCOMB_X67_Y56_N2
ix32104z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx32104z1 = (!nx65337z2 & (!nx24918z2 & !nx32104z2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx65337z2,
	datac => nx24918z2,
	datad => nx32104z2,
	combout => nx32104z1);

-- Location: LCCOMB_X67_Y56_N4
ix16530z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx16530z1 = nx65337z2 $ (((!nx24918z2 & !nx32104z2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx65337z2,
	datac => nx24918z2,
	datad => nx32104z2,
	combout => nx16530z1);

-- Location: LCCOMB_X67_Y56_N6
U_5_rtlc5_8943_gt_57_ix26_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx28678z1 = CARRY(\reg_q_0__dup_11~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_0__dup_11~q\,
	datad => VCC,
	cout => nx28678z1);

-- Location: LCCOMB_X67_Y56_N8
U_5_rtlc5_8943_gt_57_ix28_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx4953z1 = CARRY((!\reg_q_1__dup_10~q\ & !nx28678z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_1__dup_10~q\,
	datad => VCC,
	cin => nx28678z1,
	cout => nx4953z1);

-- Location: LCCOMB_X67_Y56_N10
U_5_rtlc5_8943_gt_57_ix30_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx20527z1 = CARRY((\reg_q_2__dup_9~q\ & !nx4953z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_2__dup_9~q\,
	datad => VCC,
	cin => nx4953z1,
	cout => nx20527z1);

-- Location: LCCOMB_X67_Y56_N12
U_5_rtlc5_8943_gt_57_ix32_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx36101z2 = CARRY((\reg_q_3__dup_8~q\ & (!balance_setting_int(0) & !nx20527z1)) # (!\reg_q_3__dup_8~q\ & ((!nx20527z1) # (!balance_setting_int(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_3__dup_8~q\,
	datab => balance_setting_int(0),
	datad => VCC,
	cin => nx20527z1,
	cout => nx36101z2);

-- Location: LCCOMB_X67_Y56_N14
U_5_rtlc5_8943_gt_57_ix34_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx51675z2 = CARRY((nx36101z1 & (\reg_q_4__dup_7~q\ & !nx36101z2)) # (!nx36101z1 & ((\reg_q_4__dup_7~q\) # (!nx36101z2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx36101z1,
	datab => \reg_q_4__dup_7~q\,
	datad => VCC,
	cin => nx36101z2,
	cout => nx51675z2);

-- Location: LCCOMB_X67_Y56_N16
U_5_rtlc5_8943_gt_57_ix36_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx63823z2 = CARRY((nx51675z1 & ((!nx51675z2) # (!\reg_q_5__dup_6~q\))) # (!nx51675z1 & (!\reg_q_5__dup_6~q\ & !nx51675z2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx51675z1,
	datab => \reg_q_5__dup_6~q\,
	datad => VCC,
	cin => nx51675z2,
	cout => nx63823z2);

-- Location: LCCOMB_X67_Y56_N18
U_5_rtlc5_8943_gt_57_ix38_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx30192z2 = CARRY((\reg_q_6__dup_5~q\ & ((!nx63823z2) # (!nx63823z1))) # (!\reg_q_6__dup_5~q\ & (!nx63823z1 & !nx63823z2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_6__dup_5~q\,
	datab => nx63823z1,
	datad => VCC,
	cin => nx63823z2,
	cout => nx30192z2);

-- Location: LCCOMB_X67_Y56_N20
U_5_rtlc5_8943_gt_57_ix40_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx14618z2 = CARRY((nx30192z1 & ((!nx30192z2) # (!\reg_q_7__dup_4~q\))) # (!nx30192z1 & (!\reg_q_7__dup_4~q\ & !nx30192z2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx30192z1,
	datab => \reg_q_7__dup_4~q\,
	datad => VCC,
	cin => nx30192z2,
	cout => nx14618z2);

-- Location: LCCOMB_X67_Y56_N22
U_5_rtlc5_8943_gt_57_ix42_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx956z2 = CARRY((\reg_q_8__dup_3~q\ & ((!nx14618z2) # (!nx14618z1))) # (!\reg_q_8__dup_3~q\ & (!nx14618z1 & !nx14618z2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_8__dup_3~q\,
	datab => nx14618z1,
	datad => VCC,
	cin => nx14618z2,
	cout => nx956z2);

-- Location: LCCOMB_X67_Y56_N24
U_5_rtlc5_8943_gt_57_ix44_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx16530z2 = CARRY((nx956z1 & ((!nx956z2) # (!\reg_q_9__dup_2~q\))) # (!nx956z1 & (!\reg_q_9__dup_2~q\ & !nx956z2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx956z1,
	datab => \reg_q_9__dup_2~q\,
	datad => VCC,
	cin => nx956z2,
	cout => nx16530z2);

-- Location: LCCOMB_X67_Y56_N26
U_5_rtlc5_8943_gt_57_ix46_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx32104z3 = CARRY((\reg_q_10__dup_1~q\ & ((!nx16530z2) # (!nx16530z1))) # (!\reg_q_10__dup_1~q\ & (!nx16530z1 & !nx16530z2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_10__dup_1~q\,
	datab => nx16530z1,
	datad => VCC,
	cin => nx16530z2,
	cout => nx32104z3);

-- Location: LCCOMB_X67_Y56_N28
U_5_rtlc5_8943_gt_57_ix48_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx65337z3 = CARRY((\reg_q_11__dup_0~q\ & (nx32104z1 & !nx32104z3)) # (!\reg_q_11__dup_0~q\ & ((nx32104z1) # (!nx32104z3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_11__dup_0~q\,
	datab => nx32104z1,
	datad => VCC,
	cin => nx32104z3,
	cout => nx65337z3);

-- Location: LCCOMB_X67_Y56_N30
U_5_rtlc5_8943_gt_57_ix50_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx39557z1 = (nx65337z3) # ((!nx65337z1 & !nx65337z2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx65337z1,
	datad => nx65337z2,
	cin => nx65337z3,
	combout => nx39557z1);

-- Location: LCCOMB_X67_Y57_N0
ix60054z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx60054z1 = (balance_setting_int(0) & (balance_setting_int(2) & (balance_setting_int(3) $ (!balance_setting_int(1))))) # (!balance_setting_int(0) & ((balance_setting_int(1) & (balance_setting_int(2))) # (!balance_setting_int(1) & 
-- ((!balance_setting_int(3))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100010000001101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => balance_setting_int(0),
	datab => balance_setting_int(2),
	datac => balance_setting_int(3),
	datad => balance_setting_int(1),
	combout => nx60054z1);

-- Location: LCCOMB_X67_Y57_N2
ix60054z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx60054z2 = balance_setting_int(3) $ (((balance_setting_int(0) & ((balance_setting_int(2)) # (!balance_setting_int(1)))) # (!balance_setting_int(0) & (balance_setting_int(2) $ (balance_setting_int(1))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100100011110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => balance_setting_int(0),
	datab => balance_setting_int(2),
	datac => balance_setting_int(3),
	datad => balance_setting_int(1),
	combout => nx60054z2);

-- Location: LCCOMB_X67_Y57_N4
ix60054z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx60054z3 = balance_setting_int(2) $ (((balance_setting_int(0) & !balance_setting_int(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => balance_setting_int(0),
	datac => balance_setting_int(2),
	datad => balance_setting_int(1),
	combout => nx60054z3);

-- Location: LCCOMB_X67_Y57_N14
ix60054z49272 : cycloneive_lcell_comb
-- Equation(s):
-- nx60054z4 = balance_setting_int(0) $ (!balance_setting_int(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101001010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => balance_setting_int(0),
	datad => balance_setting_int(1),
	combout => nx60054z4);

-- Location: LCCOMB_X67_Y59_N0
\U_5_rtlc_6041_inc_155|ix25_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_rtlc_6041_inc_155|d\(0) = balance_setting_int(0) $ (VCC)
-- \U_5_rtlc_6041_inc_155|nx61218z2\ = CARRY(balance_setting_int(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => balance_setting_int(0),
	datad => VCC,
	combout => \U_5_rtlc_6041_inc_155|d\(0),
	cout => \U_5_rtlc_6041_inc_155|nx61218z2\);

-- Location: LCCOMB_X67_Y59_N2
\U_5_rtlc_6041_inc_155|ix29_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_rtlc_6041_inc_155|d\(1) = (nx60054z4 & (!\U_5_rtlc_6041_inc_155|nx61218z2\)) # (!nx60054z4 & ((\U_5_rtlc_6041_inc_155|nx61218z2\) # (GND)))
-- \U_5_rtlc_6041_inc_155|nx20649z2\ = CARRY((!\U_5_rtlc_6041_inc_155|nx61218z2\) # (!nx60054z4))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx60054z4,
	datad => VCC,
	cin => \U_5_rtlc_6041_inc_155|nx61218z2\,
	combout => \U_5_rtlc_6041_inc_155|d\(1),
	cout => \U_5_rtlc_6041_inc_155|nx20649z2\);

-- Location: LCCOMB_X67_Y59_N4
\U_5_rtlc_6041_inc_155|ix33_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_rtlc_6041_inc_155|d\(2) = (nx60054z3 & (\U_5_rtlc_6041_inc_155|nx20649z2\ $ (GND))) # (!nx60054z3 & (!\U_5_rtlc_6041_inc_155|nx20649z2\ & VCC))
-- \U_5_rtlc_6041_inc_155|nx55037z2\ = CARRY((nx60054z3 & !\U_5_rtlc_6041_inc_155|nx20649z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx60054z3,
	datad => VCC,
	cin => \U_5_rtlc_6041_inc_155|nx20649z2\,
	combout => \U_5_rtlc_6041_inc_155|d\(2),
	cout => \U_5_rtlc_6041_inc_155|nx55037z2\);

-- Location: LCCOMB_X67_Y59_N6
\U_5_rtlc_6041_inc_155|ix37_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_rtlc_6041_inc_155|d\(3) = (nx60054z2 & (!\U_5_rtlc_6041_inc_155|nx55037z2\)) # (!nx60054z2 & ((\U_5_rtlc_6041_inc_155|nx55037z2\) # (GND)))
-- \U_5_rtlc_6041_inc_155|nx59704z2\ = CARRY((!\U_5_rtlc_6041_inc_155|nx55037z2\) # (!nx60054z2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx60054z2,
	datad => VCC,
	cin => \U_5_rtlc_6041_inc_155|nx55037z2\,
	combout => \U_5_rtlc_6041_inc_155|d\(3),
	cout => \U_5_rtlc_6041_inc_155|nx59704z2\);

-- Location: LCCOMB_X67_Y59_N8
\U_5_rtlc_6041_inc_155|ix41_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_rtlc_6041_inc_155|d\(4) = (nx60054z1 & (\U_5_rtlc_6041_inc_155|nx59704z2\ $ (GND))) # (!nx60054z1 & (!\U_5_rtlc_6041_inc_155|nx59704z2\ & VCC))
-- \U_5_rtlc_6041_inc_155|nx25316z2\ = CARRY((nx60054z1 & !\U_5_rtlc_6041_inc_155|nx59704z2\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx60054z1,
	datad => VCC,
	cin => \U_5_rtlc_6041_inc_155|nx59704z2\,
	combout => \U_5_rtlc_6041_inc_155|d\(4),
	cout => \U_5_rtlc_6041_inc_155|nx25316z2\);

-- Location: LCCOMB_X67_Y59_N10
\U_5_rtlc_6041_inc_155|ix45_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_rtlc_6041_inc_155|d\(5) = (nx24918z1 & (!\U_5_rtlc_6041_inc_155|nx25316z2\)) # (!nx24918z1 & ((\U_5_rtlc_6041_inc_155|nx25316z2\) # (GND)))
-- \U_5_rtlc_6041_inc_155|nx9072z3\ = CARRY((!\U_5_rtlc_6041_inc_155|nx25316z2\) # (!nx24918z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx24918z1,
	datad => VCC,
	cin => \U_5_rtlc_6041_inc_155|nx25316z2\,
	combout => \U_5_rtlc_6041_inc_155|d\(5),
	cout => \U_5_rtlc_6041_inc_155|nx9072z3\);

-- Location: LCCOMB_X67_Y59_N12
\U_5_rtlc_6041_inc_155|ix49_fadd\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_rtlc_6041_inc_155|d\(6) = (nx32104z2 & (\U_5_rtlc_6041_inc_155|nx9072z3\ $ (GND))) # (!nx32104z2 & (!\U_5_rtlc_6041_inc_155|nx9072z3\ & VCC))
-- \U_5_rtlc_6041_inc_155|nx10068z1\ = CARRY((nx32104z2 & !\U_5_rtlc_6041_inc_155|nx9072z3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx32104z2,
	datad => VCC,
	cin => \U_5_rtlc_6041_inc_155|nx9072z3\,
	combout => \U_5_rtlc_6041_inc_155|d\(6),
	cout => \U_5_rtlc_6041_inc_155|nx10068z1\);

-- Location: LCCOMB_X67_Y59_N14
\U_5_rtlc_6041_inc_155|ix49_fadd_buf\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_rtlc_6041_inc_155|cout\ = \U_5_rtlc_6041_inc_155|nx10068z1\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \U_5_rtlc_6041_inc_155|nx10068z1\,
	combout => \U_5_rtlc_6041_inc_155|cout\);

-- Location: LCCOMB_X67_Y59_N16
U_5_rtlc_6043_add_156_ix26_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx36652z1 = (\U_5_rtlc_6041_inc_155|d\(1) & (\U_5_rtlc_6041_inc_155|d\(0) $ (VCC))) # (!\U_5_rtlc_6041_inc_155|d\(1) & (\U_5_rtlc_6041_inc_155|d\(0) & VCC))
-- nx19095z2 = CARRY((\U_5_rtlc_6041_inc_155|d\(1) & \U_5_rtlc_6041_inc_155|d\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_5_rtlc_6041_inc_155|d\(1),
	datab => \U_5_rtlc_6041_inc_155|d\(0),
	datad => VCC,
	combout => nx36652z1,
	cout => nx19095z2);

-- Location: LCCOMB_X67_Y59_N18
U_5_rtlc_6043_add_156_ix30_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx3021z1 = (\U_5_rtlc_6041_inc_155|d\(2) & (nx19095z2 & VCC)) # (!\U_5_rtlc_6041_inc_155|d\(2) & (!nx19095z2))
-- nx15293z2 = CARRY((!\U_5_rtlc_6041_inc_155|d\(2) & !nx19095z2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_5_rtlc_6041_inc_155|d\(2),
	datad => VCC,
	cin => nx19095z2,
	combout => nx3021z1,
	cout => nx15293z2);

-- Location: LCCOMB_X67_Y59_N20
U_5_rtlc_6043_add_156_ix34_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx52983z1 = (\U_5_rtlc_6041_inc_155|d\(3) & ((GND) # (!nx15293z2))) # (!\U_5_rtlc_6041_inc_155|d\(3) & (nx15293z2 $ (GND)))
-- nx15855z2 = CARRY((\U_5_rtlc_6041_inc_155|d\(3)) # (!nx15293z2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_5_rtlc_6041_inc_155|d\(3),
	datad => VCC,
	cin => nx15293z2,
	combout => nx52983z1,
	cout => nx15855z2);

-- Location: LCCOMB_X67_Y59_N22
U_5_rtlc_6043_add_156_ix38_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx28127z1 = (\U_5_rtlc_6041_inc_155|d\(4) & (nx15855z2 & VCC)) # (!\U_5_rtlc_6041_inc_155|d\(4) & (!nx15855z2))
-- nx65060z2 = CARRY((!\U_5_rtlc_6041_inc_155|d\(4) & !nx15855z2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_5_rtlc_6041_inc_155|d\(4),
	datad => VCC,
	cin => nx15855z2,
	combout => nx28127z1,
	cout => nx65060z2);

-- Location: LCCOMB_X67_Y59_N24
U_5_rtlc_6043_add_156_ix42_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx43701z1 = (\U_5_rtlc_6041_inc_155|d\(5) & (nx65060z2 $ (GND))) # (!\U_5_rtlc_6041_inc_155|d\(5) & (!nx65060z2 & VCC))
-- nx34864z2 = CARRY((\U_5_rtlc_6041_inc_155|d\(5) & !nx65060z2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_5_rtlc_6041_inc_155|d\(5),
	datad => VCC,
	cin => nx65060z2,
	combout => nx43701z1,
	cout => nx34864z2);

-- Location: LCCOMB_X67_Y59_N26
U_5_rtlc_6043_add_156_ix46_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx59275z1 = (\U_5_rtlc_6041_inc_155|d\(6) & (!nx34864z2)) # (!\U_5_rtlc_6041_inc_155|d\(6) & ((nx34864z2) # (GND)))
-- nx14341z2 = CARRY((!nx34864z2) # (!\U_5_rtlc_6041_inc_155|d\(6)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_5_rtlc_6041_inc_155|d\(6),
	datad => VCC,
	cin => nx34864z2,
	combout => nx59275z1,
	cout => nx14341z2);

-- Location: LCCOMB_X67_Y59_N28
U_5_rtlc_6043_add_156_ix50_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx38166z1 = (\U_5_rtlc_6041_inc_155|cout\ & (nx14341z2 $ (GND))) # (!\U_5_rtlc_6041_inc_155|cout\ & (!nx14341z2 & VCC))
-- nx22737z1 = CARRY((\U_5_rtlc_6041_inc_155|cout\ & !nx14341z2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_5_rtlc_6041_inc_155|cout\,
	datad => VCC,
	cin => nx14341z2,
	combout => nx38166z1,
	cout => nx22737z1);

-- Location: LCCOMB_X67_Y59_N30
U_5_rtlc_6043_add_156_ix50_fadd_buf : cycloneive_lcell_comb
-- Equation(s):
-- nx22592z1 = nx22737z1

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => nx22737z1,
	combout => nx22592z1);

-- Location: LCCOMB_X67_Y55_N8
U_5_rtlc5_8971_gt_58_ix26_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx36652z2 = CARRY((!\U_5_rtlc_6041_inc_155|d\(0) & !\reg_q_3__dup_8~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_5_rtlc_6041_inc_155|d\(0),
	datab => \reg_q_3__dup_8~q\,
	datad => VCC,
	cout => nx36652z2);

-- Location: LCCOMB_X67_Y55_N10
U_5_rtlc5_8971_gt_58_ix28_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx3021z2 = CARRY((\reg_q_4__dup_7~q\ & ((!nx36652z2) # (!nx36652z1))) # (!\reg_q_4__dup_7~q\ & (!nx36652z1 & !nx36652z2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_4__dup_7~q\,
	datab => nx36652z1,
	datad => VCC,
	cin => nx36652z2,
	cout => nx3021z2);

-- Location: LCCOMB_X67_Y55_N12
U_5_rtlc5_8971_gt_58_ix30_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx52983z2 = CARRY((nx3021z1 & ((!nx3021z2) # (!\reg_q_5__dup_6~q\))) # (!nx3021z1 & (!\reg_q_5__dup_6~q\ & !nx3021z2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx3021z1,
	datab => \reg_q_5__dup_6~q\,
	datad => VCC,
	cin => nx3021z2,
	cout => nx52983z2);

-- Location: LCCOMB_X67_Y55_N14
U_5_rtlc5_8971_gt_58_ix32_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx28127z2 = CARRY((nx52983z1 & (\reg_q_6__dup_5~q\ & !nx52983z2)) # (!nx52983z1 & ((\reg_q_6__dup_5~q\) # (!nx52983z2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx52983z1,
	datab => \reg_q_6__dup_5~q\,
	datad => VCC,
	cin => nx52983z2,
	cout => nx28127z2);

-- Location: LCCOMB_X67_Y55_N16
U_5_rtlc5_8971_gt_58_ix34_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx43701z2 = CARRY((nx28127z1 & ((!nx28127z2) # (!\reg_q_7__dup_4~q\))) # (!nx28127z1 & (!\reg_q_7__dup_4~q\ & !nx28127z2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx28127z1,
	datab => \reg_q_7__dup_4~q\,
	datad => VCC,
	cin => nx28127z2,
	cout => nx43701z2);

-- Location: LCCOMB_X67_Y55_N18
U_5_rtlc5_8971_gt_58_ix36_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx59275z2 = CARRY((nx43701z1 & (\reg_q_8__dup_3~q\ & !nx43701z2)) # (!nx43701z1 & ((\reg_q_8__dup_3~q\) # (!nx43701z2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx43701z1,
	datab => \reg_q_8__dup_3~q\,
	datad => VCC,
	cin => nx43701z2,
	cout => nx59275z2);

-- Location: LCCOMB_X67_Y55_N20
U_5_rtlc5_8971_gt_58_ix38_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx38166z2 = CARRY((\reg_q_9__dup_2~q\ & (nx59275z1 & !nx59275z2)) # (!\reg_q_9__dup_2~q\ & ((nx59275z1) # (!nx59275z2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_9__dup_2~q\,
	datab => nx59275z1,
	datad => VCC,
	cin => nx59275z2,
	cout => nx38166z2);

-- Location: LCCOMB_X67_Y55_N22
U_5_rtlc5_8971_gt_58_ix40_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx22592z2 = CARRY((nx38166z1 & (\reg_q_10__dup_1~q\ & !nx38166z2)) # (!nx38166z1 & ((\reg_q_10__dup_1~q\) # (!nx38166z2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => nx38166z1,
	datab => \reg_q_10__dup_1~q\,
	datad => VCC,
	cin => nx38166z2,
	cout => nx22592z2);

-- Location: LCCOMB_X67_Y55_N24
U_5_rtlc5_8971_gt_58_ix42_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx39557z2 = CARRY((\reg_q_11__dup_0~q\ & (nx22592z1 & !nx22592z2)) # (!\reg_q_11__dup_0~q\ & ((nx22592z1) # (!nx22592z2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_11__dup_0~q\,
	datab => nx22592z1,
	datad => VCC,
	cin => nx22592z2,
	cout => nx39557z2);

-- Location: LCCOMB_X67_Y55_N26
ix1405_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z114 = (nx22471z39 & ((nx39557z1) # (!nx39557z2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => nx22471z39,
	datad => nx39557z1,
	cin => nx39557z2,
	combout => nx22471z114);

-- Location: LCCOMB_X68_Y51_N30
ix22471z49388 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z123 = (nx22471z120 & (nx22471z121 $ (((!\reg_q_4__dup_7~q\ & !\reg_q_5__dup_6~q\))))) # (!nx22471z120 & (((\reg_q_4__dup_7~q\ & !\reg_q_5__dup_6~q\)) # (!nx22471z121)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001110100111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_4__dup_7~q\,
	datab => nx22471z120,
	datac => nx22471z121,
	datad => \reg_q_5__dup_6~q\,
	combout => nx22471z123);

-- Location: LCCOMB_X68_Y51_N18
ix22471z49387 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z122 = (\reg_q_5__dup_6~q\ & (!\reg_q_4__dup_7~q\ & (nx22471z120 $ (nx22471z121)))) # (!\reg_q_5__dup_6~q\ & (((nx22471z120 & nx22471z121))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001010011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_4__dup_7~q\,
	datab => nx22471z120,
	datac => nx22471z121,
	datad => \reg_q_5__dup_6~q\,
	combout => nx22471z122);

-- Location: LCCOMB_X68_Y51_N16
ix22471z49384 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z119 = (nx22471z121 & ((nx22471z120 & (!\reg_q_4__dup_7~q\)) # (!nx22471z120 & ((!\reg_q_5__dup_6~q\))))) # (!nx22471z121 & (nx22471z120 $ (((!\reg_q_5__dup_6~q\) # (!\reg_q_4__dup_7~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100100101110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_4__dup_7~q\,
	datab => nx22471z120,
	datac => nx22471z121,
	datad => \reg_q_5__dup_6~q\,
	combout => nx22471z119);

-- Location: LCCOMB_X68_Y51_N12
ix22471z49383 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z118 = (\reg_q_4__dup_7~q\ & ((nx22471z122) # ((\reg_q_5__dup_6~q\)))) # (!\reg_q_4__dup_7~q\ & (((nx22471z119) # (!\reg_q_5__dup_6~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110110101101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_4__dup_7~q\,
	datab => nx22471z122,
	datac => \reg_q_5__dup_6~q\,
	datad => nx22471z119,
	combout => nx22471z118);

-- Location: LCCOMB_X68_Y51_N0
ix22471z49382 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z117 = (nx22471z118 & ((nx22471z123) # (\reg_q_4__dup_7~q\ $ (\reg_q_5__dup_6~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111011000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_4__dup_7~q\,
	datab => \reg_q_5__dup_6~q\,
	datac => nx22471z123,
	datad => nx22471z118,
	combout => nx22471z117);

-- Location: LCCOMB_X65_Y52_N14
ix22471z49381 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z116 = (!\reg_q_3__dup_8~q\ & ((\reg_q_2__dup_9~q\ & ((nx22471z117))) # (!\reg_q_2__dup_9~q\ & (!\reg_q_4__dup_7~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010001100000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_2__dup_9~q\,
	datab => \reg_q_3__dup_8~q\,
	datac => \reg_q_4__dup_7~q\,
	datad => nx22471z117,
	combout => nx22471z116);

-- Location: LCCOMB_X68_Y51_N8
ix22471z49393 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z128 = (\reg_q_5__dup_6~q\ & (\reg_q_4__dup_7~q\ $ (nx22471z120 $ (!nx22471z121)))) # (!\reg_q_5__dup_6~q\ & (((nx22471z120) # (nx22471z121)) # (!\reg_q_4__dup_7~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100111111101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_4__dup_7~q\,
	datab => nx22471z120,
	datac => nx22471z121,
	datad => \reg_q_5__dup_6~q\,
	combout => nx22471z128);

-- Location: LCCOMB_X68_Y51_N28
ix22471z49392 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z127 = ((nx22471z120 & (nx22471z121 $ (!\reg_q_5__dup_6~q\))) # (!nx22471z120 & ((!\reg_q_5__dup_6~q\) # (!nx22471z121)))) # (!\reg_q_4__dup_7~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101011101111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_4__dup_7~q\,
	datab => nx22471z120,
	datac => nx22471z121,
	datad => \reg_q_5__dup_6~q\,
	combout => nx22471z127);

-- Location: LCCOMB_X68_Y51_N10
ix22471z49391 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z126 = (nx22471z121 & ((\reg_q_4__dup_7~q\ & ((\reg_q_5__dup_6~q\))) # (!\reg_q_4__dup_7~q\ & (nx22471z120)))) # (!nx22471z121 & (((\reg_q_5__dup_6~q\) # (!nx22471z120))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111101000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_4__dup_7~q\,
	datab => nx22471z120,
	datac => nx22471z121,
	datad => \reg_q_5__dup_6~q\,
	combout => nx22471z126);

-- Location: LCCOMB_X68_Y51_N6
ix22471z49390 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z125 = (\reg_q_4__dup_7~q\ & ((nx22471z127) # ((\reg_q_5__dup_6~q\)))) # (!\reg_q_4__dup_7~q\ & (((nx22471z126) # (!\reg_q_5__dup_6~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110110101101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_4__dup_7~q\,
	datab => nx22471z127,
	datac => \reg_q_5__dup_6~q\,
	datad => nx22471z126,
	combout => nx22471z125);

-- Location: LCCOMB_X68_Y51_N26
ix22471z49389 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z124 = (nx22471z125 & ((nx22471z128) # (\reg_q_4__dup_7~q\ $ (\reg_q_5__dup_6~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101111000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_4__dup_7~q\,
	datab => nx22471z128,
	datac => \reg_q_5__dup_6~q\,
	datad => nx22471z125,
	combout => nx22471z124);

-- Location: LCCOMB_X65_Y52_N0
ix22471z49380 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z115 = (nx22471z110 & (!nx22471z116 & ((\reg_q_2__dup_9~q\) # (!nx22471z124))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010001000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z110,
	datab => nx22471z116,
	datac => nx22471z124,
	datad => \reg_q_2__dup_9~q\,
	combout => nx22471z115);

-- Location: IOIBUF_X69_Y73_N1
\average_volume_right_ibuf_9_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_average_volume_right(9),
	o => average_volume_right_int(9));

-- Location: IOIBUF_X72_Y73_N8
\average_volume_right_ibuf_8_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_average_volume_right(8),
	o => average_volume_right_int(8));

-- Location: IOIBUF_X62_Y73_N22
\average_volume_right_ibuf_7_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_average_volume_right(7),
	o => average_volume_right_int(7));

-- Location: IOIBUF_X65_Y73_N8
\average_volume_right_ibuf_6_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_average_volume_right(6),
	o => average_volume_right_int(6));

-- Location: IOIBUF_X65_Y73_N15
\average_volume_right_ibuf_5_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_average_volume_right(5),
	o => average_volume_right_int(5));

-- Location: IOIBUF_X58_Y73_N15
\average_volume_right_ibuf_4_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_average_volume_right(4),
	o => average_volume_right_int(4));

-- Location: IOIBUF_X60_Y73_N8
\average_volume_right_ibuf_3_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_average_volume_right(3),
	o => average_volume_right_int(3));

-- Location: IOIBUF_X74_Y73_N22
\average_volume_right_ibuf_2_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_average_volume_right(2),
	o => average_volume_right_int(2));

-- Location: IOIBUF_X72_Y73_N15
\average_volume_right_ibuf_1_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_average_volume_right(1),
	o => average_volume_right_int(1));

-- Location: IOIBUF_X38_Y73_N22
\average_volume_right_ibuf_0_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_average_volume_right(0),
	o => average_volume_right_int(0));

-- Location: LCCOMB_X65_Y57_N14
U_5_rtlc5_7512_sub_11_ix13_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc5n21760(1) = (average_volume_right_int(1) & (!average_volume_right_int(0) & VCC)) # (!average_volume_right_int(1) & (average_volume_right_int(0) $ (GND)))
-- nx56260z1 = CARRY((!average_volume_right_int(1) & !average_volume_right_int(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011000010001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => average_volume_right_int(1),
	datab => average_volume_right_int(0),
	datad => VCC,
	combout => U_5_rtlc5n21760(1),
	cout => nx56260z1);

-- Location: LCCOMB_X65_Y57_N16
U_5_rtlc5_7512_sub_11_ix17_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc5n21760(2) = (average_volume_right_int(2) & ((nx56260z1) # (GND))) # (!average_volume_right_int(2) & (!nx56260z1))
-- nx58481z1 = CARRY((average_volume_right_int(2)) # (!nx56260z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001111001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => average_volume_right_int(2),
	datad => VCC,
	cin => nx56260z1,
	combout => U_5_rtlc5n21760(2),
	cout => nx58481z1);

-- Location: LCCOMB_X65_Y57_N18
U_5_rtlc5_7512_sub_11_ix21_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc5n21760(3) = (average_volume_right_int(3) & (!nx58481z1 & VCC)) # (!average_volume_right_int(3) & (nx58481z1 $ (GND)))
-- nx24093z1 = CARRY((!average_volume_right_int(3) & !nx58481z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101000000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => average_volume_right_int(3),
	datad => VCC,
	cin => nx58481z1,
	combout => U_5_rtlc5n21760(3),
	cout => nx24093z1);

-- Location: LCCOMB_X65_Y57_N20
U_5_rtlc5_7512_sub_11_ix25_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc5n21760(4) = (average_volume_right_int(4) & ((nx24093z1) # (GND))) # (!average_volume_right_int(4) & (!nx24093z1))
-- nx10295z1 = CARRY((average_volume_right_int(4)) # (!nx24093z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001111001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => average_volume_right_int(4),
	datad => VCC,
	cin => nx24093z1,
	combout => U_5_rtlc5n21760(4),
	cout => nx10295z1);

-- Location: LCCOMB_X65_Y57_N22
U_5_rtlc5_7512_sub_11_ix29_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc5n21760(5) = (average_volume_right_int(5) & (!nx10295z1 & VCC)) # (!average_volume_right_int(5) & (nx10295z1 $ (GND)))
-- nx26626z1 = CARRY((!average_volume_right_int(5) & !nx10295z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => average_volume_right_int(5),
	datad => VCC,
	cin => nx10295z1,
	combout => U_5_rtlc5n21760(5),
	cout => nx26626z1);

-- Location: LCCOMB_X65_Y57_N24
U_5_rtlc5_7512_sub_11_ix33_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc5n21760(6) = (average_volume_right_int(6) & ((nx26626z1) # (GND))) # (!average_volume_right_int(6) & (!nx26626z1))
-- nx4522z1 = CARRY((average_volume_right_int(6)) # (!nx26626z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010110101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => average_volume_right_int(6),
	datad => VCC,
	cin => nx26626z1,
	combout => U_5_rtlc5n21760(6),
	cout => nx4522z1);

-- Location: LCCOMB_X65_Y57_N26
U_5_rtlc5_7512_sub_11_ix37_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc5n21760(7) = (average_volume_right_int(7) & (nx4522z1 $ (GND))) # (!average_volume_right_int(7) & ((GND) # (!nx4522z1)))
-- nx11809z1 = CARRY((!nx4522z1) # (!average_volume_right_int(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010101011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => average_volume_right_int(7),
	datad => VCC,
	cin => nx4522z1,
	combout => U_5_rtlc5n21760(7),
	cout => nx11809z1);

-- Location: LCCOMB_X65_Y57_N28
U_5_rtlc5_7512_sub_11_ix41_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc5n21760(8) = (average_volume_right_int(8) & ((nx11809z1) # (GND))) # (!average_volume_right_int(8) & (!nx11809z1))
-- nx61771z1 = CARRY((average_volume_right_int(8)) # (!nx11809z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010110101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => average_volume_right_int(8),
	datad => VCC,
	cin => nx11809z1,
	combout => U_5_rtlc5n21760(8),
	cout => nx61771z1);

-- Location: LCCOMB_X65_Y57_N30
U_5_rtlc5_7512_sub_11_ix43_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc5n21760(9) = nx61771z1 $ (!average_volume_right_int(9))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => average_volume_right_int(9),
	cin => nx61771z1,
	combout => U_5_rtlc5n21760(9));

-- Location: LCCOMB_X63_Y53_N4
U_5_rtlc5_7513_gt_12_ix27_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx24102z2 = CARRY((\reg_q_0_~q\ & !average_volume_right_int(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_0_~q\,
	datab => average_volume_right_int(0),
	datad => VCC,
	cout => nx24102z2);

-- Location: LCCOMB_X63_Y53_N6
U_5_rtlc5_7513_gt_12_ix29_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx57733z2 = CARRY((U_5_rtlc5n21760(1) & ((!nx24102z2) # (!\reg_q_1_~q\))) # (!U_5_rtlc5n21760(1) & (!\reg_q_1_~q\ & !nx24102z2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => U_5_rtlc5n21760(1),
	datab => \reg_q_1_~q\,
	datad => VCC,
	cin => nx24102z2,
	cout => nx57733z2);

-- Location: LCCOMB_X63_Y53_N8
U_5_rtlc5_7513_gt_12_ix31_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx57765z2 = CARRY((U_5_rtlc5n21760(2) & (\reg_q_2_~q\ & !nx57733z2)) # (!U_5_rtlc5n21760(2) & ((\reg_q_2_~q\) # (!nx57733z2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => U_5_rtlc5n21760(2),
	datab => \reg_q_2_~q\,
	datad => VCC,
	cin => nx57733z2,
	cout => nx57765z2);

-- Location: LCCOMB_X63_Y53_N10
U_5_rtlc5_7513_gt_12_ix33_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx42191z2 = CARRY((\reg_q_3_~q\ & (U_5_rtlc5n21760(3) & !nx57765z2)) # (!\reg_q_3_~q\ & ((U_5_rtlc5n21760(3)) # (!nx57765z2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_3_~q\,
	datab => U_5_rtlc5n21760(3),
	datad => VCC,
	cin => nx57765z2,
	cout => nx42191z2);

-- Location: LCCOMB_X63_Y53_N12
U_5_rtlc5_7513_gt_12_ix35_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx26617z2 = CARRY((U_5_rtlc5n21760(4) & (\reg_q_4_~q\ & !nx42191z2)) # (!U_5_rtlc5n21760(4) & ((\reg_q_4_~q\) # (!nx42191z2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => U_5_rtlc5n21760(4),
	datab => \reg_q_4_~q\,
	datad => VCC,
	cin => nx42191z2,
	cout => nx26617z2);

-- Location: LCCOMB_X63_Y53_N14
U_5_rtlc5_7513_gt_12_ix37_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx54493z2 = CARRY((\reg_q_5_~q\ & (U_5_rtlc5n21760(5) & !nx26617z2)) # (!\reg_q_5_~q\ & ((U_5_rtlc5n21760(5)) # (!nx26617z2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_5_~q\,
	datab => U_5_rtlc5n21760(5),
	datad => VCC,
	cin => nx26617z2,
	cout => nx54493z2);

-- Location: LCCOMB_X63_Y53_N16
U_5_rtlc5_7513_gt_12_ix39_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx22588z2 = CARRY((U_5_rtlc5n21760(6) & (\reg_q_6_~q\ & !nx54493z2)) # (!U_5_rtlc5n21760(6) & ((\reg_q_6_~q\) # (!nx54493z2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => U_5_rtlc5n21760(6),
	datab => \reg_q_6_~q\,
	datad => VCC,
	cin => nx54493z2,
	cout => nx22588z2);

-- Location: LCCOMB_X63_Y53_N18
U_5_rtlc5_7513_gt_12_ix41_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx38162z2 = CARRY((U_5_rtlc5n21760(7) & ((!nx22588z2) # (!\reg_q_7_~q\))) # (!U_5_rtlc5n21760(7) & (!\reg_q_7_~q\ & !nx22588z2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => U_5_rtlc5n21760(7),
	datab => \reg_q_7_~q\,
	datad => VCC,
	cin => nx22588z2,
	cout => nx38162z2);

-- Location: LCCOMB_X63_Y53_N20
U_5_rtlc5_7513_gt_12_ix43_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx53736z2 = CARRY((U_5_rtlc5n21760(8) & (\reg_q_8_~q\ & !nx38162z2)) # (!U_5_rtlc5n21760(8) & ((\reg_q_8_~q\) # (!nx38162z2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => U_5_rtlc5n21760(8),
	datab => \reg_q_8_~q\,
	datad => VCC,
	cin => nx38162z2,
	cout => nx53736z2);

-- Location: LCCOMB_X63_Y53_N22
U_5_rtlc5_7513_gt_12_ix45_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx61762z1 = CARRY((U_5_rtlc5n21760(9) & ((!nx53736z2) # (!\reg_q_9_~q\))) # (!U_5_rtlc5n21760(9) & (!\reg_q_9_~q\ & !nx53736z2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => U_5_rtlc5n21760(9),
	datab => \reg_q_9_~q\,
	datad => VCC,
	cin => nx53736z2,
	cout => nx61762z1);

-- Location: LCCOMB_X63_Y53_N24
U_5_rtlc5_7513_gt_12_ix47_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx46188z1 = CARRY((\reg_q_10_~q\) # (!nx61762z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_10_~q\,
	datad => VCC,
	cin => nx61762z1,
	cout => nx46188z1);

-- Location: LCCOMB_X63_Y53_N26
U_5_rtlc5_7513_gt_12_ix49_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx1904z1 = CARRY((!\reg_q_11_~q\ & !nx46188z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_11_~q\,
	datad => VCC,
	cin => nx46188z1,
	cout => nx1904z1);

-- Location: LCCOMB_X63_Y53_N28
U_5_rtlc5_7513_gt_12_ix49_fadd_buf : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z129 = nx1904z1

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => nx1904z1,
	combout => nx22471z129);

-- Location: LCCOMB_X65_Y52_N26
ix22471z49379 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z113 = (nx22471z114) # ((nx22471z115) # ((nx22471z129 & nx22471z99)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z114,
	datab => nx22471z115,
	datac => nx22471z129,
	datad => nx22471z99,
	combout => nx22471z113);

-- Location: LCCOMB_X63_Y50_N16
U_5_rtlc_2757_sub_147_ix17_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx36494z1 = CARRY((!nx52825z1) # (!\reg_q_3__dup_8~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_3__dup_8~q\,
	datad => VCC,
	cin => nx52825z1,
	cout => nx36494z1);

-- Location: LCCOMB_X63_Y50_N18
U_5_rtlc_2757_sub_147_ix21_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z217 = (\reg_q_4__dup_7~q\ & (nx36494z1 $ (GND))) # (!\reg_q_4__dup_7~q\ & (!nx36494z1 & VCC))
-- nx63430z1 = CARRY((\reg_q_4__dup_7~q\ & !nx36494z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_4__dup_7~q\,
	datad => VCC,
	cin => nx36494z1,
	combout => nx22471z217,
	cout => nx63430z1);

-- Location: LCCOMB_X63_Y50_N20
U_5_rtlc_2757_sub_147_ix25_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z216 = (\reg_q_5__dup_6~q\ & (!nx63430z1)) # (!\reg_q_5__dup_6~q\ & ((nx63430z1) # (GND)))
-- nx33254z1 = CARRY((!nx63430z1) # (!\reg_q_5__dup_6~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_5__dup_6~q\,
	datad => VCC,
	cin => nx63430z1,
	combout => nx22471z216,
	cout => nx33254z1);

-- Location: LCCOMB_X63_Y50_N22
U_5_rtlc_2757_sub_147_ix29_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z218 = (\reg_q_6__dup_5~q\ & ((GND) # (!nx33254z1))) # (!\reg_q_6__dup_5~q\ & (nx33254z1 $ (GND)))
-- nx1349z1 = CARRY((\reg_q_6__dup_5~q\) # (!nx33254z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_6__dup_5~q\,
	datad => VCC,
	cin => nx33254z1,
	combout => nx22471z218,
	cout => nx1349z1);

-- Location: LCCOMB_X63_Y50_N24
U_5_rtlc_2757_sub_147_ix31_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z222 = nx1349z1 $ (\reg_q_7__dup_4~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => \reg_q_7__dup_4~q\,
	cin => nx1349z1,
	combout => nx22471z222);

-- Location: LCCOMB_X65_Y50_N10
ix22471z49495 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z241 = (!nx22471z216 & (!nx22471z222 & !nx22471z217))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z216,
	datac => nx22471z222,
	datad => nx22471z217,
	combout => nx22471z241);

-- Location: LCCOMB_X63_Y50_N4
ix22471z49476 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z221 = nx22471z222 $ (((nx22471z216 & (nx22471z218 & nx22471z217))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110101010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z222,
	datab => nx22471z216,
	datac => nx22471z218,
	datad => nx22471z217,
	combout => nx22471z221);

-- Location: LCCOMB_X63_Y50_N28
ix22471z49486 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z232 = (!nx22471z217 & (nx22471z216 $ (nx22471z218)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx22471z216,
	datac => nx22471z218,
	datad => nx22471z217,
	combout => nx22471z232);

-- Location: LCCOMB_X63_Y50_N0
ix22471z49479 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z225 = nx22471z218 $ (((nx22471z216 & nx22471z217)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx22471z216,
	datac => nx22471z218,
	datad => nx22471z217,
	combout => nx22471z225);

-- Location: LCCOMB_X63_Y50_N6
ix22471z49478 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z224 = nx22471z216 $ (nx22471z217)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx22471z216,
	datad => nx22471z217,
	combout => nx22471z224);

-- Location: LCCOMB_X62_Y50_N18
ix22471z49485 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z231 = (nx22471z221 & (((nx22471z225) # (nx22471z224)))) # (!nx22471z221 & (nx22471z232))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111011100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z221,
	datab => nx22471z232,
	datac => nx22471z225,
	datad => nx22471z224,
	combout => nx22471z231);

-- Location: LCCOMB_X62_Y50_N20
ix22471z49490 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z236 = (nx22471z216 & nx22471z217)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => nx22471z216,
	datad => nx22471z217,
	combout => nx22471z236);

-- Location: LCCOMB_X65_Y50_N16
ix22471z49489 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z235 = (!nx22471z216 & nx22471z217)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => nx22471z216,
	datad => nx22471z217,
	combout => nx22471z235);

-- Location: LCCOMB_X62_Y50_N22
ix22471z49488 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z234 = (nx22471z221 & (((nx22471z225)))) # (!nx22471z221 & ((nx22471z225 & (nx22471z236)) # (!nx22471z225 & ((nx22471z235)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010111100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z221,
	datab => nx22471z236,
	datac => nx22471z225,
	datad => nx22471z235,
	combout => nx22471z234);

-- Location: LCCOMB_X62_Y50_N8
ix22471z49487 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z233 = (nx22471z234 & (((!nx22471z221)) # (!nx22471z217))) # (!nx22471z234 & (nx22471z221 & ((nx22471z217) # (nx22471z216))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111011010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z234,
	datab => nx22471z217,
	datac => nx22471z216,
	datad => nx22471z221,
	combout => nx22471z233);

-- Location: LCCOMB_X63_Y50_N2
ix22471z49480 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z226 = (nx22471z216 & !nx22471z217)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx22471z216,
	datad => nx22471z217,
	combout => nx22471z226);

-- Location: LCCOMB_X63_Y50_N12
ix22471z49477 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z223 = (nx22471z225 & ((nx22471z226) # ((nx22471z221)))) # (!nx22471z225 & (((!nx22471z221 & nx22471z224))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z225,
	datab => nx22471z226,
	datac => nx22471z221,
	datad => nx22471z224,
	combout => nx22471z223);

-- Location: LCCOMB_X63_Y50_N10
ix22471z49475 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z220 = (nx22471z223 & (((nx22471z217) # (!nx22471z221)))) # (!nx22471z223 & (!nx22471z216 & (nx22471z221 & !nx22471z217)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z223,
	datab => nx22471z216,
	datac => nx22471z221,
	datad => nx22471z217,
	combout => nx22471z220);

-- Location: LCCOMB_X63_Y50_N8
ix22471z49473 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z215 = (!nx22471z217 & ((nx22471z216) # (!nx22471z218)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx22471z216,
	datac => nx22471z218,
	datad => nx22471z217,
	combout => nx22471z215);

-- Location: LCCOMB_X63_Y50_N26
ix22471z49474 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z219 = (!nx22471z218 & (nx22471z216 $ (nx22471z217)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001100001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx22471z216,
	datac => nx22471z218,
	datad => nx22471z217,
	combout => nx22471z219);

-- Location: LCCOMB_X62_Y50_N16
ix22471z49484 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z230 = (nx22471z220) # ((nx22471z221 & ((nx22471z219))) # (!nx22471z221 & (nx22471z215)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z221,
	datab => nx22471z220,
	datac => nx22471z215,
	datad => nx22471z219,
	combout => nx22471z230);

-- Location: LCCOMB_X62_Y50_N30
ix22471z49494 : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc5n22707(4) = nx22471z241 $ (((!nx22471z231 & (!nx22471z233 & !nx22471z230))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z241,
	datab => nx22471z231,
	datac => nx22471z233,
	datad => nx22471z230,
	combout => U_5_rtlc5n22707(4));

-- Location: LCCOMB_X63_Y50_N30
ix22471z49493 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z239 = (nx22471z216 & ((!nx22471z217) # (!nx22471z218))) # (!nx22471z216 & ((nx22471z218) # (nx22471z217)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111111111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx22471z216,
	datac => nx22471z218,
	datad => nx22471z217,
	combout => nx22471z239);

-- Location: LCCOMB_X62_Y50_N28
ix22471z49492 : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc5n22707(2) = nx22471z230 $ (((nx22471z221 & (!nx22471z239)) # (!nx22471z221 & ((!nx22471z232)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100011010010011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z221,
	datab => nx22471z230,
	datac => nx22471z239,
	datad => nx22471z232,
	combout => U_5_rtlc5n22707(2));

-- Location: LCCOMB_X62_Y50_N2
ix22471z49483 : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc5n22707(3) = nx22471z233 $ (((!nx22471z231 & !nx22471z230)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx22471z231,
	datac => nx22471z233,
	datad => nx22471z230,
	combout => U_5_rtlc5n22707(3));

-- Location: LCCOMB_X62_Y49_N0
ix22471z49472 : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc5n22707(1) = nx22471z220 $ (((nx22471z221 & (!nx22471z219)) # (!nx22471z221 & ((!nx22471z215)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101001010000111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z221,
	datab => nx22471z219,
	datac => nx22471z220,
	datad => nx22471z215,
	combout => U_5_rtlc5n22707(1));

-- Location: LCCOMB_X65_Y49_N30
ix22471z49491 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z237 = (!U_5_rtlc5n22707(3) & ((nx22471z121 & (U_5_rtlc5n22707(1) $ (nx22471z227))) # (!nx22471z121 & (U_5_rtlc5n22707(1) & nx22471z227))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z121,
	datab => U_5_rtlc5n22707(3),
	datac => U_5_rtlc5n22707(1),
	datad => nx22471z227,
	combout => nx22471z237);

-- Location: LCCOMB_X65_Y49_N2
ix22471z49482 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z228 = (nx22471z220 & (U_5_rtlc5n22707(1) $ (nx22471z121 $ (nx22471z227)))) # (!nx22471z220 & ((U_5_rtlc5n22707(1) & (!nx22471z121)) # (!U_5_rtlc5n22707(1) & (nx22471z121 & !nx22471z227))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000011000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z220,
	datab => U_5_rtlc5n22707(1),
	datac => nx22471z121,
	datad => nx22471z227,
	combout => nx22471z228);

-- Location: LCCOMB_X65_Y49_N24
ix22471z49471 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z213 = (nx22471z121 & ((nx22471z227 & (nx22471z220)) # (!nx22471z227 & ((!U_5_rtlc5n22707(1)))))) # (!nx22471z121 & (nx22471z227 $ (((nx22471z220) # (!U_5_rtlc5n22707(1))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010000111011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z220,
	datab => U_5_rtlc5n22707(1),
	datac => nx22471z121,
	datad => nx22471z227,
	combout => nx22471z213);

-- Location: LCCOMB_X65_Y49_N28
ix22471z49470 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z212 = (U_5_rtlc5n22707(3) & (nx22471z228)) # (!U_5_rtlc5n22707(3) & ((nx22471z213)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx22471z228,
	datac => U_5_rtlc5n22707(3),
	datad => nx22471z213,
	combout => nx22471z212);

-- Location: LCCOMB_X65_Y49_N8
ix22471z49469 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z211 = ((U_5_rtlc5n22707(4) & (nx22471z237)) # (!U_5_rtlc5n22707(4) & ((nx22471z212)))) # (!U_5_rtlc5n22707(2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111011110110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => U_5_rtlc5n22707(4),
	datab => U_5_rtlc5n22707(2),
	datac => nx22471z237,
	datad => nx22471z212,
	combout => nx22471z211);

-- Location: LCCOMB_X62_Y50_N0
ix22471z49506 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z252 = (!U_5_rtlc5n22707(1) & ((nx22471z121 & (!nx22471z220 & nx22471z227)) # (!nx22471z121 & ((!nx22471z227)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000100101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z121,
	datab => nx22471z220,
	datac => nx22471z227,
	datad => U_5_rtlc5n22707(1),
	combout => nx22471z252);

-- Location: LCCOMB_X62_Y49_N24
ix22471z49505 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z251 = (nx22471z220 & ((U_5_rtlc5n22707(1) $ (!nx22471z121)) # (!nx22471z227))) # (!nx22471z220 & (((!nx22471z121 & !nx22471z227)) # (!U_5_rtlc5n22707(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001001110111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z220,
	datab => U_5_rtlc5n22707(1),
	datac => nx22471z121,
	datad => nx22471z227,
	combout => nx22471z251);

-- Location: LCCOMB_X62_Y50_N26
ix22471z49504 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z250 = ((U_5_rtlc5n22707(3) & (nx22471z252)) # (!U_5_rtlc5n22707(3) & ((nx22471z251)))) # (!U_5_rtlc5n22707(4))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110111110101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => U_5_rtlc5n22707(4),
	datab => nx22471z252,
	datac => nx22471z251,
	datad => U_5_rtlc5n22707(3),
	combout => nx22471z250);

-- Location: LCCOMB_X62_Y50_N12
ix22471z49508 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z254 = (U_5_rtlc5n22707(1)) # (nx22471z227 $ (((!nx22471z121 & nx22471z220))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110110100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z121,
	datab => nx22471z220,
	datac => nx22471z227,
	datad => U_5_rtlc5n22707(1),
	combout => nx22471z254);

-- Location: LCCOMB_X62_Y50_N14
ix22471z49507 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z253 = (nx22471z254) # ((U_5_rtlc5n22707(4)) # (!U_5_rtlc5n22707(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z254,
	datac => U_5_rtlc5n22707(4),
	datad => U_5_rtlc5n22707(3),
	combout => nx22471z253);

-- Location: LCCOMB_X62_Y50_N24
ix22471z49510 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z256 = (nx22471z220) # ((nx22471z121 & (nx22471z227 $ (!U_5_rtlc5n22707(1)))) # (!nx22471z121 & ((!U_5_rtlc5n22707(1)) # (!nx22471z227))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110111011111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z121,
	datab => nx22471z220,
	datac => nx22471z227,
	datad => U_5_rtlc5n22707(1),
	combout => nx22471z256);

-- Location: LCCOMB_X62_Y50_N10
ix22471z49509 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z255 = ((nx22471z256 & !U_5_rtlc5n22707(3))) # (!U_5_rtlc5n22707(4))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx22471z256,
	datac => U_5_rtlc5n22707(4),
	datad => U_5_rtlc5n22707(3),
	combout => nx22471z255);

-- Location: LCCOMB_X62_Y50_N4
ix22471z49503 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z249 = (U_5_rtlc5n22707(2) & (((nx22471z255)))) # (!U_5_rtlc5n22707(2) & (nx22471z250 & (nx22471z253)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z250,
	datab => U_5_rtlc5n22707(2),
	datac => nx22471z253,
	datad => nx22471z255,
	combout => nx22471z249);

-- Location: LCCOMB_X62_Y49_N10
ix22471z49502 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z248 = (!U_5_rtlc5n22707(1) & ((nx22471z227) # (nx22471z220 $ (!nx22471z121))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100100001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z220,
	datab => U_5_rtlc5n22707(1),
	datac => nx22471z121,
	datad => nx22471z227,
	combout => nx22471z248);

-- Location: LCCOMB_X62_Y49_N16
ix22471z49501 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z247 = ((U_5_rtlc5n22707(1) & ((nx22471z227) # (!nx22471z220)))) # (!nx22471z121)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111101001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z220,
	datab => U_5_rtlc5n22707(1),
	datac => nx22471z121,
	datad => nx22471z227,
	combout => nx22471z247);

-- Location: LCCOMB_X62_Y49_N12
ix22471z49500 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z246 = (U_5_rtlc5n22707(3) & (nx22471z248)) # (!U_5_rtlc5n22707(3) & ((nx22471z247)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z248,
	datac => U_5_rtlc5n22707(3),
	datad => nx22471z247,
	combout => nx22471z246);

-- Location: LCCOMB_X62_Y49_N20
ix22471z49499 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z245 = (nx22471z220 & (((nx22471z121 & !nx22471z227)) # (!U_5_rtlc5n22707(1)))) # (!nx22471z220 & (((nx22471z121 & nx22471z227))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111001010100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z220,
	datab => U_5_rtlc5n22707(1),
	datac => nx22471z121,
	datad => nx22471z227,
	combout => nx22471z245);

-- Location: LCCOMB_X62_Y49_N2
ix22471z49498 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z244 = (U_5_rtlc5n22707(1) & ((nx22471z121 $ (!nx22471z227)))) # (!U_5_rtlc5n22707(1) & ((nx22471z220 & (!nx22471z121)) # (!nx22471z220 & ((nx22471z121) # (!nx22471z227)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101001000011111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z220,
	datab => U_5_rtlc5n22707(1),
	datac => nx22471z121,
	datad => nx22471z227,
	combout => nx22471z244);

-- Location: LCCOMB_X62_Y49_N6
ix22471z49497 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z243 = (U_5_rtlc5n22707(3) & (nx22471z245)) # (!U_5_rtlc5n22707(3) & ((nx22471z244)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx22471z245,
	datac => U_5_rtlc5n22707(3),
	datad => nx22471z244,
	combout => nx22471z243);

-- Location: LCCOMB_X62_Y49_N30
ix22471z49496 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z242 = (U_5_rtlc5n22707(2)) # ((U_5_rtlc5n22707(4) & (nx22471z246)) # (!U_5_rtlc5n22707(4) & ((nx22471z243))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110111111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => U_5_rtlc5n22707(4),
	datab => nx22471z246,
	datac => U_5_rtlc5n22707(2),
	datad => nx22471z243,
	combout => nx22471z242);

-- Location: LCCOMB_X65_Y52_N30
ix22471z49468 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z210 = (nx22471z257 & (nx22471z211 & ((nx22471z242)))) # (!nx22471z257 & (((nx22471z249))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z211,
	datab => nx22471z249,
	datac => nx22471z257,
	datad => nx22471z242,
	combout => nx22471z210);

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

-- Location: IOIBUF_X49_Y73_N22
\average_volume_left_ibuf_7_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_average_volume_left(7),
	o => average_volume_left_int(7));

-- Location: IOIBUF_X47_Y73_N15
\average_volume_left_ibuf_6_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_average_volume_left(6),
	o => average_volume_left_int(6));

-- Location: IOIBUF_X52_Y73_N15
\average_volume_left_ibuf_5_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_average_volume_left(5),
	o => average_volume_left_int(5));

-- Location: IOIBUF_X52_Y73_N8
\average_volume_left_ibuf_4_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_average_volume_left(4),
	o => average_volume_left_int(4));

-- Location: IOIBUF_X52_Y73_N22
\average_volume_left_ibuf_3_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_average_volume_left(3),
	o => average_volume_left_int(3));

-- Location: IOIBUF_X40_Y73_N1
\average_volume_left_ibuf_2_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_average_volume_left(2),
	o => average_volume_left_int(2));

-- Location: IOIBUF_X42_Y73_N1
\average_volume_left_ibuf_1_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_average_volume_left(1),
	o => average_volume_left_int(1));

-- Location: IOIBUF_X38_Y73_N8
\average_volume_left_ibuf_0_\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_average_volume_left(0),
	o => average_volume_left_int(0));

-- Location: LCCOMB_X56_Y55_N12
U_5_rtlc5_7500_sub_9_ix13_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc5n21793(1) = (average_volume_left_int(1) & (!average_volume_left_int(0) & VCC)) # (!average_volume_left_int(1) & (average_volume_left_int(0) $ (GND)))
-- nx47784z1 = CARRY((!average_volume_left_int(1) & !average_volume_left_int(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011000010001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => average_volume_left_int(1),
	datab => average_volume_left_int(0),
	datad => VCC,
	combout => U_5_rtlc5n21793(1),
	cout => nx47784z1);

-- Location: LCCOMB_X56_Y55_N14
U_5_rtlc5_7500_sub_9_ix17_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc5n21793(2) = (average_volume_left_int(2) & ((nx47784z1) # (GND))) # (!average_volume_left_int(2) & (!nx47784z1))
-- nx34083z1 = CARRY((average_volume_left_int(2)) # (!nx47784z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010110101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => average_volume_left_int(2),
	datad => VCC,
	cin => nx47784z1,
	combout => U_5_rtlc5n21793(2),
	cout => nx34083z1);

-- Location: LCCOMB_X56_Y55_N16
U_5_rtlc5_7500_sub_9_ix21_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc5n21793(3) = (average_volume_left_int(3) & (!nx34083z1 & VCC)) # (!average_volume_left_int(3) & (nx34083z1 $ (GND)))
-- nx62601z1 = CARRY((!average_volume_left_int(3) & !nx34083z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101000000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => average_volume_left_int(3),
	datad => VCC,
	cin => nx34083z1,
	combout => U_5_rtlc5n21793(3),
	cout => nx62601z1);

-- Location: LCCOMB_X56_Y55_N18
U_5_rtlc5_7500_sub_9_ix25_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc5n21793(4) = (average_volume_left_int(4) & ((nx62601z1) # (GND))) # (!average_volume_left_int(4) & (!nx62601z1))
-- nx28213z1 = CARRY((average_volume_left_int(4)) # (!nx62601z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010110101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => average_volume_left_int(4),
	datad => VCC,
	cin => nx62601z1,
	combout => U_5_rtlc5n21793(4),
	cout => nx28213z1);

-- Location: LCCOMB_X56_Y55_N20
U_5_rtlc5_7500_sub_9_ix29_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc5n21793(5) = (average_volume_left_int(5) & (!nx28213z1 & VCC)) # (!average_volume_left_int(5) & (nx28213z1 $ (GND)))
-- nx53654z1 = CARRY((!average_volume_left_int(5) & !nx28213z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101000000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => average_volume_left_int(5),
	datad => VCC,
	cin => nx28213z1,
	combout => U_5_rtlc5n21793(5),
	cout => nx53654z1);

-- Location: LCCOMB_X56_Y55_N22
U_5_rtlc5_7500_sub_9_ix33_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc5n21793(6) = (average_volume_left_int(6) & ((nx53654z1) # (GND))) # (!average_volume_left_int(6) & (!nx53654z1))
-- nx22506z1 = CARRY((average_volume_left_int(6)) # (!nx53654z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001111001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => average_volume_left_int(6),
	datad => VCC,
	cin => nx53654z1,
	combout => U_5_rtlc5n21793(6),
	cout => nx22506z1);

-- Location: LCCOMB_X56_Y55_N24
U_5_rtlc5_7500_sub_9_ix37_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc5n21793(7) = (average_volume_left_int(7) & (nx22506z1 $ (GND))) # (!average_volume_left_int(7) & ((GND) # (!nx22506z1)))
-- nx26699z1 = CARRY((!nx22506z1) # (!average_volume_left_int(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => average_volume_left_int(7),
	datad => VCC,
	cin => nx22506z1,
	combout => U_5_rtlc5n21793(7),
	cout => nx26699z1);

-- Location: LCCOMB_X56_Y55_N26
U_5_rtlc5_7500_sub_9_ix41_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc5n21793(8) = (average_volume_left_int(8) & ((nx26699z1) # (GND))) # (!average_volume_left_int(8) & (!nx26699z1))
-- nx42273z1 = CARRY((average_volume_left_int(8)) # (!nx26699z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001111001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => average_volume_left_int(8),
	datad => VCC,
	cin => nx26699z1,
	combout => U_5_rtlc5n21793(8),
	cout => nx42273z1);

-- Location: LCCOMB_X56_Y55_N28
U_5_rtlc5_7500_sub_9_ix43_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc5n21793(9) = nx42273z1 $ (!average_volume_left_int(9))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => average_volume_left_int(9),
	cin => nx42273z1,
	combout => U_5_rtlc5n21793(9));

-- Location: LCCOMB_X57_Y52_N4
U_5_rtlc5_7501_gt_10_ix27_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx25535z2 = CARRY((!average_volume_left_int(0) & \reg_q_0_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => average_volume_left_int(0),
	datab => \reg_q_0_~q\,
	datad => VCC,
	cout => nx25535z2);

-- Location: LCCOMB_X57_Y52_N6
U_5_rtlc5_7501_gt_10_ix29_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx59166z2 = CARRY((U_5_rtlc5n21793(1) & ((!nx25535z2) # (!\reg_q_1_~q\))) # (!U_5_rtlc5n21793(1) & (!\reg_q_1_~q\ & !nx25535z2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => U_5_rtlc5n21793(1),
	datab => \reg_q_1_~q\,
	datad => VCC,
	cin => nx25535z2,
	cout => nx59166z2);

-- Location: LCCOMB_X57_Y52_N8
U_5_rtlc5_7501_gt_10_ix31_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx9204z2 = CARRY((U_5_rtlc5n21793(2) & (\reg_q_2_~q\ & !nx59166z2)) # (!U_5_rtlc5n21793(2) & ((\reg_q_2_~q\) # (!nx59166z2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => U_5_rtlc5n21793(2),
	datab => \reg_q_2_~q\,
	datad => VCC,
	cin => nx59166z2,
	cout => nx9204z2);

-- Location: LCCOMB_X57_Y52_N10
U_5_rtlc5_7501_gt_10_ix33_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx40758z2 = CARRY((\reg_q_3_~q\ & (U_5_rtlc5n21793(3) & !nx9204z2)) # (!\reg_q_3_~q\ & ((U_5_rtlc5n21793(3)) # (!nx9204z2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_3_~q\,
	datab => U_5_rtlc5n21793(3),
	datad => VCC,
	cin => nx9204z2,
	cout => nx40758z2);

-- Location: LCCOMB_X57_Y52_N12
U_5_rtlc5_7501_gt_10_ix35_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx25184z2 = CARRY((U_5_rtlc5n21793(4) & (\reg_q_4_~q\ & !nx40758z2)) # (!U_5_rtlc5n21793(4) & ((\reg_q_4_~q\) # (!nx40758z2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => U_5_rtlc5n21793(4),
	datab => \reg_q_4_~q\,
	datad => VCC,
	cin => nx40758z2,
	cout => nx25184z2);

-- Location: LCCOMB_X57_Y52_N14
U_5_rtlc5_7501_gt_10_ix37_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx9610z2 = CARRY((U_5_rtlc5n21793(5) & ((!nx25184z2) # (!\reg_q_5_~q\))) # (!U_5_rtlc5n21793(5) & (!\reg_q_5_~q\ & !nx25184z2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => U_5_rtlc5n21793(5),
	datab => \reg_q_5_~q\,
	datad => VCC,
	cin => nx25184z2,
	cout => nx9610z2);

-- Location: LCCOMB_X57_Y52_N16
U_5_rtlc5_7501_gt_10_ix39_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx24021z2 = CARRY((\reg_q_6_~q\ & ((!nx9610z2) # (!U_5_rtlc5n21793(6)))) # (!\reg_q_6_~q\ & (!U_5_rtlc5n21793(6) & !nx9610z2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_6_~q\,
	datab => U_5_rtlc5n21793(6),
	datad => VCC,
	cin => nx9610z2,
	cout => nx24021z2);

-- Location: LCCOMB_X57_Y52_N18
U_5_rtlc5_7501_gt_10_ix41_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx39595z2 = CARRY((U_5_rtlc5n21793(7) & ((!nx24021z2) # (!\reg_q_7_~q\))) # (!U_5_rtlc5n21793(7) & (!\reg_q_7_~q\ & !nx24021z2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => U_5_rtlc5n21793(7),
	datab => \reg_q_7_~q\,
	datad => VCC,
	cin => nx24021z2,
	cout => nx39595z2);

-- Location: LCCOMB_X57_Y52_N20
U_5_rtlc5_7501_gt_10_ix43_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx55169z2 = CARRY((\reg_q_8_~q\ & ((!nx39595z2) # (!U_5_rtlc5n21793(8)))) # (!\reg_q_8_~q\ & (!U_5_rtlc5n21793(8) & !nx39595z2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_8_~q\,
	datab => U_5_rtlc5n21793(8),
	datad => VCC,
	cin => nx39595z2,
	cout => nx55169z2);

-- Location: LCCOMB_X57_Y52_N22
U_5_rtlc5_7501_gt_10_ix45_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx60329z1 = CARRY((\reg_q_9_~q\ & (U_5_rtlc5n21793(9) & !nx55169z2)) # (!\reg_q_9_~q\ & ((U_5_rtlc5n21793(9)) # (!nx55169z2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_9_~q\,
	datab => U_5_rtlc5n21793(9),
	datad => VCC,
	cin => nx55169z2,
	cout => nx60329z1);

-- Location: LCCOMB_X57_Y52_N24
U_5_rtlc5_7501_gt_10_ix47_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx44755z1 = CARRY((\reg_q_10_~q\) # (!nx60329z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_10_~q\,
	datad => VCC,
	cin => nx60329z1,
	cout => nx44755z1);

-- Location: LCCOMB_X57_Y52_N26
U_5_rtlc5_7501_gt_10_ix49_fadd : cycloneive_lcell_comb
-- Equation(s):
-- nx16519z1 = CARRY((!\reg_q_11_~q\ & !nx44755z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_11_~q\,
	datad => VCC,
	cin => nx44755z1,
	cout => nx16519z1);

-- Location: LCCOMB_X57_Y52_N28
U_5_rtlc5_7501_gt_10_ix49_fadd_buf : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z209 = nx16519z1

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => nx16519z1,
	combout => nx22471z209);

-- Location: LCCOMB_X67_Y51_N2
ix22471z49467 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z208 = (\reg_q_4__dup_7~q\ & ((\reg_q_5__dup_6~q\) # (nx22471z120 $ (!nx22471z121)))) # (!\reg_q_4__dup_7~q\ & ((nx22471z120 & ((!\reg_q_5__dup_6~q\) # (!nx22471z121))) # (!nx22471z120 & (nx22471z121))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111011010011110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z120,
	datab => nx22471z121,
	datac => \reg_q_4__dup_7~q\,
	datad => \reg_q_5__dup_6~q\,
	combout => nx22471z208);

-- Location: LCCOMB_X67_Y51_N6
ix22471z49466 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z207 = (\reg_q_4__dup_7~q\) # ((nx22471z120 & (nx22471z121 $ (!\reg_q_5__dup_6~q\))) # (!nx22471z120 & ((!\reg_q_5__dup_6~q\) # (!nx22471z121))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100111110111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z120,
	datab => nx22471z121,
	datac => \reg_q_4__dup_7~q\,
	datad => \reg_q_5__dup_6~q\,
	combout => nx22471z207);

-- Location: LCCOMB_X68_Y51_N22
ix22471z49465 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z206 = (nx22471z121 & ((\reg_q_4__dup_7~q\ & (nx22471z120)) # (!\reg_q_4__dup_7~q\ & ((\reg_q_5__dup_6~q\))))) # (!nx22471z121 & ((\reg_q_4__dup_7~q\ $ (\reg_q_5__dup_6~q\)) # (!nx22471z120)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101011110001011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_4__dup_7~q\,
	datab => nx22471z120,
	datac => nx22471z121,
	datad => \reg_q_5__dup_6~q\,
	combout => nx22471z206);

-- Location: LCCOMB_X67_Y51_N16
ix22471z49464 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z205 = (\reg_q_5__dup_6~q\ & (((\reg_q_4__dup_7~q\) # (nx22471z206)))) # (!\reg_q_5__dup_6~q\ & ((\reg_q_4__dup_7~q\ & ((nx22471z206))) # (!\reg_q_4__dup_7~q\ & (nx22471z207))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z207,
	datab => \reg_q_5__dup_6~q\,
	datac => \reg_q_4__dup_7~q\,
	datad => nx22471z206,
	combout => nx22471z205);

-- Location: LCCOMB_X67_Y51_N28
ix22471z49463 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z204 = (nx22471z205 & (((nx22471z208) # (!\reg_q_4__dup_7~q\)) # (!\reg_q_5__dup_6~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_5__dup_6~q\,
	datab => nx22471z208,
	datac => \reg_q_4__dup_7~q\,
	datad => nx22471z205,
	combout => nx22471z204);

-- Location: LCCOMB_X68_Y51_N2
ix22471z49462 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z203 = (nx22471z120 & (nx22471z121 $ (((\reg_q_4__dup_7~q\ & \reg_q_5__dup_6~q\))))) # (!nx22471z120 & (((!\reg_q_4__dup_7~q\ & !\reg_q_5__dup_6~q\)) # (!nx22471z121)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100101111010011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_4__dup_7~q\,
	datab => nx22471z120,
	datac => nx22471z121,
	datad => \reg_q_5__dup_6~q\,
	combout => nx22471z203);

-- Location: LCCOMB_X66_Y53_N6
ix22471z49461 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z202 = (!\reg_q_4__dup_7~q\ & \reg_q_5__dup_6~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_4__dup_7~q\,
	datac => \reg_q_5__dup_6~q\,
	combout => nx22471z202);

-- Location: LCCOMB_X66_Y53_N20
ix22471z49460 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z201 = \reg_q_4__dup_7~q\ $ (\reg_q_5__dup_6~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_4__dup_7~q\,
	datac => \reg_q_5__dup_6~q\,
	combout => nx22471z201);

-- Location: LCCOMB_X68_Y51_N14
ix22471z49459 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z200 = (!nx22471z202 & ((nx22471z120 & (nx22471z121 $ (nx22471z201))) # (!nx22471z120 & (nx22471z121 & nx22471z201))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001010001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z202,
	datab => nx22471z120,
	datac => nx22471z121,
	datad => nx22471z201,
	combout => nx22471z200);

-- Location: LCCOMB_X68_Y51_N20
ix22471z49458 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z199 = (nx22471z121 & (\reg_q_4__dup_7~q\ $ (((!nx22471z120 & !\reg_q_5__dup_6~q\))))) # (!nx22471z121 & (nx22471z120 $ (((\reg_q_4__dup_7~q\) # (!\reg_q_5__dup_6~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010011010010011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_4__dup_7~q\,
	datab => nx22471z120,
	datac => nx22471z121,
	datad => \reg_q_5__dup_6~q\,
	combout => nx22471z199);

-- Location: LCCOMB_X68_Y51_N24
ix22471z49457 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z198 = (\reg_q_4__dup_7~q\ & (((\reg_q_5__dup_6~q\) # (nx22471z199)))) # (!\reg_q_4__dup_7~q\ & ((\reg_q_5__dup_6~q\ & ((nx22471z199))) # (!\reg_q_5__dup_6~q\ & (nx22471z200))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111010100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_4__dup_7~q\,
	datab => nx22471z200,
	datac => \reg_q_5__dup_6~q\,
	datad => nx22471z199,
	combout => nx22471z198);

-- Location: LCCOMB_X68_Y51_N4
ix22471z49456 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z197 = (nx22471z198 & (((nx22471z203) # (!\reg_q_5__dup_6~q\)) # (!\reg_q_4__dup_7~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_4__dup_7~q\,
	datab => nx22471z203,
	datac => \reg_q_5__dup_6~q\,
	datad => nx22471z198,
	combout => nx22471z197);

-- Location: LCCOMB_X67_Y51_N20
ix22471z49455 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z196 = (!\reg_q_3__dup_8~q\ & ((\reg_q_2__dup_9~q\ & (nx22471z197)) # (!\reg_q_2__dup_9~q\ & ((nx22471z36)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110100001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_2__dup_9~q\,
	datab => nx22471z197,
	datac => \reg_q_3__dup_8~q\,
	datad => nx22471z36,
	combout => nx22471z196);

-- Location: LCCOMB_X67_Y51_N30
ix22471z49454 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z195 = (nx22471z75 & (!nx22471z196 & ((\reg_q_2__dup_9~q\) # (!nx22471z204))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_2__dup_9~q\,
	datab => nx22471z204,
	datac => nx22471z75,
	datad => nx22471z196,
	combout => nx22471z195);

-- Location: LCCOMB_X65_Y53_N12
ix22471z49453 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z194 = (nx22471z121 & (!nx22471z157 & ((!nx22471z158) # (!nx22471z120)))) # (!nx22471z121 & (((!nx22471z158))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001101110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z120,
	datab => nx22471z158,
	datac => nx22471z121,
	datad => nx22471z157,
	combout => nx22471z194);

-- Location: LCCOMB_X65_Y52_N16
ix22471z49452 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z193 = (!nx22471z194 & nx22471z51)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => nx22471z194,
	datad => nx22471z51,
	combout => nx22471z193);

-- Location: LCCOMB_X65_Y52_N2
ix22471z49451 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z192 = (nx22471z195) # ((nx22471z193) # ((nx22471z209 & nx22471z83)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z209,
	datab => nx22471z83,
	datac => nx22471z195,
	datad => nx22471z193,
	combout => nx22471z192);

-- Location: LCCOMB_X65_Y53_N14
ix22471z49525 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z271 = (\reg_q_2__dup_9~q\ & (!\reg_q_3__dup_8~q\ & \reg_q_1__dup_10~q\)) # (!\reg_q_2__dup_9~q\ & (\reg_q_3__dup_8~q\ & !\reg_q_1__dup_10~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_2__dup_9~q\,
	datac => \reg_q_3__dup_8~q\,
	datad => \reg_q_1__dup_10~q\,
	combout => nx22471z271);

-- Location: LCCOMB_X62_Y50_N6
ix22471z49517 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z263 = (nx22471z256 & (nx22471z233 $ (((nx22471z230) # (nx22471z231)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101000101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z256,
	datab => nx22471z230,
	datac => nx22471z233,
	datad => nx22471z231,
	combout => nx22471z263);

-- Location: LCCOMB_X65_Y49_N10
ix22471z49515 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z261 = (nx22471z121 & ((nx22471z220 & ((nx22471z227))) # (!nx22471z220 & (U_5_rtlc5n22707(1))))) # (!nx22471z121 & (((U_5_rtlc5n22707(1)) # (!nx22471z227))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110001001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z220,
	datab => U_5_rtlc5n22707(1),
	datac => nx22471z121,
	datad => nx22471z227,
	combout => nx22471z261);

-- Location: LCCOMB_X65_Y49_N20
ix22471z49516 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z262 = (nx22471z220) # (((nx22471z121 & !nx22471z227)) # (!U_5_rtlc5n22707(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101111111011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z220,
	datab => U_5_rtlc5n22707(1),
	datac => nx22471z121,
	datad => nx22471z227,
	combout => nx22471z262);

-- Location: LCCOMB_X65_Y49_N6
ix22471z49514 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z260 = (U_5_rtlc5n22707(3) & ((nx22471z262))) # (!U_5_rtlc5n22707(3) & (nx22471z261))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z261,
	datab => nx22471z262,
	datad => U_5_rtlc5n22707(3),
	combout => nx22471z260);

-- Location: LCCOMB_X65_Y49_N16
ix22471z49513 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z259 = ((U_5_rtlc5n22707(4) & (nx22471z263)) # (!U_5_rtlc5n22707(4) & ((nx22471z260)))) # (!U_5_rtlc5n22707(2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111011110110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => U_5_rtlc5n22707(4),
	datab => U_5_rtlc5n22707(2),
	datac => nx22471z263,
	datad => nx22471z260,
	combout => nx22471z259);

-- Location: LCCOMB_X62_Y49_N8
ix22471z49523 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z269 = (U_5_rtlc5n22707(1) & ((nx22471z227 & (nx22471z220)) # (!nx22471z227 & ((!nx22471z121))))) # (!U_5_rtlc5n22707(1) & ((nx22471z220) # ((nx22471z121))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101000111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z220,
	datab => U_5_rtlc5n22707(1),
	datac => nx22471z121,
	datad => nx22471z227,
	combout => nx22471z269);

-- Location: LCCOMB_X62_Y49_N26
ix22471z49524 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z270 = (!U_5_rtlc5n22707(1) & ((nx22471z121 & (!nx22471z220)) # (!nx22471z121 & ((!nx22471z227)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000000010011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z220,
	datab => U_5_rtlc5n22707(1),
	datac => nx22471z121,
	datad => nx22471z227,
	combout => nx22471z270);

-- Location: LCCOMB_X62_Y49_N28
ix22471z49522 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z268 = (U_5_rtlc5n22707(3) & ((nx22471z270))) # (!U_5_rtlc5n22707(3) & (nx22471z269))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010011100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => U_5_rtlc5n22707(3),
	datab => nx22471z269,
	datac => nx22471z270,
	combout => nx22471z268);

-- Location: LCCOMB_X62_Y49_N4
ix22471z49521 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z267 = (U_5_rtlc5n22707(1) & ((nx22471z121 & ((nx22471z227))) # (!nx22471z121 & (nx22471z220)))) # (!U_5_rtlc5n22707(1) & ((nx22471z121 $ (!nx22471z227)) # (!nx22471z220)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100100011011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z220,
	datab => U_5_rtlc5n22707(1),
	datac => nx22471z121,
	datad => nx22471z227,
	combout => nx22471z267);

-- Location: LCCOMB_X62_Y49_N18
ix22471z49520 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z266 = (U_5_rtlc5n22707(1) & (nx22471z220 $ (nx22471z121 $ (nx22471z227)))) # (!U_5_rtlc5n22707(1) & ((nx22471z220) # ((nx22471z121) # (nx22471z227))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011011101111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z220,
	datab => U_5_rtlc5n22707(1),
	datac => nx22471z121,
	datad => nx22471z227,
	combout => nx22471z266);

-- Location: LCCOMB_X62_Y49_N14
ix22471z49519 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z265 = (U_5_rtlc5n22707(3) & (nx22471z267)) # (!U_5_rtlc5n22707(3) & ((nx22471z266)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => U_5_rtlc5n22707(3),
	datac => nx22471z267,
	datad => nx22471z266,
	combout => nx22471z265);

-- Location: LCCOMB_X62_Y49_N22
ix22471z49518 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z264 = (U_5_rtlc5n22707(2)) # ((U_5_rtlc5n22707(4) & (nx22471z268)) # (!U_5_rtlc5n22707(4) & ((nx22471z265))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110111111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => U_5_rtlc5n22707(4),
	datab => nx22471z268,
	datac => U_5_rtlc5n22707(2),
	datad => nx22471z265,
	combout => nx22471z264);

-- Location: LCCOMB_X66_Y51_N14
ix22471z49512 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z258 = (nx22471z62 & (((!nx22471z264) # (!nx22471z259)) # (!nx22471z271)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z271,
	datab => nx22471z259,
	datac => nx22471z62,
	datad => nx22471z264,
	combout => nx22471z258);

-- Location: LCCOMB_X65_Y52_N10
ix22471z49450 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z191 = (nx22471z192) # ((nx22471z258 & ((nx22471z272) # (!nx22471z210))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z210,
	datab => nx22471z192,
	datac => nx22471z258,
	datad => nx22471z272,
	combout => nx22471z191);

-- Location: LCCOMB_X65_Y52_N22
ix22471z49378 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z112 = (nx22471z130) # ((nx22471z273) # ((nx22471z113) # (nx22471z191)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z130,
	datab => nx22471z273,
	datac => nx22471z113,
	datad => nx22471z191,
	combout => nx22471z112);

-- Location: LCCOMB_X59_Y53_N10
ix21147z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \U_8_x3_2_\ = \U_8_reg_x_2_~q\ $ (!\U_8_reg_x_9_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_8_reg_x_2_~q\,
	datad => \U_8_reg_x_9_~q\,
	combout => \U_8_x3_2_\);

-- Location: FF_X59_Y53_N11
\U_8_reg_x_2_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_8_x3_2_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_2_~q\);

-- Location: LCCOMB_X59_Y53_N28
ix17997z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \U_8_x3_15_\ = \U_8_reg_x_2_~q\ $ (\U_8_reg_x_9_~q\ $ (\U_8_reg_x_15_~q\ $ (\U_8_reg_x_22_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_2_~q\,
	datab => \U_8_reg_x_9_~q\,
	datac => \U_8_reg_x_15_~q\,
	datad => \U_8_reg_x_22_~q\,
	combout => \U_8_x3_15_\);

-- Location: FF_X59_Y53_N29
\U_8_reg_x_15_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_8_x3_15_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_15_~q\);

-- Location: LCCOMB_X59_Y53_N8
ix27129z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \U_8_x3_8_\ = \U_8_reg_x_15_~q\ $ (\U_8_reg_x_8_~q\ $ (\U_8_reg_x_2_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_8_reg_x_15_~q\,
	datac => \U_8_reg_x_8_~q\,
	datad => \U_8_reg_x_2_~q\,
	combout => \U_8_x3_8_\);

-- Location: FF_X59_Y53_N9
\U_8_reg_x_8_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_8_x3_8_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_8_~q\);

-- Location: LCCOMB_X60_Y53_N30
ix20150z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \NOT_U_8_x3_1_\ = \U_8_reg_x_8_~q\ $ (\U_8_reg_x_1_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_8_~q\,
	datac => \U_8_reg_x_1_~q\,
	combout => \NOT_U_8_x3_1_\);

-- Location: FF_X60_Y53_N31
\U_8_reg_x_1_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \NOT_U_8_x3_1_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_1_~q\);

-- Location: LCCOMB_X60_Y52_N4
ix22144z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \NOT_U_8_x3_3_\ = \U_8_reg_x_3_~q\ $ (\U_8_reg_x_10_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_8_reg_x_3_~q\,
	datad => \U_8_reg_x_10_~q\,
	combout => \NOT_U_8_x3_3_\);

-- Location: FF_X60_Y52_N5
\U_8_reg_x_3_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \NOT_U_8_x3_3_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_3_~q\);

-- Location: LCCOMB_X62_Y55_N8
ix26132z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \U_8_x3_7_\ = \U_8_reg_x_1_~q\ $ (\U_8_reg_x_14_~q\ $ (\U_8_reg_x_7_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011010010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_1_~q\,
	datab => \U_8_reg_x_14_~q\,
	datac => \U_8_reg_x_7_~q\,
	combout => \U_8_x3_7_\);

-- Location: FF_X62_Y55_N9
\U_8_reg_x_7_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_8_x3_7_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_7_~q\);

-- Location: LCCOMB_X62_Y55_N22
ix19153z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \U_8_x3_0_\ = \U_8_reg_x_7_~q\ $ (\U_8_reg_x_0_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_8_reg_x_7_~q\,
	datac => \U_8_reg_x_0_~q\,
	combout => \U_8_x3_0_\);

-- Location: FF_X62_Y55_N23
\U_8_reg_x_0_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_8_x3_0_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_0_~q\);

-- Location: LCCOMB_X62_Y55_N16
ix19991z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \U_8_x3_13_\ = \U_8_reg_x_20_~q\ $ (\U_8_reg_x_7_~q\ $ (\U_8_reg_x_13_~q\ $ (!\U_8_reg_x_0_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_20_~q\,
	datab => \U_8_reg_x_7_~q\,
	datac => \U_8_reg_x_13_~q\,
	datad => \U_8_reg_x_0_~q\,
	combout => \U_8_x3_13_\);

-- Location: FF_X62_Y55_N17
\U_8_reg_x_13_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_8_x3_13_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_13_~q\);

-- Location: LCCOMB_X62_Y55_N26
ix25135z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \NOT_U_8_x3_6_\ = \U_8_reg_x_13_~q\ $ (\U_8_reg_x_6_~q\ $ (\U_8_reg_x_0_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010101011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_13_~q\,
	datac => \U_8_reg_x_6_~q\,
	datad => \U_8_reg_x_0_~q\,
	combout => \NOT_U_8_x3_6_\);

-- Location: FF_X62_Y55_N27
\U_8_reg_x_6_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \NOT_U_8_x3_6_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_6_~q\);

-- Location: LCCOMB_X62_Y55_N14
ix59601z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx59601z3 = \U_8_reg_x_20_~q\ $ (!\U_8_reg_x_7_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010110100101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_20_~q\,
	datac => \U_8_reg_x_7_~q\,
	combout => nx59601z3);

-- Location: LCCOMB_X60_Y53_N26
ix58604z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx58604z2 = \U_8_reg_x_21_~q\ $ (\U_8_reg_x_8_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_8_reg_x_21_~q\,
	datac => \U_8_reg_x_8_~q\,
	combout => nx58604z2);

-- Location: LCCOMB_X59_Y53_N12
ix57607z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx57607z2 = \U_8_reg_x_9_~q\ $ (\U_8_reg_x_22_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_8_reg_x_9_~q\,
	datad => \U_8_reg_x_22_~q\,
	combout => nx57607z2);

-- Location: LCCOMB_X60_Y52_N24
ix55611z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx55611z1 = \U_8_reg_x_10_~q\ $ (!\U_8_reg_x_23_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001111000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_8_reg_x_10_~q\,
	datac => \U_8_reg_x_23_~q\,
	combout => nx55611z1);

-- Location: LCCOMB_X60_Y53_N4
ix58604z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \NOT_U_8_x3_38_\ = \U_8_reg_x_15_~q\ $ (\U_8_reg_x_28_~q\ $ (nx58604z2 $ (nx58604z1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_15_~q\,
	datab => \U_8_reg_x_28_~q\,
	datac => nx58604z2,
	datad => nx58604z1,
	combout => \NOT_U_8_x3_38_\);

-- Location: FF_X60_Y53_N5
\U_8_reg_x_38_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \NOT_U_8_x3_38_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_38_~q\);

-- Location: LCCOMB_X61_Y53_N8
ix35669z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \U_8_x3_59_\ = \U_8_reg_x_46_~q\ $ (nx53617z1 $ (\U_8_reg_x_59_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011010010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_46_~q\,
	datab => nx53617z1,
	datac => \U_8_reg_x_59_~q\,
	combout => \U_8_x3_59_\);

-- Location: FF_X61_Y53_N9
\U_8_reg_x_59_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_8_x3_59_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_59_~q\);

-- Location: LCCOMB_X61_Y53_N24
ix42648z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \NOT_U_8_x3_52_\ = nx61595z1 $ (nx42648z1 $ (\U_8_reg_x_46_~q\ $ (!\U_8_reg_x_59_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx61595z1,
	datab => nx42648z1,
	datac => \U_8_reg_x_46_~q\,
	datad => \U_8_reg_x_59_~q\,
	combout => \NOT_U_8_x3_52_\);

-- Location: FF_X61_Y53_N25
\U_8_reg_x_52_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \NOT_U_8_x3_52_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_52_~q\);

-- Location: LCCOMB_X61_Y53_N14
ix42648z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx42648z1 = \U_8_reg_x_39_~q\ $ (\U_8_reg_x_52_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_39_~q\,
	datad => \U_8_reg_x_52_~q\,
	combout => nx42648z1);

-- Location: LCCOMB_X61_Y53_N6
ix50626z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \U_8_x3_45_\ = \U_8_reg_x_32_~q\ $ (nx42648z1 $ (\U_8_reg_x_45_~q\ $ (nx50626z1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_32_~q\,
	datab => nx42648z1,
	datac => \U_8_reg_x_45_~q\,
	datad => nx50626z1,
	combout => \U_8_x3_45_\);

-- Location: FF_X61_Y53_N7
\U_8_reg_x_45_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_8_x3_45_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_45_~q\);

-- Location: LCCOMB_X61_Y53_N22
ix58604z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx58604z1 = \U_8_reg_x_32_~q\ $ (\U_8_reg_x_25_~q\ $ (\U_8_reg_x_38_~q\ $ (\U_8_reg_x_45_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_32_~q\,
	datab => \U_8_reg_x_25_~q\,
	datac => \U_8_reg_x_38_~q\,
	datad => \U_8_reg_x_45_~q\,
	combout => nx58604z1);

-- Location: LCCOMB_X62_Y52_N4
ix43645z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx43645z1 = \U_8_reg_x_34_~q\ $ (\U_8_reg_x_21_~q\ $ (\U_8_reg_x_28_~q\ $ (\U_8_reg_x_41_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_34_~q\,
	datab => \U_8_reg_x_21_~q\,
	datac => \U_8_reg_x_28_~q\,
	datad => \U_8_reg_x_41_~q\,
	combout => nx43645z1);

-- Location: LCCOMB_X62_Y52_N6
ix36666z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \NOT_U_8_x3_58_\ = nx54614z1 $ (\U_8_reg_x_58_~q\ $ (\U_8_reg_x_45_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx54614z1,
	datac => \U_8_reg_x_58_~q\,
	datad => \U_8_reg_x_45_~q\,
	combout => \NOT_U_8_x3_58_\);

-- Location: FF_X62_Y52_N7
\U_8_reg_x_58_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \NOT_U_8_x3_58_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_58_~q\);

-- Location: LCCOMB_X62_Y52_N0
ix43645z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \U_8_x3_51_\ = nx51623z1 $ (\U_8_reg_x_45_~q\ $ (nx43645z1 $ (!\U_8_reg_x_58_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx51623z1,
	datab => \U_8_reg_x_45_~q\,
	datac => nx43645z1,
	datad => \U_8_reg_x_58_~q\,
	combout => \U_8_x3_51_\);

-- Location: FF_X62_Y52_N1
\U_8_reg_x_51_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_8_x3_51_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_51_~q\);

-- Location: LCCOMB_X62_Y52_N30
ix51623z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx51623z1 = \U_8_reg_x_38_~q\ $ (!\U_8_reg_x_51_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_8_reg_x_38_~q\,
	datad => \U_8_reg_x_51_~q\,
	combout => nx51623z1);

-- Location: LCCOMB_X62_Y52_N28
ix51623z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \NOT_U_8_x3_44_\ = nx51623z1 $ (nx5034z1 $ (\U_8_reg_x_44_~q\ $ (!\U_8_reg_x_31_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx51623z1,
	datab => nx5034z1,
	datac => \U_8_reg_x_44_~q\,
	datad => \U_8_reg_x_31_~q\,
	combout => \NOT_U_8_x3_44_\);

-- Location: FF_X62_Y52_N29
\U_8_reg_x_44_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \NOT_U_8_x3_44_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_44_~q\);

-- Location: LCCOMB_X60_Y52_N22
ix37663z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \U_8_x3_57_\ = nx37663z1 $ (\U_8_reg_x_57_~q\ $ (!\U_8_reg_x_44_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx37663z1,
	datac => \U_8_reg_x_57_~q\,
	datad => \U_8_reg_x_44_~q\,
	combout => \U_8_x3_57_\);

-- Location: FF_X60_Y52_N23
\U_8_reg_x_57_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_8_x3_57_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_57_~q\);

-- Location: LCCOMB_X60_Y52_N14
ix44642z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \NOT_U_8_x3_50_\ = nx63589z1 $ (\U_8_reg_x_44_~q\ $ (\U_8_reg_x_57_~q\ $ (nx52620z1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx63589z1,
	datab => \U_8_reg_x_44_~q\,
	datac => \U_8_reg_x_57_~q\,
	datad => nx52620z1,
	combout => \NOT_U_8_x3_50_\);

-- Location: FF_X60_Y52_N15
\U_8_reg_x_50_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \NOT_U_8_x3_50_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_50_~q\);

-- Location: LCCOMB_X60_Y52_N12
ix52620z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx52620z1 = \U_8_reg_x_50_~q\ $ (!\U_8_reg_x_37_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001111000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_8_reg_x_50_~q\,
	datac => \U_8_reg_x_37_~q\,
	combout => nx52620z1);

-- Location: LCCOMB_X60_Y52_N20
ix52620z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \U_8_x3_43_\ = nx52620z1 $ (nx6031z1 $ (\U_8_reg_x_43_~q\ $ (!\U_8_reg_x_30_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx52620z1,
	datab => nx6031z1,
	datac => \U_8_reg_x_43_~q\,
	datad => \U_8_reg_x_30_~q\,
	combout => \U_8_x3_43_\);

-- Location: FF_X60_Y52_N21
\U_8_reg_x_43_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_8_x3_43_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_43_~q\);

-- Location: LCCOMB_X60_Y52_N10
ix33673z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx33673z1 = \U_8_reg_x_43_~q\ $ (\U_8_reg_x_37_~q\ $ (\U_8_reg_x_50_~q\ $ (\U_8_reg_x_30_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_43_~q\,
	datab => \U_8_reg_x_37_~q\,
	datac => \U_8_reg_x_50_~q\,
	datad => \U_8_reg_x_30_~q\,
	combout => nx33673z1);

-- Location: LCCOMB_X58_Y54_N8
ix33673z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \NOT_U_8_x3_60_\ = \U_8_reg_x_47_~q\ $ (nx33673z1 $ (!\U_8_reg_x_60_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100101101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_47_~q\,
	datab => nx33673z1,
	datac => \U_8_reg_x_60_~q\,
	combout => \NOT_U_8_x3_60_\);

-- Location: FF_X58_Y54_N9
\U_8_reg_x_60_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \NOT_U_8_x3_60_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_60_~q\);

-- Location: LCCOMB_X60_Y54_N24
ix41651z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx41651z1 = \U_8_reg_x_40_~q\ $ (!\U_8_reg_x_53_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_8_reg_x_40_~q\,
	datad => \U_8_reg_x_53_~q\,
	combout => nx41651z1);

-- Location: LCCOMB_X59_Y53_N18
ix60598z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx60598z3 = \U_8_reg_x_19_~q\ $ (!\U_8_reg_x_6_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001111000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_8_reg_x_19_~q\,
	datac => \U_8_reg_x_6_~q\,
	combout => nx60598z3);

-- Location: LCCOMB_X60_Y54_N22
ix60598z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \NOT_U_8_x3_36_\ = \U_8_reg_x_13_~q\ $ (\U_8_reg_x_26_~q\ $ (nx60598z1 $ (!nx60598z3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_13_~q\,
	datab => \U_8_reg_x_26_~q\,
	datac => nx60598z1,
	datad => nx60598z3,
	combout => \NOT_U_8_x3_36_\);

-- Location: FF_X60_Y54_N23
\U_8_reg_x_36_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \NOT_U_8_x3_36_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_36_~q\);

-- Location: LCCOMB_X60_Y54_N4
ix60598z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx60598z1 = \U_8_reg_x_30_~q\ $ (\U_8_reg_x_43_~q\ $ (\U_8_reg_x_23_~q\ $ (!\U_8_reg_x_36_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_30_~q\,
	datab => \U_8_reg_x_43_~q\,
	datac => \U_8_reg_x_23_~q\,
	datad => \U_8_reg_x_36_~q\,
	combout => nx60598z1);

-- Location: LCCOMB_X59_Y54_N14
ix41651z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \NOT_U_8_x3_53_\ = \U_8_reg_x_60_~q\ $ (nx41651z1 $ (\U_8_reg_x_47_~q\ $ (!nx60598z1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_60_~q\,
	datab => nx41651z1,
	datac => \U_8_reg_x_47_~q\,
	datad => nx60598z1,
	combout => \NOT_U_8_x3_53_\);

-- Location: FF_X59_Y54_N15
\U_8_reg_x_53_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \NOT_U_8_x3_53_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_53_~q\);

-- Location: LCCOMB_X60_Y54_N18
ix30682z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx30682z1 = \U_8_reg_x_33_~q\ $ (\U_8_reg_x_40_~q\ $ (\U_8_reg_x_53_~q\ $ (\U_8_reg_x_46_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_33_~q\,
	datab => \U_8_reg_x_40_~q\,
	datac => \U_8_reg_x_53_~q\,
	datad => \U_8_reg_x_46_~q\,
	combout => nx30682z1);

-- Location: LCCOMB_X60_Y54_N28
ix30682z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \NOT_U_8_x3_63_\ = \U_8_reg_x_50_~q\ $ (\U_8_reg_x_63_~q\ $ (!nx30682z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010100101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_50_~q\,
	datac => \U_8_reg_x_63_~q\,
	datad => nx30682z1,
	combout => \NOT_U_8_x3_63_\);

-- Location: FF_X60_Y54_N29
\U_8_reg_x_63_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \NOT_U_8_x3_63_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_63_~q\);

-- Location: LCCOMB_X60_Y54_N12
ix38660z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \U_8_x3_56_\ = \U_8_reg_x_50_~q\ $ (\U_8_reg_x_63_~q\ $ (nx46638z1 $ (nx57607z1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_50_~q\,
	datab => \U_8_reg_x_63_~q\,
	datac => nx46638z1,
	datad => nx57607z1,
	combout => \U_8_x3_56_\);

-- Location: FF_X60_Y54_N13
\U_8_reg_x_56_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_8_x3_56_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_56_~q\);

-- Location: LCCOMB_X60_Y54_N2
ix46638z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx46638z1 = \U_8_reg_x_43_~q\ $ (\U_8_reg_x_56_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_8_reg_x_43_~q\,
	datad => \U_8_reg_x_56_~q\,
	combout => nx46638z1);

-- Location: LCCOMB_X60_Y54_N20
ix46638z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \NOT_U_8_x3_49_\ = nx46638z1 $ (nx64586z1 $ (\U_8_reg_x_49_~q\ $ (!\U_8_reg_x_36_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx46638z1,
	datab => nx64586z1,
	datac => \U_8_reg_x_49_~q\,
	datad => \U_8_reg_x_36_~q\,
	combout => \NOT_U_8_x3_49_\);

-- Location: FF_X60_Y54_N21
\U_8_reg_x_49_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \NOT_U_8_x3_49_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_49_~q\);

-- Location: LCCOMB_X61_Y53_N10
ix31679z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx31679z1 = \U_8_reg_x_39_~q\ $ (\U_8_reg_x_52_~q\ $ (\U_8_reg_x_32_~q\ $ (\U_8_reg_x_45_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_39_~q\,
	datab => \U_8_reg_x_52_~q\,
	datac => \U_8_reg_x_32_~q\,
	datad => \U_8_reg_x_45_~q\,
	combout => nx31679z1);

-- Location: LCCOMB_X61_Y53_N20
ix31679z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \U_8_x3_62_\ = \U_8_reg_x_49_~q\ $ (\U_8_reg_x_62_~q\ $ (!nx31679z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_8_reg_x_49_~q\,
	datac => \U_8_reg_x_62_~q\,
	datad => nx31679z1,
	combout => \U_8_x3_62_\);

-- Location: FF_X61_Y53_N21
\U_8_reg_x_62_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_8_x3_62_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_62_~q\);

-- Location: LCCOMB_X61_Y53_N16
ix39657z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \NOT_U_8_x3_55_\ = nx58604z1 $ (nx47635z1 $ (\U_8_reg_x_49_~q\ $ (\U_8_reg_x_62_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx58604z1,
	datab => nx47635z1,
	datac => \U_8_reg_x_49_~q\,
	datad => \U_8_reg_x_62_~q\,
	combout => \NOT_U_8_x3_55_\);

-- Location: FF_X61_Y53_N17
\U_8_reg_x_55_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \NOT_U_8_x3_55_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_55_~q\);

-- Location: LCCOMB_X61_Y53_N18
ix47635z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx47635z1 = \U_8_reg_x_42_~q\ $ (\U_8_reg_x_55_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_42_~q\,
	datad => \U_8_reg_x_55_~q\,
	combout => nx47635z1);

-- Location: LCCOMB_X61_Y53_N4
ix47635z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \U_8_x3_48_\ = \U_8_reg_x_35_~q\ $ (nx47635z1 $ (\U_8_reg_x_48_~q\ $ (nx47z1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_35_~q\,
	datab => nx47635z1,
	datac => \U_8_reg_x_48_~q\,
	datad => nx47z1,
	combout => \U_8_x3_48_\);

-- Location: FF_X61_Y53_N5
\U_8_reg_x_48_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_8_x3_48_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_48_~q\);

-- Location: LCCOMB_X62_Y52_N14
ix54614z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx54614z1 = \U_8_reg_x_48_~q\ $ (\U_8_reg_x_28_~q\ $ (\U_8_reg_x_35_~q\ $ (\U_8_reg_x_41_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_48_~q\,
	datab => \U_8_reg_x_28_~q\,
	datac => \U_8_reg_x_35_~q\,
	datad => \U_8_reg_x_41_~q\,
	combout => nx54614z1);

-- Location: LCCOMB_X62_Y52_N24
ix54614z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \NOT_U_8_x3_41_\ = nx62592z1 $ (\U_8_reg_x_18_~q\ $ (nx54614z1 $ (\U_8_reg_x_31_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx62592z1,
	datab => \U_8_reg_x_18_~q\,
	datac => nx54614z1,
	datad => \U_8_reg_x_31_~q\,
	combout => \NOT_U_8_x3_41_\);

-- Location: FF_X62_Y52_N25
\U_8_reg_x_41_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \NOT_U_8_x3_41_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_41_~q\);

-- Location: LCCOMB_X62_Y52_N18
ix32676z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx32676z1 = \U_8_reg_x_38_~q\ $ (\U_8_reg_x_44_~q\ $ (\U_8_reg_x_31_~q\ $ (!\U_8_reg_x_51_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_38_~q\,
	datab => \U_8_reg_x_44_~q\,
	datac => \U_8_reg_x_31_~q\,
	datad => \U_8_reg_x_51_~q\,
	combout => nx32676z1);

-- Location: LCCOMB_X61_Y52_N26
ix32676z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \NOT_U_8_x3_61_\ = \U_8_reg_x_48_~q\ $ (\U_8_reg_x_61_~q\ $ (nx32676z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010101011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_48_~q\,
	datac => \U_8_reg_x_61_~q\,
	datad => nx32676z1,
	combout => \NOT_U_8_x3_61_\);

-- Location: FF_X61_Y52_N27
\U_8_reg_x_61_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \NOT_U_8_x3_61_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_61_~q\);

-- Location: LCCOMB_X61_Y52_N22
ix40654z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \U_8_x3_54_\ = \U_8_reg_x_48_~q\ $ (nx48632z1 $ (\U_8_reg_x_61_~q\ $ (!nx59601z1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_48_~q\,
	datab => nx48632z1,
	datac => \U_8_reg_x_61_~q\,
	datad => nx59601z1,
	combout => \U_8_x3_54_\);

-- Location: FF_X61_Y52_N23
\U_8_reg_x_54_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_8_x3_54_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_54_~q\);

-- Location: LCCOMB_X61_Y52_N4
ix48632z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx48632z1 = \U_8_reg_x_41_~q\ $ (!\U_8_reg_x_54_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010110100101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_41_~q\,
	datac => \U_8_reg_x_54_~q\,
	combout => nx48632z1);

-- Location: LCCOMB_X61_Y52_N0
ix48632z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \NOT_U_8_x3_47_\ = nx1044z1 $ (nx48632z1 $ (\U_8_reg_x_47_~q\ $ (\U_8_reg_x_34_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx1044z1,
	datab => nx48632z1,
	datac => \U_8_reg_x_47_~q\,
	datad => \U_8_reg_x_34_~q\,
	combout => \NOT_U_8_x3_47_\);

-- Location: FF_X61_Y52_N1
\U_8_reg_x_47_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \NOT_U_8_x3_47_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_47_~q\);

-- Location: LCCOMB_X60_Y52_N28
ix37663z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx37663z1 = \U_8_reg_x_34_~q\ $ (\U_8_reg_x_47_~q\ $ (\U_8_reg_x_27_~q\ $ (!\U_8_reg_x_40_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_34_~q\,
	datab => \U_8_reg_x_47_~q\,
	datac => \U_8_reg_x_27_~q\,
	datad => \U_8_reg_x_40_~q\,
	combout => nx37663z1);

-- Location: LCCOMB_X60_Y52_N16
ix55611z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \U_8_x3_40_\ = nx55611z1 $ (nx37663z1 $ (\U_8_reg_x_17_~q\ $ (\U_8_reg_x_30_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx55611z1,
	datab => nx37663z1,
	datac => \U_8_reg_x_17_~q\,
	datad => \U_8_reg_x_30_~q\,
	combout => \U_8_x3_40_\);

-- Location: FF_X60_Y52_N17
\U_8_reg_x_40_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_8_x3_40_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_40_~q\);

-- Location: LCCOMB_X60_Y52_N26
ix63589z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx63589z1 = \U_8_reg_x_40_~q\ $ (\U_8_reg_x_33_~q\ $ (\U_8_reg_x_27_~q\ $ (\U_8_reg_x_20_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_40_~q\,
	datab => \U_8_reg_x_33_~q\,
	datac => \U_8_reg_x_27_~q\,
	datad => \U_8_reg_x_20_~q\,
	combout => nx63589z1);

-- Location: LCCOMB_X60_Y52_N18
ix63589z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \NOT_U_8_x3_33_\ = nx63589z1 $ (\U_8_reg_x_3_~q\ $ (\U_8_reg_x_16_~q\ $ (!nx55611z1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx63589z1,
	datab => \U_8_reg_x_3_~q\,
	datac => \U_8_reg_x_16_~q\,
	datad => nx55611z1,
	combout => \NOT_U_8_x3_33_\);

-- Location: FF_X60_Y52_N19
\U_8_reg_x_33_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \NOT_U_8_x3_33_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_33_~q\);

-- Location: LCCOMB_X60_Y54_N6
ix49629z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \U_8_x3_46_\ = \U_8_reg_x_33_~q\ $ (nx49629z1 $ (\U_8_reg_x_46_~q\ $ (!nx41651z1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_33_~q\,
	datab => nx49629z1,
	datac => \U_8_reg_x_46_~q\,
	datad => nx41651z1,
	combout => \U_8_x3_46_\);

-- Location: FF_X60_Y54_N7
\U_8_reg_x_46_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_8_x3_46_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_46_~q\);

-- Location: LCCOMB_X60_Y54_N10
ix57607z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx57607z1 = \U_8_reg_x_46_~q\ $ (\U_8_reg_x_26_~q\ $ (\U_8_reg_x_39_~q\ $ (\U_8_reg_x_33_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_46_~q\,
	datab => \U_8_reg_x_26_~q\,
	datac => \U_8_reg_x_39_~q\,
	datad => \U_8_reg_x_33_~q\,
	combout => nx57607z1);

-- Location: LCCOMB_X60_Y54_N30
ix57607z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \NOT_U_8_x3_39_\ = \U_8_reg_x_29_~q\ $ (\U_8_reg_x_16_~q\ $ (nx57607z2 $ (nx57607z1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_29_~q\,
	datab => \U_8_reg_x_16_~q\,
	datac => nx57607z2,
	datad => nx57607z1,
	combout => \NOT_U_8_x3_39_\);

-- Location: FF_X60_Y54_N31
\U_8_reg_x_39_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \NOT_U_8_x3_39_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_39_~q\);

-- Location: LCCOMB_X60_Y54_N16
ix64586z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx64586z1 = \U_8_reg_x_19_~q\ $ (\U_8_reg_x_32_~q\ $ (\U_8_reg_x_26_~q\ $ (!\U_8_reg_x_39_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_19_~q\,
	datab => \U_8_reg_x_32_~q\,
	datac => \U_8_reg_x_26_~q\,
	datad => \U_8_reg_x_39_~q\,
	combout => nx64586z1);

-- Location: LCCOMB_X59_Y53_N30
ix64586z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \U_8_x3_32_\ = \U_8_reg_x_2_~q\ $ (\U_8_reg_x_15_~q\ $ (nx57607z2 $ (nx64586z1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_2_~q\,
	datab => \U_8_reg_x_15_~q\,
	datac => nx57607z2,
	datad => nx64586z1,
	combout => \U_8_x3_32_\);

-- Location: FF_X59_Y53_N31
\U_8_reg_x_32_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_8_x3_32_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_32_~q\);

-- Location: LCCOMB_X59_Y53_N14
ix7028z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx7028z1 = \U_8_reg_x_32_~q\ $ (\U_8_reg_x_25_~q\ $ (\U_8_reg_x_12_~q\ $ (\U_8_reg_x_19_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_32_~q\,
	datab => \U_8_reg_x_25_~q\,
	datac => \U_8_reg_x_12_~q\,
	datad => \U_8_reg_x_19_~q\,
	combout => nx7028z1);

-- Location: LCCOMB_X59_Y53_N16
ix7028z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \NOT_U_8_x3_25_\ = \U_8_reg_x_2_~q\ $ (\U_8_reg_x_8_~q\ $ (nx7028z1 $ (!\U_8_reg_x_15_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_2_~q\,
	datab => \U_8_reg_x_8_~q\,
	datac => nx7028z1,
	datad => \U_8_reg_x_15_~q\,
	combout => \NOT_U_8_x3_25_\);

-- Location: FF_X59_Y53_N17
\U_8_reg_x_25_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \NOT_U_8_x3_25_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_25_~q\);

-- Location: LCCOMB_X60_Y53_N8
ix47z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx47z1 = \U_8_reg_x_31_~q\ $ (\U_8_reg_x_18_~q\ $ (\U_8_reg_x_25_~q\ $ (!\U_8_reg_x_38_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_31_~q\,
	datab => \U_8_reg_x_18_~q\,
	datac => \U_8_reg_x_25_~q\,
	datad => \U_8_reg_x_38_~q\,
	combout => nx47z1);

-- Location: LCCOMB_X60_Y53_N14
ix47z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \NOT_U_8_x3_31_\ = nx58604z2 $ (nx47z1 $ (\U_8_reg_x_1_~q\ $ (!\U_8_reg_x_14_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx58604z2,
	datab => nx47z1,
	datac => \U_8_reg_x_1_~q\,
	datad => \U_8_reg_x_14_~q\,
	combout => \NOT_U_8_x3_31_\);

-- Location: FF_X60_Y53_N15
\U_8_reg_x_31_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \NOT_U_8_x3_31_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_31_~q\);

-- Location: LCCOMB_X61_Y52_N18
ix59601z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx59601z1 = \U_8_reg_x_31_~q\ $ (\U_8_reg_x_37_~q\ $ (\U_8_reg_x_24_~q\ $ (\U_8_reg_x_44_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_31_~q\,
	datab => \U_8_reg_x_37_~q\,
	datac => \U_8_reg_x_24_~q\,
	datad => \U_8_reg_x_44_~q\,
	combout => nx59601z1);

-- Location: LCCOMB_X60_Y52_N8
ix59601z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \U_8_x3_37_\ = \U_8_reg_x_27_~q\ $ (nx59601z3 $ (\U_8_reg_x_14_~q\ $ (!nx59601z1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_27_~q\,
	datab => nx59601z3,
	datac => \U_8_reg_x_14_~q\,
	datad => nx59601z1,
	combout => \U_8_x3_37_\);

-- Location: FF_X60_Y52_N9
\U_8_reg_x_37_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_8_x3_37_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_37_~q\);

-- Location: LCCOMB_X61_Y52_N16
ix1044z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx1044z1 = \U_8_reg_x_30_~q\ $ (\U_8_reg_x_37_~q\ $ (\U_8_reg_x_24_~q\ $ (\U_8_reg_x_17_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_30_~q\,
	datab => \U_8_reg_x_37_~q\,
	datac => \U_8_reg_x_24_~q\,
	datad => \U_8_reg_x_17_~q\,
	combout => nx1044z1);

-- Location: LCCOMB_X62_Y55_N24
ix1044z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \NOT_U_8_x3_30_\ = \U_8_reg_x_13_~q\ $ (nx59601z3 $ (nx1044z1 $ (!\U_8_reg_x_0_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_13_~q\,
	datab => nx59601z3,
	datac => nx1044z1,
	datad => \U_8_reg_x_0_~q\,
	combout => \NOT_U_8_x3_30_\);

-- Location: FF_X62_Y55_N25
\U_8_reg_x_30_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \NOT_U_8_x3_30_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_30_~q\);

-- Location: LCCOMB_X62_Y55_N4
ix9022z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx9022z1 = \U_8_reg_x_23_~q\ $ (\U_8_reg_x_30_~q\ $ (\U_8_reg_x_10_~q\ $ (!\U_8_reg_x_17_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_23_~q\,
	datab => \U_8_reg_x_30_~q\,
	datac => \U_8_reg_x_10_~q\,
	datad => \U_8_reg_x_17_~q\,
	combout => nx9022z1);

-- Location: LCCOMB_X62_Y55_N30
ix9022z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \NOT_U_8_x3_23_\ = \U_8_reg_x_6_~q\ $ (nx9022z1 $ (\U_8_reg_x_13_~q\ $ (\U_8_reg_x_0_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_6_~q\,
	datab => nx9022z1,
	datac => \U_8_reg_x_13_~q\,
	datad => \U_8_reg_x_0_~q\,
	combout => \NOT_U_8_x3_23_\);

-- Location: FF_X62_Y55_N31
\U_8_reg_x_23_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \NOT_U_8_x3_23_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_23_~q\);

-- Location: LCCOMB_X60_Y54_N0
ix49629z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx49629z1 = \U_8_reg_x_29_~q\ $ (\U_8_reg_x_16_~q\ $ (\U_8_reg_x_23_~q\ $ (!\U_8_reg_x_36_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_29_~q\,
	datab => \U_8_reg_x_16_~q\,
	datac => \U_8_reg_x_23_~q\,
	datad => \U_8_reg_x_36_~q\,
	combout => nx49629z1);

-- Location: LCCOMB_X60_Y54_N26
ix3040z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \U_8_x3_29_\ = \U_8_reg_x_19_~q\ $ (\U_8_reg_x_6_~q\ $ (\U_8_reg_x_12_~q\ $ (nx49629z1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_19_~q\,
	datab => \U_8_reg_x_6_~q\,
	datac => \U_8_reg_x_12_~q\,
	datad => nx49629z1,
	combout => \U_8_x3_29_\);

-- Location: FF_X60_Y54_N27
\U_8_reg_x_29_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_8_x3_29_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_29_~q\);

-- Location: LCCOMB_X60_Y54_N14
ix53617z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx53617z1 = \U_8_reg_x_29_~q\ $ (\U_8_reg_x_49_~q\ $ (\U_8_reg_x_42_~q\ $ (!\U_8_reg_x_36_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_29_~q\,
	datab => \U_8_reg_x_49_~q\,
	datac => \U_8_reg_x_42_~q\,
	datad => \U_8_reg_x_36_~q\,
	combout => nx53617z1);

-- Location: LCCOMB_X60_Y53_N12
ix53617z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx53617z3 = \U_8_reg_x_12_~q\ $ (\U_8_reg_x_25_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_12_~q\,
	datac => \U_8_reg_x_25_~q\,
	combout => nx53617z3);

-- Location: LCCOMB_X60_Y54_N8
ix53617z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \NOT_U_8_x3_42_\ = \U_8_reg_x_19_~q\ $ (nx53617z1 $ (\U_8_reg_x_32_~q\ $ (!nx53617z3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_19_~q\,
	datab => nx53617z1,
	datac => \U_8_reg_x_32_~q\,
	datad => nx53617z3,
	combout => \NOT_U_8_x3_42_\);

-- Location: FF_X60_Y54_N9
\U_8_reg_x_42_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \NOT_U_8_x3_42_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_42_~q\);

-- Location: LCCOMB_X60_Y53_N10
ix61595z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx61595z1 = \U_8_reg_x_42_~q\ $ (\U_8_reg_x_22_~q\ $ (\U_8_reg_x_35_~q\ $ (\U_8_reg_x_29_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_42_~q\,
	datab => \U_8_reg_x_22_~q\,
	datac => \U_8_reg_x_35_~q\,
	datad => \U_8_reg_x_29_~q\,
	combout => nx61595z1);

-- Location: LCCOMB_X60_Y53_N24
ix24138z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \U_8_x3_5_\ = \U_8_reg_x_12_~q\ $ (!\U_8_reg_x_5_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010110100101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_12_~q\,
	datac => \U_8_reg_x_5_~q\,
	combout => \U_8_x3_5_\);

-- Location: FF_X60_Y53_N25
\U_8_reg_x_5_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_8_x3_5_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_5_~q\);

-- Location: LCCOMB_X60_Y53_N6
ix61595z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \U_8_x3_35_\ = nx61595z1 $ (\U_8_reg_x_18_~q\ $ (nx53617z3 $ (\U_8_reg_x_5_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx61595z1,
	datab => \U_8_reg_x_18_~q\,
	datac => nx53617z3,
	datad => \U_8_reg_x_5_~q\,
	combout => \U_8_x3_35_\);

-- Location: FF_X60_Y53_N7
\U_8_reg_x_35_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_8_x3_35_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_35_~q\);

-- Location: LCCOMB_X60_Y53_N22
ix50626z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx50626z1 = \U_8_reg_x_15_~q\ $ (\U_8_reg_x_28_~q\ $ (\U_8_reg_x_35_~q\ $ (\U_8_reg_x_22_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_15_~q\,
	datab => \U_8_reg_x_28_~q\,
	datac => \U_8_reg_x_35_~q\,
	datad => \U_8_reg_x_22_~q\,
	combout => nx50626z1);

-- Location: LCCOMB_X60_Y53_N16
ix4037z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \NOT_U_8_x3_28_\ = \U_8_reg_x_11_~q\ $ (\U_8_reg_x_18_~q\ $ (nx50626z1 $ (\U_8_reg_x_5_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_11_~q\,
	datab => \U_8_reg_x_18_~q\,
	datac => nx50626z1,
	datad => \U_8_reg_x_5_~q\,
	combout => \NOT_U_8_x3_28_\);

-- Location: FF_X60_Y53_N17
\U_8_reg_x_28_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \NOT_U_8_x3_28_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_28_~q\);

-- Location: LCCOMB_X62_Y52_N22
ix11016z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx11016z1 = \U_8_reg_x_15_~q\ $ (\U_8_reg_x_28_~q\ $ (\U_8_reg_x_21_~q\ $ (!\U_8_reg_x_8_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_15_~q\,
	datab => \U_8_reg_x_28_~q\,
	datac => \U_8_reg_x_21_~q\,
	datad => \U_8_reg_x_8_~q\,
	combout => nx11016z1);

-- Location: LCCOMB_X62_Y52_N20
ix23141z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \NOT_U_8_x3_4_\ = \U_8_reg_x_4_~q\ $ (!\U_8_reg_x_11_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_8_reg_x_4_~q\,
	datad => \U_8_reg_x_11_~q\,
	combout => \NOT_U_8_x3_4_\);

-- Location: FF_X62_Y52_N21
\U_8_reg_x_4_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \NOT_U_8_x3_4_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_4_~q\);

-- Location: LCCOMB_X62_Y52_N8
ix11016z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \U_8_x3_21_\ = nx11016z1 $ (\U_8_reg_x_4_~q\ $ (\U_8_reg_x_11_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001100101100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx11016z1,
	datab => \U_8_reg_x_4_~q\,
	datad => \U_8_reg_x_11_~q\,
	combout => \U_8_x3_21_\);

-- Location: FF_X62_Y52_N9
\U_8_reg_x_21_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_8_x3_21_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_21_~q\);

-- Location: LCCOMB_X60_Y53_N28
ix18994z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \NOT_U_8_x3_14_\ = \U_8_reg_x_8_~q\ $ (\U_8_reg_x_21_~q\ $ (\U_8_reg_x_14_~q\ $ (!\U_8_reg_x_1_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_8_~q\,
	datab => \U_8_reg_x_21_~q\,
	datac => \U_8_reg_x_14_~q\,
	datad => \U_8_reg_x_1_~q\,
	combout => \NOT_U_8_x3_14_\);

-- Location: FF_X60_Y53_N29
\U_8_reg_x_14_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \NOT_U_8_x3_14_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_14_~q\);

-- Location: LCCOMB_X62_Y55_N18
ix8025z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx8025z1 = \U_8_reg_x_31_~q\ $ (\U_8_reg_x_11_~q\ $ (\U_8_reg_x_18_~q\ $ (\U_8_reg_x_24_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_31_~q\,
	datab => \U_8_reg_x_11_~q\,
	datac => \U_8_reg_x_18_~q\,
	datad => \U_8_reg_x_24_~q\,
	combout => nx8025z1);

-- Location: LCCOMB_X62_Y55_N20
ix8025z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \U_8_x3_24_\ = \U_8_reg_x_1_~q\ $ (\U_8_reg_x_14_~q\ $ (\U_8_reg_x_7_~q\ $ (nx8025z1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_1_~q\,
	datab => \U_8_reg_x_14_~q\,
	datac => \U_8_reg_x_7_~q\,
	datad => nx8025z1,
	combout => \U_8_x3_24_\);

-- Location: FF_X62_Y55_N21
\U_8_reg_x_24_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_8_x3_24_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_24_~q\);

-- Location: LCCOMB_X62_Y52_N26
ix62592z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx62592z1 = \U_8_reg_x_11_~q\ $ (!\U_8_reg_x_24_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_8_reg_x_11_~q\,
	datad => \U_8_reg_x_24_~q\,
	combout => nx62592z1);

-- Location: LCCOMB_X62_Y52_N12
ix62592z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \U_8_x3_34_\ = nx62592z1 $ (nx43645z1 $ (\U_8_reg_x_17_~q\ $ (\U_8_reg_x_4_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx62592z1,
	datab => nx43645z1,
	datac => \U_8_reg_x_17_~q\,
	datad => \U_8_reg_x_4_~q\,
	combout => \U_8_x3_34_\);

-- Location: FF_X62_Y52_N13
\U_8_reg_x_34_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_8_x3_34_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_34_~q\);

-- Location: LCCOMB_X60_Y52_N6
ix5034z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx5034z1 = \U_8_reg_x_34_~q\ $ (\U_8_reg_x_14_~q\ $ (\U_8_reg_x_27_~q\ $ (!\U_8_reg_x_21_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_34_~q\,
	datab => \U_8_reg_x_14_~q\,
	datac => \U_8_reg_x_27_~q\,
	datad => \U_8_reg_x_21_~q\,
	combout => nx5034z1);

-- Location: LCCOMB_X62_Y52_N10
ix5034z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \U_8_x3_27_\ = \U_8_reg_x_17_~q\ $ (nx5034z1 $ (\U_8_reg_x_10_~q\ $ (\U_8_reg_x_4_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_17_~q\,
	datab => nx5034z1,
	datac => \U_8_reg_x_10_~q\,
	datad => \U_8_reg_x_4_~q\,
	combout => \U_8_x3_27_\);

-- Location: FF_X62_Y52_N11
\U_8_reg_x_27_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_8_x3_27_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_27_~q\);

-- Location: LCCOMB_X60_Y52_N0
ix12013z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx12013z1 = \U_8_reg_x_27_~q\ $ (\U_8_reg_x_14_~q\ $ (\U_8_reg_x_7_~q\ $ (\U_8_reg_x_20_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_27_~q\,
	datab => \U_8_reg_x_14_~q\,
	datac => \U_8_reg_x_7_~q\,
	datad => \U_8_reg_x_20_~q\,
	combout => nx12013z1);

-- Location: LCCOMB_X60_Y52_N2
ix12013z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \NOT_U_8_x3_20_\ = \U_8_reg_x_10_~q\ $ (\U_8_reg_x_3_~q\ $ (nx12013z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_8_reg_x_10_~q\,
	datac => \U_8_reg_x_3_~q\,
	datad => nx12013z1,
	combout => \NOT_U_8_x3_20_\);

-- Location: FF_X60_Y52_N3
\U_8_reg_x_20_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \NOT_U_8_x3_20_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_20_~q\);

-- Location: LCCOMB_X59_Y55_N20
ix6031z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx6031z1 = \U_8_reg_x_20_~q\ $ (\U_8_reg_x_33_~q\ $ (\U_8_reg_x_13_~q\ $ (\U_8_reg_x_26_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_20_~q\,
	datab => \U_8_reg_x_33_~q\,
	datac => \U_8_reg_x_13_~q\,
	datad => \U_8_reg_x_26_~q\,
	combout => nx6031z1);

-- Location: LCCOMB_X59_Y55_N30
ix6031z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \U_8_x3_26_\ = \U_8_reg_x_3_~q\ $ (\U_8_reg_x_16_~q\ $ (\U_8_reg_x_9_~q\ $ (!nx6031z1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_3_~q\,
	datab => \U_8_reg_x_16_~q\,
	datac => \U_8_reg_x_9_~q\,
	datad => nx6031z1,
	combout => \U_8_x3_26_\);

-- Location: FF_X59_Y55_N31
\U_8_reg_x_26_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_8_x3_26_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_26_~q\);

-- Location: LCCOMB_X59_Y55_N2
ix14009z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx14009z1 = \U_8_reg_x_26_~q\ $ (\U_8_reg_x_19_~q\ $ (\U_8_reg_x_13_~q\ $ (!\U_8_reg_x_6_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_26_~q\,
	datab => \U_8_reg_x_19_~q\,
	datac => \U_8_reg_x_13_~q\,
	datad => \U_8_reg_x_6_~q\,
	combout => nx14009z1);

-- Location: LCCOMB_X59_Y55_N28
ix14009z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \U_8_x3_19_\ = \U_8_reg_x_9_~q\ $ (\U_8_reg_x_2_~q\ $ (!nx14009z1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010100101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_9_~q\,
	datac => \U_8_reg_x_2_~q\,
	datad => nx14009z1,
	combout => \U_8_x3_19_\);

-- Location: FF_X59_Y55_N29
\U_8_reg_x_19_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_8_x3_19_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_19_~q\);

-- Location: LCCOMB_X59_Y55_N24
ix20988z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \NOT_U_8_x3_12_\ = \U_8_reg_x_19_~q\ $ (\U_8_reg_x_12_~q\ $ (!\U_8_reg_x_6_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_8_reg_x_19_~q\,
	datac => \U_8_reg_x_12_~q\,
	datad => \U_8_reg_x_6_~q\,
	combout => \NOT_U_8_x3_12_\);

-- Location: FF_X59_Y55_N25
\U_8_reg_x_12_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \NOT_U_8_x3_12_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_12_~q\);

-- Location: LCCOMB_X60_Y53_N18
ix15006z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx15006z1 = \U_8_reg_x_12_~q\ $ (\U_8_reg_x_18_~q\ $ (\U_8_reg_x_25_~q\ $ (\U_8_reg_x_5_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_12_~q\,
	datab => \U_8_reg_x_18_~q\,
	datac => \U_8_reg_x_25_~q\,
	datad => \U_8_reg_x_5_~q\,
	combout => nx15006z1);

-- Location: LCCOMB_X60_Y53_N20
ix15006z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \U_8_x3_18_\ = \U_8_reg_x_1_~q\ $ (nx15006z1 $ (!\U_8_reg_x_8_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100101101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_1_~q\,
	datab => nx15006z1,
	datac => \U_8_reg_x_8_~q\,
	combout => \U_8_x3_18_\);

-- Location: FF_X60_Y53_N21
\U_8_reg_x_18_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_8_x3_18_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_18_~q\);

-- Location: LCCOMB_X60_Y53_N0
ix21985z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \NOT_U_8_x3_11_\ = \U_8_reg_x_18_~q\ $ (\U_8_reg_x_11_~q\ $ (\U_8_reg_x_5_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_8_reg_x_18_~q\,
	datac => \U_8_reg_x_11_~q\,
	datad => \U_8_reg_x_5_~q\,
	combout => \NOT_U_8_x3_11_\);

-- Location: FF_X60_Y53_N1
\U_8_reg_x_11_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \NOT_U_8_x3_11_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_11_~q\);

-- Location: LCCOMB_X62_Y52_N2
ix16003z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx16003z1 = \U_8_reg_x_17_~q\ $ (\U_8_reg_x_11_~q\ $ (\U_8_reg_x_4_~q\ $ (!\U_8_reg_x_24_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_17_~q\,
	datab => \U_8_reg_x_11_~q\,
	datac => \U_8_reg_x_4_~q\,
	datad => \U_8_reg_x_24_~q\,
	combout => nx16003z1);

-- Location: LCCOMB_X62_Y55_N28
ix16003z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \NOT_U_8_x3_17_\ = nx16003z1 $ (\U_8_reg_x_7_~q\ $ (!\U_8_reg_x_0_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx16003z1,
	datac => \U_8_reg_x_7_~q\,
	datad => \U_8_reg_x_0_~q\,
	combout => \NOT_U_8_x3_17_\);

-- Location: FF_X62_Y55_N29
\U_8_reg_x_17_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \NOT_U_8_x3_17_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_17_~q\);

-- Location: LCCOMB_X62_Y52_N16
ix22982z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \U_8_x3_10_\ = \U_8_reg_x_17_~q\ $ (\U_8_reg_x_4_~q\ $ (\U_8_reg_x_10_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011010010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_17_~q\,
	datab => \U_8_reg_x_4_~q\,
	datac => \U_8_reg_x_10_~q\,
	combout => \U_8_x3_10_\);

-- Location: FF_X62_Y52_N17
\U_8_reg_x_10_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_8_x3_10_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_10_~q\);

-- Location: LCCOMB_X59_Y55_N0
ix17000z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \NOT_U_8_x3_16_\ = \U_8_reg_x_10_~q\ $ (\U_8_reg_x_23_~q\ $ (\U_8_reg_x_16_~q\ $ (\U_8_reg_x_3_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_10_~q\,
	datab => \U_8_reg_x_23_~q\,
	datac => \U_8_reg_x_16_~q\,
	datad => \U_8_reg_x_3_~q\,
	combout => \NOT_U_8_x3_16_\);

-- Location: FF_X59_Y55_N1
\U_8_reg_x_16_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \NOT_U_8_x3_16_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_16_~q\);

-- Location: LCCOMB_X59_Y55_N22
ix28126z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \NOT_U_8_x3_9_\ = \U_8_reg_x_16_~q\ $ (\U_8_reg_x_9_~q\ $ (\U_8_reg_x_3_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_8_reg_x_16_~q\,
	datac => \U_8_reg_x_9_~q\,
	datad => \U_8_reg_x_3_~q\,
	combout => \NOT_U_8_x3_9_\);

-- Location: FF_X59_Y55_N23
\U_8_reg_x_9_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \NOT_U_8_x3_9_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_9_~q\);

-- Location: LCCOMB_X59_Y55_N26
ix10019z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx10019z1 = \U_8_reg_x_9_~q\ $ (\U_8_reg_x_16_~q\ $ (\U_8_reg_x_29_~q\ $ (!\U_8_reg_x_22_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011001101001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_9_~q\,
	datab => \U_8_reg_x_16_~q\,
	datac => \U_8_reg_x_29_~q\,
	datad => \U_8_reg_x_22_~q\,
	combout => nx10019z1);

-- Location: LCCOMB_X60_Y53_N2
ix10019z49269 : cycloneive_lcell_comb
-- Equation(s):
-- \NOT_U_8_x3_22_\ = nx10019z1 $ (\U_8_reg_x_12_~q\ $ (\U_8_reg_x_5_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010101011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx10019z1,
	datac => \U_8_reg_x_12_~q\,
	datad => \U_8_reg_x_5_~q\,
	combout => \NOT_U_8_x3_22_\);

-- Location: FF_X60_Y53_N3
\U_8_reg_x_22_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \NOT_U_8_x3_22_\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_8_reg_x_22_~q\);

-- Location: LCCOMB_X59_Y55_N4
U_5_rtlc0_84_add_4_ix36_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc0n54(0) = (\U_8_reg_x_8_~q\ & (\U_8_reg_x_16_~q\ $ (GND))) # (!\U_8_reg_x_8_~q\ & (!\U_8_reg_x_16_~q\ & VCC))
-- nx40313z1 = CARRY((\U_8_reg_x_8_~q\ & !\U_8_reg_x_16_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001100100100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_8_~q\,
	datab => \U_8_reg_x_16_~q\,
	datad => VCC,
	combout => U_5_rtlc0n54(0),
	cout => nx40313z1);

-- Location: LCCOMB_X59_Y55_N6
U_5_rtlc0_84_add_4_ix40_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc0n54(1) = (\U_8_reg_x_9_~q\ & ((\U_8_reg_x_17_~q\ & ((nx40313z1) # (GND))) # (!\U_8_reg_x_17_~q\ & (!nx40313z1)))) # (!\U_8_reg_x_9_~q\ & ((\U_8_reg_x_17_~q\ & (!nx40313z1)) # (!\U_8_reg_x_17_~q\ & (nx40313z1 & VCC))))
-- nx56371z1 = CARRY((\U_8_reg_x_9_~q\ & ((\U_8_reg_x_17_~q\) # (!nx40313z1))) # (!\U_8_reg_x_9_~q\ & (\U_8_reg_x_17_~q\ & !nx40313z1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011010001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_9_~q\,
	datab => \U_8_reg_x_17_~q\,
	datad => VCC,
	cin => nx40313z1,
	combout => U_5_rtlc0n54(1),
	cout => nx56371z1);

-- Location: LCCOMB_X59_Y55_N8
U_5_rtlc0_84_add_4_ix44_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc0n54(2) = ((\U_8_reg_x_10_~q\ $ (\U_8_reg_x_18_~q\ $ (!nx56371z1)))) # (GND)
-- nx21983z1 = CARRY((\U_8_reg_x_10_~q\ & ((\U_8_reg_x_18_~q\) # (!nx56371z1))) # (!\U_8_reg_x_10_~q\ & (\U_8_reg_x_18_~q\ & !nx56371z1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_10_~q\,
	datab => \U_8_reg_x_18_~q\,
	datad => VCC,
	cin => nx56371z1,
	combout => U_5_rtlc0n54(2),
	cout => nx21983z1);

-- Location: LCCOMB_X59_Y55_N10
U_5_rtlc0_84_add_4_ix48_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc0n54(3) = (\U_8_reg_x_19_~q\ & ((\U_8_reg_x_11_~q\ & (!nx21983z1)) # (!\U_8_reg_x_11_~q\ & (nx21983z1 & VCC)))) # (!\U_8_reg_x_19_~q\ & ((\U_8_reg_x_11_~q\ & ((nx21983z1) # (GND))) # (!\U_8_reg_x_11_~q\ & (!nx21983z1))))
-- nx59884z2 = CARRY((\U_8_reg_x_19_~q\ & (\U_8_reg_x_11_~q\ & !nx21983z1)) # (!\U_8_reg_x_19_~q\ & ((\U_8_reg_x_11_~q\) # (!nx21983z1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100101001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_19_~q\,
	datab => \U_8_reg_x_11_~q\,
	datad => VCC,
	cin => nx21983z1,
	combout => U_5_rtlc0n54(3),
	cout => nx59884z2);

-- Location: LCCOMB_X59_Y55_N12
U_5_rtlc0_84_add_4_ix52_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc0n54(4) = ((\U_8_reg_x_20_~q\ $ (\U_8_reg_x_12_~q\ $ (!nx59884z2)))) # (GND)
-- nx36800z1 = CARRY((\U_8_reg_x_20_~q\ & (!\U_8_reg_x_12_~q\ & !nx59884z2)) # (!\U_8_reg_x_20_~q\ & ((!nx59884z2) # (!\U_8_reg_x_12_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100100010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_20_~q\,
	datab => \U_8_reg_x_12_~q\,
	datad => VCC,
	cin => nx59884z2,
	combout => U_5_rtlc0n54(4),
	cout => nx36800z1);

-- Location: LCCOMB_X59_Y55_N14
U_5_rtlc0_84_add_4_ix56_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc0n54(5) = (\U_8_reg_x_13_~q\ & ((\U_8_reg_x_21_~q\ & (nx36800z1 & VCC)) # (!\U_8_reg_x_21_~q\ & (!nx36800z1)))) # (!\U_8_reg_x_13_~q\ & ((\U_8_reg_x_21_~q\ & (!nx36800z1)) # (!\U_8_reg_x_21_~q\ & ((nx36800z1) # (GND)))))
-- nx20469z1 = CARRY((\U_8_reg_x_13_~q\ & (!\U_8_reg_x_21_~q\ & !nx36800z1)) # (!\U_8_reg_x_13_~q\ & ((!nx36800z1) # (!\U_8_reg_x_21_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_13_~q\,
	datab => \U_8_reg_x_21_~q\,
	datad => VCC,
	cin => nx36800z1,
	combout => U_5_rtlc0n54(5),
	cout => nx20469z1);

-- Location: LCCOMB_X59_Y55_N16
U_5_rtlc0_84_add_4_ix60_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc0n54(6) = ((\U_8_reg_x_22_~q\ $ (\U_8_reg_x_14_~q\ $ (!nx20469z1)))) # (GND)
-- nx29493z1 = CARRY((\U_8_reg_x_22_~q\ & (!\U_8_reg_x_14_~q\ & !nx20469z1)) # (!\U_8_reg_x_22_~q\ & ((!nx20469z1) # (!\U_8_reg_x_14_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100100010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_22_~q\,
	datab => \U_8_reg_x_14_~q\,
	datad => VCC,
	cin => nx20469z1,
	combout => U_5_rtlc0n54(6),
	cout => nx29493z1);

-- Location: LCCOMB_X60_Y55_N14
U_5_rtlc0_85_add_5_ix36_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc0n66(0) = (\U_8_reg_x_0_~q\ & (U_5_rtlc0n54(0) $ (VCC))) # (!\U_8_reg_x_0_~q\ & (U_5_rtlc0n54(0) & VCC))
-- nx21491z2 = CARRY((\U_8_reg_x_0_~q\ & U_5_rtlc0n54(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_0_~q\,
	datab => U_5_rtlc0n54(0),
	datad => VCC,
	combout => U_5_rtlc0n66(0),
	cout => nx21491z2);

-- Location: LCCOMB_X60_Y55_N16
U_5_rtlc0_85_add_5_ix40_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc0n66(1) = (\U_8_reg_x_1_~q\ & ((U_5_rtlc0n54(1) & (!nx21491z2)) # (!U_5_rtlc0n54(1) & ((nx21491z2) # (GND))))) # (!\U_8_reg_x_1_~q\ & ((U_5_rtlc0n54(1) & (nx21491z2 & VCC)) # (!U_5_rtlc0n54(1) & (!nx21491z2))))
-- nx9657z2 = CARRY((\U_8_reg_x_1_~q\ & ((!nx21491z2) # (!U_5_rtlc0n54(1)))) # (!\U_8_reg_x_1_~q\ & (!U_5_rtlc0n54(1) & !nx21491z2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100100101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_1_~q\,
	datab => U_5_rtlc0n54(1),
	datad => VCC,
	cin => nx21491z2,
	combout => U_5_rtlc0n66(1),
	cout => nx9657z2);

-- Location: LCCOMB_X60_Y55_N18
U_5_rtlc0_85_add_5_ix44_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc0n66(2) = ((U_5_rtlc0n54(2) $ (\U_8_reg_x_2_~q\ $ (!nx9657z2)))) # (GND)
-- nx40805z2 = CARRY((U_5_rtlc0n54(2) & ((\U_8_reg_x_2_~q\) # (!nx9657z2))) # (!U_5_rtlc0n54(2) & (\U_8_reg_x_2_~q\ & !nx9657z2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => U_5_rtlc0n54(2),
	datab => \U_8_reg_x_2_~q\,
	datad => VCC,
	cin => nx9657z2,
	combout => U_5_rtlc0n66(2),
	cout => nx40805z2);

-- Location: LCCOMB_X60_Y55_N20
U_5_rtlc0_85_add_5_ix48_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc0n66(3) = (U_5_rtlc0n54(3) & ((\U_8_reg_x_3_~q\ & (!nx40805z2)) # (!\U_8_reg_x_3_~q\ & (nx40805z2 & VCC)))) # (!U_5_rtlc0n54(3) & ((\U_8_reg_x_3_~q\ & ((nx40805z2) # (GND))) # (!\U_8_reg_x_3_~q\ & (!nx40805z2))))
-- nx41062z2 = CARRY((U_5_rtlc0n54(3) & (\U_8_reg_x_3_~q\ & !nx40805z2)) # (!U_5_rtlc0n54(3) & ((\U_8_reg_x_3_~q\) # (!nx40805z2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100101001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => U_5_rtlc0n54(3),
	datab => \U_8_reg_x_3_~q\,
	datad => VCC,
	cin => nx40805z2,
	combout => U_5_rtlc0n66(3),
	cout => nx41062z2);

-- Location: LCCOMB_X60_Y55_N22
U_5_rtlc0_85_add_5_ix52_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc0n66(4) = ((U_5_rtlc0n54(4) $ (\U_8_reg_x_4_~q\ $ (nx41062z2)))) # (GND)
-- nx9914z2 = CARRY((U_5_rtlc0n54(4) & ((!nx41062z2) # (!\U_8_reg_x_4_~q\))) # (!U_5_rtlc0n54(4) & (!\U_8_reg_x_4_~q\ & !nx41062z2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => U_5_rtlc0n54(4),
	datab => \U_8_reg_x_4_~q\,
	datad => VCC,
	cin => nx41062z2,
	combout => U_5_rtlc0n66(4),
	cout => nx9914z2);

-- Location: LCCOMB_X60_Y55_N24
U_5_rtlc0_85_add_5_ix56_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc0n66(5) = (U_5_rtlc0n54(5) & ((\U_8_reg_x_5_~q\ & (nx9914z2 & VCC)) # (!\U_8_reg_x_5_~q\ & (!nx9914z2)))) # (!U_5_rtlc0n54(5) & ((\U_8_reg_x_5_~q\ & (!nx9914z2)) # (!\U_8_reg_x_5_~q\ & ((nx9914z2) # (GND)))))
-- nx39291z2 = CARRY((U_5_rtlc0n54(5) & (!\U_8_reg_x_5_~q\ & !nx9914z2)) # (!U_5_rtlc0n54(5) & ((!nx9914z2) # (!\U_8_reg_x_5_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => U_5_rtlc0n54(5),
	datab => \U_8_reg_x_5_~q\,
	datad => VCC,
	cin => nx9914z2,
	combout => U_5_rtlc0n66(5),
	cout => nx39291z2);

-- Location: LCCOMB_X60_Y55_N26
U_5_rtlc0_85_add_5_ix60_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc0n66(6) = ((U_5_rtlc0n54(6) $ (\U_8_reg_x_6_~q\ $ (nx39291z2)))) # (GND)
-- nx54865z2 = CARRY((U_5_rtlc0n54(6) & ((!nx39291z2) # (!\U_8_reg_x_6_~q\))) # (!U_5_rtlc0n54(6) & (!\U_8_reg_x_6_~q\ & !nx39291z2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => U_5_rtlc0n54(6),
	datab => \U_8_reg_x_6_~q\,
	datad => VCC,
	cin => nx39291z2,
	combout => U_5_rtlc0n66(6),
	cout => nx54865z2);

-- Location: LCCOMB_X59_Y55_N18
U_5_rtlc0_84_add_4_ix62_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc0n54(7) = \U_8_reg_x_15_~q\ $ (nx29493z1 $ (!\U_8_reg_x_23_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_8_reg_x_15_~q\,
	datad => \U_8_reg_x_23_~q\,
	cin => nx29493z1,
	combout => U_5_rtlc0n54(7));

-- Location: LCCOMB_X60_Y55_N28
U_5_rtlc0_85_add_5_ix62_fadd : cycloneive_lcell_comb
-- Equation(s):
-- U_5_rtlc0n66(7) = \U_8_reg_x_7_~q\ $ (nx54865z2 $ (U_5_rtlc0n54(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100111100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_8_reg_x_7_~q\,
	datad => U_5_rtlc0n54(7),
	cin => nx54865z2,
	combout => U_5_rtlc0n66(7));

-- Location: LCCOMB_X60_Y55_N8
ix22471z49585 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z334 = (U_5_rtlc0n66(6) & (U_5_rtlc0n66(5) & (U_5_rtlc0n66(4) & U_5_rtlc0n66(7))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => U_5_rtlc0n66(6),
	datab => U_5_rtlc0n66(5),
	datac => U_5_rtlc0n66(4),
	datad => U_5_rtlc0n66(7),
	combout => nx22471z334);

-- Location: LCCOMB_X60_Y55_N10
ix22471z49587 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z340 = (U_5_rtlc0n66(2)) # ((U_5_rtlc0n66(1)) # ((U_5_rtlc0n66(0)) # (U_5_rtlc0n66(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => U_5_rtlc0n66(2),
	datab => U_5_rtlc0n66(1),
	datac => U_5_rtlc0n66(0),
	datad => U_5_rtlc0n66(3),
	combout => nx22471z340);

-- Location: IOIBUF_X87_Y73_N22
vga_next_background_ibuf : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_vga_next_background,
	o => vga_next_background_int);

-- Location: LCCOMB_X63_Y55_N10
ix48711z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx48711z1 = \U_5_modgen_counter_bg_state_reg_q_0_~q\ $ (vga_next_background_int)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_5_modgen_counter_bg_state_reg_q_0_~q\,
	datad => vga_next_background_int,
	combout => nx48711z1);

-- Location: FF_X63_Y55_N11
\U_5_modgen_counter_bg_state_reg_q_0_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => nx48711z1,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_modgen_counter_bg_state_reg_q_0_~q\);

-- Location: LCCOMB_X63_Y55_N28
ix49708z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx49708z1 = \U_5_modgen_counter_bg_state_reg_q_1_~q\ $ (((\U_5_modgen_counter_bg_state_reg_q_0_~q\ & vga_next_background_int)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_5_modgen_counter_bg_state_reg_q_0_~q\,
	datac => \U_5_modgen_counter_bg_state_reg_q_1_~q\,
	datad => vga_next_background_int,
	combout => nx49708z1);

-- Location: FF_X63_Y55_N29
\U_5_modgen_counter_bg_state_reg_q_1_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => nx49708z1,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_modgen_counter_bg_state_reg_q_1_~q\);

-- Location: LCCOMB_X63_Y55_N14
ix50705z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx50705z1 = \U_5_modgen_counter_bg_state_reg_q_2_~q\ $ (((\U_5_modgen_counter_bg_state_reg_q_0_~q\ & (\U_5_modgen_counter_bg_state_reg_q_1_~q\ & vga_next_background_int))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111100011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_5_modgen_counter_bg_state_reg_q_0_~q\,
	datab => \U_5_modgen_counter_bg_state_reg_q_1_~q\,
	datac => \U_5_modgen_counter_bg_state_reg_q_2_~q\,
	datad => vga_next_background_int,
	combout => nx50705z1);

-- Location: FF_X63_Y55_N15
\U_5_modgen_counter_bg_state_reg_q_2_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => nx50705z1,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_modgen_counter_bg_state_reg_q_2_~q\);

-- Location: LCCOMB_X63_Y55_N18
ix22471z49586 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z339 = (!\U_5_modgen_counter_bg_state_reg_q_1_~q\ & (\U_5_modgen_counter_bg_state_reg_q_2_~q\ & !\U_5_modgen_counter_bg_state_reg_q_0_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_5_modgen_counter_bg_state_reg_q_1_~q\,
	datac => \U_5_modgen_counter_bg_state_reg_q_2_~q\,
	datad => \U_5_modgen_counter_bg_state_reg_q_0_~q\,
	combout => nx22471z339);

-- Location: LCCOMB_X63_Y55_N12
ix22471z49584 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z333 = ((nx22471z334 & nx22471z340)) # (!nx22471z339)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx22471z334,
	datac => nx22471z340,
	datad => nx22471z339,
	combout => nx22471z333);

-- Location: LCCOMB_X63_Y55_N8
ix22471z49583 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z332 = (\U_5_modgen_counter_bg_state_reg_q_1_~q\ & (!\U_5_modgen_counter_bg_state_reg_q_2_~q\ & \U_5_modgen_counter_bg_state_reg_q_0_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_5_modgen_counter_bg_state_reg_q_1_~q\,
	datac => \U_5_modgen_counter_bg_state_reg_q_2_~q\,
	datad => \U_5_modgen_counter_bg_state_reg_q_0_~q\,
	combout => nx22471z332);

-- Location: LCCOMB_X63_Y55_N26
ix22471z49578 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z327 = \U_5_modgen_counter_bg_state_reg_q_2_~q\ $ (((\U_5_modgen_counter_bg_state_reg_q_1_~q\) # (\U_5_modgen_counter_bg_state_reg_q_0_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_5_modgen_counter_bg_state_reg_q_1_~q\,
	datac => \U_5_modgen_counter_bg_state_reg_q_2_~q\,
	datad => \U_5_modgen_counter_bg_state_reg_q_0_~q\,
	combout => nx22471z327);

-- Location: LCCOMB_X63_Y55_N6
ix22471z49582 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z331 = (\U_5_modgen_counter_bg_state_reg_q_0_~q\ & ((\U_5_modgen_counter_bg_state_reg_q_2_~q\ & ((!\reg_q_1_~q\))) # (!\U_5_modgen_counter_bg_state_reg_q_2_~q\ & (\U_5_modgen_counter_bg_state_reg_q_1_~q\)))) # 
-- (!\U_5_modgen_counter_bg_state_reg_q_0_~q\ & ((\U_5_modgen_counter_bg_state_reg_q_1_~q\ $ (\U_5_modgen_counter_bg_state_reg_q_2_~q\)) # (!\reg_q_1_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001110011111101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_5_modgen_counter_bg_state_reg_q_0_~q\,
	datab => \U_5_modgen_counter_bg_state_reg_q_1_~q\,
	datac => \U_5_modgen_counter_bg_state_reg_q_2_~q\,
	datad => \reg_q_1_~q\,
	combout => nx22471z331);

-- Location: LCCOMB_X63_Y55_N30
ix22471z49581 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z330 = (nx22471z333 & (!nx22471z332 & (nx22471z327 & nx22471z331)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z333,
	datab => nx22471z332,
	datac => nx22471z327,
	datad => nx22471z331,
	combout => nx22471z330);

-- Location: LCCOMB_X63_Y55_N4
ix22471z49580 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z329 = (!\U_5_modgen_counter_bg_state_reg_q_1_~q\ & (!\U_5_modgen_counter_bg_state_reg_q_2_~q\ & \U_5_modgen_counter_bg_state_reg_q_0_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_5_modgen_counter_bg_state_reg_q_1_~q\,
	datac => \U_5_modgen_counter_bg_state_reg_q_2_~q\,
	datad => \U_5_modgen_counter_bg_state_reg_q_0_~q\,
	combout => nx22471z329);

-- Location: LCCOMB_X61_Y56_N14
\U_5_reg_random_sample_22_~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_reg_random_sample_22_~0_combout\ = !\U_8_reg_x_22_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_8_reg_x_22_~q\,
	combout => \U_5_reg_random_sample_22_~0_combout\);

-- Location: IOIBUF_X58_Y73_N8
vga_background_magic_ibuf : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_vga_background_magic,
	o => vga_background_magic_int);

-- Location: FF_X61_Y56_N15
\U_5_reg_random_sample_22_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_5_reg_random_sample_22_~0_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_22_~q\);

-- Location: FF_X62_Y56_N21
\U_5_reg_random_sample_7_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	asdata => \U_8_reg_x_7_~q\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_7_~q\);

-- Location: FF_X62_Y56_N11
\U_5_reg_random_sample_37_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	asdata => \U_8_reg_x_37_~q\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_37_~q\);

-- Location: LCCOMB_X62_Y56_N2
\U_5_reg_random_sample_52_~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_reg_random_sample_52_~0_combout\ = !\U_8_reg_x_52_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_8_reg_x_52_~q\,
	combout => \U_5_reg_random_sample_52_~0_combout\);

-- Location: FF_X62_Y56_N3
\U_5_reg_random_sample_52_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_5_reg_random_sample_52_~0_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_52_~q\);

-- Location: LCCOMB_X62_Y56_N10
ix22471z49589 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z345 = (\reg_q_0_~q\ & ((\reg_q_1_~q\) # ((\U_5_reg_random_sample_37_~q\)))) # (!\reg_q_0_~q\ & (!\reg_q_1_~q\ & ((\U_5_reg_random_sample_52_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_0_~q\,
	datab => \reg_q_1_~q\,
	datac => \U_5_reg_random_sample_37_~q\,
	datad => \U_5_reg_random_sample_52_~q\,
	combout => nx22471z345);

-- Location: LCCOMB_X62_Y56_N20
ix22471z49588 : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_random_lines_bg_7_\ = (\reg_q_1_~q\ & ((nx22471z345 & ((\U_5_reg_random_sample_7_~q\))) # (!nx22471z345 & (\U_5_reg_random_sample_22_~q\)))) # (!\reg_q_1_~q\ & (((nx22471z345))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_5_reg_random_sample_22_~q\,
	datab => \reg_q_1_~q\,
	datac => \U_5_reg_random_sample_7_~q\,
	datad => nx22471z345,
	combout => \U_5_random_lines_bg_7_\);

-- Location: LCCOMB_X62_Y56_N30
ix22471z49579 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z328 = (nx22471z330 & ((\U_8_reg_x_7_~q\) # ((nx22471z329 & \U_5_random_lines_bg_7_\)))) # (!nx22471z330 & (nx22471z329 & ((\U_5_random_lines_bg_7_\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z330,
	datab => nx22471z329,
	datac => \U_8_reg_x_7_~q\,
	datad => \U_5_random_lines_bg_7_\,
	combout => nx22471z328);

-- Location: LCCOMB_X63_Y55_N24
ix22471z49577 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z326 = (nx22471z47) # (\U_5_modgen_counter_bg_state_reg_q_2_~q\ $ (((\U_5_modgen_counter_bg_state_reg_q_1_~q\) # (\U_5_modgen_counter_bg_state_reg_q_0_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z47,
	datab => \U_5_modgen_counter_bg_state_reg_q_1_~q\,
	datac => \U_5_modgen_counter_bg_state_reg_q_2_~q\,
	datad => \U_5_modgen_counter_bg_state_reg_q_0_~q\,
	combout => nx22471z326);

-- Location: LCCOMB_X62_Y56_N24
ix22471z49576 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z325 = ((!nx22471z327 & (\reg_q_9__dup_2~q\ & \reg_q_1_~q\))) # (!nx22471z326)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111001100110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z327,
	datab => nx22471z326,
	datac => \reg_q_9__dup_2~q\,
	datad => \reg_q_1_~q\,
	combout => nx22471z325);

-- Location: LCCOMB_X62_Y56_N16
ix22471z49575 : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_vga_rgb_5n15ss1_7_\ = (nx22471z328) # ((nx22471z325) # ((\U_5_reg_random_sample_7_~q\ & nx22471z332)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z328,
	datab => \U_5_reg_random_sample_7_~q\,
	datac => nx22471z332,
	datad => nx22471z325,
	combout => \U_5_vga_rgb_5n15ss1_7_\);

-- Location: LCCOMB_X61_Y59_N0
ix22471z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx22471z1 = (nx22471z2 & (!nx22471z112)) # (!nx22471z2 & ((\U_5_vga_rgb_5n15ss1_7_\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111100001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx22471z2,
	datac => nx22471z112,
	datad => \U_5_vga_rgb_5n15ss1_7_\,
	combout => nx22471z1);

-- Location: FF_X61_Y59_N1
\U_5_reg_vga_rgb_7_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => nx22471z1,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_vga_rgb_7_~q\);

-- Location: LCCOMB_X61_Y59_N8
\U_7_reg_vga_b_7_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_7_reg_vga_b_7_~feeder_combout\ = \U_5_reg_vga_rgb_7_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_5_reg_vga_rgb_7_~q\,
	combout => \U_7_reg_vga_b_7_~feeder_combout\);

-- Location: FF_X61_Y59_N9
\U_7_reg_vga_b_7_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_7_reg_vga_b_7_~feeder_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_7_reg_vga_b_7_~q\);

-- Location: LCCOMB_X61_Y56_N2
\U_5_reg_random_sample_6_~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_reg_random_sample_6_~0_combout\ = !\U_8_reg_x_6_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_8_reg_x_6_~q\,
	combout => \U_5_reg_random_sample_6_~0_combout\);

-- Location: FF_X61_Y56_N3
\U_5_reg_random_sample_6_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_5_reg_random_sample_6_~0_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_6_~q\);

-- Location: FF_X61_Y56_N11
\U_5_reg_random_sample_21_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	asdata => \U_8_reg_x_21_~q\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_21_~q\);

-- Location: FF_X62_Y56_N19
\U_5_reg_random_sample_51_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	asdata => \U_8_reg_x_51_~q\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_51_~q\);

-- Location: LCCOMB_X61_Y56_N0
\U_5_reg_random_sample_36_~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_reg_random_sample_36_~0_combout\ = !\U_8_reg_x_36_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_8_reg_x_36_~q\,
	combout => \U_5_reg_random_sample_36_~0_combout\);

-- Location: FF_X61_Y56_N1
\U_5_reg_random_sample_36_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_5_reg_random_sample_36_~0_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_36_~q\);

-- Location: LCCOMB_X62_Y56_N18
ix23468z49274 : cycloneive_lcell_comb
-- Equation(s):
-- nx23468z4 = (\reg_q_0_~q\ & ((\reg_q_1_~q\) # ((\U_5_reg_random_sample_36_~q\)))) # (!\reg_q_0_~q\ & (!\reg_q_1_~q\ & (\U_5_reg_random_sample_51_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_0_~q\,
	datab => \reg_q_1_~q\,
	datac => \U_5_reg_random_sample_51_~q\,
	datad => \U_5_reg_random_sample_36_~q\,
	combout => nx23468z4);

-- Location: LCCOMB_X61_Y56_N10
ix23468z49273 : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_random_lines_bg_6_\ = (\reg_q_1_~q\ & ((nx23468z4 & (\U_5_reg_random_sample_6_~q\)) # (!nx23468z4 & ((\U_5_reg_random_sample_21_~q\))))) # (!\reg_q_1_~q\ & (((nx23468z4))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_1_~q\,
	datab => \U_5_reg_random_sample_6_~q\,
	datac => \U_5_reg_random_sample_21_~q\,
	datad => nx23468z4,
	combout => \U_5_random_lines_bg_6_\);

-- Location: LCCOMB_X61_Y56_N12
ix23468z49272 : cycloneive_lcell_comb
-- Equation(s):
-- nx23468z3 = (\U_5_random_lines_bg_6_\ & ((nx22471z329) # ((!\U_8_reg_x_6_~q\ & nx22471z330)))) # (!\U_5_random_lines_bg_6_\ & (!\U_8_reg_x_6_~q\ & ((nx22471z330))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011001110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_5_random_lines_bg_6_\,
	datab => \U_8_reg_x_6_~q\,
	datac => nx22471z329,
	datad => nx22471z330,
	combout => nx23468z3);

-- Location: LCCOMB_X61_Y56_N8
ix23468z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx23468z2 = ((\reg_q_8__dup_3~q\ & (\reg_q_1_~q\ & !nx22471z327))) # (!nx22471z326)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010111010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z326,
	datab => \reg_q_8__dup_3~q\,
	datac => \reg_q_1_~q\,
	datad => nx22471z327,
	combout => nx23468z2);

-- Location: LCCOMB_X61_Y56_N22
ix23468z49270 : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_vga_rgb_5n15ss1_6_\ = (nx23468z3) # ((nx23468z2) # ((nx22471z332 & \U_5_reg_random_sample_6_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx23468z3,
	datab => nx22471z332,
	datac => nx23468z2,
	datad => \U_5_reg_random_sample_6_~q\,
	combout => \U_5_vga_rgb_5n15ss1_6_\);

-- Location: LCCOMB_X61_Y59_N2
ix23468z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx23468z1 = (nx22471z2 & (!nx22471z112)) # (!nx22471z2 & ((\U_5_vga_rgb_5n15ss1_6_\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111100001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx22471z2,
	datac => nx22471z112,
	datad => \U_5_vga_rgb_5n15ss1_6_\,
	combout => nx23468z1);

-- Location: FF_X61_Y59_N3
\U_5_reg_vga_rgb_6_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => nx23468z1,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_vga_rgb_6_~q\);

-- Location: LCCOMB_X61_Y59_N26
\U_7_reg_vga_b_6_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_7_reg_vga_b_6_~feeder_combout\ = \U_5_reg_vga_rgb_6_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_5_reg_vga_rgb_6_~q\,
	combout => \U_7_reg_vga_b_6_~feeder_combout\);

-- Location: FF_X61_Y59_N27
\U_7_reg_vga_b_6_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_7_reg_vga_b_6_~feeder_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_7_reg_vga_b_6_~q\);

-- Location: LCCOMB_X58_Y54_N2
\U_5_reg_random_sample_20_~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_reg_random_sample_20_~0_combout\ = !\U_8_reg_x_20_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_8_reg_x_20_~q\,
	combout => \U_5_reg_random_sample_20_~0_combout\);

-- Location: FF_X58_Y54_N3
\U_5_reg_random_sample_20_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_5_reg_random_sample_20_~0_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_20_~q\);

-- Location: FF_X62_Y56_N9
\U_5_reg_random_sample_5_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	asdata => \U_8_reg_x_5_~q\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_5_~q\);

-- Location: FF_X62_Y56_N7
\U_5_reg_random_sample_35_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	asdata => \U_8_reg_x_35_~q\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_35_~q\);

-- Location: LCCOMB_X62_Y56_N12
\U_5_reg_random_sample_50_~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_reg_random_sample_50_~0_combout\ = !\U_8_reg_x_50_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_8_reg_x_50_~q\,
	combout => \U_5_reg_random_sample_50_~0_combout\);

-- Location: FF_X62_Y56_N13
\U_5_reg_random_sample_50_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_5_reg_random_sample_50_~0_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_50_~q\);

-- Location: LCCOMB_X62_Y56_N6
ix24465z49274 : cycloneive_lcell_comb
-- Equation(s):
-- nx24465z4 = (\reg_q_0_~q\ & ((\reg_q_1_~q\) # ((\U_5_reg_random_sample_35_~q\)))) # (!\reg_q_0_~q\ & (!\reg_q_1_~q\ & ((\U_5_reg_random_sample_50_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_0_~q\,
	datab => \reg_q_1_~q\,
	datac => \U_5_reg_random_sample_35_~q\,
	datad => \U_5_reg_random_sample_50_~q\,
	combout => nx24465z4);

-- Location: LCCOMB_X62_Y56_N8
ix24465z49273 : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_random_lines_bg_5_\ = (\reg_q_1_~q\ & ((nx24465z4 & ((\U_5_reg_random_sample_5_~q\))) # (!nx24465z4 & (\U_5_reg_random_sample_20_~q\)))) # (!\reg_q_1_~q\ & (((nx24465z4))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_5_reg_random_sample_20_~q\,
	datab => \reg_q_1_~q\,
	datac => \U_5_reg_random_sample_5_~q\,
	datad => nx24465z4,
	combout => \U_5_random_lines_bg_5_\);

-- Location: LCCOMB_X62_Y56_N26
ix24465z49272 : cycloneive_lcell_comb
-- Equation(s):
-- nx24465z3 = (nx22471z330 & ((\U_8_reg_x_5_~q\) # ((nx22471z329 & \U_5_random_lines_bg_5_\)))) # (!nx22471z330 & (nx22471z329 & ((\U_5_random_lines_bg_5_\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z330,
	datab => nx22471z329,
	datac => \U_8_reg_x_5_~q\,
	datad => \U_5_random_lines_bg_5_\,
	combout => nx24465z3);

-- Location: LCCOMB_X62_Y56_N28
ix24465z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx24465z2 = ((!nx22471z327 & (\reg_q_1_~q\ & \reg_q_7__dup_4~q\))) # (!nx22471z326)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z327,
	datab => \reg_q_1_~q\,
	datac => nx22471z326,
	datad => \reg_q_7__dup_4~q\,
	combout => nx24465z2);

-- Location: LCCOMB_X62_Y56_N4
ix24465z49270 : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_vga_rgb_5n15ss1_5_\ = (nx24465z3) # ((nx24465z2) # ((\U_5_reg_random_sample_5_~q\ & nx22471z332)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx24465z3,
	datab => \U_5_reg_random_sample_5_~q\,
	datac => nx22471z332,
	datad => nx24465z2,
	combout => \U_5_vga_rgb_5n15ss1_5_\);

-- Location: LCCOMB_X61_Y59_N12
ix24465z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx24465z1 = (nx22471z2 & (!nx22471z112)) # (!nx22471z2 & ((\U_5_vga_rgb_5n15ss1_5_\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111100001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx22471z2,
	datac => nx22471z112,
	datad => \U_5_vga_rgb_5n15ss1_5_\,
	combout => nx24465z1);

-- Location: FF_X61_Y59_N13
\U_5_reg_vga_rgb_5_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => nx24465z1,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_vga_rgb_5_~q\);

-- Location: LCCOMB_X61_Y59_N28
\U_7_reg_vga_b_5_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_7_reg_vga_b_5_~feeder_combout\ = \U_5_reg_vga_rgb_5_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_5_reg_vga_rgb_5_~q\,
	combout => \U_7_reg_vga_b_5_~feeder_combout\);

-- Location: FF_X61_Y59_N29
\U_7_reg_vga_b_5_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_7_reg_vga_b_5_~feeder_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_7_reg_vga_b_5_~q\);

-- Location: LCCOMB_X61_Y56_N6
\U_5_reg_random_sample_4_~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_reg_random_sample_4_~0_combout\ = !\U_8_reg_x_4_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_8_reg_x_4_~q\,
	combout => \U_5_reg_random_sample_4_~0_combout\);

-- Location: FF_X61_Y56_N7
\U_5_reg_random_sample_4_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_5_reg_random_sample_4_~0_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_4_~q\);

-- Location: LCCOMB_X61_Y56_N20
\U_5_reg_random_sample_49_~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_reg_random_sample_49_~0_combout\ = !\U_8_reg_x_49_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_8_reg_x_49_~q\,
	combout => \U_5_reg_random_sample_49_~0_combout\);

-- Location: FF_X61_Y56_N21
\U_5_reg_random_sample_49_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_5_reg_random_sample_49_~0_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_49_~q\);

-- Location: FF_X61_Y56_N19
\U_5_reg_random_sample_34_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	asdata => \U_8_reg_x_34_~q\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_34_~q\);

-- Location: LCCOMB_X61_Y56_N18
ix25462z49274 : cycloneive_lcell_comb
-- Equation(s):
-- nx25462z4 = (\reg_q_1_~q\ & (((\reg_q_0_~q\)))) # (!\reg_q_1_~q\ & ((\reg_q_0_~q\ & ((\U_5_reg_random_sample_34_~q\))) # (!\reg_q_0_~q\ & (\U_5_reg_random_sample_49_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_1_~q\,
	datab => \U_5_reg_random_sample_49_~q\,
	datac => \U_5_reg_random_sample_34_~q\,
	datad => \reg_q_0_~q\,
	combout => nx25462z4);

-- Location: FF_X61_Y56_N5
\U_5_reg_random_sample_19_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	asdata => \U_8_reg_x_19_~q\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_19_~q\);

-- Location: LCCOMB_X61_Y56_N4
ix25462z49273 : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_random_lines_bg_4_\ = (\reg_q_1_~q\ & ((nx25462z4 & ((\U_5_reg_random_sample_4_~q\))) # (!nx25462z4 & (\U_5_reg_random_sample_19_~q\)))) # (!\reg_q_1_~q\ & (nx25462z4))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110001100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_1_~q\,
	datab => nx25462z4,
	datac => \U_5_reg_random_sample_19_~q\,
	datad => \U_5_reg_random_sample_4_~q\,
	combout => \U_5_random_lines_bg_4_\);

-- Location: LCCOMB_X61_Y56_N30
ix25462z49272 : cycloneive_lcell_comb
-- Equation(s):
-- nx25462z3 = (\U_8_reg_x_4_~q\ & (nx22471z329 & (\U_5_random_lines_bg_4_\))) # (!\U_8_reg_x_4_~q\ & ((nx22471z330) # ((nx22471z329 & \U_5_random_lines_bg_4_\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101010111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_4_~q\,
	datab => nx22471z329,
	datac => \U_5_random_lines_bg_4_\,
	datad => nx22471z330,
	combout => nx25462z3);

-- Location: LCCOMB_X61_Y56_N16
ix25462z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx25462z2 = ((\reg_q_6__dup_5~q\ & (\reg_q_1_~q\ & !nx22471z327))) # (!nx22471z326)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010111010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z326,
	datab => \reg_q_6__dup_5~q\,
	datac => \reg_q_1_~q\,
	datad => nx22471z327,
	combout => nx25462z2);

-- Location: LCCOMB_X61_Y56_N24
ix25462z49270 : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_vga_rgb_5n15ss1_4_\ = (nx25462z3) # ((nx25462z2) # ((\U_5_reg_random_sample_4_~q\ & nx22471z332)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_5_reg_random_sample_4_~q\,
	datab => nx22471z332,
	datac => nx25462z3,
	datad => nx25462z2,
	combout => \U_5_vga_rgb_5n15ss1_4_\);

-- Location: LCCOMB_X61_Y59_N6
ix25462z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx25462z1 = (nx22471z2 & (!nx22471z112)) # (!nx22471z2 & ((\U_5_vga_rgb_5n15ss1_4_\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111100001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx22471z2,
	datac => nx22471z112,
	datad => \U_5_vga_rgb_5n15ss1_4_\,
	combout => nx25462z1);

-- Location: FF_X61_Y59_N7
\U_5_reg_vga_rgb_4_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => nx25462z1,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_vga_rgb_4_~q\);

-- Location: LCCOMB_X61_Y59_N22
\U_7_reg_vga_b_4_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_7_reg_vga_b_4_~feeder_combout\ = \U_5_reg_vga_rgb_4_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_5_reg_vga_rgb_4_~q\,
	combout => \U_7_reg_vga_b_4_~feeder_combout\);

-- Location: FF_X61_Y59_N23
\U_7_reg_vga_b_4_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_7_reg_vga_b_4_~feeder_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_7_reg_vga_b_4_~q\);

-- Location: LCCOMB_X59_Y54_N8
\U_5_reg_random_sample_33_~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_reg_random_sample_33_~0_combout\ = !\U_8_reg_x_33_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_8_reg_x_33_~q\,
	combout => \U_5_reg_random_sample_33_~0_combout\);

-- Location: FF_X59_Y54_N9
\U_5_reg_random_sample_33_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_5_reg_random_sample_33_~0_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_33_~q\);

-- Location: FF_X59_Y54_N11
\U_5_reg_random_sample_48_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	asdata => \U_8_reg_x_48_~q\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_48_~q\);

-- Location: LCCOMB_X59_Y54_N10
ix26459z49274 : cycloneive_lcell_comb
-- Equation(s):
-- nx26459z4 = (\reg_q_1_~q\ & (((\reg_q_0_~q\)))) # (!\reg_q_1_~q\ & ((\reg_q_0_~q\ & (\U_5_reg_random_sample_33_~q\)) # (!\reg_q_0_~q\ & ((\U_5_reg_random_sample_48_~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_1_~q\,
	datab => \U_5_reg_random_sample_33_~q\,
	datac => \U_5_reg_random_sample_48_~q\,
	datad => \reg_q_0_~q\,
	combout => nx26459z4);

-- Location: FF_X59_Y54_N5
\U_5_reg_random_sample_18_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	asdata => \U_8_reg_x_18_~q\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_18_~q\);

-- Location: LCCOMB_X59_Y54_N2
\U_5_reg_random_sample_3_~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_reg_random_sample_3_~0_combout\ = !\U_8_reg_x_3_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_8_reg_x_3_~q\,
	combout => \U_5_reg_random_sample_3_~0_combout\);

-- Location: FF_X59_Y54_N3
\U_5_reg_random_sample_3_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_5_reg_random_sample_3_~0_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_3_~q\);

-- Location: LCCOMB_X59_Y54_N4
ix26459z49273 : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_random_lines_bg_3_\ = (nx26459z4 & (((\U_5_reg_random_sample_3_~q\)) # (!\reg_q_1_~q\))) # (!nx26459z4 & (\reg_q_1_~q\ & (\U_5_reg_random_sample_18_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101001100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx26459z4,
	datab => \reg_q_1_~q\,
	datac => \U_5_reg_random_sample_18_~q\,
	datad => \U_5_reg_random_sample_3_~q\,
	combout => \U_5_random_lines_bg_3_\);

-- Location: LCCOMB_X59_Y54_N22
ix26459z49272 : cycloneive_lcell_comb
-- Equation(s):
-- nx26459z3 = (nx22471z329 & ((\U_5_random_lines_bg_3_\) # ((nx22471z330 & !\U_8_reg_x_3_~q\)))) # (!nx22471z329 & (((nx22471z330 & !\U_8_reg_x_3_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100011111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z329,
	datab => \U_5_random_lines_bg_3_\,
	datac => nx22471z330,
	datad => \U_8_reg_x_3_~q\,
	combout => nx26459z3);

-- Location: LCCOMB_X59_Y54_N16
ix26459z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx26459z2 = ((\reg_q_1_~q\ & (!nx22471z327 & \reg_q_5__dup_6~q\))) # (!nx22471z326)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101110101010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z326,
	datab => \reg_q_1_~q\,
	datac => nx22471z327,
	datad => \reg_q_5__dup_6~q\,
	combout => nx26459z2);

-- Location: LCCOMB_X59_Y54_N0
ix26459z49270 : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_vga_rgb_5n15ss1_3_\ = (nx26459z3) # ((nx26459z2) # ((\U_5_reg_random_sample_3_~q\ & nx22471z332)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx26459z3,
	datab => \U_5_reg_random_sample_3_~q\,
	datac => nx22471z332,
	datad => nx26459z2,
	combout => \U_5_vga_rgb_5n15ss1_3_\);

-- Location: LCCOMB_X61_Y59_N16
ix26459z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx26459z1 = (nx22471z2 & (!nx22471z112)) # (!nx22471z2 & ((\U_5_vga_rgb_5n15ss1_3_\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111100001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx22471z2,
	datac => nx22471z112,
	datad => \U_5_vga_rgb_5n15ss1_3_\,
	combout => nx26459z1);

-- Location: FF_X61_Y59_N17
\U_5_reg_vga_rgb_3_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => nx26459z1,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_vga_rgb_3_~q\);

-- Location: LCCOMB_X61_Y59_N24
\U_7_reg_vga_b_3_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_7_reg_vga_b_3_~feeder_combout\ = \U_5_reg_vga_rgb_3_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_5_reg_vga_rgb_3_~q\,
	combout => \U_7_reg_vga_b_3_~feeder_combout\);

-- Location: FF_X61_Y59_N25
\U_7_reg_vga_b_3_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_7_reg_vga_b_3_~feeder_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_7_reg_vga_b_3_~q\);

-- Location: LCCOMB_X60_Y55_N4
ix27456z49273 : cycloneive_lcell_comb
-- Equation(s):
-- nx27456z5 = ((!nx22471z327 & (\reg_q_1_~q\ & \reg_q_4__dup_7~q\))) # (!nx22471z326)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111001100110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z327,
	datab => nx22471z326,
	datac => \reg_q_1_~q\,
	datad => \reg_q_4__dup_7~q\,
	combout => nx27456z5);

-- Location: FF_X62_Y55_N1
\U_5_reg_random_sample_2_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	asdata => \U_8_reg_x_2_~q\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_2_~q\);

-- Location: LCCOMB_X63_Y55_N16
ix27456z49272 : cycloneive_lcell_comb
-- Equation(s):
-- nx27456z4 = (nx22471z329) # ((nx22471z339 & ((!nx22471z334) # (!nx22471z340))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111011111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z340,
	datab => nx22471z334,
	datac => nx22471z329,
	datad => nx22471z339,
	combout => nx27456z4);

-- Location: LCCOMB_X61_Y55_N8
ix27456z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx27456z3 = (!nx27456z4 & (nx22471z327 & !nx22471z332))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx27456z4,
	datac => nx22471z327,
	datad => nx22471z332,
	combout => nx27456z3);

-- Location: LCCOMB_X62_Y55_N0
ix27456z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx27456z2 = (\U_8_reg_x_2_~q\ & ((nx27456z3) # ((nx22471z332 & \U_5_reg_random_sample_2_~q\)))) # (!\U_8_reg_x_2_~q\ & (nx22471z332 & (\U_5_reg_random_sample_2_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_2_~q\,
	datab => nx22471z332,
	datac => \U_5_reg_random_sample_2_~q\,
	datad => nx27456z3,
	combout => nx27456z2);

-- Location: LCCOMB_X61_Y59_N18
ix27456z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx27456z1 = (nx22471z2 & (((!nx22471z112)))) # (!nx22471z2 & ((nx27456z5) # ((nx27456z2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111100101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx27456z5,
	datab => nx22471z2,
	datac => nx22471z112,
	datad => nx27456z2,
	combout => nx27456z1);

-- Location: FF_X61_Y59_N19
\U_5_reg_vga_rgb_2_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => nx27456z1,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_vga_rgb_2_~q\);

-- Location: LCCOMB_X61_Y59_N10
\U_7_reg_vga_b_2_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_7_reg_vga_b_2_~feeder_combout\ = \U_5_reg_vga_rgb_2_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_5_reg_vga_rgb_2_~q\,
	combout => \U_7_reg_vga_b_2_~feeder_combout\);

-- Location: FF_X61_Y59_N11
\U_7_reg_vga_b_2_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_7_reg_vga_b_2_~feeder_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_7_reg_vga_b_2_~q\);

-- Location: LCCOMB_X62_Y55_N2
\U_5_reg_random_sample_1_~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_reg_random_sample_1_~0_combout\ = !\U_8_reg_x_1_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_8_reg_x_1_~q\,
	combout => \U_5_reg_random_sample_1_~0_combout\);

-- Location: FF_X62_Y55_N3
\U_5_reg_random_sample_1_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_5_reg_random_sample_1_~0_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_1_~q\);

-- Location: LCCOMB_X62_Y55_N10
ix28453z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx28453z2 = (nx27456z3 & (((nx22471z332 & \U_5_reg_random_sample_1_~q\)) # (!\U_8_reg_x_1_~q\))) # (!nx27456z3 & (nx22471z332 & ((\U_5_reg_random_sample_1_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx27456z3,
	datab => nx22471z332,
	datac => \U_8_reg_x_1_~q\,
	datad => \U_5_reg_random_sample_1_~q\,
	combout => nx28453z2);

-- Location: LCCOMB_X60_Y55_N6
ix28453z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx28453z3 = ((!nx22471z327 & (\reg_q_1_~q\ & \reg_q_3__dup_8~q\))) # (!nx22471z326)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111001100110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z327,
	datab => nx22471z326,
	datac => \reg_q_1_~q\,
	datad => \reg_q_3__dup_8~q\,
	combout => nx28453z3);

-- Location: LCCOMB_X61_Y59_N4
ix28453z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx28453z1 = (nx22471z2 & (((!nx22471z112)))) # (!nx22471z2 & ((nx28453z2) # ((nx28453z3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111100101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx28453z2,
	datab => nx22471z2,
	datac => nx22471z112,
	datad => nx28453z3,
	combout => nx28453z1);

-- Location: FF_X61_Y59_N5
\U_5_reg_vga_rgb_1_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => nx28453z1,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_vga_rgb_1_~q\);

-- Location: FF_X61_Y59_N21
\U_7_reg_vga_b_1_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	asdata => \U_5_reg_vga_rgb_1_~q\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_7_reg_vga_b_1_~q\);

-- Location: LCCOMB_X60_Y55_N0
ix29450z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z3 = ((!nx22471z327 & (\reg_q_1_~q\ & \reg_q_2__dup_9~q\))) # (!nx22471z326)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111001100110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z327,
	datab => nx22471z326,
	datac => \reg_q_1_~q\,
	datad => \reg_q_2__dup_9~q\,
	combout => nx29450z3);

-- Location: FF_X61_Y55_N19
\U_5_reg_random_sample_0_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	asdata => \U_8_reg_x_0_~q\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_0_~q\);

-- Location: LCCOMB_X61_Y55_N18
ix29450z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z2 = (\U_8_reg_x_0_~q\ & ((nx27456z3) # ((\U_5_reg_random_sample_0_~q\ & nx22471z332)))) # (!\U_8_reg_x_0_~q\ & (((\U_5_reg_random_sample_0_~q\ & nx22471z332))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_0_~q\,
	datab => nx27456z3,
	datac => \U_5_reg_random_sample_0_~q\,
	datad => nx22471z332,
	combout => nx29450z2);

-- Location: LCCOMB_X61_Y59_N30
ix29450z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx29450z1 = (nx22471z2 & (((!nx22471z112)))) # (!nx22471z2 & ((nx29450z3) # ((nx29450z2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111100101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx29450z3,
	datab => nx22471z2,
	datac => nx22471z112,
	datad => nx29450z2,
	combout => nx29450z1);

-- Location: FF_X61_Y59_N31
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

-- Location: FF_X61_Y59_N15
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

-- Location: LCCOMB_X63_Y48_N22
ix55169z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx55169z3 = (nx52268z6) # ((\reg_q_10_~q\) # ((\reg_q_11_~q\) # (!reset_n_int)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx52268z6,
	datab => \reg_q_10_~q\,
	datac => \reg_q_11_~q\,
	datad => reset_n_int,
	combout => nx55169z3);

-- Location: LCCOMB_X63_Y48_N12
ix55169z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx55169z5 = ((nx22471z33) # ((nx22471z68) # (nx22471z6))) # (!nx22471z47)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z47,
	datab => nx22471z33,
	datac => nx22471z68,
	datad => nx22471z6,
	combout => nx55169z5);

-- Location: LCCOMB_X63_Y48_N16
ix55169z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx55169z4 = ((!nx22471z19 & ((!nx55169z5) # (!nx52268z6)))) # (!reset_n_int)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011011101110111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z19,
	datab => reset_n_int,
	datac => nx52268z6,
	datad => nx55169z5,
	combout => nx55169z4);

-- Location: LCCOMB_X63_Y48_N0
U_4_lat_vblank : cycloneive_lcell_comb
-- Equation(s):
-- \U_4_lat_vblank~combout\ = (nx55169z4 & (nx55169z3)) # (!nx55169z4 & ((\U_4_lat_vblank~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx55169z3,
	datac => \U_4_lat_vblank~combout\,
	datad => nx55169z4,
	combout => \U_4_lat_vblank~combout\);

-- Location: LCCOMB_X63_Y52_N10
\U_2_reg_hblank~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_2_reg_hblank~0_combout\ = !nx22471z9

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => nx22471z9,
	combout => \U_2_reg_hblank~0_combout\);

-- Location: FF_X63_Y52_N11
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

-- Location: LCCOMB_X63_Y52_N16
ix48927z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx48927z1 = (!\U_4_lat_vblank~combout\ & \U_2_reg_hblank~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_4_lat_vblank~combout\,
	datad => \U_2_reg_hblank~q\,
	combout => nx48927z1);

-- Location: FF_X63_Y52_N17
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

-- Location: LCCOMB_X62_Y54_N28
\U_5_reg_random_sample_12_~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_reg_random_sample_12_~0_combout\ = !\U_8_reg_x_12_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_8_reg_x_12_~q\,
	combout => \U_5_reg_random_sample_12_~0_combout\);

-- Location: FF_X62_Y54_N29
\U_5_reg_random_sample_12_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_5_reg_random_sample_12_~0_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_12_~q\);

-- Location: FF_X62_Y54_N23
\U_5_reg_random_sample_27_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	asdata => \U_8_reg_x_27_~q\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_27_~q\);

-- Location: FF_X62_Y54_N13
\U_5_reg_random_sample_57_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	asdata => \U_8_reg_x_57_~q\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_57_~q\);

-- Location: LCCOMB_X62_Y54_N18
\U_5_reg_random_sample_42_~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_reg_random_sample_42_~0_combout\ = !\U_8_reg_x_42_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_8_reg_x_42_~q\,
	combout => \U_5_reg_random_sample_42_~0_combout\);

-- Location: FF_X62_Y54_N19
\U_5_reg_random_sample_42_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_5_reg_random_sample_42_~0_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_42_~q\);

-- Location: LCCOMB_X62_Y54_N12
ix21452z49275 : cycloneive_lcell_comb
-- Equation(s):
-- nx21452z5 = (\reg_q_1_~q\ & (\reg_q_0_~q\)) # (!\reg_q_1_~q\ & ((\reg_q_0_~q\ & ((\U_5_reg_random_sample_42_~q\))) # (!\reg_q_0_~q\ & (\U_5_reg_random_sample_57_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_1_~q\,
	datab => \reg_q_0_~q\,
	datac => \U_5_reg_random_sample_57_~q\,
	datad => \U_5_reg_random_sample_42_~q\,
	combout => nx21452z5);

-- Location: LCCOMB_X62_Y54_N22
ix21452z49274 : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_random_lines_bg_15_\ = (\reg_q_1_~q\ & ((nx21452z5 & (\U_5_reg_random_sample_12_~q\)) # (!nx21452z5 & ((\U_5_reg_random_sample_27_~q\))))) # (!\reg_q_1_~q\ & (((nx21452z5))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_1_~q\,
	datab => \U_5_reg_random_sample_12_~q\,
	datac => \U_5_reg_random_sample_27_~q\,
	datad => nx21452z5,
	combout => \U_5_random_lines_bg_15_\);

-- Location: FF_X61_Y52_N15
\U_5_reg_random_sample_15_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	asdata => \U_8_reg_x_15_~q\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_15_~q\);

-- Location: LCCOMB_X63_Y55_N2
ix21452z49272 : cycloneive_lcell_comb
-- Equation(s):
-- nx21452z3 = (nx22471z333 & (!\U_5_modgen_counter_bg_state_reg_q_0_~q\ & (\U_5_modgen_counter_bg_state_reg_q_1_~q\ $ (\U_5_modgen_counter_bg_state_reg_q_2_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z333,
	datab => \U_5_modgen_counter_bg_state_reg_q_1_~q\,
	datac => \U_5_modgen_counter_bg_state_reg_q_2_~q\,
	datad => \U_5_modgen_counter_bg_state_reg_q_0_~q\,
	combout => nx21452z3);

-- Location: LCCOMB_X62_Y54_N8
ix21452z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx21452z2 = (\U_5_reg_random_sample_15_~q\ & ((nx22471z332) # ((\U_8_reg_x_15_~q\ & nx21452z3)))) # (!\U_5_reg_random_sample_15_~q\ & (\U_8_reg_x_15_~q\ & (nx21452z3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_5_reg_random_sample_15_~q\,
	datab => \U_8_reg_x_15_~q\,
	datac => nx21452z3,
	datad => nx22471z332,
	combout => nx21452z2);

-- Location: LCCOMB_X62_Y54_N2
ix21452z49273 : cycloneive_lcell_comb
-- Equation(s):
-- nx21452z4 = (!nx22471z327 & (\reg_q_0_~q\ & (!\reg_q_1_~q\ & \reg_q_9__dup_2~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z327,
	datab => \reg_q_0_~q\,
	datac => \reg_q_1_~q\,
	datad => \reg_q_9__dup_2~q\,
	combout => nx21452z4);

-- Location: LCCOMB_X62_Y54_N0
ix21452z49270 : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_vga_rgb_5n15ss1_15_\ = (nx21452z2) # ((nx21452z4) # ((\U_5_random_lines_bg_15_\ & nx22471z329)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_5_random_lines_bg_15_\,
	datab => nx22471z329,
	datac => nx21452z2,
	datad => nx21452z4,
	combout => \U_5_vga_rgb_5n15ss1_15_\);

-- Location: LCCOMB_X61_Y58_N24
ix21452z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx21452z1 = (nx22471z2 & ((!nx22471z112))) # (!nx22471z2 & (\U_5_vga_rgb_5n15ss1_15_\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_5_vga_rgb_5n15ss1_15_\,
	datac => nx22471z2,
	datad => nx22471z112,
	combout => nx21452z1);

-- Location: FF_X61_Y58_N25
\U_5_reg_vga_rgb_15_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => nx21452z1,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_vga_rgb_15_~q\);

-- Location: LCCOMB_X61_Y58_N16
\U_7_reg_vga_g_7_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_7_reg_vga_g_7_~feeder_combout\ = \U_5_reg_vga_rgb_15_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_5_reg_vga_rgb_15_~q\,
	combout => \U_7_reg_vga_g_7_~feeder_combout\);

-- Location: FF_X61_Y58_N17
\U_7_reg_vga_g_7_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_7_reg_vga_g_7_~feeder_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_7_reg_vga_g_7_~q\);

-- Location: LCCOMB_X58_Y54_N20
\U_5_reg_random_sample_14_~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_reg_random_sample_14_~0_combout\ = !\U_8_reg_x_14_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_8_reg_x_14_~q\,
	combout => \U_5_reg_random_sample_14_~0_combout\);

-- Location: FF_X58_Y54_N21
\U_5_reg_random_sample_14_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_5_reg_random_sample_14_~0_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_14_~q\);

-- Location: LCCOMB_X62_Y54_N10
ix20455z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx20455z2 = (nx21452z3 & (((nx22471z332 & \U_5_reg_random_sample_14_~q\)) # (!\U_8_reg_x_14_~q\))) # (!nx21452z3 & (nx22471z332 & (\U_5_reg_random_sample_14_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx21452z3,
	datab => nx22471z332,
	datac => \U_5_reg_random_sample_14_~q\,
	datad => \U_8_reg_x_14_~q\,
	combout => nx20455z2);

-- Location: LCCOMB_X61_Y52_N28
\U_5_reg_random_sample_41_~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_reg_random_sample_41_~0_combout\ = !\U_8_reg_x_41_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_8_reg_x_41_~q\,
	combout => \U_5_reg_random_sample_41_~0_combout\);

-- Location: FF_X61_Y52_N29
\U_5_reg_random_sample_41_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_5_reg_random_sample_41_~0_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_41_~q\);

-- Location: FF_X61_Y54_N9
\U_5_reg_random_sample_56_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	asdata => \U_8_reg_x_56_~q\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_56_~q\);

-- Location: LCCOMB_X61_Y54_N8
ix20455z49274 : cycloneive_lcell_comb
-- Equation(s):
-- nx20455z4 = (\reg_q_0_~q\ & ((\U_5_reg_random_sample_41_~q\) # ((\reg_q_1_~q\)))) # (!\reg_q_0_~q\ & (((\U_5_reg_random_sample_56_~q\ & !\reg_q_1_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_0_~q\,
	datab => \U_5_reg_random_sample_41_~q\,
	datac => \U_5_reg_random_sample_56_~q\,
	datad => \reg_q_1_~q\,
	combout => nx20455z4);

-- Location: FF_X62_Y54_N31
\U_5_reg_random_sample_26_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	asdata => \U_8_reg_x_26_~q\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_26_~q\);

-- Location: LCCOMB_X62_Y54_N6
\U_5_reg_random_sample_11_~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_reg_random_sample_11_~0_combout\ = !\U_8_reg_x_11_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_8_reg_x_11_~q\,
	combout => \U_5_reg_random_sample_11_~0_combout\);

-- Location: FF_X62_Y54_N7
\U_5_reg_random_sample_11_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_5_reg_random_sample_11_~0_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_11_~q\);

-- Location: LCCOMB_X62_Y54_N30
ix20455z49273 : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_random_lines_bg_14_\ = (\reg_q_1_~q\ & ((nx20455z4 & ((\U_5_reg_random_sample_11_~q\))) # (!nx20455z4 & (\U_5_reg_random_sample_26_~q\)))) # (!\reg_q_1_~q\ & (nx20455z4))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110001100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_1_~q\,
	datab => nx20455z4,
	datac => \U_5_reg_random_sample_26_~q\,
	datad => \U_5_reg_random_sample_11_~q\,
	combout => \U_5_random_lines_bg_14_\);

-- Location: LCCOMB_X62_Y54_N20
ix20455z49272 : cycloneive_lcell_comb
-- Equation(s):
-- nx20455z3 = (!nx22471z327 & (\reg_q_0_~q\ & (\reg_q_8__dup_3~q\ & !\reg_q_1_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z327,
	datab => \reg_q_0_~q\,
	datac => \reg_q_8__dup_3~q\,
	datad => \reg_q_1_~q\,
	combout => nx20455z3);

-- Location: LCCOMB_X62_Y54_N24
ix20455z49270 : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_vga_rgb_5n15ss1_14_\ = (nx20455z2) # ((nx20455z3) # ((nx22471z329 & \U_5_random_lines_bg_14_\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx20455z2,
	datab => nx22471z329,
	datac => \U_5_random_lines_bg_14_\,
	datad => nx20455z3,
	combout => \U_5_vga_rgb_5n15ss1_14_\);

-- Location: LCCOMB_X61_Y58_N2
ix20455z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx20455z1 = (nx22471z2 & ((!nx22471z112))) # (!nx22471z2 & (\U_5_vga_rgb_5n15ss1_14_\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_5_vga_rgb_5n15ss1_14_\,
	datac => nx22471z2,
	datad => nx22471z112,
	combout => nx20455z1);

-- Location: FF_X61_Y58_N3
\U_5_reg_vga_rgb_14_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => nx20455z1,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_vga_rgb_14_~q\);

-- Location: LCCOMB_X61_Y58_N18
\U_7_reg_vga_g_6_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_7_reg_vga_g_6_~feeder_combout\ = \U_5_reg_vga_rgb_14_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_5_reg_vga_rgb_14_~q\,
	combout => \U_7_reg_vga_g_6_~feeder_combout\);

-- Location: FF_X61_Y58_N19
\U_7_reg_vga_g_6_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_7_reg_vga_g_6_~feeder_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_7_reg_vga_g_6_~q\);

-- Location: LCCOMB_X59_Y54_N18
ix19458z49272 : cycloneive_lcell_comb
-- Equation(s):
-- nx19458z3 = (\reg_q_7__dup_4~q\ & (\reg_q_0_~q\ & (!nx22471z327 & !\reg_q_1_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_7__dup_4~q\,
	datab => \reg_q_0_~q\,
	datac => nx22471z327,
	datad => \reg_q_1_~q\,
	combout => nx19458z3);

-- Location: LCCOMB_X59_Y53_N0
\U_5_reg_random_sample_25_~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_reg_random_sample_25_~0_combout\ = !\U_8_reg_x_25_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_8_reg_x_25_~q\,
	combout => \U_5_reg_random_sample_25_~0_combout\);

-- Location: FF_X59_Y53_N1
\U_5_reg_random_sample_25_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_5_reg_random_sample_25_~0_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_25_~q\);

-- Location: LCCOMB_X61_Y53_N26
\U_5_reg_random_sample_55_~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_reg_random_sample_55_~0_combout\ = !\U_8_reg_x_55_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_8_reg_x_55_~q\,
	combout => \U_5_reg_random_sample_55_~0_combout\);

-- Location: FF_X61_Y53_N27
\U_5_reg_random_sample_55_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_5_reg_random_sample_55_~0_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_55_~q\);

-- Location: FF_X61_Y53_N1
\U_5_reg_random_sample_40_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	asdata => \U_8_reg_x_40_~q\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_40_~q\);

-- Location: LCCOMB_X61_Y53_N0
ix19458z49274 : cycloneive_lcell_comb
-- Equation(s):
-- nx19458z4 = (\reg_q_0_~q\ & (((\U_5_reg_random_sample_40_~q\) # (\reg_q_1_~q\)))) # (!\reg_q_0_~q\ & (\U_5_reg_random_sample_55_~q\ & ((!\reg_q_1_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_5_reg_random_sample_55_~q\,
	datab => \reg_q_0_~q\,
	datac => \U_5_reg_random_sample_40_~q\,
	datad => \reg_q_1_~q\,
	combout => nx19458z4);

-- Location: FF_X61_Y54_N3
\U_5_reg_random_sample_10_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	asdata => \U_8_reg_x_10_~q\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_10_~q\);

-- Location: LCCOMB_X61_Y54_N2
ix19458z49273 : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_random_lines_bg_13_\ = (nx19458z4 & (((\U_5_reg_random_sample_10_~q\) # (!\reg_q_1_~q\)))) # (!nx19458z4 & (\U_5_reg_random_sample_25_~q\ & ((\reg_q_1_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_5_reg_random_sample_25_~q\,
	datab => nx19458z4,
	datac => \U_5_reg_random_sample_10_~q\,
	datad => \reg_q_1_~q\,
	combout => \U_5_random_lines_bg_13_\);

-- Location: FF_X58_Y54_N13
\U_5_reg_random_sample_13_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	asdata => \U_8_reg_x_13_~q\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_13_~q\);

-- Location: LCCOMB_X62_Y54_N26
ix19458z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx19458z2 = (nx21452z3 & ((\U_8_reg_x_13_~q\) # ((nx22471z332 & \U_5_reg_random_sample_13_~q\)))) # (!nx21452z3 & (nx22471z332 & ((\U_5_reg_random_sample_13_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx21452z3,
	datab => nx22471z332,
	datac => \U_8_reg_x_13_~q\,
	datad => \U_5_reg_random_sample_13_~q\,
	combout => nx19458z2);

-- Location: LCCOMB_X58_Y54_N24
ix19458z49270 : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_vga_rgb_5n15ss1_13_\ = (nx19458z3) # ((nx19458z2) # ((nx22471z329 & \U_5_random_lines_bg_13_\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx19458z3,
	datab => nx22471z329,
	datac => \U_5_random_lines_bg_13_\,
	datad => nx19458z2,
	combout => \U_5_vga_rgb_5n15ss1_13_\);

-- Location: LCCOMB_X61_Y58_N20
ix19458z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx19458z1 = (nx22471z2 & ((!nx22471z112))) # (!nx22471z2 & (\U_5_vga_rgb_5n15ss1_13_\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_5_vga_rgb_5n15ss1_13_\,
	datac => nx22471z2,
	datad => nx22471z112,
	combout => nx19458z1);

-- Location: FF_X61_Y58_N21
\U_5_reg_vga_rgb_13_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => nx19458z1,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_vga_rgb_13_~q\);

-- Location: LCCOMB_X61_Y58_N4
\U_7_reg_vga_g_5_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_7_reg_vga_g_5_~feeder_combout\ = \U_5_reg_vga_rgb_13_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_5_reg_vga_rgb_13_~q\,
	combout => \U_7_reg_vga_g_5_~feeder_combout\);

-- Location: FF_X61_Y58_N5
\U_7_reg_vga_g_5_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_7_reg_vga_g_5_~feeder_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_7_reg_vga_g_5_~q\);

-- Location: LCCOMB_X62_Y54_N4
ix18461z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx18461z2 = (\U_8_reg_x_12_~q\ & (\U_5_reg_random_sample_12_~q\ & ((nx22471z332)))) # (!\U_8_reg_x_12_~q\ & ((nx21452z3) # ((\U_5_reg_random_sample_12_~q\ & nx22471z332))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_12_~q\,
	datab => \U_5_reg_random_sample_12_~q\,
	datac => nx21452z3,
	datad => nx22471z332,
	combout => nx18461z2);

-- Location: LCCOMB_X61_Y54_N4
ix18461z49272 : cycloneive_lcell_comb
-- Equation(s):
-- nx18461z3 = (!nx22471z327 & (\reg_q_0_~q\ & (\reg_q_6__dup_5~q\ & !\reg_q_1_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z327,
	datab => \reg_q_0_~q\,
	datac => \reg_q_6__dup_5~q\,
	datad => \reg_q_1_~q\,
	combout => nx18461z3);

-- Location: LCCOMB_X61_Y54_N28
\U_5_reg_random_sample_39_~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_reg_random_sample_39_~0_combout\ = !\U_8_reg_x_39_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_8_reg_x_39_~q\,
	combout => \U_5_reg_random_sample_39_~0_combout\);

-- Location: FF_X61_Y54_N29
\U_5_reg_random_sample_39_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_5_reg_random_sample_39_~0_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_39_~q\);

-- Location: FF_X61_Y54_N15
\U_5_reg_random_sample_54_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	asdata => \U_8_reg_x_54_~q\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_54_~q\);

-- Location: LCCOMB_X61_Y54_N14
ix18461z49274 : cycloneive_lcell_comb
-- Equation(s):
-- nx18461z4 = (\reg_q_0_~q\ & ((\U_5_reg_random_sample_39_~q\) # ((\reg_q_1_~q\)))) # (!\reg_q_0_~q\ & (((\U_5_reg_random_sample_54_~q\ & !\reg_q_1_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_0_~q\,
	datab => \U_5_reg_random_sample_39_~q\,
	datac => \U_5_reg_random_sample_54_~q\,
	datad => \reg_q_1_~q\,
	combout => nx18461z4);

-- Location: FF_X61_Y54_N1
\U_5_reg_random_sample_24_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	asdata => \U_8_reg_x_24_~q\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_24_~q\);

-- Location: LCCOMB_X61_Y54_N6
\U_5_reg_random_sample_9_~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_reg_random_sample_9_~0_combout\ = !\U_8_reg_x_9_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_8_reg_x_9_~q\,
	combout => \U_5_reg_random_sample_9_~0_combout\);

-- Location: FF_X61_Y54_N7
\U_5_reg_random_sample_9_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_5_reg_random_sample_9_~0_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_9_~q\);

-- Location: LCCOMB_X61_Y54_N0
ix18461z49273 : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_random_lines_bg_12_\ = (nx18461z4 & (((\U_5_reg_random_sample_9_~q\)) # (!\reg_q_1_~q\))) # (!nx18461z4 & (\reg_q_1_~q\ & (\U_5_reg_random_sample_24_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101001100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx18461z4,
	datab => \reg_q_1_~q\,
	datac => \U_5_reg_random_sample_24_~q\,
	datad => \U_5_reg_random_sample_9_~q\,
	combout => \U_5_random_lines_bg_12_\);

-- Location: LCCOMB_X61_Y54_N10
ix18461z49270 : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_vga_rgb_5n15ss1_12_\ = (nx18461z2) # ((nx18461z3) # ((nx22471z329 & \U_5_random_lines_bg_12_\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx18461z2,
	datab => nx22471z329,
	datac => nx18461z3,
	datad => \U_5_random_lines_bg_12_\,
	combout => \U_5_vga_rgb_5n15ss1_12_\);

-- Location: LCCOMB_X61_Y58_N22
ix18461z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx18461z1 = (nx22471z2 & ((!nx22471z112))) # (!nx22471z2 & (\U_5_vga_rgb_5n15ss1_12_\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_5_vga_rgb_5n15ss1_12_\,
	datac => nx22471z2,
	datad => nx22471z112,
	combout => nx18461z1);

-- Location: FF_X61_Y58_N23
\U_5_reg_vga_rgb_12_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => nx18461z1,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_vga_rgb_12_~q\);

-- Location: FF_X61_Y58_N31
\U_7_reg_vga_g_4_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	asdata => \U_5_reg_vga_rgb_12_~q\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_7_reg_vga_g_4_~q\);

-- Location: LCCOMB_X62_Y54_N14
ix17464z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx17464z2 = (nx21452z3 & (((nx22471z332 & \U_5_reg_random_sample_11_~q\)) # (!\U_8_reg_x_11_~q\))) # (!nx21452z3 & (nx22471z332 & ((\U_5_reg_random_sample_11_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx21452z3,
	datab => nx22471z332,
	datac => \U_8_reg_x_11_~q\,
	datad => \U_5_reg_random_sample_11_~q\,
	combout => nx17464z2);

-- Location: LCCOMB_X59_Y54_N20
ix17464z49272 : cycloneive_lcell_comb
-- Equation(s):
-- nx17464z3 = (\reg_q_5__dup_6~q\ & (\reg_q_0_~q\ & (!nx22471z327 & !\reg_q_1_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_5__dup_6~q\,
	datab => \reg_q_0_~q\,
	datac => nx22471z327,
	datad => \reg_q_1_~q\,
	combout => nx17464z3);

-- Location: LCCOMB_X59_Y54_N6
\U_5_reg_random_sample_38_~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_reg_random_sample_38_~0_combout\ = !\U_8_reg_x_38_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_8_reg_x_38_~q\,
	combout => \U_5_reg_random_sample_38_~0_combout\);

-- Location: FF_X59_Y54_N7
\U_5_reg_random_sample_38_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_5_reg_random_sample_38_~0_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_38_~q\);

-- Location: LCCOMB_X59_Y54_N12
\U_5_reg_random_sample_53_~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_reg_random_sample_53_~0_combout\ = !\U_8_reg_x_53_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_8_reg_x_53_~q\,
	combout => \U_5_reg_random_sample_53_~0_combout\);

-- Location: FF_X59_Y54_N13
\U_5_reg_random_sample_53_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_5_reg_random_sample_53_~0_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_53_~q\);

-- Location: LCCOMB_X59_Y54_N30
ix17464z49274 : cycloneive_lcell_comb
-- Equation(s):
-- nx17464z4 = (\reg_q_0_~q\ & ((\U_5_reg_random_sample_38_~q\) # ((\reg_q_1_~q\)))) # (!\reg_q_0_~q\ & (((!\reg_q_1_~q\ & \U_5_reg_random_sample_53_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100101111001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_5_reg_random_sample_38_~q\,
	datab => \reg_q_0_~q\,
	datac => \reg_q_1_~q\,
	datad => \U_5_reg_random_sample_53_~q\,
	combout => nx17464z4);

-- Location: LCCOMB_X59_Y53_N2
\U_5_reg_random_sample_23_~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_reg_random_sample_23_~0_combout\ = !\U_8_reg_x_23_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_8_reg_x_23_~q\,
	combout => \U_5_reg_random_sample_23_~0_combout\);

-- Location: FF_X59_Y53_N3
\U_5_reg_random_sample_23_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_5_reg_random_sample_23_~0_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_23_~q\);

-- Location: FF_X59_Y54_N25
\U_5_reg_random_sample_8_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	asdata => \U_8_reg_x_8_~q\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_8_~q\);

-- Location: LCCOMB_X59_Y54_N24
ix17464z49273 : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_random_lines_bg_11_\ = (nx17464z4 & (((\U_5_reg_random_sample_8_~q\) # (!\reg_q_1_~q\)))) # (!nx17464z4 & (\U_5_reg_random_sample_23_~q\ & ((\reg_q_1_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx17464z4,
	datab => \U_5_reg_random_sample_23_~q\,
	datac => \U_5_reg_random_sample_8_~q\,
	datad => \reg_q_1_~q\,
	combout => \U_5_random_lines_bg_11_\);

-- Location: LCCOMB_X59_Y54_N26
ix17464z49270 : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_vga_rgb_5n15ss1_11_\ = (nx17464z2) # ((nx17464z3) # ((nx22471z329 & \U_5_random_lines_bg_11_\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx17464z2,
	datab => nx17464z3,
	datac => nx22471z329,
	datad => \U_5_random_lines_bg_11_\,
	combout => \U_5_vga_rgb_5n15ss1_11_\);

-- Location: LCCOMB_X61_Y58_N8
ix17464z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx17464z1 = (nx22471z2 & ((!nx22471z112))) # (!nx22471z2 & (\U_5_vga_rgb_5n15ss1_11_\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_5_vga_rgb_5n15ss1_11_\,
	datac => nx22471z2,
	datad => nx22471z112,
	combout => nx17464z1);

-- Location: FF_X61_Y58_N9
\U_5_reg_vga_rgb_11_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => nx17464z1,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_vga_rgb_11_~q\);

-- Location: FF_X61_Y58_N1
\U_7_reg_vga_g_3_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	asdata => \U_5_reg_vga_rgb_11_~q\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_7_reg_vga_g_3_~q\);

-- Location: LCCOMB_X61_Y54_N20
ix16467z49272 : cycloneive_lcell_comb
-- Equation(s):
-- \b_0_\ = (nx27456z4) # ((nx22471z332) # ((!nx22471z327 & !nx52268z5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z327,
	datab => nx52268z5,
	datac => nx27456z4,
	datad => nx22471z332,
	combout => \b_0_\);

-- Location: LCCOMB_X61_Y54_N30
ix16467z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx16467z2 = (\b_0_\ & ((\U_5_reg_random_sample_10_~q\))) # (!\b_0_\ & (\reg_q_4__dup_7~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \b_0_\,
	datac => \reg_q_4__dup_7~q\,
	datad => \U_5_reg_random_sample_10_~q\,
	combout => nx16467z2);

-- Location: LCCOMB_X63_Y55_N20
ix16467z49274 : cycloneive_lcell_comb
-- Equation(s):
-- nx16467z3 = (!\U_5_modgen_counter_bg_state_reg_q_2_~q\ & \U_5_modgen_counter_bg_state_reg_q_0_~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_5_modgen_counter_bg_state_reg_q_2_~q\,
	datad => \U_5_modgen_counter_bg_state_reg_q_0_~q\,
	combout => nx16467z3);

-- Location: LCCOMB_X61_Y54_N16
ix16467z49273 : cycloneive_lcell_comb
-- Equation(s):
-- \b_1_\ = (nx27456z4) # ((nx22471z327 & ((!nx16467z3))) # (!nx22471z327 & (!nx52268z5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110111011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx27456z4,
	datab => nx52268z5,
	datac => nx16467z3,
	datad => nx22471z327,
	combout => \b_1_\);

-- Location: LCCOMB_X61_Y54_N26
ix16467z49270 : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_vga_rgb_5n15ss1_10_\ = (\b_1_\ & (((\U_8_reg_x_10_~q\ & !\b_0_\)))) # (!\b_1_\ & (nx16467z2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010001011100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx16467z2,
	datab => \b_1_\,
	datac => \U_8_reg_x_10_~q\,
	datad => \b_0_\,
	combout => \U_5_vga_rgb_5n15ss1_10_\);

-- Location: LCCOMB_X61_Y58_N10
ix16467z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx16467z1 = (nx22471z2 & ((!nx22471z112))) # (!nx22471z2 & (\U_5_vga_rgb_5n15ss1_10_\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_5_vga_rgb_5n15ss1_10_\,
	datac => nx22471z2,
	datad => nx22471z112,
	combout => nx16467z1);

-- Location: FF_X61_Y58_N11
\U_5_reg_vga_rgb_10_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => nx16467z1,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_vga_rgb_10_~q\);

-- Location: LCCOMB_X61_Y58_N26
\U_7_reg_vga_g_2_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_7_reg_vga_g_2_~feeder_combout\ = \U_5_reg_vga_rgb_10_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_5_reg_vga_rgb_10_~q\,
	combout => \U_7_reg_vga_g_2_~feeder_combout\);

-- Location: FF_X61_Y58_N27
\U_7_reg_vga_g_2_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_7_reg_vga_g_2_~feeder_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_7_reg_vga_g_2_~q\);

-- Location: LCCOMB_X61_Y54_N12
ix20477z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx20477z2 = (\b_0_\ & (\U_5_reg_random_sample_9_~q\)) # (!\b_0_\ & ((\reg_q_3__dup_8~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_5_reg_random_sample_9_~q\,
	datac => \reg_q_3__dup_8~q\,
	datad => \b_0_\,
	combout => nx20477z2);

-- Location: LCCOMB_X61_Y54_N22
ix20477z49270 : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_vga_rgb_5n15ss1_9_\ = (\b_1_\ & (((!\U_8_reg_x_9_~q\ & !\b_0_\)))) # (!\b_1_\ & (nx20477z2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010001000101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx20477z2,
	datab => \b_1_\,
	datac => \U_8_reg_x_9_~q\,
	datad => \b_0_\,
	combout => \U_5_vga_rgb_5n15ss1_9_\);

-- Location: LCCOMB_X61_Y58_N28
ix20477z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx20477z1 = (nx22471z2 & ((!nx22471z112))) # (!nx22471z2 & (\U_5_vga_rgb_5n15ss1_9_\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_5_vga_rgb_5n15ss1_9_\,
	datac => nx22471z2,
	datad => nx22471z112,
	combout => nx20477z1);

-- Location: FF_X61_Y58_N29
\U_5_reg_vga_rgb_9_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => nx20477z1,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_vga_rgb_9_~q\);

-- Location: LCCOMB_X61_Y58_N12
\U_7_reg_vga_g_1_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_7_reg_vga_g_1_~feeder_combout\ = \U_5_reg_vga_rgb_9_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_5_reg_vga_rgb_9_~q\,
	combout => \U_7_reg_vga_g_1_~feeder_combout\);

-- Location: FF_X61_Y58_N13
\U_7_reg_vga_g_1_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_7_reg_vga_g_1_~feeder_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_7_reg_vga_g_1_~q\);

-- Location: LCCOMB_X61_Y54_N24
ix21474z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx21474z2 = (\b_0_\ & ((\U_5_reg_random_sample_8_~q\))) # (!\b_0_\ & (\reg_q_2__dup_9~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_2__dup_9~q\,
	datab => \U_5_reg_random_sample_8_~q\,
	datad => \b_0_\,
	combout => nx21474z2);

-- Location: LCCOMB_X61_Y54_N18
ix21474z49270 : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_vga_rgb_5n15ss1_8_\ = (\b_1_\ & (!\b_0_\ & (\U_8_reg_x_8_~q\))) # (!\b_1_\ & (((nx21474z2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111010100100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \b_1_\,
	datab => \b_0_\,
	datac => \U_8_reg_x_8_~q\,
	datad => nx21474z2,
	combout => \U_5_vga_rgb_5n15ss1_8_\);

-- Location: LCCOMB_X61_Y58_N6
ix21474z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx21474z1 = (nx22471z2 & ((!nx22471z112))) # (!nx22471z2 & (\U_5_vga_rgb_5n15ss1_8_\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_5_vga_rgb_5n15ss1_8_\,
	datac => nx22471z2,
	datad => nx22471z112,
	combout => nx21474z1);

-- Location: FF_X61_Y58_N7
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

-- Location: LCCOMB_X61_Y58_N14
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

-- Location: FF_X61_Y58_N15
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

-- Location: LCCOMB_X63_Y55_N22
ix30427z49275 : cycloneive_lcell_comb
-- Equation(s):
-- nx30427z6 = (\U_5_modgen_counter_bg_state_reg_q_2_~q\ $ (((!\U_5_modgen_counter_bg_state_reg_q_1_~q\ & !\U_5_modgen_counter_bg_state_reg_q_0_~q\)))) # (!nx22471z333)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010111010111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z333,
	datab => \U_5_modgen_counter_bg_state_reg_q_1_~q\,
	datac => \U_5_modgen_counter_bg_state_reg_q_2_~q\,
	datad => \U_5_modgen_counter_bg_state_reg_q_0_~q\,
	combout => nx30427z6);

-- Location: LCCOMB_X59_Y54_N28
ix30427z49272 : cycloneive_lcell_comb
-- Equation(s):
-- nx30427z3 = (!\reg_q_1_~q\ & (!nx22471z327 & !\reg_q_0_~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_1_~q\,
	datac => nx22471z327,
	datad => \reg_q_0_~q\,
	combout => nx30427z3);

-- Location: LCCOMB_X63_Y55_N0
ix30427z49274 : cycloneive_lcell_comb
-- Equation(s):
-- nx30427z5 = (!nx30427z6 & (!nx22471z332 & (!nx22471z329 & !nx30427z3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx30427z6,
	datab => nx22471z332,
	datac => nx22471z329,
	datad => nx30427z3,
	combout => nx30427z5);

-- Location: LCCOMB_X61_Y55_N20
\U_5_reg_random_sample_17_~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_reg_random_sample_17_~0_combout\ = !\U_8_reg_x_17_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_8_reg_x_17_~q\,
	combout => \U_5_reg_random_sample_17_~0_combout\);

-- Location: FF_X61_Y55_N21
\U_5_reg_random_sample_17_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_5_reg_random_sample_17_~0_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_17_~q\);

-- Location: LCCOMB_X61_Y52_N6
\U_5_reg_random_sample_63_~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_reg_random_sample_63_~0_combout\ = !\U_8_reg_x_63_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_8_reg_x_63_~q\,
	combout => \U_5_reg_random_sample_63_~0_combout\);

-- Location: FF_X61_Y52_N7
\U_5_reg_random_sample_63_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_5_reg_random_sample_63_~0_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_63_~q\);

-- Location: LCCOMB_X61_Y52_N24
\U_5_reg_random_sample_47_~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_reg_random_sample_47_~0_combout\ = !\U_8_reg_x_47_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_8_reg_x_47_~q\,
	combout => \U_5_reg_random_sample_47_~0_combout\);

-- Location: FF_X61_Y52_N25
\U_5_reg_random_sample_47_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_5_reg_random_sample_47_~0_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_47_~q\);

-- Location: LCCOMB_X61_Y52_N8
ix30427z49277 : cycloneive_lcell_comb
-- Equation(s):
-- nx30427z7 = (\reg_q_0_~q\ & (((\reg_q_1_~q\) # (\U_5_reg_random_sample_47_~q\)))) # (!\reg_q_0_~q\ & (\U_5_reg_random_sample_63_~q\ & (!\reg_q_1_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111011000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_5_reg_random_sample_63_~q\,
	datab => \reg_q_0_~q\,
	datac => \reg_q_1_~q\,
	datad => \U_5_reg_random_sample_47_~q\,
	combout => nx30427z7);

-- Location: FF_X61_Y52_N3
\U_5_reg_random_sample_32_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	asdata => \U_8_reg_x_32_~q\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_32_~q\);

-- Location: LCCOMB_X61_Y52_N2
ix30427z49276 : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_random_lines_bg_23_\ = (nx30427z7 & ((\U_5_reg_random_sample_17_~q\) # ((!\reg_q_1_~q\)))) # (!nx30427z7 & (((\U_5_reg_random_sample_32_~q\ & \reg_q_1_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_5_reg_random_sample_17_~q\,
	datab => nx30427z7,
	datac => \U_5_reg_random_sample_32_~q\,
	datad => \reg_q_1_~q\,
	combout => \U_5_random_lines_bg_23_\);

-- Location: LCCOMB_X60_Y56_N16
ix30427z49273 : cycloneive_lcell_comb
-- Equation(s):
-- nx30427z4 = (\U_8_reg_x_23_~q\ & (((nx22471z329 & \U_5_random_lines_bg_23_\)))) # (!\U_8_reg_x_23_~q\ & ((nx30427z5) # ((nx22471z329 & \U_5_random_lines_bg_23_\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_23_~q\,
	datab => nx30427z5,
	datac => nx22471z329,
	datad => \U_5_random_lines_bg_23_\,
	combout => nx30427z4);

-- Location: LCCOMB_X62_Y56_N22
ix30427z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx30427z2 = ((\reg_q_9__dup_2~q\ & nx30427z3)) # (!nx22471z326)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_9__dup_2~q\,
	datac => nx22471z326,
	datad => nx30427z3,
	combout => nx30427z2);

-- Location: LCCOMB_X60_Y56_N10
ix30427z49270 : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_vga_rgb_5n15ss1_23_\ = (nx30427z4) # ((nx30427z2) # ((nx22471z332 & \U_5_reg_random_sample_23_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z332,
	datab => nx30427z4,
	datac => \U_5_reg_random_sample_23_~q\,
	datad => nx30427z2,
	combout => \U_5_vga_rgb_5n15ss1_23_\);

-- Location: LCCOMB_X60_Y56_N12
ix30427z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx30427z1 = (nx22471z2 & ((!nx22471z112))) # (!nx22471z2 & (\U_5_vga_rgb_5n15ss1_23_\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_5_vga_rgb_5n15ss1_23_\,
	datac => nx22471z2,
	datad => nx22471z112,
	combout => nx30427z1);

-- Location: FF_X60_Y56_N13
\U_5_reg_vga_rgb_23_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => nx30427z1,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_vga_rgb_23_~q\);

-- Location: LCCOMB_X60_Y56_N0
\U_7_reg_vga_r_7_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_7_reg_vga_r_7_~feeder_combout\ = \U_5_reg_vga_rgb_23_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_5_reg_vga_rgb_23_~q\,
	combout => \U_7_reg_vga_r_7_~feeder_combout\);

-- Location: FF_X60_Y56_N1
\U_7_reg_vga_r_7_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_7_reg_vga_r_7_~feeder_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_7_reg_vga_r_7_~q\);

-- Location: LCCOMB_X61_Y55_N14
\U_5_reg_random_sample_16_~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_reg_random_sample_16_~0_combout\ = !\U_8_reg_x_16_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_8_reg_x_16_~q\,
	combout => \U_5_reg_random_sample_16_~0_combout\);

-- Location: FF_X61_Y55_N15
\U_5_reg_random_sample_16_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_5_reg_random_sample_16_~0_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_16_~q\);

-- Location: FF_X61_Y53_N3
\U_5_reg_random_sample_46_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	asdata => \U_8_reg_x_46_~q\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_46_~q\);

-- Location: LCCOMB_X61_Y53_N28
\U_5_reg_random_sample_62_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_reg_random_sample_62_~feeder_combout\ = \U_8_reg_x_62_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_8_reg_x_62_~q\,
	combout => \U_5_reg_random_sample_62_~feeder_combout\);

-- Location: FF_X61_Y53_N29
\U_5_reg_random_sample_62_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_5_reg_random_sample_62_~feeder_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_62_~q\);

-- Location: LCCOMB_X61_Y53_N2
ix29430z49274 : cycloneive_lcell_comb
-- Equation(s):
-- nx29430z4 = (\reg_q_1_~q\ & (\reg_q_0_~q\)) # (!\reg_q_1_~q\ & ((\reg_q_0_~q\ & (\U_5_reg_random_sample_46_~q\)) # (!\reg_q_0_~q\ & ((\U_5_reg_random_sample_62_~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100111001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_1_~q\,
	datab => \reg_q_0_~q\,
	datac => \U_5_reg_random_sample_46_~q\,
	datad => \U_5_reg_random_sample_62_~q\,
	combout => nx29430z4);

-- Location: LCCOMB_X61_Y53_N30
\U_5_reg_random_sample_31_~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_reg_random_sample_31_~0_combout\ = !\U_8_reg_x_31_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_8_reg_x_31_~q\,
	combout => \U_5_reg_random_sample_31_~0_combout\);

-- Location: FF_X61_Y53_N31
\U_5_reg_random_sample_31_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_5_reg_random_sample_31_~0_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_31_~q\);

-- Location: LCCOMB_X61_Y53_N12
ix29430z49273 : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_random_lines_bg_22_\ = (nx29430z4 & ((\U_5_reg_random_sample_16_~q\) # ((!\reg_q_1_~q\)))) # (!nx29430z4 & (((\U_5_reg_random_sample_31_~q\ & \reg_q_1_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_5_reg_random_sample_16_~q\,
	datab => nx29430z4,
	datac => \U_5_reg_random_sample_31_~q\,
	datad => \reg_q_1_~q\,
	combout => \U_5_random_lines_bg_22_\);

-- Location: LCCOMB_X60_Y56_N30
ix29430z49272 : cycloneive_lcell_comb
-- Equation(s):
-- nx29430z3 = (\U_8_reg_x_22_~q\ & (((nx22471z329 & \U_5_random_lines_bg_22_\)))) # (!\U_8_reg_x_22_~q\ & ((nx30427z5) # ((nx22471z329 & \U_5_random_lines_bg_22_\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_22_~q\,
	datab => nx30427z5,
	datac => nx22471z329,
	datad => \U_5_random_lines_bg_22_\,
	combout => nx29430z3);

-- Location: LCCOMB_X61_Y56_N26
ix29430z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx29430z2 = ((\reg_q_8__dup_3~q\ & nx30427z3)) # (!nx22471z326)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010101010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z326,
	datac => \reg_q_8__dup_3~q\,
	datad => nx30427z3,
	combout => nx29430z2);

-- Location: LCCOMB_X60_Y56_N8
ix29430z49270 : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_vga_rgb_5n15ss1_22_\ = (nx29430z3) # ((nx29430z2) # ((nx22471z332 & \U_5_reg_random_sample_22_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx29430z3,
	datab => nx29430z2,
	datac => nx22471z332,
	datad => \U_5_reg_random_sample_22_~q\,
	combout => \U_5_vga_rgb_5n15ss1_22_\);

-- Location: LCCOMB_X60_Y56_N2
ix29430z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx29430z1 = (nx22471z2 & ((!nx22471z112))) # (!nx22471z2 & (\U_5_vga_rgb_5n15ss1_22_\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010011101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z2,
	datab => \U_5_vga_rgb_5n15ss1_22_\,
	datad => nx22471z112,
	combout => nx29430z1);

-- Location: FF_X60_Y56_N3
\U_5_reg_vga_rgb_22_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => nx29430z1,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_vga_rgb_22_~q\);

-- Location: LCCOMB_X60_Y56_N26
\U_7_reg_vga_r_6_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_7_reg_vga_r_6_~feeder_combout\ = \U_5_reg_vga_rgb_22_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_5_reg_vga_rgb_22_~q\,
	combout => \U_7_reg_vga_r_6_~feeder_combout\);

-- Location: FF_X60_Y56_N27
\U_7_reg_vga_r_6_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_7_reg_vga_r_6_~feeder_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_7_reg_vga_r_6_~q\);

-- Location: LCCOMB_X62_Y56_N0
ix28433z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx28433z2 = ((\reg_q_7__dup_4~q\ & nx30427z3)) # (!nx22471z326)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000111110001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_7__dup_4~q\,
	datab => nx30427z3,
	datac => nx22471z326,
	combout => nx28433z2);

-- Location: FF_X61_Y52_N21
\U_5_reg_random_sample_45_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	asdata => \U_8_reg_x_45_~q\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_45_~q\);

-- Location: LCCOMB_X61_Y52_N10
\U_5_reg_random_sample_61_~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_reg_random_sample_61_~0_combout\ = !\U_8_reg_x_61_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_8_reg_x_61_~q\,
	combout => \U_5_reg_random_sample_61_~0_combout\);

-- Location: FF_X61_Y52_N11
\U_5_reg_random_sample_61_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_5_reg_random_sample_61_~0_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_61_~q\);

-- Location: LCCOMB_X61_Y52_N20
ix28433z49274 : cycloneive_lcell_comb
-- Equation(s):
-- nx28433z4 = (\reg_q_1_~q\ & (\reg_q_0_~q\)) # (!\reg_q_1_~q\ & ((\reg_q_0_~q\ & (\U_5_reg_random_sample_45_~q\)) # (!\reg_q_0_~q\ & ((\U_5_reg_random_sample_61_~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100111001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_1_~q\,
	datab => \reg_q_0_~q\,
	datac => \U_5_reg_random_sample_45_~q\,
	datad => \U_5_reg_random_sample_61_~q\,
	combout => nx28433z4);

-- Location: LCCOMB_X61_Y52_N12
\U_5_reg_random_sample_30_~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_reg_random_sample_30_~0_combout\ = !\U_8_reg_x_30_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_8_reg_x_30_~q\,
	combout => \U_5_reg_random_sample_30_~0_combout\);

-- Location: FF_X61_Y52_N13
\U_5_reg_random_sample_30_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_5_reg_random_sample_30_~0_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_30_~q\);

-- Location: LCCOMB_X61_Y52_N14
ix28433z49273 : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_random_lines_bg_21_\ = (\reg_q_1_~q\ & ((nx28433z4 & (\U_5_reg_random_sample_15_~q\)) # (!nx28433z4 & ((\U_5_reg_random_sample_30_~q\))))) # (!\reg_q_1_~q\ & (nx28433z4))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110011011000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_1_~q\,
	datab => nx28433z4,
	datac => \U_5_reg_random_sample_15_~q\,
	datad => \U_5_reg_random_sample_30_~q\,
	combout => \U_5_random_lines_bg_21_\);

-- Location: LCCOMB_X60_Y56_N20
ix28433z49272 : cycloneive_lcell_comb
-- Equation(s):
-- nx28433z3 = (nx22471z329 & ((\U_5_random_lines_bg_21_\) # ((\U_8_reg_x_21_~q\ & nx30427z5)))) # (!nx22471z329 & (\U_8_reg_x_21_~q\ & (nx30427z5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z329,
	datab => \U_8_reg_x_21_~q\,
	datac => nx30427z5,
	datad => \U_5_random_lines_bg_21_\,
	combout => nx28433z3);

-- Location: LCCOMB_X60_Y56_N14
ix28433z49270 : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_vga_rgb_5n15ss1_21_\ = (nx28433z2) # ((nx28433z3) # ((nx22471z332 & \U_5_reg_random_sample_21_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z332,
	datab => \U_5_reg_random_sample_21_~q\,
	datac => nx28433z2,
	datad => nx28433z3,
	combout => \U_5_vga_rgb_5n15ss1_21_\);

-- Location: LCCOMB_X60_Y56_N24
ix28433z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx28433z1 = (nx22471z2 & ((!nx22471z112))) # (!nx22471z2 & (\U_5_vga_rgb_5n15ss1_21_\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010011101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z2,
	datab => \U_5_vga_rgb_5n15ss1_21_\,
	datad => nx22471z112,
	combout => nx28433z1);

-- Location: FF_X60_Y56_N25
\U_5_reg_vga_rgb_21_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => nx28433z1,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_vga_rgb_21_~q\);

-- Location: LCCOMB_X60_Y56_N28
\U_7_reg_vga_r_5_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_7_reg_vga_r_5_~feeder_combout\ = \U_5_reg_vga_rgb_21_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_5_reg_vga_rgb_21_~q\,
	combout => \U_7_reg_vga_r_5_~feeder_combout\);

-- Location: FF_X60_Y56_N29
\U_7_reg_vga_r_5_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_7_reg_vga_r_5_~feeder_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_7_reg_vga_r_5_~q\);

-- Location: LCCOMB_X61_Y56_N28
ix27436z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx27436z2 = ((\reg_q_6__dup_5~q\ & nx30427z3)) # (!nx22471z326)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010101010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z326,
	datac => \reg_q_6__dup_5~q\,
	datad => nx30427z3,
	combout => nx27436z2);

-- Location: LCCOMB_X58_Y54_N22
\U_5_reg_random_sample_60_~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_reg_random_sample_60_~0_combout\ = !\U_8_reg_x_60_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_8_reg_x_60_~q\,
	combout => \U_5_reg_random_sample_60_~0_combout\);

-- Location: FF_X58_Y54_N23
\U_5_reg_random_sample_60_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_5_reg_random_sample_60_~0_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_60_~q\);

-- Location: LCCOMB_X61_Y52_N30
\U_5_reg_random_sample_44_~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_reg_random_sample_44_~0_combout\ = !\U_8_reg_x_44_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_8_reg_x_44_~q\,
	combout => \U_5_reg_random_sample_44_~0_combout\);

-- Location: FF_X61_Y52_N31
\U_5_reg_random_sample_44_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_5_reg_random_sample_44_~0_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_44_~q\);

-- Location: LCCOMB_X58_Y54_N26
ix27436z49274 : cycloneive_lcell_comb
-- Equation(s):
-- nx27436z4 = (\reg_q_0_~q\ & (((\U_5_reg_random_sample_44_~q\) # (\reg_q_1_~q\)))) # (!\reg_q_0_~q\ & (\U_5_reg_random_sample_60_~q\ & ((!\reg_q_1_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_5_reg_random_sample_60_~q\,
	datab => \U_5_reg_random_sample_44_~q\,
	datac => \reg_q_0_~q\,
	datad => \reg_q_1_~q\,
	combout => nx27436z4);

-- Location: FF_X58_Y54_N29
\U_5_reg_random_sample_29_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	asdata => \U_8_reg_x_29_~q\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_29_~q\);

-- Location: LCCOMB_X58_Y54_N28
ix27436z49273 : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_random_lines_bg_20_\ = (nx27436z4 & (((\U_5_reg_random_sample_14_~q\)) # (!\reg_q_1_~q\))) # (!nx27436z4 & (\reg_q_1_~q\ & (\U_5_reg_random_sample_29_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101001100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx27436z4,
	datab => \reg_q_1_~q\,
	datac => \U_5_reg_random_sample_29_~q\,
	datad => \U_5_reg_random_sample_14_~q\,
	combout => \U_5_random_lines_bg_20_\);

-- Location: LCCOMB_X58_Y54_N30
ix27436z49272 : cycloneive_lcell_comb
-- Equation(s):
-- nx27436z3 = (nx30427z5 & (((nx22471z329 & \U_5_random_lines_bg_20_\)) # (!\U_8_reg_x_20_~q\))) # (!nx30427z5 & (nx22471z329 & ((\U_5_random_lines_bg_20_\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx30427z5,
	datab => nx22471z329,
	datac => \U_8_reg_x_20_~q\,
	datad => \U_5_random_lines_bg_20_\,
	combout => nx27436z3);

-- Location: LCCOMB_X58_Y54_N0
ix27436z49270 : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_vga_rgb_5n15ss1_20_\ = (nx27436z2) # ((nx27436z3) # ((nx22471z332 & \U_5_reg_random_sample_20_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx27436z2,
	datab => nx22471z332,
	datac => nx27436z3,
	datad => \U_5_reg_random_sample_20_~q\,
	combout => \U_5_vga_rgb_5n15ss1_20_\);

-- Location: LCCOMB_X61_Y55_N4
ix27436z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx27436z1 = (nx22471z2 & (!nx22471z112)) # (!nx22471z2 & ((\U_5_vga_rgb_5n15ss1_20_\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111100001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx22471z2,
	datac => nx22471z112,
	datad => \U_5_vga_rgb_5n15ss1_20_\,
	combout => nx27436z1);

-- Location: FF_X61_Y55_N5
\U_5_reg_vga_rgb_20_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => nx27436z1,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_vga_rgb_20_~q\);

-- Location: FF_X61_Y55_N29
\U_7_reg_vga_r_4_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	asdata => \U_5_reg_vga_rgb_20_~q\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_7_reg_vga_r_4_~q\);

-- Location: FF_X59_Y53_N5
\U_5_reg_random_sample_59_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	asdata => \U_8_reg_x_59_~q\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_59_~q\);

-- Location: FF_X58_Y54_N11
\U_5_reg_random_sample_43_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	asdata => \U_8_reg_x_43_~q\,
	clrn => \reset_n_int~clkctrl_outclk\,
	sload => VCC,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_43_~q\);

-- Location: LCCOMB_X58_Y54_N10
ix25440z49274 : cycloneive_lcell_comb
-- Equation(s):
-- nx25440z4 = (\reg_q_0_~q\ & (((\U_5_reg_random_sample_43_~q\) # (\reg_q_1_~q\)))) # (!\reg_q_0_~q\ & (\U_5_reg_random_sample_59_~q\ & ((!\reg_q_1_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_5_reg_random_sample_59_~q\,
	datab => \reg_q_0_~q\,
	datac => \U_5_reg_random_sample_43_~q\,
	datad => \reg_q_1_~q\,
	combout => nx25440z4);

-- Location: LCCOMB_X58_Y54_N16
\U_5_reg_random_sample_28_~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_reg_random_sample_28_~0_combout\ = !\U_8_reg_x_28_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_8_reg_x_28_~q\,
	combout => \U_5_reg_random_sample_28_~0_combout\);

-- Location: FF_X58_Y54_N17
\U_5_reg_random_sample_28_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_5_reg_random_sample_28_~0_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	ena => vga_background_magic_int,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_random_sample_28_~q\);

-- Location: LCCOMB_X58_Y54_N12
ix25440z49273 : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_random_lines_bg_19_\ = (nx25440z4 & (((\U_5_reg_random_sample_13_~q\)) # (!\reg_q_1_~q\))) # (!nx25440z4 & (\reg_q_1_~q\ & ((\U_5_reg_random_sample_28_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110011010100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx25440z4,
	datab => \reg_q_1_~q\,
	datac => \U_5_reg_random_sample_13_~q\,
	datad => \U_5_reg_random_sample_28_~q\,
	combout => \U_5_random_lines_bg_19_\);

-- Location: LCCOMB_X58_Y54_N6
ix25440z49272 : cycloneive_lcell_comb
-- Equation(s):
-- nx25440z3 = (nx30427z5 & ((\U_8_reg_x_19_~q\) # ((nx22471z329 & \U_5_random_lines_bg_19_\)))) # (!nx30427z5 & (nx22471z329 & ((\U_5_random_lines_bg_19_\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx30427z5,
	datab => nx22471z329,
	datac => \U_8_reg_x_19_~q\,
	datad => \U_5_random_lines_bg_19_\,
	combout => nx25440z3);

-- Location: LCCOMB_X60_Y56_N18
ix25440z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx25440z2 = ((\reg_q_5__dup_6~q\ & nx30427z3)) # (!nx22471z326)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \reg_q_5__dup_6~q\,
	datac => nx22471z326,
	datad => nx30427z3,
	combout => nx25440z2);

-- Location: LCCOMB_X60_Y56_N4
ix25440z49270 : cycloneive_lcell_comb
-- Equation(s):
-- \U_5_vga_rgb_5n15ss1_19_\ = (nx25440z3) # ((nx25440z2) # ((nx22471z332 & \U_5_reg_random_sample_19_~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx25440z3,
	datab => nx25440z2,
	datac => nx22471z332,
	datad => \U_5_reg_random_sample_19_~q\,
	combout => \U_5_vga_rgb_5n15ss1_19_\);

-- Location: LCCOMB_X60_Y56_N6
ix25440z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx25440z1 = (nx22471z2 & ((!nx22471z112))) # (!nx22471z2 & (\U_5_vga_rgb_5n15ss1_19_\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010011101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z2,
	datab => \U_5_vga_rgb_5n15ss1_19_\,
	datad => nx22471z112,
	combout => nx25440z1);

-- Location: FF_X60_Y56_N7
\U_5_reg_vga_rgb_19_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => nx25440z1,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_vga_rgb_19_~q\);

-- Location: LCCOMB_X60_Y56_N22
\U_7_reg_vga_r_3_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_7_reg_vga_r_3_~feeder_combout\ = \U_5_reg_vga_rgb_19_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_5_reg_vga_rgb_19_~q\,
	combout => \U_7_reg_vga_r_3_~feeder_combout\);

-- Location: FF_X60_Y56_N23
\U_7_reg_vga_r_3_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_7_reg_vga_r_3_~feeder_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_7_reg_vga_r_3_~q\);

-- Location: LCCOMB_X60_Y55_N2
ix24443z49272 : cycloneive_lcell_comb
-- Equation(s):
-- nx24443z4 = ((\reg_q_4__dup_7~q\ & nx30427z3)) # (!nx22471z326)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101100110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_4__dup_7~q\,
	datab => nx22471z326,
	datad => nx30427z3,
	combout => nx24443z4);

-- Location: LCCOMB_X61_Y55_N30
ix24443z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx24443z3 = (!nx22471z332 & (!nx27456z4 & (nx22471z327 & !nx30427z3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z332,
	datab => nx27456z4,
	datac => nx22471z327,
	datad => nx30427z3,
	combout => nx24443z3);

-- Location: LCCOMB_X61_Y55_N16
ix24443z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx24443z2 = (nx22471z332 & ((\U_5_reg_random_sample_18_~q\) # ((\U_8_reg_x_18_~q\ & nx24443z3)))) # (!nx22471z332 & (\U_8_reg_x_18_~q\ & (nx24443z3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z332,
	datab => \U_8_reg_x_18_~q\,
	datac => nx24443z3,
	datad => \U_5_reg_random_sample_18_~q\,
	combout => nx24443z2);

-- Location: LCCOMB_X61_Y55_N10
ix24443z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx24443z1 = (nx22471z2 & (((!nx22471z112)))) # (!nx22471z2 & ((nx24443z4) # ((nx24443z2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111100101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx24443z4,
	datab => nx22471z2,
	datac => nx22471z112,
	datad => nx24443z2,
	combout => nx24443z1);

-- Location: FF_X61_Y55_N11
\U_5_reg_vga_rgb_18_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => nx24443z1,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_vga_rgb_18_~q\);

-- Location: LCCOMB_X61_Y55_N22
\U_7_reg_vga_r_2_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_7_reg_vga_r_2_~feeder_combout\ = \U_5_reg_vga_rgb_18_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_5_reg_vga_rgb_18_~q\,
	combout => \U_7_reg_vga_r_2_~feeder_combout\);

-- Location: FF_X61_Y55_N23
\U_7_reg_vga_r_2_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_7_reg_vga_r_2_~feeder_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_7_reg_vga_r_2_~q\);

-- Location: LCCOMB_X60_Y55_N12
ix23446z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx23446z3 = ((\reg_q_3__dup_8~q\ & nx30427z3)) # (!nx22471z326)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001100110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => nx22471z326,
	datac => \reg_q_3__dup_8~q\,
	datad => nx30427z3,
	combout => nx23446z3);

-- Location: LCCOMB_X61_Y55_N12
ix23446z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx23446z2 = (nx24443z3 & (((\U_5_reg_random_sample_17_~q\ & nx22471z332)) # (!\U_8_reg_x_17_~q\))) # (!nx24443z3 & (\U_5_reg_random_sample_17_~q\ & ((nx22471z332))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx24443z3,
	datab => \U_5_reg_random_sample_17_~q\,
	datac => \U_8_reg_x_17_~q\,
	datad => nx22471z332,
	combout => nx23446z2);

-- Location: LCCOMB_X61_Y55_N6
ix23446z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx23446z1 = (nx22471z2 & (((!nx22471z112)))) # (!nx22471z2 & ((nx23446z3) # ((nx23446z2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111100101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx23446z3,
	datab => nx22471z2,
	datac => nx22471z112,
	datad => nx23446z2,
	combout => nx23446z1);

-- Location: FF_X61_Y55_N7
\U_5_reg_vga_rgb_17_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => nx23446z1,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_5_reg_vga_rgb_17_~q\);

-- Location: LCCOMB_X61_Y55_N0
\U_7_reg_vga_r_1_~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_7_reg_vga_r_1_~feeder_combout\ = \U_5_reg_vga_rgb_17_~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_5_reg_vga_rgb_17_~q\,
	combout => \U_7_reg_vga_r_1_~feeder_combout\);

-- Location: FF_X61_Y55_N1
\U_7_reg_vga_r_1_\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk65M_int~clkctrl_outclk\,
	d => \U_7_reg_vga_r_1_~feeder_combout\,
	clrn => \reset_n_int~clkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_7_reg_vga_r_1_~q\);

-- Location: LCCOMB_X60_Y55_N30
ix22449z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx22449z3 = ((\reg_q_2__dup_9~q\ & nx30427z3)) # (!nx22471z326)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101100110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_2__dup_9~q\,
	datab => nx22471z326,
	datad => nx30427z3,
	combout => nx22449z3);

-- Location: LCCOMB_X61_Y55_N24
ix22449z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx22449z2 = (\U_8_reg_x_16_~q\ & (\U_5_reg_random_sample_16_~q\ & ((nx22471z332)))) # (!\U_8_reg_x_16_~q\ & ((nx24443z3) # ((\U_5_reg_random_sample_16_~q\ & nx22471z332))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_8_reg_x_16_~q\,
	datab => \U_5_reg_random_sample_16_~q\,
	datac => nx24443z3,
	datad => nx22471z332,
	combout => nx22449z2);

-- Location: LCCOMB_X61_Y55_N2
ix22449z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx22449z1 = (nx22471z2 & (((!nx22471z112)))) # (!nx22471z2 & ((nx22449z3) # ((nx22449z2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111100101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22449z3,
	datab => nx22471z2,
	datac => nx22471z112,
	datad => nx22449z2,
	combout => nx22449z1);

-- Location: FF_X61_Y55_N3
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

-- Location: LCCOMB_X61_Y55_N26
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

-- Location: FF_X61_Y55_N27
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

-- Location: LCCOMB_X63_Y48_N14
ix7884z49270 : cycloneive_lcell_comb
-- Equation(s):
-- nx7884z2 = (((nx22471z19) # (!\reg_q_9_~q\)) # (!\reg_q_8_~q\)) # (!reset_n_int)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111011111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reset_n_int,
	datab => \reg_q_8_~q\,
	datac => nx22471z19,
	datad => \reg_q_9_~q\,
	combout => nx7884z2);

-- Location: LCCOMB_X63_Y48_N24
ix7884z49272 : cycloneive_lcell_comb
-- Equation(s):
-- nx7884z4 = (\reg_q_3_~q\ & ((\reg_q_2_~q\) # ((\reg_q_1_~q\) # (\reg_q_0_~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reg_q_2_~q\,
	datab => \reg_q_1_~q\,
	datac => \reg_q_3_~q\,
	datad => \reg_q_0_~q\,
	combout => nx7884z4);

-- Location: LCCOMB_X63_Y48_N8
ix7884z49271 : cycloneive_lcell_comb
-- Equation(s):
-- nx7884z3 = (nx7884z4) # ((\reg_q_7_~q\) # ((\reg_q_6_~q\) # (nx22471z33)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx7884z4,
	datab => \reg_q_7_~q\,
	datac => \reg_q_6_~q\,
	datad => nx22471z33,
	combout => nx7884z3);

-- Location: LCCOMB_X63_Y48_N18
ix7884z49269 : cycloneive_lcell_comb
-- Equation(s):
-- nx7884z1 = (nx7884z2) # (((nx7884z3 & nx52268z6)) # (!nx55169z5))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx7884z2,
	datab => nx7884z3,
	datac => nx52268z6,
	datad => nx55169z5,
	combout => nx7884z1);

-- Location: LCCOMB_X63_Y48_N10
ix7884z49273 : cycloneive_lcell_comb
-- Equation(s):
-- nx7884z5 = (nx22471z19) # (((nx55169z5) # (!nx52268z6)) # (!reset_n_int))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx22471z19,
	datab => reset_n_int,
	datac => nx52268z6,
	datad => nx55169z5,
	combout => nx7884z5);

-- Location: LCCOMB_X63_Y48_N20
U_4_lat_vga_vsync_n : cycloneive_lcell_comb
-- Equation(s):
-- \U_4_lat_vga_vsync_n~combout\ = (nx7884z5 & (nx7884z1)) # (!nx7884z5 & ((\U_4_lat_vga_vsync_n~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => nx7884z1,
	datab => \U_4_lat_vga_vsync_n~combout\,
	datad => nx7884z5,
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


