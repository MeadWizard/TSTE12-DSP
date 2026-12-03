###################################################################################
# Mentor Graphics Corporation
#
###################################################################################


################
# create clock #
################

# Precision Generated
create_clock [get_ports {fpga_clk}] -name {fpga_clk} -period 20 -waveform {0 10} -constraint_source derived

##########################
# create generated clock #
##########################

# Precision Generated
create_generated_clock -name {U_1/altpll_component/clk(0)} -source [get_ports {fpga_clk}] -multiply_by 13 -divide_by 10 -duty_cycle 50 [get_pins {U_1/altpll_component/clk(0)}] -constraint_source derived
