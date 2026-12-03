###################################################################################
# Mentor Graphics Corporation
#
###################################################################################


################
# create clock #
################

# Precision Generated
create_clock [get_ports {clk65M}] -name {clk65M} -period 20 -waveform {0 10} -constraint_source derived
create_clock [get_pins {U_4/ix5/out}] -name {U_4/ix5/out} -period 20 -waveform {0 10} -constraint_source derived
create_clock [get_pins {U_4/ix3/out}] -name {U_4/ix3/out} -period 20 -waveform {0 10} -constraint_source derived

##########################
# create generated clock #
##########################

# Precision Generated
create_generated_clock -name {U_2/reg_vga_hsync_n/out} -source [get_ports {clk65M}] -divide_by 2 -duty_cycle 50 [get_pins {U_2/reg_vga_hsync_n/out}] -constraint_source derived
