source scripts/vars.tcl

open_checkpoint $out_dir/place.dcp

route_design

write_checkpoint -force $out_dir/route
report_timing -sort_by group -max_paths 100 -path_type summary -file $out_dir/route_timing.rpt -rpx $out_dir/route_timing.rpx
report_clock_utilization -file $out_dir/clock_util.rpt
report_utilization -file $out_dir/route_util.rpt
report_power -file $out_dir/route_power.rpt -rpx $out_dir/route_power.rpx
report_drc -file $out_dir/imp_drc.rpt -rpx $out_dir/imp_drc.rpx

write_verilog -force $out_dir/bft_impl_netlist.v
write_xdc -no_fixed_only -force $out_dir/bft_impl.xdc

write_bitstream -force $out_dir/bft.bit
