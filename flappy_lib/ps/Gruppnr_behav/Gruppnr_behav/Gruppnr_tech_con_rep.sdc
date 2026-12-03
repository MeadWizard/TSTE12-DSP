###################################################################################
# Mentor Graphics Corporation
#
###################################################################################


################
# create clock #
################

# Precision Generated
create_clock  -name {VirtualClock} -domain {VirtualClock_PS} -period 20 -waveform {0 10} -constraint_source derived
