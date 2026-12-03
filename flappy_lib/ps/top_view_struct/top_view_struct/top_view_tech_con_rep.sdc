###################################################################################
# Mentor Graphics Corporation
#
###################################################################################


################
# create clock #
################

# Precision Generated
create_clock [get_ports {fpga_clk}] -name {fpga_clk} -domain {fpga_clk_PS} -period 20 -waveform {0 10} -constraint_source derived
create_clock [get_pins {ix40034z49270/combout}] -name {ix40034z49270/combout} -domain {fpga_clk_PS} -period 20 -waveform {0 10} -constraint_source derived
create_clock [get_pins {ix55123z49272/combout}] -name {ix55123z49272/combout} -domain {fpga_clk_PS} -period 20 -waveform {0 10} -constraint_source derived

##########################
# create generated clock #
##########################

# Precision Generated
#Info: Precision generated CGC at PLL/DLL O/P are not passed to P&R as P&R can compute the same internally.
#	create_generated_clock -name {U_1/altpll_component/clk(0)} -domain {fpga_clk_PS} -source [get_ports {fpga_clk}] -multiply_by 13 -divide_by 10 -duty_cycle 50 [get_pins {U_1_altpll_component/clk(0)}] -constraint_source derived
create_generated_clock -name {U_6/U_2/reg_vga_hsync_n/out} -domain {fpga_clk_PS} -source [get_pins {U_1_altpll_component/clk(0)}] -divide_by 2 -duty_cycle 65 [get_pins {U_6_U_2_reg_vga_hsync_n/q}] -constraint_source derived
