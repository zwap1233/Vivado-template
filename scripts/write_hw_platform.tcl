source scripts/vars.tcl

open_checkpoint $out_dir/route.dcp

write_hw_platform -include_bit -verbose -force $out_dir/hw_platform.xsa
