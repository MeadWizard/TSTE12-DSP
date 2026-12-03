###################################################################################
# Mentor Graphics Corporation
#
###################################################################################


################
# create clock #
################

# Precision Generated
create_clock [get_ports {fpga_clk}] -name {fpga_clk} -domain {fpga_clk_PS} -period 20 -waveform {0 10} -constraint_source derived
