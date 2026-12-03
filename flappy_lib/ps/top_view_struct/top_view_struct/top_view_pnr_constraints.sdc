###################################################################################
# Mentor Graphics Corporation
#
###################################################################################


################
# create clock #
################

# Precision Generated
create_clock [get_ports {fpga_clk}] -name {fpga_clk} -period 20 -waveform {0 10}
create_clock [get_pins {ix40034z49270|combout}] -name {ix40034z49270/combout} -period 20 -waveform {0 10}
create_clock [get_pins {ix55123z49272|combout}] -name {ix55123z49272/combout} -period 20 -waveform {0 10}

##########################
# create generated clock #
##########################

# Precision Generated
#Info: Precision generated CGC at PLL/DLL O/P are not passed to P&R as P&R can compute the same internally.
#	create_generated_clock -name {U_1/altpll_component/clk(0)} -source [get_ports {fpga_clk}] -multiply_by 13 -divide_by 10 -duty_cycle 50 [get_pins {U_1_altpll_component|clk(0)}]
create_generated_clock -name {U_6/U_2/reg_vga_hsync_n/out} -source [get_pins {U_1_altpll_component|clk(0)}] -divide_by 2 -duty_cycle 65 [get_pins {U_6_U_2_reg_vga_hsync_n|q}]
