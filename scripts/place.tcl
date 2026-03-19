source scripts/vars.tcl

open_checkpoint $out_dir/synth.dcp

opt_design
place_design
phys_opt_design

write_checkpoint -force $out_dir/place
