###################################################################################
# Mentor Graphics Corporation
#
###################################################################################


################
# create clock #
################

# Precision Generated
create_clock [get_ports {pll_clk}] -name {pll_clk} -period 20 -waveform {0 10} -constraint_source derived
