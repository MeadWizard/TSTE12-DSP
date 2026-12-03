## SETUP
puts "Info: HDL Designer Synthesis run started"

## Set current project and folder
if {[string length [info commands new_project]]} {
   open_project "/courses/TSTE12/proj/projgrp02/flappy/flappy_lib/ps/volume_controller_behav/volume_controller_behav.psp"
} else {
   set_working_dir "/courses/TSTE12/proj/projgrp02/flappy/flappy_lib/ps/volume_controller_behav"
}

## Overwrite implementation folder
if {[string length [info commands new_impl]]} {
   delete_impl -impl volume_controller_behav
   new_impl -name volume_controller_behav
} else {
   file delete -force volume_controller_behav
   setup_design -impl volume_controller_behav
}

## Implementation settings
MGS_Gui::notify_gui lock
setup_design -manufacturer "Intel FPGA" -family "Cyclone IV E" -part "EP4CE115F29C7" -speed "7" 

## Design Settings
setup_design -addio=true
setup_design -safe_fsm_type=none
setup_design -retiming=false
if {[catch {setup_design -2004c_compile_mode=false}]} {
catch {setup_design -frontend_2004=false}
}

setup_design -vhdl=false
setup_design -verilog=false
setup_design -edif=true
setup_design -frequency="50"

## Read in source files
catch {source "/courses/TSTE12/proj/projgrp02/flappy/flappy_lib/ps/volume_controller_behav/hds/add_files.tcl"}
MGS_Gui::notify_gui unlock

## Compile & Synthesize
MGS_Gui::notify_gui lock
if {[catch compile]} {
   MGS_Gui::notify_gui unlock
} elseif {[catch synthesize]} {
   MGS_Gui::notify_gui unlock
} else {
   MGS_Gui::notify_gui unlock
}

## Run Place and Route
MGS_Gui::notify_gui lock
if {[catch { place_and_route {cl} -install_dir {/sw/altera/quartus_2023.1/quartus} -ba_format VHDL }]} {
   MGS_Gui::notify_gui unlock
} else {
   MGS_Gui::notify_gui unlock
}

puts "Info: HDL Designer Synthesis run finished"


