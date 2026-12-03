###################################################################################
# Mentor Graphics Corporation
#
###################################################################################


################
# create clock #
################

# Precision Generated
create_clock [get_ports {fpga_clk}] -name {fpga_clk} -period 20 -waveform {0 10} -constraint_source derived
create_clock [get_pins {U_6/U_4/ix5/out}] -name {U_6/U_4/ix5/out} -period 20 -waveform {0 10} -constraint_source derived
create_clock [get_pins {U_6/U_4/ix3/out}] -name {U_6/U_4/ix3/out} -period 20 -waveform {0 10} -constraint_source derived

##########################
# create generated clock #
##########################

# Precision Generated
create_generated_clock -name {U_1/altpll_component/clk(0)} -source [get_ports {fpga_clk}] -multiply_by 13 -divide_by 10 -duty_cycle 50 [get_pins {U_1/altpll_component/clk(0)}] -constraint_source derived
create_generated_clock -name {U_6/U_2/reg_vga_hsync_n/out} -source [get_pins {U_1/altpll_component/clk(0)}] -divide_by 2 -duty_cycle 65 [get_pins {U_6/U_2/reg_vga_hsync_n/out}] -constraint_source derived
