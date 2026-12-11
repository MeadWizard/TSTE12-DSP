add wave -position end  sim:/analyzer_tb/fpga_clk
add wave -position end  sim:/analyzer_tb/reset
add wave -position end  sim:/analyzer_tb/U_0/counter

add wave -position end  sim:/analyzer_tb/Modifed_Amplitude_in
add wave -position end  sim:/analyzer_tb/Modified_Channel_in



add wave -position end  sim:/analyzer_tb/U_0/peak_register_left
add wave -position end  sim:/analyzer_tb/U_0/peak_register_right

add wave -position end  sim:/analyzer_tb/U_0/sum_register_left
add wave -position end  sim:/analyzer_tb/U_0/sum_register_right



add wave -position end  sim:/analyzer_tb/Right_Average_Audio
add wave -position end  sim:/analyzer_tb/Right_Peak_Audio

add wave -position end  sim:/analyzer_tb/Left_Average_Audio
add wave -position end  sim:/analyzer_tb/Left_Peak_Audio

run 5000 ns
