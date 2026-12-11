###################################################################################
# Mentor Graphics Corporation
#
###################################################################################


################
# create clock #
################

# Precision Generated
create_clock [get_ports {clk65M}] -name {clk65M} -period 20 -waveform {0 10}
create_clock [get_pins {ix55169z49270|combout}] -name {ix55169z49270/combout} -period 20 -waveform {0 10}
create_clock [get_pins {ix7884z49273|combout}] -name {ix7884z49273/combout} -period 20 -waveform {0 10}

##########################
# create generated clock #
##########################

# Precision Generated
create_generated_clock -name {U_2/reg_vga_hsync_n/out} -source [get_ports {clk65M}] -divide_by 2 -duty_cycle 50 [get_pins {U_2_reg_vga_hsync_n|q}]
