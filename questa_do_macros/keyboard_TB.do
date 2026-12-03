add wave -position end  sim:/keyboard_decoder_tb/KB_CLK
add wave -position end  sim:/keyboard_decoder_tb/KB_DATA
add wave -position end  sim:/keyboard_decoder_tb/SCANCODE
add wave -position end  sim:/keyboard_decoder_tb/fpga_clk
add wave -position end  sim:/keyboard_decoder_tb/reset

add wave -position end  sim:/keyboard_decoder_tb/U_0/counter

add wave -position end  sim:/keyboard_decoder_tb/scancode_enable
add wave -position end  sim:/keyboard_decoder_tb/U_2/verifying
add wave -position end  sim:/keyboard_decoder_tb/U_2/key
add wave -position end  sim:/keyboard_decoder_tb/U_2/scancode_enable

run 2500 ns
