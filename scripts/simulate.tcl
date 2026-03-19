
source scripts/source.tcl

set_property SIMULATOR_LANGUAGE Verilog [current_project]

launch_simulation
run all

start_gui
