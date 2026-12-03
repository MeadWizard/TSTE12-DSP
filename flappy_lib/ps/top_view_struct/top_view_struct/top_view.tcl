if { ![project_exists {top_view}] } {
     project_new {top_view}
} else {
     project_open {top_view}
}
set_project_settings -cmp {top_view}
if { ![project_settings_exist -sim top_view] } {
        set_project_settings -sim top_view
}
set_global_assignment -section_id {top_view} -name {EDA_DESIGN_ENTRY_SYNTHESIS_TOOL} {PRECISION SYNTHESIS}
set_global_assignment -section_id {top_view} -name {EDA_SIMULATION_TOOL} {MODELSIM (VHDL OUTPUT FROM QUARTUS II)}
set_global_assignment -name {VQM_FILE} {top_view.vqm}
set_global_assignment -name {USE_TIMEQUEST_TIMING_ANALYZER} {ON}
set_global_assignment -section_id {eda_design_synthesis} -name {EDA_USE_LMF} {mentor.lmf}
set_global_assignment -section_id {eda_design_synthesis} -name {EDA_INPUT_GND_NAME} {GND}
set_global_assignment -section_id {eda_design_synthesis} -name {EDA_INPUT_VCC_NAME} {VCC}
set_global_assignment -section_id {eda_design_synthesis} -name {EDA_SHOW_LMF_MAPPING_MESSAGES} {OFF}
set_global_assignment -section_id {eda_design_synthesis} -name {EDA_RUN_TOOL_AUTOMATICALLY} {OFF}
set_global_assignment -section_id {eda_design_synthesis} -name {EDA_INPUT_DATA_FORMAT} {VQM}
set_global_assignment -section_id {eda_design_synthesis} -name {EDA_OUTPUT_DATA_FORMAT} {VQM}
set_global_assignment -section_id {eda_simulation} -name {EDA_FLATTEN_BUSES} {OFF}
set_global_assignment -section_id {eda_simulation} -name {EDA_GENERATE_FUNCTIONAL_NETLIST} {ON}
set_global_assignment -section_id {eda_timing_analysis} -name {EDA_FLATTEN_BUSES} {OFF}
set_global_assignment -section_id {eda_design_synthesis} -name {AUTO_SHIFT_REGISTER_RECOGNITION} {OFF}
set_global_assignment -section_id {eda_design_synthesis} -name {AUTO_RAM_RECOGNITION} {OFF}
set_global_assignment -section_id {eda_design_synthesis} -name {AUTO_ROM_RECOGNITION} {OFF}
set_global_assignment -name {BLOCK_RAM_TO_MLAB_CELL_CONVERSION} {OFF}
set_global_assignment -name {READ_OR_WRITE_IN_BYTE_ADDRESS} {ON}
if { [file exists {top_view_altera.prop}] } {
  source top_view_altera.prop
}
set_global_assignment -name {FAMILY} {CYCLONE IV E}
set_global_assignment -section_id {top_view} -name {DEVICE} {EP4CE115F29C7}
set_location_assignment PIN_D2 -to ADCDAT
set_location_assignment PIN_C2 -to ADCLRC
set_location_assignment PIN_F2 -to BCLK
set_location_assignment PIN_E3 -to DACLRC
set_location_assignment PIN_Y2 -to fpga_clk
set_location_assignment PIN_G6 -to kb_clk
set_location_assignment PIN_H5 -to kb_data
set_location_assignment PIN_M23 -to reset
set_location_assignment PIN_D1 -to DACDAT
set_location_assignment PIN_E1 -to XTIMCLK
set_location_assignment PIN_AC17 -to hex6[6]
set_location_assignment PIN_AA15 -to hex6[5]
set_location_assignment PIN_AB15 -to hex6[4]
set_location_assignment PIN_AB17 -to hex6[3]
set_location_assignment PIN_AA16 -to hex6[2]
set_location_assignment PIN_AB16 -to hex6[1]
set_location_assignment PIN_AA17 -to hex6[0]
set_location_assignment PIN_AA14 -to hex7[6]
set_location_assignment PIN_AG18 -to hex7[5]
set_location_assignment PIN_AF17 -to hex7[4]
set_location_assignment PIN_AH17 -to hex7[3]
set_location_assignment PIN_AG17 -to hex7[2]
set_location_assignment PIN_AE17 -to hex7[1]
set_location_assignment PIN_AD17 -to hex7[0]
set_location_assignment PIN_E21 -to led0
set_location_assignment PIN_E22 -to led1
set_location_assignment PIN_E25 -to led2
set_location_assignment PIN_E24 -to led3
set_location_assignment PIN_D12 -to vga_b[7]
set_location_assignment PIN_D11 -to vga_b[6]
set_location_assignment PIN_C12 -to vga_b[5]
set_location_assignment PIN_A11 -to vga_b[4]
set_location_assignment PIN_B11 -to vga_b[3]
set_location_assignment PIN_C11 -to vga_b[2]
set_location_assignment PIN_A10 -to vga_b[1]
set_location_assignment PIN_B10 -to vga_b[0]
set_location_assignment PIN_F11 -to vga_blank
set_location_assignment PIN_A12 -to vga_clk
set_location_assignment PIN_C9 -to vga_g[7]
set_location_assignment PIN_F10 -to vga_g[6]
set_location_assignment PIN_B8 -to vga_g[5]
set_location_assignment PIN_C8 -to vga_g[4]
set_location_assignment PIN_H12 -to vga_g[3]
set_location_assignment PIN_F8 -to vga_g[2]
set_location_assignment PIN_G11 -to vga_g[1]
set_location_assignment PIN_g8 -to vga_g[0]
set_location_assignment PIN_G13 -to vga_hsync_n
set_location_assignment PIN_H10 -to vga_r[7]
set_location_assignment PIN_H8 -to vga_r[6]
set_location_assignment PIN_J12 -to vga_r[5]
set_location_assignment PIN_G10 -to vga_r[4]
set_location_assignment PIN_F12 -to vga_r[3]
set_location_assignment PIN_D10 -to vga_r[2]
set_location_assignment PIN_E11 -to vga_r[1]
set_location_assignment PIN_E12 -to vga_r[0]
set_location_assignment PIN_C10 -to vga_sync
set_location_assignment PIN_C13 -to vga_vsync_n
set_location_assignment PIN_B7 -to I2C_clk
set_location_assignment PIN_A8 -to I2C_dat
set_global_assignment -name {PROJECT_SHOW_ENTITY_NAME} {OFF}
set_global_assignment -name {SDC_FILE} {top_view_pnr_constraints.sdc}
export_assignment_files
package require ::quartus::flow
if { [catch {execute_module -tool map} result] } {
  puts "Error running quartus_map $result"
} elseif { [catch {execute_module -tool fit} result] } {
  puts "Error running quartus_fit $result"
} elseif { [catch {execute_module -tool sta -args --do_report_timing} result] } {
  puts "Error running quartus_sta $result"
} elseif { [catch {execute_module -tool asm} result] } {
  puts "Error running quartus_asm $result"
} elseif { [catch {execute_module -tool eda} result] } {
  puts "Error running quartus_eda $result"
}
project_close
