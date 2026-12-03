###################################################################################
# Mentor Graphics Corporation
#
###################################################################################


################
# create clock #
################

# Precision Generated
create_clock [get_ports {clk65M}] -name {clk65M} -domain {clk65M_PS} -period 20 -waveform {0 10} -constraint_source derived
create_clock [get_pins {ix55169z49270/combout}] -name {ix55169z49270/combout} -domain {clk65M_PS} -period 20 -waveform {0 10} -constraint_source derived
create_clock [get_pins {ix7884z49272/combout}] -name {ix7884z49272/combout} -domain {clk65M_PS} -period 20 -waveform {0 10} -constraint_source derived

##########################
# create generated clock #
##########################

# Precision Generated
create_generated_clock -name {U_2/reg_vga_hsync_n/out} -domain {clk65M_PS} -source [get_ports {clk65M}] -divide_by 2 -duty_cycle 50 [get_pins {U_2_reg_vga_hsync_n/q}] -constraint_source derived
