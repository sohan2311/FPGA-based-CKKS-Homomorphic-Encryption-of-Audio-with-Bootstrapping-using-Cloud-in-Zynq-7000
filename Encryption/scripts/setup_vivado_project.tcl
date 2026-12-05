set proj_path "D:/CKKS/FPGA-based-CKKS-Homomorphic-Encryption-of-Audio-with-Bootstrapping-using-Cloud-in-Zynq-7000/Encryption/Encryption_CKKS/Encryption_CKKS.xpr"
open_project $proj_path

set src_dir "D:/CKKS/FPGA-based-CKKS-Homomorphic-Encryption-of-Audio-with-Bootstrapping-using-Cloud-in-Zynq-7000/Encryption/Encryption_CKKS/Encryption_CKKS.srcs/sources_1/new"
set mem_dir "D:/CKKS/FPGA-based-CKKS-Homomorphic-Encryption-of-Audio-with-Bootstrapping-using-Cloud-in-Zynq-7000/Encryption/Encryption_CKKS/Encryption_CKKS.srcs/sources_1/mem"
set sim_dir "D:/CKKS/FPGA-based-CKKS-Homomorphic-Encryption-of-Audio-with-Bootstrapping-using-Cloud-in-Zynq-7000/Encryption/Encryption_CKKS/Encryption_CKKS.srcs/sim_1/new"
set xdc_dir "D:/CKKS/FPGA-based-CKKS-Homomorphic-Encryption-of-Audio-with-Bootstrapping-using-Cloud-in-Zynq-7000/Encryption/Encryption_CKKS/Encryption_CKKS.srcs/constrs_1/new"

add_files -norecurse [glob -nocomplain "$src_dir/*.vh"]
add_files -norecurse [glob -nocomplain "$src_dir/*.v"]
set_property is_global_include true [get_files "$src_dir/ckks_params.vh"]

set mem_files [glob -nocomplain "$mem_dir/*.mem"]
if {[llength $mem_files] > 0} {
    add_files -norecurse $mem_files
    add_files -fileset sim_1 -norecurse $mem_files
}

add_files -fileset constrs_1 -norecurse "$xdc_dir/zedboard_ckks.xdc"

add_files -fileset sim_1 -norecurse "$sim_dir/tb_ckks_enc_audio.v"

set_property top ckks_axi_wrapper [current_fileset]
set_property top tb_ckks_enc_audio [get_filesets sim_1]
update_compile_order -fileset sources_1
update_compile_order -fileset sim_1

puts "=== Running Vivado Synthesis Check (xc7z020clg484-1) ==="
synth_design -top ckks_axi_wrapper -part xc7z020clg484-1
report_utilization -file "D:/CKKS/FPGA-based-CKKS-Homomorphic-Encryption-of-Audio-with-Bootstrapping-using-Cloud-in-Zynq-7000/Encryption/scripts/synth_utilization_report.txt"
report_timing_summary -file "D:/CKKS/FPGA-based-CKKS-Homomorphic-Encryption-of-Audio-with-Bootstrapping-using-Cloud-in-Zynq-7000/Encryption/scripts/synth_timing_report.txt"

close_design
close_project
puts "=== Encryption_CKKS.xpr configured and synthesized successfully! ==="
