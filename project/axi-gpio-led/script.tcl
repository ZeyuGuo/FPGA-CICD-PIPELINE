#
# STEP: define directory and set variables' name
set device_name xcku060-ffva1156-2-i
set constraint_name system_wrapper
set top_name system_wrapper
set project_name axi-gpio-led

# source_dir: .bd .v files in repo
set source_dir /xilinx/data/fpga-project/project/$project_name/project
# ip_dir: .xci files in repo
set ip_dir /xilinx/data/fpga-project/project/$project_name/ip
# constraint_dir: .xdc files in repo
set constraint_dir /xilinx/data/fpga-project/project/$project_name/constraint
# project_dir : local project
set project_dir /xilinx/workspace/project
set output_dir /xilinx/workspace/project/vitis

set maxjobs 4
set_param general.maxThreads 4
file mkdir $project_dir
file mkdir $output_dir

#
# STEP: setup design sources and constraints, update ip files
#
create_project -force $project_name $project_dir -part $device_name
foreach bd_file [glob -nocomplain -directory $source_dir -types f *.bd] {
    add_files -norecurse $bd_file
}
foreach v_file [glob -nocomplain -directory $source_dir -types f *.v] {
    add_files -norecurse $v_file
}

update_compile_order -fileset sources_1

foreach xdc_file [glob -nocomplain -directory $constraint_dir -types f *.xdc] {
    add_files -fileset constrs_1 -norecurse $xdc_file
}
foreach xci_file [glob -nocomplain -directory /xilinx/data/fpga-project/project/axi-gpio-led/ip -types f */*.xci] {add_files -norecurse $xci_file}
set_property ip_repo_paths $ip_dir [current_project]
update_ip_catalog
upgrade_ip [get_ips]
create_ip_run [get_files -of_objects [get_fileset sources_1] $source_dir/system.bd]
# generate_target all [get_ips]
#
# STEP: open_bd_design, validate bd design, generate target, ip run
#
open_bd_design $source_dir/system.bd
validate_bd_design
generate_target all [get_files  $source_dir/system.bd]
update_compile_order -fileset sources_1
#
# STEP: run synthesis, implementation and write bitstream and hw_platform
#
launch_runs synth_1
wait_on_run synth_1
launch_runs impl_1 -to_step write_bitstream
wait_on_run impl_1
# export hardware xsa
write_hw_platform -fixed -include_bit -force -file $output_dir/system_wrapper.xsa

foreach bit_file [glob -nocomplain -directory $project_dir -types f **/*.bit] {
    # 只移动不在 output_dir 中的文件，防止重复移动
    if {![string match "$output_dir/*" $bit_file]} {
        puts "Moving: $bit_file -> $output_dir"
        file copy -force $bit_file "$output_dir/[file tail $bit_file]"
    }
}

puts "All .bit files have been moved to output_dir."




