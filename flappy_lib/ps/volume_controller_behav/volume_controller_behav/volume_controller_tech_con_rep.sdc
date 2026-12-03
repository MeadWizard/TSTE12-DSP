###################################################################################
# Mentor Graphics Corporation
#
###################################################################################


################
# create clock #
################

# Precision Generated
create_clock [get_ports {clk}] -name {clk} -domain {clk_PS} -period 20 -waveform {0 10} -constraint_source derived
