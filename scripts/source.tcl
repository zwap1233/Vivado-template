#Load the source files and ips, presumes that the variable top and part are set with the top module and part name

source scripts/vars.tcl

set part [lindex $argv 0]

create_project -in_memory -part $part

set_property TARGET_LANGUAGE Verilog [current_project]

set_property source_mgmt_mode All [current_project]

set_property ip_repo_paths $ip_dir [current_fileset]
update_ip_catalog

#read sources
read_verilog -quiet [lsearch -all -inline -not [glob -nocomplain $src_dir/*.v] */f_*]
#read_ip -quiet [glob -nocomplain $ip_dir/*/*.xci]
read_xdc -quiet [glob -nocomplain $src_dir/*.xdc]

#only one block design is suported
if {![file exists $bd_dir/$bd_name/$bd_name.bd]} {
	# generate a default empty block design if no block design exists
	puts "Creating Block design"
	create_bd_design -dir $bd_dir $bd_name
}

read_bd $bd_dir/$bd_name/$bd_name.bd
set errorcode [catch {
	puts "Creating block design wrapper"
	make_wrapper -files [get_files $bd_dir/$bd_name/${bd_name}.bd] -top
} result]

if {$errorcode == 0} {
	read_verilog -quiet $bd_dir/$bd_name/hdl/${bd_name}_wrapper.v
} else {
	puts "Failed to make block diagram wrapper, Error: $errorcode Msg: $result"
}

#this will fail if the block design is not valid, but at that point you dont have a working design anyway so who cares! the block design will still open in vivado so you can fix it.
set_property top ${bd_name}_wrapper [current_fileset]

update_compile_order -fileset [current_fileset]
