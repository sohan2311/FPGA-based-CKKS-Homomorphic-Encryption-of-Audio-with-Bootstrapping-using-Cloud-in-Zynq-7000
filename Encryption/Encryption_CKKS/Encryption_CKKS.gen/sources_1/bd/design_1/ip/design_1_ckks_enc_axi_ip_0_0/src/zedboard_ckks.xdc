############################################################################
# CKKS Audio Encryption + Bootstrapping Constraints (Zynq-7000 xc7z020clg484-1)
############################################################################
if {[llength [get_ports -quiet s_axi_aclk]] > 0} {
    create_clock -period 20.000 -name s_axi_aclk [get_ports s_axi_aclk]
}
set_operating_conditions -process typical
set_operating_conditions -design_power_budget 3.000
