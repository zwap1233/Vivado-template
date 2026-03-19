source scripts/source.tcl

#puts [get_files -of_objects [get_filesets sources_1]]

set_property synth_checkpoint_mode None [get_files $bd_dir/$bd_name/$bd_name.bd]
generate_target all [get_files $bd_dir/$bd_name/$bd_name.bd]

synth_design

write_checkpoint -force $out_dir/synth
