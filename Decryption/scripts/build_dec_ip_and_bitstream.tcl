set dec_proj_dir "D:/CKKS/FPGA-based-CKKS-Homomorphic-Encryption-of-Audio-with-Bootstrapping-using-Cloud-in-Zynq-7000/Decryption/Decryption_CKKS"
set proj_path    "$dec_proj_dir/Decryption_CKKS.xpr"
set ip_repo_dir  "D:/CKKS/FPGA-based-CKKS-Homomorphic-Encryption-of-Audio-with-Bootstrapping-using-Cloud-in-Zynq-7000/Decryption/ip_repo/ckks_dec_axi_ip"
set src_dir      "$dec_proj_dir/Decryption_CKKS.srcs/sources_1/new"
set sim_dir      "$dec_proj_dir/Decryption_CKKS.srcs/sim_1/new"
set xdc_dir      "$dec_proj_dir/Decryption_CKKS.srcs/constrs_1/new"

open_project $proj_path

if {[get_bd_designs -quiet design_1] ne ""} {
    close_bd_design [get_bd_designs design_1]
}
if {[get_files -quiet design_1.bd] ne ""} {
    remove_files [get_files design_1.bd]
}
if {[get_files -quiet design_1_wrapper.v] ne ""} {
    remove_files [get_files design_1_wrapper.v]
}

if {[llength [get_files -quiet "$src_dir/*.v"]] == 0} {
    add_files -norecurse [glob -nocomplain "$src_dir/*.vh"]
    add_files -norecurse [glob -nocomplain "$src_dir/*.v"]
    set_property is_global_include true [get_files "$src_dir/ckks_dec_params.vh"]
    add_files -fileset constrs_1 -norecurse "$xdc_dir/zedboard_dec_ckks.xdc"
    add_files -fileset sim_1 -norecurse "$sim_dir/tb_ckks_dec_audio.v"
}

set_property top ckks_dec_axi_wrapper [current_fileset]
set_property top tb_ckks_dec_audio [get_filesets sim_1]
update_compile_order -fileset sources_1
update_compile_order -fileset sim_1

puts "=== [1/5] Packaging AXI4-Lite IP: ckks_dec_axi_ip ==="
file mkdir $ip_repo_dir
ipx::package_project -root_dir $ip_repo_dir -vendor user.org -library user -taxonomy /UserIP -import_files -force
set core [ipx::current_core]
set_property name ckks_dec_axi_ip $core
set_property display_name "CKKS Audio Decryption + RELIN AXI4-Lite IP" $core
set_property description "CKKS RLWE Audio Decryption, Relinearization (RELIN), Rescaling, and Decoding over AXI4-Lite" $core
set_property version 1.0 $core

ipx::associate_bus_interfaces -busif s_axi -clock s_axi_aclk $core
set_property supported_families {zynq Production} $core
ipx::create_xgui_files $core
ipx::update_checksums $core
ipx::save_core $core
ipx::unload_core $core

set_property ip_repo_paths [list "D:/CKKS/FPGA-based-CKKS-Homomorphic-Encryption-of-Audio-with-Bootstrapping-using-Cloud-in-Zynq-7000/Decryption/ip_repo"] [current_project]
update_ip_catalog -rebuild

puts "=== [2/5] Creating Zynq-7000 Block Design (design_1) ==="
if {[get_bd_designs -quiet design_1] ne ""} {
    close_bd_design [get_bd_designs design_1]
}
if {[get_files -quiet design_1.bd] ne ""} {
    remove_files [get_files design_1.bd]
}

create_bd_design "design_1"
create_bd_cell -type ip -vlnv xilinx.com:ip:processing_system7:* processing_system7_0
apply_bd_automation -rule xilinx.com:bd_rule:processing_system7 \
    -config {make_external "FIXED_IO, DDR" apply_board_preset "1" Master "Disable" Slave "Disable"} \
    [get_bd_cells processing_system7_0]

set_property -dict [list CONFIG.PCW_FPGA0_PERIPHERAL_FREQMHZ {50}] [get_bd_cells processing_system7_0]

create_bd_cell -type ip -vlnv user.org:user:ckks_dec_axi_ip:1.0 ckks_dec_axi_ip_0
apply_bd_automation -rule xilinx.com:bd_rule:axi4 \
    -config {Master "/processing_system7_0/M_AXI_GP0" intc_ip "New AXI Interconnect" Clk_x "/processing_system7_0/FCLK_CLK0"} \
    [get_bd_intf_pins ckks_dec_axi_ip_0/s_axi]

assign_bd_address -target_address_space /processing_system7_0/Data [get_bd_addr_segs ckks_dec_axi_ip_0/s_axi/reg0] -force
set_property offset 0x40000000 [get_bd_addr_segs {processing_system7_0/Data/SEG_ckks_dec_axi_ip_0_reg0}]
set_property range 64K [get_bd_addr_segs {processing_system7_0/Data/SEG_ckks_dec_axi_ip_0_reg0}]

regenerate_bd_layout
validate_bd_design
save_bd_design

puts "=== [3/5] Generating design_1_wrapper ==="
generate_target all [get_files design_1.bd]
make_wrapper -files [get_files design_1.bd] -top -force
set wrapper_file "$dec_proj_dir/Decryption_CKKS.gen/sources_1/bd/design_1/hdl/design_1_wrapper.v"
if {![file exists $wrapper_file]} {
    set wrapper_file "$dec_proj_dir/Decryption_CKKS.srcs/sources_1/bd/design_1/hdl/design_1_wrapper.v"
}
add_files -norecurse -force $wrapper_file
set_property top design_1_wrapper [current_fileset]
update_compile_order -fileset sources_1

puts "=== [4/5] Launching Synth + Impl + Write Bitstream ==="
if {[get_runs -quiet synth_1] ne ""} { reset_run synth_1 }
launch_runs impl_1 -to_step write_bitstream -jobs 8
wait_on_run impl_1

set impl_status [get_property STATUS [get_runs impl_1]]
puts "Implementation Status: $impl_status"
if {[string match "*ERROR*" $impl_status] || ![string match "*Complete*" $impl_status]} {
    error "Implementation failed with status: $impl_status"
}

open_run impl_1
report_utilization -file "D:/CKKS/FPGA-based-CKKS-Homomorphic-Encryption-of-Audio-with-Bootstrapping-using-Cloud-in-Zynq-7000/Decryption/scripts/dec_impl_utilization_report.txt"
report_timing_summary -file "D:/CKKS/FPGA-based-CKKS-Homomorphic-Encryption-of-Audio-with-Bootstrapping-using-Cloud-in-Zynq-7000/Decryption/scripts/dec_impl_timing_report.txt"
close_design

puts "=== [5/5] Exporting design_1_wrapper.xsa ==="
write_hw_platform -fixed -include_bit -force -file "$dec_proj_dir/design_1_wrapper.xsa"
close_project
puts "=== Decryption_CKKS Bitstream & XSA Complete! ==="
