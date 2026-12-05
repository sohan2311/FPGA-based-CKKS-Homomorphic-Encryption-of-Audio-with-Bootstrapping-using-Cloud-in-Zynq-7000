// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
// Date        : Wed Dec  2 16:46:13 2026
// Host        : Sohan running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               d:/CKKS/CKKS_boot_fin/Decryption/Decryption_CKKS/Decryption_CKKS.gen/sources_1/bd/design_1/ip/design_1_ckks_dec_axi_ip_0_0_1/design_1_ckks_dec_axi_ip_0_0_sim_netlist.v
// Design      : design_1_ckks_dec_axi_ip_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg484-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_ckks_dec_axi_ip_0_0,ckks_dec_axi_wrapper,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "package_project" *) 
(* X_CORE_INFO = "ckks_dec_axi_wrapper,Vivado 2025.2" *) 
(* NotValidForBitStream *)
module design_1_ckks_dec_axi_ip_0_0
   (s_axi_aclk,
    s_axi_aresetn,
    s_axi_awaddr,
    s_axi_awvalid,
    s_axi_awready,
    s_axi_wdata,
    s_axi_wstrb,
    s_axi_wvalid,
    s_axi_wready,
    s_axi_bresp,
    s_axi_bvalid,
    s_axi_bready,
    s_axi_araddr,
    s_axi_arvalid,
    s_axi_arready,
    s_axi_rdata,
    s_axi_rresp,
    s_axi_rvalid,
    s_axi_rready);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 s_axi_aclk CLK" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME s_axi_aclk, ASSOCIATED_BUSIF s_axi, ASSOCIATED_RESET s_axi_aresetn, FREQ_HZ 50000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0" *) input s_axi_aclk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 s_axi_aresetn RST" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME s_axi_aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input s_axi_aresetn;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi AWADDR" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME s_axi, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 50000000, ID_WIDTH 0, ADDR_WIDTH 6, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 0, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, NUM_READ_THREADS 4, NUM_WRITE_THREADS 4, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *) input [5:0]s_axi_awaddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi AWVALID" *) input s_axi_awvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi AWREADY" *) output s_axi_awready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi WDATA" *) input [31:0]s_axi_wdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi WSTRB" *) input [3:0]s_axi_wstrb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi WVALID" *) input s_axi_wvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi WREADY" *) output s_axi_wready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi BRESP" *) output [1:0]s_axi_bresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi BVALID" *) output s_axi_bvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi BREADY" *) input s_axi_bready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi ARADDR" *) input [5:0]s_axi_araddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi ARVALID" *) input s_axi_arvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi ARREADY" *) output s_axi_arready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi RDATA" *) output [31:0]s_axi_rdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi RRESP" *) output [1:0]s_axi_rresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi RVALID" *) output s_axi_rvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi RREADY" *) input s_axi_rready;

  wire \<const0> ;
  wire s_axi_aclk;
  wire [5:0]s_axi_araddr;
  wire s_axi_aresetn;
  wire s_axi_arready;
  wire s_axi_arvalid;
  wire [5:0]s_axi_awaddr;
  wire s_axi_awready;
  wire s_axi_awvalid;
  wire s_axi_bvalid;
  wire [31:0]s_axi_rdata;
  wire s_axi_rvalid;
  wire [31:0]s_axi_wdata;
  wire s_axi_wready;
  wire s_axi_wvalid;
  wire [1:0]NLW_inst_s_axi_bresp_UNCONNECTED;
  wire [1:0]NLW_inst_s_axi_rresp_UNCONNECTED;

  assign s_axi_bresp[1] = \<const0> ;
  assign s_axi_bresp[0] = \<const0> ;
  assign s_axi_rresp[1] = \<const0> ;
  assign s_axi_rresp[0] = \<const0> ;
  GND GND
       (.G(\<const0> ));
  design_1_ckks_dec_axi_ip_0_0_ckks_dec_axi_wrapper inst
       (.s_axi_aclk(s_axi_aclk),
        .s_axi_araddr({s_axi_araddr[5:2],1'b0,1'b0}),
        .s_axi_aresetn(s_axi_aresetn),
        .s_axi_arready(s_axi_arready),
        .s_axi_arvalid(s_axi_arvalid),
        .s_axi_awaddr({s_axi_awaddr[5:2],1'b0,1'b0}),
        .s_axi_awready(s_axi_awready),
        .s_axi_awvalid(s_axi_awvalid),
        .s_axi_bready(1'b0),
        .s_axi_bresp(NLW_inst_s_axi_bresp_UNCONNECTED[1:0]),
        .s_axi_bvalid(s_axi_bvalid),
        .s_axi_rdata(s_axi_rdata),
        .s_axi_rready(1'b0),
        .s_axi_rresp(NLW_inst_s_axi_rresp_UNCONNECTED[1:0]),
        .s_axi_rvalid(s_axi_rvalid),
        .s_axi_wdata(s_axi_wdata),
        .s_axi_wready(s_axi_wready),
        .s_axi_wstrb({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_wvalid(s_axi_wvalid));
endmodule

(* ORIG_REF_NAME = "ckks_dec_axi_wrapper" *) 
module design_1_ckks_dec_axi_ip_0_0_ckks_dec_axi_wrapper
   (s_axi_aclk,
    s_axi_aresetn,
    s_axi_awaddr,
    s_axi_awvalid,
    s_axi_awready,
    s_axi_wdata,
    s_axi_wstrb,
    s_axi_wvalid,
    s_axi_wready,
    s_axi_bresp,
    s_axi_bvalid,
    s_axi_bready,
    s_axi_araddr,
    s_axi_arvalid,
    s_axi_arready,
    s_axi_rdata,
    s_axi_rresp,
    s_axi_rvalid,
    s_axi_rready);
  input s_axi_aclk;
  input s_axi_aresetn;
  input [5:0]s_axi_awaddr;
  input s_axi_awvalid;
  output s_axi_awready;
  input [31:0]s_axi_wdata;
  input [3:0]s_axi_wstrb;
  input s_axi_wvalid;
  output s_axi_wready;
  output [1:0]s_axi_bresp;
  output s_axi_bvalid;
  input s_axi_bready;
  input [5:0]s_axi_araddr;
  input s_axi_arvalid;
  output s_axi_arready;
  output [31:0]s_axi_rdata;
  output [1:0]s_axi_rresp;
  output s_axi_rvalid;
  input s_axi_rready;

  wire \<const0> ;
  wire \dec_cnt[10]_i_3_n_0 ;
  wire [10:0]dec_cnt_reg;
  wire frame_done_latched;
  wire [31:0]m_signed_w;
  wire n_0_1344;
  wire p_0_in;
  wire [10:0]p_0_in__0;
  wire push_pulse;
  wire push_pulse_i_1_n_0;
  wire push_pulse_i_2_n_0;
  wire [0:0]reg_c1_hi;
  wire \reg_c1_hi_reg_n_0_[0] ;
  wire \reg_c1_hi_reg_n_0_[10] ;
  wire \reg_c1_hi_reg_n_0_[11] ;
  wire \reg_c1_hi_reg_n_0_[12] ;
  wire \reg_c1_hi_reg_n_0_[13] ;
  wire \reg_c1_hi_reg_n_0_[14] ;
  wire \reg_c1_hi_reg_n_0_[15] ;
  wire \reg_c1_hi_reg_n_0_[16] ;
  wire \reg_c1_hi_reg_n_0_[17] ;
  wire \reg_c1_hi_reg_n_0_[18] ;
  wire \reg_c1_hi_reg_n_0_[19] ;
  wire \reg_c1_hi_reg_n_0_[1] ;
  wire \reg_c1_hi_reg_n_0_[2] ;
  wire \reg_c1_hi_reg_n_0_[3] ;
  wire \reg_c1_hi_reg_n_0_[4] ;
  wire \reg_c1_hi_reg_n_0_[5] ;
  wire \reg_c1_hi_reg_n_0_[6] ;
  wire \reg_c1_hi_reg_n_0_[7] ;
  wire \reg_c1_hi_reg_n_0_[8] ;
  wire \reg_c1_hi_reg_n_0_[9] ;
  wire \reg_c1_lo[31]_i_1_n_0 ;
  wire \reg_c1_lo_reg_n_0_[0] ;
  wire \reg_c1_lo_reg_n_0_[10] ;
  wire \reg_c1_lo_reg_n_0_[11] ;
  wire \reg_c1_lo_reg_n_0_[12] ;
  wire \reg_c1_lo_reg_n_0_[13] ;
  wire \reg_c1_lo_reg_n_0_[14] ;
  wire \reg_c1_lo_reg_n_0_[15] ;
  wire \reg_c1_lo_reg_n_0_[16] ;
  wire \reg_c1_lo_reg_n_0_[17] ;
  wire \reg_c1_lo_reg_n_0_[18] ;
  wire \reg_c1_lo_reg_n_0_[19] ;
  wire \reg_c1_lo_reg_n_0_[1] ;
  wire \reg_c1_lo_reg_n_0_[20] ;
  wire \reg_c1_lo_reg_n_0_[21] ;
  wire \reg_c1_lo_reg_n_0_[22] ;
  wire \reg_c1_lo_reg_n_0_[23] ;
  wire \reg_c1_lo_reg_n_0_[24] ;
  wire \reg_c1_lo_reg_n_0_[25] ;
  wire \reg_c1_lo_reg_n_0_[26] ;
  wire \reg_c1_lo_reg_n_0_[27] ;
  wire \reg_c1_lo_reg_n_0_[28] ;
  wire \reg_c1_lo_reg_n_0_[29] ;
  wire \reg_c1_lo_reg_n_0_[2] ;
  wire \reg_c1_lo_reg_n_0_[30] ;
  wire \reg_c1_lo_reg_n_0_[31] ;
  wire \reg_c1_lo_reg_n_0_[3] ;
  wire \reg_c1_lo_reg_n_0_[4] ;
  wire \reg_c1_lo_reg_n_0_[5] ;
  wire \reg_c1_lo_reg_n_0_[6] ;
  wire \reg_c1_lo_reg_n_0_[7] ;
  wire \reg_c1_lo_reg_n_0_[8] ;
  wire \reg_c1_lo_reg_n_0_[9] ;
  wire [0:0]reg_c2_hi;
  wire \reg_c2_hi_reg_n_0_[0] ;
  wire \reg_c2_hi_reg_n_0_[10] ;
  wire \reg_c2_hi_reg_n_0_[11] ;
  wire \reg_c2_hi_reg_n_0_[12] ;
  wire \reg_c2_hi_reg_n_0_[13] ;
  wire \reg_c2_hi_reg_n_0_[14] ;
  wire \reg_c2_hi_reg_n_0_[15] ;
  wire \reg_c2_hi_reg_n_0_[16] ;
  wire \reg_c2_hi_reg_n_0_[17] ;
  wire \reg_c2_hi_reg_n_0_[18] ;
  wire \reg_c2_hi_reg_n_0_[19] ;
  wire \reg_c2_hi_reg_n_0_[1] ;
  wire \reg_c2_hi_reg_n_0_[2] ;
  wire \reg_c2_hi_reg_n_0_[3] ;
  wire \reg_c2_hi_reg_n_0_[4] ;
  wire \reg_c2_hi_reg_n_0_[5] ;
  wire \reg_c2_hi_reg_n_0_[6] ;
  wire \reg_c2_hi_reg_n_0_[7] ;
  wire \reg_c2_hi_reg_n_0_[8] ;
  wire \reg_c2_hi_reg_n_0_[9] ;
  wire [0:0]reg_c2_lo;
  wire \reg_c2_lo_reg_n_0_[0] ;
  wire \reg_c2_lo_reg_n_0_[10] ;
  wire \reg_c2_lo_reg_n_0_[11] ;
  wire \reg_c2_lo_reg_n_0_[12] ;
  wire \reg_c2_lo_reg_n_0_[13] ;
  wire \reg_c2_lo_reg_n_0_[14] ;
  wire \reg_c2_lo_reg_n_0_[15] ;
  wire \reg_c2_lo_reg_n_0_[16] ;
  wire \reg_c2_lo_reg_n_0_[17] ;
  wire \reg_c2_lo_reg_n_0_[18] ;
  wire \reg_c2_lo_reg_n_0_[19] ;
  wire \reg_c2_lo_reg_n_0_[1] ;
  wire \reg_c2_lo_reg_n_0_[20] ;
  wire \reg_c2_lo_reg_n_0_[21] ;
  wire \reg_c2_lo_reg_n_0_[22] ;
  wire \reg_c2_lo_reg_n_0_[23] ;
  wire \reg_c2_lo_reg_n_0_[24] ;
  wire \reg_c2_lo_reg_n_0_[25] ;
  wire \reg_c2_lo_reg_n_0_[26] ;
  wire \reg_c2_lo_reg_n_0_[27] ;
  wire \reg_c2_lo_reg_n_0_[28] ;
  wire \reg_c2_lo_reg_n_0_[29] ;
  wire \reg_c2_lo_reg_n_0_[2] ;
  wire \reg_c2_lo_reg_n_0_[30] ;
  wire \reg_c2_lo_reg_n_0_[31] ;
  wire \reg_c2_lo_reg_n_0_[3] ;
  wire \reg_c2_lo_reg_n_0_[4] ;
  wire \reg_c2_lo_reg_n_0_[5] ;
  wire \reg_c2_lo_reg_n_0_[6] ;
  wire \reg_c2_lo_reg_n_0_[7] ;
  wire \reg_c2_lo_reg_n_0_[8] ;
  wire \reg_c2_lo_reg_n_0_[9] ;
  wire \reg_control_reg[0]_rep__0_n_0 ;
  wire \reg_control_reg[0]_rep_n_0 ;
  wire \reg_control_reg[1]_rep__0_n_0 ;
  wire \reg_control_reg[1]_rep_n_0 ;
  wire \reg_control_reg_n_0_[0] ;
  wire \reg_control_reg_n_0_[10] ;
  wire \reg_control_reg_n_0_[11] ;
  wire \reg_control_reg_n_0_[12] ;
  wire \reg_control_reg_n_0_[13] ;
  wire \reg_control_reg_n_0_[14] ;
  wire \reg_control_reg_n_0_[15] ;
  wire \reg_control_reg_n_0_[16] ;
  wire \reg_control_reg_n_0_[17] ;
  wire \reg_control_reg_n_0_[18] ;
  wire \reg_control_reg_n_0_[19] ;
  wire \reg_control_reg_n_0_[1] ;
  wire \reg_control_reg_n_0_[20] ;
  wire \reg_control_reg_n_0_[21] ;
  wire \reg_control_reg_n_0_[22] ;
  wire \reg_control_reg_n_0_[23] ;
  wire \reg_control_reg_n_0_[24] ;
  wire \reg_control_reg_n_0_[25] ;
  wire \reg_control_reg_n_0_[26] ;
  wire \reg_control_reg_n_0_[27] ;
  wire \reg_control_reg_n_0_[28] ;
  wire \reg_control_reg_n_0_[29] ;
  wire \reg_control_reg_n_0_[2] ;
  wire \reg_control_reg_n_0_[30] ;
  wire \reg_control_reg_n_0_[31] ;
  wire \reg_control_reg_n_0_[3] ;
  wire \reg_control_reg_n_0_[4] ;
  wire \reg_control_reg_n_0_[5] ;
  wire \reg_control_reg_n_0_[6] ;
  wire \reg_control_reg_n_0_[7] ;
  wire \reg_control_reg_n_0_[8] ;
  wire \reg_control_reg_n_0_[9] ;
  wire [0:0]reg_d3_hi;
  wire \reg_d3_hi_reg_n_0_[0] ;
  wire \reg_d3_hi_reg_n_0_[10] ;
  wire \reg_d3_hi_reg_n_0_[11] ;
  wire \reg_d3_hi_reg_n_0_[12] ;
  wire \reg_d3_hi_reg_n_0_[13] ;
  wire \reg_d3_hi_reg_n_0_[14] ;
  wire \reg_d3_hi_reg_n_0_[15] ;
  wire \reg_d3_hi_reg_n_0_[16] ;
  wire \reg_d3_hi_reg_n_0_[17] ;
  wire \reg_d3_hi_reg_n_0_[18] ;
  wire \reg_d3_hi_reg_n_0_[19] ;
  wire \reg_d3_hi_reg_n_0_[1] ;
  wire \reg_d3_hi_reg_n_0_[2] ;
  wire \reg_d3_hi_reg_n_0_[3] ;
  wire \reg_d3_hi_reg_n_0_[4] ;
  wire \reg_d3_hi_reg_n_0_[5] ;
  wire \reg_d3_hi_reg_n_0_[6] ;
  wire \reg_d3_hi_reg_n_0_[7] ;
  wire \reg_d3_hi_reg_n_0_[8] ;
  wire \reg_d3_hi_reg_n_0_[9] ;
  wire [0:0]reg_d3_lo;
  wire \reg_d3_lo_reg_n_0_[0] ;
  wire \reg_d3_lo_reg_n_0_[10] ;
  wire \reg_d3_lo_reg_n_0_[11] ;
  wire \reg_d3_lo_reg_n_0_[12] ;
  wire \reg_d3_lo_reg_n_0_[13] ;
  wire \reg_d3_lo_reg_n_0_[14] ;
  wire \reg_d3_lo_reg_n_0_[15] ;
  wire \reg_d3_lo_reg_n_0_[16] ;
  wire \reg_d3_lo_reg_n_0_[17] ;
  wire \reg_d3_lo_reg_n_0_[18] ;
  wire \reg_d3_lo_reg_n_0_[19] ;
  wire \reg_d3_lo_reg_n_0_[1] ;
  wire \reg_d3_lo_reg_n_0_[20] ;
  wire \reg_d3_lo_reg_n_0_[21] ;
  wire \reg_d3_lo_reg_n_0_[22] ;
  wire \reg_d3_lo_reg_n_0_[23] ;
  wire \reg_d3_lo_reg_n_0_[24] ;
  wire \reg_d3_lo_reg_n_0_[25] ;
  wire \reg_d3_lo_reg_n_0_[26] ;
  wire \reg_d3_lo_reg_n_0_[27] ;
  wire \reg_d3_lo_reg_n_0_[28] ;
  wire \reg_d3_lo_reg_n_0_[29] ;
  wire \reg_d3_lo_reg_n_0_[2] ;
  wire \reg_d3_lo_reg_n_0_[30] ;
  wire \reg_d3_lo_reg_n_0_[31] ;
  wire \reg_d3_lo_reg_n_0_[3] ;
  wire \reg_d3_lo_reg_n_0_[4] ;
  wire \reg_d3_lo_reg_n_0_[5] ;
  wire \reg_d3_lo_reg_n_0_[6] ;
  wire \reg_d3_lo_reg_n_0_[7] ;
  wire \reg_d3_lo_reg_n_0_[8] ;
  wire \reg_d3_lo_reg_n_0_[9] ;
  wire [0:0]reg_rd_idx;
  wire \reg_rd_idx_reg_n_0_[0] ;
  wire \reg_rd_idx_reg_n_0_[1] ;
  wire \reg_rd_idx_reg_n_0_[2] ;
  wire \reg_rd_idx_reg_n_0_[3] ;
  wire \reg_rd_idx_reg_n_0_[4] ;
  wire \reg_rd_idx_reg_n_0_[5] ;
  wire \reg_rd_idx_reg_n_0_[6] ;
  wire \reg_rd_idx_reg_n_0_[7] ;
  wire \reg_rd_idx_reg_n_0_[8] ;
  wire \reg_rd_idx_reg_n_0_[9] ;
  wire s_axi_aclk;
  wire [5:0]s_axi_araddr;
  wire s_axi_aresetn;
  wire s_axi_arready;
  wire s_axi_arready0;
  wire s_axi_arvalid;
  wire [5:0]s_axi_awaddr;
  wire s_axi_awready;
  wire s_axi_awready0;
  wire s_axi_awvalid;
  wire s_axi_bvalid;
  wire s_axi_bvalid_i_1_n_0;
  wire [31:0]s_axi_rdata;
  wire s_axi_rvalid;
  wire s_axi_rvalid_i_1_n_0;
  wire [31:0]s_axi_wdata;
  wire s_axi_wready;
  wire s_axi_wready0;
  wire s_axi_wvalid;
  wire u_dec_core_n_10;
  wire u_dec_core_n_11;
  wire u_dec_core_n_12;
  wire u_dec_core_n_13;
  wire u_dec_core_n_14;
  wire u_dec_core_n_15;
  wire u_dec_core_n_2;
  wire u_dec_core_n_3;
  wire u_dec_core_n_4;
  wire u_dec_core_n_5;
  wire u_dec_core_n_6;
  wire u_dec_core_n_7;
  wire u_dec_core_n_8;
  wire u_dec_core_n_9;
  wire u_dec_out_buf_n_0;
  wire u_dec_out_buf_n_1;
  wire u_dec_out_buf_n_10;
  wire u_dec_out_buf_n_11;
  wire u_dec_out_buf_n_12;
  wire u_dec_out_buf_n_13;
  wire u_dec_out_buf_n_14;
  wire u_dec_out_buf_n_15;
  wire u_dec_out_buf_n_16;
  wire u_dec_out_buf_n_17;
  wire u_dec_out_buf_n_18;
  wire u_dec_out_buf_n_19;
  wire u_dec_out_buf_n_2;
  wire u_dec_out_buf_n_20;
  wire u_dec_out_buf_n_21;
  wire u_dec_out_buf_n_22;
  wire u_dec_out_buf_n_23;
  wire u_dec_out_buf_n_24;
  wire u_dec_out_buf_n_25;
  wire u_dec_out_buf_n_26;
  wire u_dec_out_buf_n_27;
  wire u_dec_out_buf_n_28;
  wire u_dec_out_buf_n_29;
  wire u_dec_out_buf_n_3;
  wire u_dec_out_buf_n_30;
  wire u_dec_out_buf_n_31;
  wire u_dec_out_buf_n_4;
  wire u_dec_out_buf_n_5;
  wire u_dec_out_buf_n_6;
  wire u_dec_out_buf_n_7;
  wire u_dec_out_buf_n_8;
  wire u_dec_out_buf_n_9;
  wire valid_w;
  wire [15:0]x_dec_w;

  assign s_axi_bresp[1] = \<const0> ;
  assign s_axi_bresp[0] = \<const0> ;
  assign s_axi_rresp[1] = \<const0> ;
  assign s_axi_rresp[0] = \<const0> ;
  GND GND
       (.G(\<const0> ));
  LUT1 #(
    .INIT(2'h1)) 
    \dec_cnt[0]_i_1 
       (.I0(dec_cnt_reg[0]),
        .O(p_0_in__0[0]));
  LUT6 #(
    .INIT(64'hAA6AAAAAAAAAAAAA)) 
    \dec_cnt[10]_i_2 
       (.I0(dec_cnt_reg[10]),
        .I1(dec_cnt_reg[8]),
        .I2(dec_cnt_reg[6]),
        .I3(\dec_cnt[10]_i_3_n_0 ),
        .I4(dec_cnt_reg[7]),
        .I5(dec_cnt_reg[9]),
        .O(p_0_in__0[10]));
  LUT6 #(
    .INIT(64'h7FFFFFFFFFFFFFFF)) 
    \dec_cnt[10]_i_3 
       (.I0(dec_cnt_reg[4]),
        .I1(dec_cnt_reg[2]),
        .I2(dec_cnt_reg[0]),
        .I3(dec_cnt_reg[1]),
        .I4(dec_cnt_reg[3]),
        .I5(dec_cnt_reg[5]),
        .O(\dec_cnt[10]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair99" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \dec_cnt[1]_i_1 
       (.I0(dec_cnt_reg[0]),
        .I1(dec_cnt_reg[1]),
        .O(p_0_in__0[1]));
  (* SOFT_HLUTNM = "soft_lutpair99" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \dec_cnt[2]_i_1 
       (.I0(dec_cnt_reg[2]),
        .I1(dec_cnt_reg[0]),
        .I2(dec_cnt_reg[1]),
        .O(p_0_in__0[2]));
  (* SOFT_HLUTNM = "soft_lutpair95" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \dec_cnt[3]_i_1 
       (.I0(dec_cnt_reg[3]),
        .I1(dec_cnt_reg[1]),
        .I2(dec_cnt_reg[0]),
        .I3(dec_cnt_reg[2]),
        .O(p_0_in__0[3]));
  (* SOFT_HLUTNM = "soft_lutpair95" *) 
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \dec_cnt[4]_i_1 
       (.I0(dec_cnt_reg[4]),
        .I1(dec_cnt_reg[2]),
        .I2(dec_cnt_reg[0]),
        .I3(dec_cnt_reg[1]),
        .I4(dec_cnt_reg[3]),
        .O(p_0_in__0[4]));
  LUT6 #(
    .INIT(64'h6AAAAAAAAAAAAAAA)) 
    \dec_cnt[5]_i_1 
       (.I0(dec_cnt_reg[5]),
        .I1(dec_cnt_reg[3]),
        .I2(dec_cnt_reg[1]),
        .I3(dec_cnt_reg[0]),
        .I4(dec_cnt_reg[2]),
        .I5(dec_cnt_reg[4]),
        .O(p_0_in__0[5]));
  (* SOFT_HLUTNM = "soft_lutpair100" *) 
  LUT2 #(
    .INIT(4'h9)) 
    \dec_cnt[6]_i_1 
       (.I0(\dec_cnt[10]_i_3_n_0 ),
        .I1(dec_cnt_reg[6]),
        .O(p_0_in__0[6]));
  (* SOFT_HLUTNM = "soft_lutpair100" *) 
  LUT3 #(
    .INIT(8'h9A)) 
    \dec_cnt[7]_i_1 
       (.I0(dec_cnt_reg[7]),
        .I1(\dec_cnt[10]_i_3_n_0 ),
        .I2(dec_cnt_reg[6]),
        .O(p_0_in__0[7]));
  (* SOFT_HLUTNM = "soft_lutpair96" *) 
  LUT4 #(
    .INIT(16'hA6AA)) 
    \dec_cnt[8]_i_1 
       (.I0(dec_cnt_reg[8]),
        .I1(dec_cnt_reg[6]),
        .I2(\dec_cnt[10]_i_3_n_0 ),
        .I3(dec_cnt_reg[7]),
        .O(p_0_in__0[8]));
  (* SOFT_HLUTNM = "soft_lutpair96" *) 
  LUT5 #(
    .INIT(32'hA6AAAAAA)) 
    \dec_cnt[9]_i_1 
       (.I0(dec_cnt_reg[9]),
        .I1(dec_cnt_reg[7]),
        .I2(\dec_cnt[10]_i_3_n_0 ),
        .I3(dec_cnt_reg[6]),
        .I4(dec_cnt_reg[8]),
        .O(p_0_in__0[9]));
  FDRE \dec_cnt_reg[0] 
       (.C(s_axi_aclk),
        .CE(valid_w),
        .D(p_0_in__0[0]),
        .Q(dec_cnt_reg[0]),
        .R(u_dec_core_n_15));
  FDRE \dec_cnt_reg[10] 
       (.C(s_axi_aclk),
        .CE(valid_w),
        .D(p_0_in__0[10]),
        .Q(dec_cnt_reg[10]),
        .R(u_dec_core_n_15));
  FDRE \dec_cnt_reg[1] 
       (.C(s_axi_aclk),
        .CE(valid_w),
        .D(p_0_in__0[1]),
        .Q(dec_cnt_reg[1]),
        .R(u_dec_core_n_15));
  FDRE \dec_cnt_reg[2] 
       (.C(s_axi_aclk),
        .CE(valid_w),
        .D(p_0_in__0[2]),
        .Q(dec_cnt_reg[2]),
        .R(u_dec_core_n_15));
  FDRE \dec_cnt_reg[3] 
       (.C(s_axi_aclk),
        .CE(valid_w),
        .D(p_0_in__0[3]),
        .Q(dec_cnt_reg[3]),
        .R(u_dec_core_n_15));
  FDRE \dec_cnt_reg[4] 
       (.C(s_axi_aclk),
        .CE(valid_w),
        .D(p_0_in__0[4]),
        .Q(dec_cnt_reg[4]),
        .R(u_dec_core_n_15));
  FDRE \dec_cnt_reg[5] 
       (.C(s_axi_aclk),
        .CE(valid_w),
        .D(p_0_in__0[5]),
        .Q(dec_cnt_reg[5]),
        .R(u_dec_core_n_15));
  FDRE \dec_cnt_reg[6] 
       (.C(s_axi_aclk),
        .CE(valid_w),
        .D(p_0_in__0[6]),
        .Q(dec_cnt_reg[6]),
        .R(u_dec_core_n_15));
  FDRE \dec_cnt_reg[7] 
       (.C(s_axi_aclk),
        .CE(valid_w),
        .D(p_0_in__0[7]),
        .Q(dec_cnt_reg[7]),
        .R(u_dec_core_n_15));
  FDRE \dec_cnt_reg[8] 
       (.C(s_axi_aclk),
        .CE(valid_w),
        .D(p_0_in__0[8]),
        .Q(dec_cnt_reg[8]),
        .R(u_dec_core_n_15));
  FDRE \dec_cnt_reg[9] 
       (.C(s_axi_aclk),
        .CE(valid_w),
        .D(p_0_in__0[9]),
        .Q(dec_cnt_reg[9]),
        .R(u_dec_core_n_15));
  FDRE frame_done_latched_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(u_dec_core_n_13),
        .Q(frame_done_latched),
        .R(p_0_in));
  (* SOFT_HLUTNM = "soft_lutpair97" *) 
  LUT1 #(
    .INIT(2'h1)) 
    i_1344
       (.I0(s_axi_aresetn),
        .O(n_0_1344));
  LUT6 #(
    .INIT(64'h0000000090000000)) 
    push_pulse_i_1
       (.I0(u_dec_core_n_2),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_wready),
        .I3(s_axi_awready),
        .I4(s_axi_aresetn),
        .I5(push_pulse_i_2_n_0),
        .O(push_pulse_i_1_n_0));
  LUT3 #(
    .INIT(8'hDF)) 
    push_pulse_i_2
       (.I0(s_axi_awaddr[4]),
        .I1(s_axi_awaddr[5]),
        .I2(s_axi_awaddr[2]),
        .O(push_pulse_i_2_n_0));
  FDRE push_pulse_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(push_pulse_i_1_n_0),
        .Q(push_pulse),
        .R(1'b0));
  LUT6 #(
    .INIT(64'h0000008000000000)) 
    \reg_c1_hi[19]_i_1 
       (.I0(s_axi_awready),
        .I1(s_axi_wready),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[5]),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_awaddr[2]),
        .O(reg_c1_hi));
  FDRE \reg_c1_hi_reg[0] 
       (.C(s_axi_aclk),
        .CE(reg_c1_hi),
        .D(s_axi_wdata[0]),
        .Q(\reg_c1_hi_reg_n_0_[0] ),
        .R(p_0_in));
  FDRE \reg_c1_hi_reg[10] 
       (.C(s_axi_aclk),
        .CE(reg_c1_hi),
        .D(s_axi_wdata[10]),
        .Q(\reg_c1_hi_reg_n_0_[10] ),
        .R(p_0_in));
  FDRE \reg_c1_hi_reg[11] 
       (.C(s_axi_aclk),
        .CE(reg_c1_hi),
        .D(s_axi_wdata[11]),
        .Q(\reg_c1_hi_reg_n_0_[11] ),
        .R(p_0_in));
  FDRE \reg_c1_hi_reg[12] 
       (.C(s_axi_aclk),
        .CE(reg_c1_hi),
        .D(s_axi_wdata[12]),
        .Q(\reg_c1_hi_reg_n_0_[12] ),
        .R(p_0_in));
  FDRE \reg_c1_hi_reg[13] 
       (.C(s_axi_aclk),
        .CE(reg_c1_hi),
        .D(s_axi_wdata[13]),
        .Q(\reg_c1_hi_reg_n_0_[13] ),
        .R(p_0_in));
  FDRE \reg_c1_hi_reg[14] 
       (.C(s_axi_aclk),
        .CE(reg_c1_hi),
        .D(s_axi_wdata[14]),
        .Q(\reg_c1_hi_reg_n_0_[14] ),
        .R(p_0_in));
  FDRE \reg_c1_hi_reg[15] 
       (.C(s_axi_aclk),
        .CE(reg_c1_hi),
        .D(s_axi_wdata[15]),
        .Q(\reg_c1_hi_reg_n_0_[15] ),
        .R(p_0_in));
  FDRE \reg_c1_hi_reg[16] 
       (.C(s_axi_aclk),
        .CE(reg_c1_hi),
        .D(s_axi_wdata[16]),
        .Q(\reg_c1_hi_reg_n_0_[16] ),
        .R(p_0_in));
  FDRE \reg_c1_hi_reg[17] 
       (.C(s_axi_aclk),
        .CE(reg_c1_hi),
        .D(s_axi_wdata[17]),
        .Q(\reg_c1_hi_reg_n_0_[17] ),
        .R(p_0_in));
  FDRE \reg_c1_hi_reg[18] 
       (.C(s_axi_aclk),
        .CE(reg_c1_hi),
        .D(s_axi_wdata[18]),
        .Q(\reg_c1_hi_reg_n_0_[18] ),
        .R(p_0_in));
  FDRE \reg_c1_hi_reg[19] 
       (.C(s_axi_aclk),
        .CE(reg_c1_hi),
        .D(s_axi_wdata[19]),
        .Q(\reg_c1_hi_reg_n_0_[19] ),
        .R(p_0_in));
  FDRE \reg_c1_hi_reg[1] 
       (.C(s_axi_aclk),
        .CE(reg_c1_hi),
        .D(s_axi_wdata[1]),
        .Q(\reg_c1_hi_reg_n_0_[1] ),
        .R(p_0_in));
  FDRE \reg_c1_hi_reg[2] 
       (.C(s_axi_aclk),
        .CE(reg_c1_hi),
        .D(s_axi_wdata[2]),
        .Q(\reg_c1_hi_reg_n_0_[2] ),
        .R(p_0_in));
  FDRE \reg_c1_hi_reg[3] 
       (.C(s_axi_aclk),
        .CE(reg_c1_hi),
        .D(s_axi_wdata[3]),
        .Q(\reg_c1_hi_reg_n_0_[3] ),
        .R(p_0_in));
  FDRE \reg_c1_hi_reg[4] 
       (.C(s_axi_aclk),
        .CE(reg_c1_hi),
        .D(s_axi_wdata[4]),
        .Q(\reg_c1_hi_reg_n_0_[4] ),
        .R(p_0_in));
  FDRE \reg_c1_hi_reg[5] 
       (.C(s_axi_aclk),
        .CE(reg_c1_hi),
        .D(s_axi_wdata[5]),
        .Q(\reg_c1_hi_reg_n_0_[5] ),
        .R(p_0_in));
  FDRE \reg_c1_hi_reg[6] 
       (.C(s_axi_aclk),
        .CE(reg_c1_hi),
        .D(s_axi_wdata[6]),
        .Q(\reg_c1_hi_reg_n_0_[6] ),
        .R(p_0_in));
  FDRE \reg_c1_hi_reg[7] 
       (.C(s_axi_aclk),
        .CE(reg_c1_hi),
        .D(s_axi_wdata[7]),
        .Q(\reg_c1_hi_reg_n_0_[7] ),
        .R(p_0_in));
  FDRE \reg_c1_hi_reg[8] 
       (.C(s_axi_aclk),
        .CE(reg_c1_hi),
        .D(s_axi_wdata[8]),
        .Q(\reg_c1_hi_reg_n_0_[8] ),
        .R(p_0_in));
  FDRE \reg_c1_hi_reg[9] 
       (.C(s_axi_aclk),
        .CE(reg_c1_hi),
        .D(s_axi_wdata[9]),
        .Q(\reg_c1_hi_reg_n_0_[9] ),
        .R(p_0_in));
  LUT6 #(
    .INIT(64'h0000000000004000)) 
    \reg_c1_lo[31]_i_1 
       (.I0(s_axi_awaddr[2]),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_wready),
        .I3(s_axi_awready),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_awaddr[5]),
        .O(\reg_c1_lo[31]_i_1_n_0 ));
  FDRE \reg_c1_lo_reg[0] 
       (.C(s_axi_aclk),
        .CE(\reg_c1_lo[31]_i_1_n_0 ),
        .D(s_axi_wdata[0]),
        .Q(\reg_c1_lo_reg_n_0_[0] ),
        .R(p_0_in));
  FDRE \reg_c1_lo_reg[10] 
       (.C(s_axi_aclk),
        .CE(\reg_c1_lo[31]_i_1_n_0 ),
        .D(s_axi_wdata[10]),
        .Q(\reg_c1_lo_reg_n_0_[10] ),
        .R(p_0_in));
  FDRE \reg_c1_lo_reg[11] 
       (.C(s_axi_aclk),
        .CE(\reg_c1_lo[31]_i_1_n_0 ),
        .D(s_axi_wdata[11]),
        .Q(\reg_c1_lo_reg_n_0_[11] ),
        .R(p_0_in));
  FDRE \reg_c1_lo_reg[12] 
       (.C(s_axi_aclk),
        .CE(\reg_c1_lo[31]_i_1_n_0 ),
        .D(s_axi_wdata[12]),
        .Q(\reg_c1_lo_reg_n_0_[12] ),
        .R(p_0_in));
  FDRE \reg_c1_lo_reg[13] 
       (.C(s_axi_aclk),
        .CE(\reg_c1_lo[31]_i_1_n_0 ),
        .D(s_axi_wdata[13]),
        .Q(\reg_c1_lo_reg_n_0_[13] ),
        .R(p_0_in));
  FDRE \reg_c1_lo_reg[14] 
       (.C(s_axi_aclk),
        .CE(\reg_c1_lo[31]_i_1_n_0 ),
        .D(s_axi_wdata[14]),
        .Q(\reg_c1_lo_reg_n_0_[14] ),
        .R(p_0_in));
  FDRE \reg_c1_lo_reg[15] 
       (.C(s_axi_aclk),
        .CE(\reg_c1_lo[31]_i_1_n_0 ),
        .D(s_axi_wdata[15]),
        .Q(\reg_c1_lo_reg_n_0_[15] ),
        .R(p_0_in));
  FDRE \reg_c1_lo_reg[16] 
       (.C(s_axi_aclk),
        .CE(\reg_c1_lo[31]_i_1_n_0 ),
        .D(s_axi_wdata[16]),
        .Q(\reg_c1_lo_reg_n_0_[16] ),
        .R(p_0_in));
  FDRE \reg_c1_lo_reg[17] 
       (.C(s_axi_aclk),
        .CE(\reg_c1_lo[31]_i_1_n_0 ),
        .D(s_axi_wdata[17]),
        .Q(\reg_c1_lo_reg_n_0_[17] ),
        .R(p_0_in));
  FDRE \reg_c1_lo_reg[18] 
       (.C(s_axi_aclk),
        .CE(\reg_c1_lo[31]_i_1_n_0 ),
        .D(s_axi_wdata[18]),
        .Q(\reg_c1_lo_reg_n_0_[18] ),
        .R(p_0_in));
  FDRE \reg_c1_lo_reg[19] 
       (.C(s_axi_aclk),
        .CE(\reg_c1_lo[31]_i_1_n_0 ),
        .D(s_axi_wdata[19]),
        .Q(\reg_c1_lo_reg_n_0_[19] ),
        .R(p_0_in));
  FDRE \reg_c1_lo_reg[1] 
       (.C(s_axi_aclk),
        .CE(\reg_c1_lo[31]_i_1_n_0 ),
        .D(s_axi_wdata[1]),
        .Q(\reg_c1_lo_reg_n_0_[1] ),
        .R(p_0_in));
  FDRE \reg_c1_lo_reg[20] 
       (.C(s_axi_aclk),
        .CE(\reg_c1_lo[31]_i_1_n_0 ),
        .D(s_axi_wdata[20]),
        .Q(\reg_c1_lo_reg_n_0_[20] ),
        .R(p_0_in));
  FDRE \reg_c1_lo_reg[21] 
       (.C(s_axi_aclk),
        .CE(\reg_c1_lo[31]_i_1_n_0 ),
        .D(s_axi_wdata[21]),
        .Q(\reg_c1_lo_reg_n_0_[21] ),
        .R(p_0_in));
  FDRE \reg_c1_lo_reg[22] 
       (.C(s_axi_aclk),
        .CE(\reg_c1_lo[31]_i_1_n_0 ),
        .D(s_axi_wdata[22]),
        .Q(\reg_c1_lo_reg_n_0_[22] ),
        .R(p_0_in));
  FDRE \reg_c1_lo_reg[23] 
       (.C(s_axi_aclk),
        .CE(\reg_c1_lo[31]_i_1_n_0 ),
        .D(s_axi_wdata[23]),
        .Q(\reg_c1_lo_reg_n_0_[23] ),
        .R(p_0_in));
  FDRE \reg_c1_lo_reg[24] 
       (.C(s_axi_aclk),
        .CE(\reg_c1_lo[31]_i_1_n_0 ),
        .D(s_axi_wdata[24]),
        .Q(\reg_c1_lo_reg_n_0_[24] ),
        .R(p_0_in));
  FDRE \reg_c1_lo_reg[25] 
       (.C(s_axi_aclk),
        .CE(\reg_c1_lo[31]_i_1_n_0 ),
        .D(s_axi_wdata[25]),
        .Q(\reg_c1_lo_reg_n_0_[25] ),
        .R(p_0_in));
  FDRE \reg_c1_lo_reg[26] 
       (.C(s_axi_aclk),
        .CE(\reg_c1_lo[31]_i_1_n_0 ),
        .D(s_axi_wdata[26]),
        .Q(\reg_c1_lo_reg_n_0_[26] ),
        .R(p_0_in));
  FDRE \reg_c1_lo_reg[27] 
       (.C(s_axi_aclk),
        .CE(\reg_c1_lo[31]_i_1_n_0 ),
        .D(s_axi_wdata[27]),
        .Q(\reg_c1_lo_reg_n_0_[27] ),
        .R(p_0_in));
  FDRE \reg_c1_lo_reg[28] 
       (.C(s_axi_aclk),
        .CE(\reg_c1_lo[31]_i_1_n_0 ),
        .D(s_axi_wdata[28]),
        .Q(\reg_c1_lo_reg_n_0_[28] ),
        .R(p_0_in));
  FDRE \reg_c1_lo_reg[29] 
       (.C(s_axi_aclk),
        .CE(\reg_c1_lo[31]_i_1_n_0 ),
        .D(s_axi_wdata[29]),
        .Q(\reg_c1_lo_reg_n_0_[29] ),
        .R(p_0_in));
  FDRE \reg_c1_lo_reg[2] 
       (.C(s_axi_aclk),
        .CE(\reg_c1_lo[31]_i_1_n_0 ),
        .D(s_axi_wdata[2]),
        .Q(\reg_c1_lo_reg_n_0_[2] ),
        .R(p_0_in));
  FDRE \reg_c1_lo_reg[30] 
       (.C(s_axi_aclk),
        .CE(\reg_c1_lo[31]_i_1_n_0 ),
        .D(s_axi_wdata[30]),
        .Q(\reg_c1_lo_reg_n_0_[30] ),
        .R(p_0_in));
  FDRE \reg_c1_lo_reg[31] 
       (.C(s_axi_aclk),
        .CE(\reg_c1_lo[31]_i_1_n_0 ),
        .D(s_axi_wdata[31]),
        .Q(\reg_c1_lo_reg_n_0_[31] ),
        .R(p_0_in));
  FDRE \reg_c1_lo_reg[3] 
       (.C(s_axi_aclk),
        .CE(\reg_c1_lo[31]_i_1_n_0 ),
        .D(s_axi_wdata[3]),
        .Q(\reg_c1_lo_reg_n_0_[3] ),
        .R(p_0_in));
  FDRE \reg_c1_lo_reg[4] 
       (.C(s_axi_aclk),
        .CE(\reg_c1_lo[31]_i_1_n_0 ),
        .D(s_axi_wdata[4]),
        .Q(\reg_c1_lo_reg_n_0_[4] ),
        .R(p_0_in));
  FDRE \reg_c1_lo_reg[5] 
       (.C(s_axi_aclk),
        .CE(\reg_c1_lo[31]_i_1_n_0 ),
        .D(s_axi_wdata[5]),
        .Q(\reg_c1_lo_reg_n_0_[5] ),
        .R(p_0_in));
  FDRE \reg_c1_lo_reg[6] 
       (.C(s_axi_aclk),
        .CE(\reg_c1_lo[31]_i_1_n_0 ),
        .D(s_axi_wdata[6]),
        .Q(\reg_c1_lo_reg_n_0_[6] ),
        .R(p_0_in));
  FDRE \reg_c1_lo_reg[7] 
       (.C(s_axi_aclk),
        .CE(\reg_c1_lo[31]_i_1_n_0 ),
        .D(s_axi_wdata[7]),
        .Q(\reg_c1_lo_reg_n_0_[7] ),
        .R(p_0_in));
  FDRE \reg_c1_lo_reg[8] 
       (.C(s_axi_aclk),
        .CE(\reg_c1_lo[31]_i_1_n_0 ),
        .D(s_axi_wdata[8]),
        .Q(\reg_c1_lo_reg_n_0_[8] ),
        .R(p_0_in));
  FDRE \reg_c1_lo_reg[9] 
       (.C(s_axi_aclk),
        .CE(\reg_c1_lo[31]_i_1_n_0 ),
        .D(s_axi_wdata[9]),
        .Q(\reg_c1_lo_reg_n_0_[9] ),
        .R(p_0_in));
  LUT6 #(
    .INIT(64'h0000080000000000)) 
    \reg_c2_hi[19]_i_1 
       (.I0(s_axi_awready),
        .I1(s_axi_wready),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[5]),
        .I5(s_axi_awaddr[4]),
        .O(reg_c2_hi));
  FDRE \reg_c2_hi_reg[0] 
       (.C(s_axi_aclk),
        .CE(reg_c2_hi),
        .D(s_axi_wdata[0]),
        .Q(\reg_c2_hi_reg_n_0_[0] ),
        .R(p_0_in));
  FDRE \reg_c2_hi_reg[10] 
       (.C(s_axi_aclk),
        .CE(reg_c2_hi),
        .D(s_axi_wdata[10]),
        .Q(\reg_c2_hi_reg_n_0_[10] ),
        .R(p_0_in));
  FDRE \reg_c2_hi_reg[11] 
       (.C(s_axi_aclk),
        .CE(reg_c2_hi),
        .D(s_axi_wdata[11]),
        .Q(\reg_c2_hi_reg_n_0_[11] ),
        .R(p_0_in));
  FDRE \reg_c2_hi_reg[12] 
       (.C(s_axi_aclk),
        .CE(reg_c2_hi),
        .D(s_axi_wdata[12]),
        .Q(\reg_c2_hi_reg_n_0_[12] ),
        .R(p_0_in));
  FDRE \reg_c2_hi_reg[13] 
       (.C(s_axi_aclk),
        .CE(reg_c2_hi),
        .D(s_axi_wdata[13]),
        .Q(\reg_c2_hi_reg_n_0_[13] ),
        .R(p_0_in));
  FDRE \reg_c2_hi_reg[14] 
       (.C(s_axi_aclk),
        .CE(reg_c2_hi),
        .D(s_axi_wdata[14]),
        .Q(\reg_c2_hi_reg_n_0_[14] ),
        .R(p_0_in));
  FDRE \reg_c2_hi_reg[15] 
       (.C(s_axi_aclk),
        .CE(reg_c2_hi),
        .D(s_axi_wdata[15]),
        .Q(\reg_c2_hi_reg_n_0_[15] ),
        .R(p_0_in));
  FDRE \reg_c2_hi_reg[16] 
       (.C(s_axi_aclk),
        .CE(reg_c2_hi),
        .D(s_axi_wdata[16]),
        .Q(\reg_c2_hi_reg_n_0_[16] ),
        .R(p_0_in));
  FDRE \reg_c2_hi_reg[17] 
       (.C(s_axi_aclk),
        .CE(reg_c2_hi),
        .D(s_axi_wdata[17]),
        .Q(\reg_c2_hi_reg_n_0_[17] ),
        .R(p_0_in));
  FDRE \reg_c2_hi_reg[18] 
       (.C(s_axi_aclk),
        .CE(reg_c2_hi),
        .D(s_axi_wdata[18]),
        .Q(\reg_c2_hi_reg_n_0_[18] ),
        .R(p_0_in));
  FDRE \reg_c2_hi_reg[19] 
       (.C(s_axi_aclk),
        .CE(reg_c2_hi),
        .D(s_axi_wdata[19]),
        .Q(\reg_c2_hi_reg_n_0_[19] ),
        .R(p_0_in));
  FDRE \reg_c2_hi_reg[1] 
       (.C(s_axi_aclk),
        .CE(reg_c2_hi),
        .D(s_axi_wdata[1]),
        .Q(\reg_c2_hi_reg_n_0_[1] ),
        .R(p_0_in));
  FDRE \reg_c2_hi_reg[2] 
       (.C(s_axi_aclk),
        .CE(reg_c2_hi),
        .D(s_axi_wdata[2]),
        .Q(\reg_c2_hi_reg_n_0_[2] ),
        .R(p_0_in));
  FDRE \reg_c2_hi_reg[3] 
       (.C(s_axi_aclk),
        .CE(reg_c2_hi),
        .D(s_axi_wdata[3]),
        .Q(\reg_c2_hi_reg_n_0_[3] ),
        .R(p_0_in));
  FDRE \reg_c2_hi_reg[4] 
       (.C(s_axi_aclk),
        .CE(reg_c2_hi),
        .D(s_axi_wdata[4]),
        .Q(\reg_c2_hi_reg_n_0_[4] ),
        .R(p_0_in));
  FDRE \reg_c2_hi_reg[5] 
       (.C(s_axi_aclk),
        .CE(reg_c2_hi),
        .D(s_axi_wdata[5]),
        .Q(\reg_c2_hi_reg_n_0_[5] ),
        .R(p_0_in));
  FDRE \reg_c2_hi_reg[6] 
       (.C(s_axi_aclk),
        .CE(reg_c2_hi),
        .D(s_axi_wdata[6]),
        .Q(\reg_c2_hi_reg_n_0_[6] ),
        .R(p_0_in));
  FDRE \reg_c2_hi_reg[7] 
       (.C(s_axi_aclk),
        .CE(reg_c2_hi),
        .D(s_axi_wdata[7]),
        .Q(\reg_c2_hi_reg_n_0_[7] ),
        .R(p_0_in));
  FDRE \reg_c2_hi_reg[8] 
       (.C(s_axi_aclk),
        .CE(reg_c2_hi),
        .D(s_axi_wdata[8]),
        .Q(\reg_c2_hi_reg_n_0_[8] ),
        .R(p_0_in));
  FDRE \reg_c2_hi_reg[9] 
       (.C(s_axi_aclk),
        .CE(reg_c2_hi),
        .D(s_axi_wdata[9]),
        .Q(\reg_c2_hi_reg_n_0_[9] ),
        .R(p_0_in));
  LUT6 #(
    .INIT(64'h0000000010000000)) 
    \reg_c2_lo[31]_i_1 
       (.I0(s_axi_awaddr[2]),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awready),
        .I3(s_axi_wready),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_awaddr[5]),
        .O(reg_c2_lo));
  FDRE \reg_c2_lo_reg[0] 
       (.C(s_axi_aclk),
        .CE(reg_c2_lo),
        .D(s_axi_wdata[0]),
        .Q(\reg_c2_lo_reg_n_0_[0] ),
        .R(p_0_in));
  FDRE \reg_c2_lo_reg[10] 
       (.C(s_axi_aclk),
        .CE(reg_c2_lo),
        .D(s_axi_wdata[10]),
        .Q(\reg_c2_lo_reg_n_0_[10] ),
        .R(p_0_in));
  FDRE \reg_c2_lo_reg[11] 
       (.C(s_axi_aclk),
        .CE(reg_c2_lo),
        .D(s_axi_wdata[11]),
        .Q(\reg_c2_lo_reg_n_0_[11] ),
        .R(p_0_in));
  FDRE \reg_c2_lo_reg[12] 
       (.C(s_axi_aclk),
        .CE(reg_c2_lo),
        .D(s_axi_wdata[12]),
        .Q(\reg_c2_lo_reg_n_0_[12] ),
        .R(p_0_in));
  FDRE \reg_c2_lo_reg[13] 
       (.C(s_axi_aclk),
        .CE(reg_c2_lo),
        .D(s_axi_wdata[13]),
        .Q(\reg_c2_lo_reg_n_0_[13] ),
        .R(p_0_in));
  FDRE \reg_c2_lo_reg[14] 
       (.C(s_axi_aclk),
        .CE(reg_c2_lo),
        .D(s_axi_wdata[14]),
        .Q(\reg_c2_lo_reg_n_0_[14] ),
        .R(p_0_in));
  FDRE \reg_c2_lo_reg[15] 
       (.C(s_axi_aclk),
        .CE(reg_c2_lo),
        .D(s_axi_wdata[15]),
        .Q(\reg_c2_lo_reg_n_0_[15] ),
        .R(p_0_in));
  FDRE \reg_c2_lo_reg[16] 
       (.C(s_axi_aclk),
        .CE(reg_c2_lo),
        .D(s_axi_wdata[16]),
        .Q(\reg_c2_lo_reg_n_0_[16] ),
        .R(p_0_in));
  FDRE \reg_c2_lo_reg[17] 
       (.C(s_axi_aclk),
        .CE(reg_c2_lo),
        .D(s_axi_wdata[17]),
        .Q(\reg_c2_lo_reg_n_0_[17] ),
        .R(p_0_in));
  FDRE \reg_c2_lo_reg[18] 
       (.C(s_axi_aclk),
        .CE(reg_c2_lo),
        .D(s_axi_wdata[18]),
        .Q(\reg_c2_lo_reg_n_0_[18] ),
        .R(p_0_in));
  FDRE \reg_c2_lo_reg[19] 
       (.C(s_axi_aclk),
        .CE(reg_c2_lo),
        .D(s_axi_wdata[19]),
        .Q(\reg_c2_lo_reg_n_0_[19] ),
        .R(p_0_in));
  FDRE \reg_c2_lo_reg[1] 
       (.C(s_axi_aclk),
        .CE(reg_c2_lo),
        .D(s_axi_wdata[1]),
        .Q(\reg_c2_lo_reg_n_0_[1] ),
        .R(p_0_in));
  FDRE \reg_c2_lo_reg[20] 
       (.C(s_axi_aclk),
        .CE(reg_c2_lo),
        .D(s_axi_wdata[20]),
        .Q(\reg_c2_lo_reg_n_0_[20] ),
        .R(p_0_in));
  FDRE \reg_c2_lo_reg[21] 
       (.C(s_axi_aclk),
        .CE(reg_c2_lo),
        .D(s_axi_wdata[21]),
        .Q(\reg_c2_lo_reg_n_0_[21] ),
        .R(p_0_in));
  FDRE \reg_c2_lo_reg[22] 
       (.C(s_axi_aclk),
        .CE(reg_c2_lo),
        .D(s_axi_wdata[22]),
        .Q(\reg_c2_lo_reg_n_0_[22] ),
        .R(p_0_in));
  FDRE \reg_c2_lo_reg[23] 
       (.C(s_axi_aclk),
        .CE(reg_c2_lo),
        .D(s_axi_wdata[23]),
        .Q(\reg_c2_lo_reg_n_0_[23] ),
        .R(p_0_in));
  FDRE \reg_c2_lo_reg[24] 
       (.C(s_axi_aclk),
        .CE(reg_c2_lo),
        .D(s_axi_wdata[24]),
        .Q(\reg_c2_lo_reg_n_0_[24] ),
        .R(p_0_in));
  FDRE \reg_c2_lo_reg[25] 
       (.C(s_axi_aclk),
        .CE(reg_c2_lo),
        .D(s_axi_wdata[25]),
        .Q(\reg_c2_lo_reg_n_0_[25] ),
        .R(p_0_in));
  FDRE \reg_c2_lo_reg[26] 
       (.C(s_axi_aclk),
        .CE(reg_c2_lo),
        .D(s_axi_wdata[26]),
        .Q(\reg_c2_lo_reg_n_0_[26] ),
        .R(p_0_in));
  FDRE \reg_c2_lo_reg[27] 
       (.C(s_axi_aclk),
        .CE(reg_c2_lo),
        .D(s_axi_wdata[27]),
        .Q(\reg_c2_lo_reg_n_0_[27] ),
        .R(p_0_in));
  FDRE \reg_c2_lo_reg[28] 
       (.C(s_axi_aclk),
        .CE(reg_c2_lo),
        .D(s_axi_wdata[28]),
        .Q(\reg_c2_lo_reg_n_0_[28] ),
        .R(p_0_in));
  FDRE \reg_c2_lo_reg[29] 
       (.C(s_axi_aclk),
        .CE(reg_c2_lo),
        .D(s_axi_wdata[29]),
        .Q(\reg_c2_lo_reg_n_0_[29] ),
        .R(p_0_in));
  FDRE \reg_c2_lo_reg[2] 
       (.C(s_axi_aclk),
        .CE(reg_c2_lo),
        .D(s_axi_wdata[2]),
        .Q(\reg_c2_lo_reg_n_0_[2] ),
        .R(p_0_in));
  FDRE \reg_c2_lo_reg[30] 
       (.C(s_axi_aclk),
        .CE(reg_c2_lo),
        .D(s_axi_wdata[30]),
        .Q(\reg_c2_lo_reg_n_0_[30] ),
        .R(p_0_in));
  FDRE \reg_c2_lo_reg[31] 
       (.C(s_axi_aclk),
        .CE(reg_c2_lo),
        .D(s_axi_wdata[31]),
        .Q(\reg_c2_lo_reg_n_0_[31] ),
        .R(p_0_in));
  FDRE \reg_c2_lo_reg[3] 
       (.C(s_axi_aclk),
        .CE(reg_c2_lo),
        .D(s_axi_wdata[3]),
        .Q(\reg_c2_lo_reg_n_0_[3] ),
        .R(p_0_in));
  FDRE \reg_c2_lo_reg[4] 
       (.C(s_axi_aclk),
        .CE(reg_c2_lo),
        .D(s_axi_wdata[4]),
        .Q(\reg_c2_lo_reg_n_0_[4] ),
        .R(p_0_in));
  FDRE \reg_c2_lo_reg[5] 
       (.C(s_axi_aclk),
        .CE(reg_c2_lo),
        .D(s_axi_wdata[5]),
        .Q(\reg_c2_lo_reg_n_0_[5] ),
        .R(p_0_in));
  FDRE \reg_c2_lo_reg[6] 
       (.C(s_axi_aclk),
        .CE(reg_c2_lo),
        .D(s_axi_wdata[6]),
        .Q(\reg_c2_lo_reg_n_0_[6] ),
        .R(p_0_in));
  FDRE \reg_c2_lo_reg[7] 
       (.C(s_axi_aclk),
        .CE(reg_c2_lo),
        .D(s_axi_wdata[7]),
        .Q(\reg_c2_lo_reg_n_0_[7] ),
        .R(p_0_in));
  FDRE \reg_c2_lo_reg[8] 
       (.C(s_axi_aclk),
        .CE(reg_c2_lo),
        .D(s_axi_wdata[8]),
        .Q(\reg_c2_lo_reg_n_0_[8] ),
        .R(p_0_in));
  FDRE \reg_c2_lo_reg[9] 
       (.C(s_axi_aclk),
        .CE(reg_c2_lo),
        .D(s_axi_wdata[9]),
        .Q(\reg_c2_lo_reg_n_0_[9] ),
        .R(p_0_in));
  (* ORIG_CELL_NAME = "reg_control_reg[0]" *) 
  FDRE \reg_control_reg[0] 
       (.C(s_axi_aclk),
        .CE(u_dec_core_n_14),
        .D(s_axi_wdata[0]),
        .Q(\reg_control_reg_n_0_[0] ),
        .R(p_0_in));
  (* ORIG_CELL_NAME = "reg_control_reg[0]" *) 
  FDRE \reg_control_reg[0]_rep 
       (.C(s_axi_aclk),
        .CE(u_dec_core_n_14),
        .D(s_axi_wdata[0]),
        .Q(\reg_control_reg[0]_rep_n_0 ),
        .R(p_0_in));
  (* ORIG_CELL_NAME = "reg_control_reg[0]" *) 
  FDRE \reg_control_reg[0]_rep__0 
       (.C(s_axi_aclk),
        .CE(u_dec_core_n_14),
        .D(s_axi_wdata[0]),
        .Q(\reg_control_reg[0]_rep__0_n_0 ),
        .R(p_0_in));
  FDRE \reg_control_reg[10] 
       (.C(s_axi_aclk),
        .CE(u_dec_core_n_14),
        .D(s_axi_wdata[10]),
        .Q(\reg_control_reg_n_0_[10] ),
        .R(p_0_in));
  FDRE \reg_control_reg[11] 
       (.C(s_axi_aclk),
        .CE(u_dec_core_n_14),
        .D(s_axi_wdata[11]),
        .Q(\reg_control_reg_n_0_[11] ),
        .R(p_0_in));
  FDRE \reg_control_reg[12] 
       (.C(s_axi_aclk),
        .CE(u_dec_core_n_14),
        .D(s_axi_wdata[12]),
        .Q(\reg_control_reg_n_0_[12] ),
        .R(p_0_in));
  FDRE \reg_control_reg[13] 
       (.C(s_axi_aclk),
        .CE(u_dec_core_n_14),
        .D(s_axi_wdata[13]),
        .Q(\reg_control_reg_n_0_[13] ),
        .R(p_0_in));
  FDRE \reg_control_reg[14] 
       (.C(s_axi_aclk),
        .CE(u_dec_core_n_14),
        .D(s_axi_wdata[14]),
        .Q(\reg_control_reg_n_0_[14] ),
        .R(p_0_in));
  FDRE \reg_control_reg[15] 
       (.C(s_axi_aclk),
        .CE(u_dec_core_n_14),
        .D(s_axi_wdata[15]),
        .Q(\reg_control_reg_n_0_[15] ),
        .R(p_0_in));
  FDRE \reg_control_reg[16] 
       (.C(s_axi_aclk),
        .CE(u_dec_core_n_14),
        .D(s_axi_wdata[16]),
        .Q(\reg_control_reg_n_0_[16] ),
        .R(p_0_in));
  FDRE \reg_control_reg[17] 
       (.C(s_axi_aclk),
        .CE(u_dec_core_n_14),
        .D(s_axi_wdata[17]),
        .Q(\reg_control_reg_n_0_[17] ),
        .R(p_0_in));
  FDRE \reg_control_reg[18] 
       (.C(s_axi_aclk),
        .CE(u_dec_core_n_14),
        .D(s_axi_wdata[18]),
        .Q(\reg_control_reg_n_0_[18] ),
        .R(p_0_in));
  FDRE \reg_control_reg[19] 
       (.C(s_axi_aclk),
        .CE(u_dec_core_n_14),
        .D(s_axi_wdata[19]),
        .Q(\reg_control_reg_n_0_[19] ),
        .R(p_0_in));
  (* ORIG_CELL_NAME = "reg_control_reg[1]" *) 
  FDRE \reg_control_reg[1] 
       (.C(s_axi_aclk),
        .CE(u_dec_core_n_14),
        .D(s_axi_wdata[1]),
        .Q(\reg_control_reg_n_0_[1] ),
        .R(p_0_in));
  (* ORIG_CELL_NAME = "reg_control_reg[1]" *) 
  FDRE \reg_control_reg[1]_rep 
       (.C(s_axi_aclk),
        .CE(u_dec_core_n_14),
        .D(s_axi_wdata[1]),
        .Q(\reg_control_reg[1]_rep_n_0 ),
        .R(p_0_in));
  (* ORIG_CELL_NAME = "reg_control_reg[1]" *) 
  FDRE \reg_control_reg[1]_rep__0 
       (.C(s_axi_aclk),
        .CE(u_dec_core_n_14),
        .D(s_axi_wdata[1]),
        .Q(\reg_control_reg[1]_rep__0_n_0 ),
        .R(p_0_in));
  FDRE \reg_control_reg[20] 
       (.C(s_axi_aclk),
        .CE(u_dec_core_n_14),
        .D(s_axi_wdata[20]),
        .Q(\reg_control_reg_n_0_[20] ),
        .R(p_0_in));
  FDRE \reg_control_reg[21] 
       (.C(s_axi_aclk),
        .CE(u_dec_core_n_14),
        .D(s_axi_wdata[21]),
        .Q(\reg_control_reg_n_0_[21] ),
        .R(p_0_in));
  FDRE \reg_control_reg[22] 
       (.C(s_axi_aclk),
        .CE(u_dec_core_n_14),
        .D(s_axi_wdata[22]),
        .Q(\reg_control_reg_n_0_[22] ),
        .R(p_0_in));
  FDRE \reg_control_reg[23] 
       (.C(s_axi_aclk),
        .CE(u_dec_core_n_14),
        .D(s_axi_wdata[23]),
        .Q(\reg_control_reg_n_0_[23] ),
        .R(p_0_in));
  FDRE \reg_control_reg[24] 
       (.C(s_axi_aclk),
        .CE(u_dec_core_n_14),
        .D(s_axi_wdata[24]),
        .Q(\reg_control_reg_n_0_[24] ),
        .R(p_0_in));
  FDRE \reg_control_reg[25] 
       (.C(s_axi_aclk),
        .CE(u_dec_core_n_14),
        .D(s_axi_wdata[25]),
        .Q(\reg_control_reg_n_0_[25] ),
        .R(p_0_in));
  FDRE \reg_control_reg[26] 
       (.C(s_axi_aclk),
        .CE(u_dec_core_n_14),
        .D(s_axi_wdata[26]),
        .Q(\reg_control_reg_n_0_[26] ),
        .R(p_0_in));
  FDRE \reg_control_reg[27] 
       (.C(s_axi_aclk),
        .CE(u_dec_core_n_14),
        .D(s_axi_wdata[27]),
        .Q(\reg_control_reg_n_0_[27] ),
        .R(p_0_in));
  FDRE \reg_control_reg[28] 
       (.C(s_axi_aclk),
        .CE(u_dec_core_n_14),
        .D(s_axi_wdata[28]),
        .Q(\reg_control_reg_n_0_[28] ),
        .R(p_0_in));
  FDRE \reg_control_reg[29] 
       (.C(s_axi_aclk),
        .CE(u_dec_core_n_14),
        .D(s_axi_wdata[29]),
        .Q(\reg_control_reg_n_0_[29] ),
        .R(p_0_in));
  FDRE \reg_control_reg[2] 
       (.C(s_axi_aclk),
        .CE(u_dec_core_n_14),
        .D(s_axi_wdata[2]),
        .Q(\reg_control_reg_n_0_[2] ),
        .R(p_0_in));
  FDRE \reg_control_reg[30] 
       (.C(s_axi_aclk),
        .CE(u_dec_core_n_14),
        .D(s_axi_wdata[30]),
        .Q(\reg_control_reg_n_0_[30] ),
        .R(p_0_in));
  FDRE \reg_control_reg[31] 
       (.C(s_axi_aclk),
        .CE(u_dec_core_n_14),
        .D(s_axi_wdata[31]),
        .Q(\reg_control_reg_n_0_[31] ),
        .R(p_0_in));
  FDRE \reg_control_reg[3] 
       (.C(s_axi_aclk),
        .CE(u_dec_core_n_14),
        .D(s_axi_wdata[3]),
        .Q(\reg_control_reg_n_0_[3] ),
        .R(p_0_in));
  FDRE \reg_control_reg[4] 
       (.C(s_axi_aclk),
        .CE(u_dec_core_n_14),
        .D(s_axi_wdata[4]),
        .Q(\reg_control_reg_n_0_[4] ),
        .R(p_0_in));
  FDRE \reg_control_reg[5] 
       (.C(s_axi_aclk),
        .CE(u_dec_core_n_14),
        .D(s_axi_wdata[5]),
        .Q(\reg_control_reg_n_0_[5] ),
        .R(p_0_in));
  FDRE \reg_control_reg[6] 
       (.C(s_axi_aclk),
        .CE(u_dec_core_n_14),
        .D(s_axi_wdata[6]),
        .Q(\reg_control_reg_n_0_[6] ),
        .R(p_0_in));
  FDRE \reg_control_reg[7] 
       (.C(s_axi_aclk),
        .CE(u_dec_core_n_14),
        .D(s_axi_wdata[7]),
        .Q(\reg_control_reg_n_0_[7] ),
        .R(p_0_in));
  FDRE \reg_control_reg[8] 
       (.C(s_axi_aclk),
        .CE(u_dec_core_n_14),
        .D(s_axi_wdata[8]),
        .Q(\reg_control_reg_n_0_[8] ),
        .R(p_0_in));
  FDRE \reg_control_reg[9] 
       (.C(s_axi_aclk),
        .CE(u_dec_core_n_14),
        .D(s_axi_wdata[9]),
        .Q(\reg_control_reg_n_0_[9] ),
        .R(p_0_in));
  LUT6 #(
    .INIT(64'h0000800000000000)) 
    \reg_d3_hi[19]_i_1 
       (.I0(s_axi_awready),
        .I1(s_axi_wready),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[5]),
        .I5(s_axi_awaddr[4]),
        .O(reg_d3_hi));
  FDRE \reg_d3_hi_reg[0] 
       (.C(s_axi_aclk),
        .CE(reg_d3_hi),
        .D(s_axi_wdata[0]),
        .Q(\reg_d3_hi_reg_n_0_[0] ),
        .R(p_0_in));
  FDRE \reg_d3_hi_reg[10] 
       (.C(s_axi_aclk),
        .CE(reg_d3_hi),
        .D(s_axi_wdata[10]),
        .Q(\reg_d3_hi_reg_n_0_[10] ),
        .R(p_0_in));
  FDRE \reg_d3_hi_reg[11] 
       (.C(s_axi_aclk),
        .CE(reg_d3_hi),
        .D(s_axi_wdata[11]),
        .Q(\reg_d3_hi_reg_n_0_[11] ),
        .R(p_0_in));
  FDRE \reg_d3_hi_reg[12] 
       (.C(s_axi_aclk),
        .CE(reg_d3_hi),
        .D(s_axi_wdata[12]),
        .Q(\reg_d3_hi_reg_n_0_[12] ),
        .R(p_0_in));
  FDRE \reg_d3_hi_reg[13] 
       (.C(s_axi_aclk),
        .CE(reg_d3_hi),
        .D(s_axi_wdata[13]),
        .Q(\reg_d3_hi_reg_n_0_[13] ),
        .R(p_0_in));
  FDRE \reg_d3_hi_reg[14] 
       (.C(s_axi_aclk),
        .CE(reg_d3_hi),
        .D(s_axi_wdata[14]),
        .Q(\reg_d3_hi_reg_n_0_[14] ),
        .R(p_0_in));
  FDRE \reg_d3_hi_reg[15] 
       (.C(s_axi_aclk),
        .CE(reg_d3_hi),
        .D(s_axi_wdata[15]),
        .Q(\reg_d3_hi_reg_n_0_[15] ),
        .R(p_0_in));
  FDRE \reg_d3_hi_reg[16] 
       (.C(s_axi_aclk),
        .CE(reg_d3_hi),
        .D(s_axi_wdata[16]),
        .Q(\reg_d3_hi_reg_n_0_[16] ),
        .R(p_0_in));
  FDRE \reg_d3_hi_reg[17] 
       (.C(s_axi_aclk),
        .CE(reg_d3_hi),
        .D(s_axi_wdata[17]),
        .Q(\reg_d3_hi_reg_n_0_[17] ),
        .R(p_0_in));
  FDRE \reg_d3_hi_reg[18] 
       (.C(s_axi_aclk),
        .CE(reg_d3_hi),
        .D(s_axi_wdata[18]),
        .Q(\reg_d3_hi_reg_n_0_[18] ),
        .R(p_0_in));
  FDRE \reg_d3_hi_reg[19] 
       (.C(s_axi_aclk),
        .CE(reg_d3_hi),
        .D(s_axi_wdata[19]),
        .Q(\reg_d3_hi_reg_n_0_[19] ),
        .R(p_0_in));
  FDRE \reg_d3_hi_reg[1] 
       (.C(s_axi_aclk),
        .CE(reg_d3_hi),
        .D(s_axi_wdata[1]),
        .Q(\reg_d3_hi_reg_n_0_[1] ),
        .R(p_0_in));
  FDRE \reg_d3_hi_reg[2] 
       (.C(s_axi_aclk),
        .CE(reg_d3_hi),
        .D(s_axi_wdata[2]),
        .Q(\reg_d3_hi_reg_n_0_[2] ),
        .R(p_0_in));
  FDRE \reg_d3_hi_reg[3] 
       (.C(s_axi_aclk),
        .CE(reg_d3_hi),
        .D(s_axi_wdata[3]),
        .Q(\reg_d3_hi_reg_n_0_[3] ),
        .R(p_0_in));
  FDRE \reg_d3_hi_reg[4] 
       (.C(s_axi_aclk),
        .CE(reg_d3_hi),
        .D(s_axi_wdata[4]),
        .Q(\reg_d3_hi_reg_n_0_[4] ),
        .R(p_0_in));
  FDRE \reg_d3_hi_reg[5] 
       (.C(s_axi_aclk),
        .CE(reg_d3_hi),
        .D(s_axi_wdata[5]),
        .Q(\reg_d3_hi_reg_n_0_[5] ),
        .R(p_0_in));
  FDRE \reg_d3_hi_reg[6] 
       (.C(s_axi_aclk),
        .CE(reg_d3_hi),
        .D(s_axi_wdata[6]),
        .Q(\reg_d3_hi_reg_n_0_[6] ),
        .R(p_0_in));
  FDRE \reg_d3_hi_reg[7] 
       (.C(s_axi_aclk),
        .CE(reg_d3_hi),
        .D(s_axi_wdata[7]),
        .Q(\reg_d3_hi_reg_n_0_[7] ),
        .R(p_0_in));
  FDRE \reg_d3_hi_reg[8] 
       (.C(s_axi_aclk),
        .CE(reg_d3_hi),
        .D(s_axi_wdata[8]),
        .Q(\reg_d3_hi_reg_n_0_[8] ),
        .R(p_0_in));
  FDRE \reg_d3_hi_reg[9] 
       (.C(s_axi_aclk),
        .CE(reg_d3_hi),
        .D(s_axi_wdata[9]),
        .Q(\reg_d3_hi_reg_n_0_[9] ),
        .R(p_0_in));
  LUT6 #(
    .INIT(64'h0000000040000000)) 
    \reg_d3_lo[31]_i_1 
       (.I0(s_axi_awaddr[2]),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_wready),
        .I3(s_axi_awready),
        .I4(s_axi_awaddr[4]),
        .I5(s_axi_awaddr[5]),
        .O(reg_d3_lo));
  FDRE \reg_d3_lo_reg[0] 
       (.C(s_axi_aclk),
        .CE(reg_d3_lo),
        .D(s_axi_wdata[0]),
        .Q(\reg_d3_lo_reg_n_0_[0] ),
        .R(p_0_in));
  FDRE \reg_d3_lo_reg[10] 
       (.C(s_axi_aclk),
        .CE(reg_d3_lo),
        .D(s_axi_wdata[10]),
        .Q(\reg_d3_lo_reg_n_0_[10] ),
        .R(p_0_in));
  FDRE \reg_d3_lo_reg[11] 
       (.C(s_axi_aclk),
        .CE(reg_d3_lo),
        .D(s_axi_wdata[11]),
        .Q(\reg_d3_lo_reg_n_0_[11] ),
        .R(p_0_in));
  FDRE \reg_d3_lo_reg[12] 
       (.C(s_axi_aclk),
        .CE(reg_d3_lo),
        .D(s_axi_wdata[12]),
        .Q(\reg_d3_lo_reg_n_0_[12] ),
        .R(p_0_in));
  FDRE \reg_d3_lo_reg[13] 
       (.C(s_axi_aclk),
        .CE(reg_d3_lo),
        .D(s_axi_wdata[13]),
        .Q(\reg_d3_lo_reg_n_0_[13] ),
        .R(p_0_in));
  FDRE \reg_d3_lo_reg[14] 
       (.C(s_axi_aclk),
        .CE(reg_d3_lo),
        .D(s_axi_wdata[14]),
        .Q(\reg_d3_lo_reg_n_0_[14] ),
        .R(p_0_in));
  FDRE \reg_d3_lo_reg[15] 
       (.C(s_axi_aclk),
        .CE(reg_d3_lo),
        .D(s_axi_wdata[15]),
        .Q(\reg_d3_lo_reg_n_0_[15] ),
        .R(p_0_in));
  FDRE \reg_d3_lo_reg[16] 
       (.C(s_axi_aclk),
        .CE(reg_d3_lo),
        .D(s_axi_wdata[16]),
        .Q(\reg_d3_lo_reg_n_0_[16] ),
        .R(p_0_in));
  FDRE \reg_d3_lo_reg[17] 
       (.C(s_axi_aclk),
        .CE(reg_d3_lo),
        .D(s_axi_wdata[17]),
        .Q(\reg_d3_lo_reg_n_0_[17] ),
        .R(p_0_in));
  FDRE \reg_d3_lo_reg[18] 
       (.C(s_axi_aclk),
        .CE(reg_d3_lo),
        .D(s_axi_wdata[18]),
        .Q(\reg_d3_lo_reg_n_0_[18] ),
        .R(p_0_in));
  FDRE \reg_d3_lo_reg[19] 
       (.C(s_axi_aclk),
        .CE(reg_d3_lo),
        .D(s_axi_wdata[19]),
        .Q(\reg_d3_lo_reg_n_0_[19] ),
        .R(p_0_in));
  FDRE \reg_d3_lo_reg[1] 
       (.C(s_axi_aclk),
        .CE(reg_d3_lo),
        .D(s_axi_wdata[1]),
        .Q(\reg_d3_lo_reg_n_0_[1] ),
        .R(p_0_in));
  FDRE \reg_d3_lo_reg[20] 
       (.C(s_axi_aclk),
        .CE(reg_d3_lo),
        .D(s_axi_wdata[20]),
        .Q(\reg_d3_lo_reg_n_0_[20] ),
        .R(p_0_in));
  FDRE \reg_d3_lo_reg[21] 
       (.C(s_axi_aclk),
        .CE(reg_d3_lo),
        .D(s_axi_wdata[21]),
        .Q(\reg_d3_lo_reg_n_0_[21] ),
        .R(p_0_in));
  FDRE \reg_d3_lo_reg[22] 
       (.C(s_axi_aclk),
        .CE(reg_d3_lo),
        .D(s_axi_wdata[22]),
        .Q(\reg_d3_lo_reg_n_0_[22] ),
        .R(p_0_in));
  FDRE \reg_d3_lo_reg[23] 
       (.C(s_axi_aclk),
        .CE(reg_d3_lo),
        .D(s_axi_wdata[23]),
        .Q(\reg_d3_lo_reg_n_0_[23] ),
        .R(p_0_in));
  FDRE \reg_d3_lo_reg[24] 
       (.C(s_axi_aclk),
        .CE(reg_d3_lo),
        .D(s_axi_wdata[24]),
        .Q(\reg_d3_lo_reg_n_0_[24] ),
        .R(p_0_in));
  FDRE \reg_d3_lo_reg[25] 
       (.C(s_axi_aclk),
        .CE(reg_d3_lo),
        .D(s_axi_wdata[25]),
        .Q(\reg_d3_lo_reg_n_0_[25] ),
        .R(p_0_in));
  FDRE \reg_d3_lo_reg[26] 
       (.C(s_axi_aclk),
        .CE(reg_d3_lo),
        .D(s_axi_wdata[26]),
        .Q(\reg_d3_lo_reg_n_0_[26] ),
        .R(p_0_in));
  FDRE \reg_d3_lo_reg[27] 
       (.C(s_axi_aclk),
        .CE(reg_d3_lo),
        .D(s_axi_wdata[27]),
        .Q(\reg_d3_lo_reg_n_0_[27] ),
        .R(p_0_in));
  FDRE \reg_d3_lo_reg[28] 
       (.C(s_axi_aclk),
        .CE(reg_d3_lo),
        .D(s_axi_wdata[28]),
        .Q(\reg_d3_lo_reg_n_0_[28] ),
        .R(p_0_in));
  FDRE \reg_d3_lo_reg[29] 
       (.C(s_axi_aclk),
        .CE(reg_d3_lo),
        .D(s_axi_wdata[29]),
        .Q(\reg_d3_lo_reg_n_0_[29] ),
        .R(p_0_in));
  FDRE \reg_d3_lo_reg[2] 
       (.C(s_axi_aclk),
        .CE(reg_d3_lo),
        .D(s_axi_wdata[2]),
        .Q(\reg_d3_lo_reg_n_0_[2] ),
        .R(p_0_in));
  FDRE \reg_d3_lo_reg[30] 
       (.C(s_axi_aclk),
        .CE(reg_d3_lo),
        .D(s_axi_wdata[30]),
        .Q(\reg_d3_lo_reg_n_0_[30] ),
        .R(p_0_in));
  FDRE \reg_d3_lo_reg[31] 
       (.C(s_axi_aclk),
        .CE(reg_d3_lo),
        .D(s_axi_wdata[31]),
        .Q(\reg_d3_lo_reg_n_0_[31] ),
        .R(p_0_in));
  FDRE \reg_d3_lo_reg[3] 
       (.C(s_axi_aclk),
        .CE(reg_d3_lo),
        .D(s_axi_wdata[3]),
        .Q(\reg_d3_lo_reg_n_0_[3] ),
        .R(p_0_in));
  FDRE \reg_d3_lo_reg[4] 
       (.C(s_axi_aclk),
        .CE(reg_d3_lo),
        .D(s_axi_wdata[4]),
        .Q(\reg_d3_lo_reg_n_0_[4] ),
        .R(p_0_in));
  FDRE \reg_d3_lo_reg[5] 
       (.C(s_axi_aclk),
        .CE(reg_d3_lo),
        .D(s_axi_wdata[5]),
        .Q(\reg_d3_lo_reg_n_0_[5] ),
        .R(p_0_in));
  FDRE \reg_d3_lo_reg[6] 
       (.C(s_axi_aclk),
        .CE(reg_d3_lo),
        .D(s_axi_wdata[6]),
        .Q(\reg_d3_lo_reg_n_0_[6] ),
        .R(p_0_in));
  FDRE \reg_d3_lo_reg[7] 
       (.C(s_axi_aclk),
        .CE(reg_d3_lo),
        .D(s_axi_wdata[7]),
        .Q(\reg_d3_lo_reg_n_0_[7] ),
        .R(p_0_in));
  FDRE \reg_d3_lo_reg[8] 
       (.C(s_axi_aclk),
        .CE(reg_d3_lo),
        .D(s_axi_wdata[8]),
        .Q(\reg_d3_lo_reg_n_0_[8] ),
        .R(p_0_in));
  FDRE \reg_d3_lo_reg[9] 
       (.C(s_axi_aclk),
        .CE(reg_d3_lo),
        .D(s_axi_wdata[9]),
        .Q(\reg_d3_lo_reg_n_0_[9] ),
        .R(p_0_in));
  LUT6 #(
    .INIT(64'h0000000010000000)) 
    \reg_rd_idx[9]_i_1 
       (.I0(s_axi_awaddr[2]),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awready),
        .I3(s_axi_wready),
        .I4(s_axi_awaddr[5]),
        .I5(s_axi_awaddr[4]),
        .O(reg_rd_idx));
  FDRE \reg_rd_idx_reg[0] 
       (.C(s_axi_aclk),
        .CE(reg_rd_idx),
        .D(s_axi_wdata[0]),
        .Q(\reg_rd_idx_reg_n_0_[0] ),
        .R(p_0_in));
  FDRE \reg_rd_idx_reg[1] 
       (.C(s_axi_aclk),
        .CE(reg_rd_idx),
        .D(s_axi_wdata[1]),
        .Q(\reg_rd_idx_reg_n_0_[1] ),
        .R(p_0_in));
  FDRE \reg_rd_idx_reg[2] 
       (.C(s_axi_aclk),
        .CE(reg_rd_idx),
        .D(s_axi_wdata[2]),
        .Q(\reg_rd_idx_reg_n_0_[2] ),
        .R(p_0_in));
  FDRE \reg_rd_idx_reg[3] 
       (.C(s_axi_aclk),
        .CE(reg_rd_idx),
        .D(s_axi_wdata[3]),
        .Q(\reg_rd_idx_reg_n_0_[3] ),
        .R(p_0_in));
  FDRE \reg_rd_idx_reg[4] 
       (.C(s_axi_aclk),
        .CE(reg_rd_idx),
        .D(s_axi_wdata[4]),
        .Q(\reg_rd_idx_reg_n_0_[4] ),
        .R(p_0_in));
  FDRE \reg_rd_idx_reg[5] 
       (.C(s_axi_aclk),
        .CE(reg_rd_idx),
        .D(s_axi_wdata[5]),
        .Q(\reg_rd_idx_reg_n_0_[5] ),
        .R(p_0_in));
  FDRE \reg_rd_idx_reg[6] 
       (.C(s_axi_aclk),
        .CE(reg_rd_idx),
        .D(s_axi_wdata[6]),
        .Q(\reg_rd_idx_reg_n_0_[6] ),
        .R(p_0_in));
  FDRE \reg_rd_idx_reg[7] 
       (.C(s_axi_aclk),
        .CE(reg_rd_idx),
        .D(s_axi_wdata[7]),
        .Q(\reg_rd_idx_reg_n_0_[7] ),
        .R(p_0_in));
  FDRE \reg_rd_idx_reg[8] 
       (.C(s_axi_aclk),
        .CE(reg_rd_idx),
        .D(s_axi_wdata[8]),
        .Q(\reg_rd_idx_reg_n_0_[8] ),
        .R(p_0_in));
  FDRE \reg_rd_idx_reg[9] 
       (.C(s_axi_aclk),
        .CE(reg_rd_idx),
        .D(s_axi_wdata[9]),
        .Q(\reg_rd_idx_reg_n_0_[9] ),
        .R(p_0_in));
  LUT2 #(
    .INIT(4'h2)) 
    s_axi_arready_i_1
       (.I0(s_axi_arvalid),
        .I1(s_axi_arready),
        .O(s_axi_arready0));
  FDRE s_axi_arready_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(s_axi_arready0),
        .Q(s_axi_arready),
        .R(p_0_in));
  (* SOFT_HLUTNM = "soft_lutpair98" *) 
  LUT3 #(
    .INIT(8'h40)) 
    s_axi_awready_i_2
       (.I0(s_axi_awready),
        .I1(s_axi_awvalid),
        .I2(s_axi_wvalid),
        .O(s_axi_awready0));
  FDRE s_axi_awready_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(s_axi_awready0),
        .Q(s_axi_awready),
        .R(p_0_in));
  (* SOFT_HLUTNM = "soft_lutpair97" *) 
  LUT4 #(
    .INIT(16'h4000)) 
    s_axi_bvalid_i_1
       (.I0(s_axi_bvalid),
        .I1(s_axi_aresetn),
        .I2(s_axi_awready),
        .I3(s_axi_wready),
        .O(s_axi_bvalid_i_1_n_0));
  FDRE s_axi_bvalid_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(s_axi_bvalid_i_1_n_0),
        .Q(s_axi_bvalid),
        .R(1'b0));
  FDRE \s_axi_rdata_reg[0] 
       (.C(s_axi_aclk),
        .CE(s_axi_arready),
        .D(u_dec_out_buf_n_31),
        .Q(s_axi_rdata[0]),
        .R(p_0_in));
  FDRE \s_axi_rdata_reg[10] 
       (.C(s_axi_aclk),
        .CE(s_axi_arready),
        .D(u_dec_out_buf_n_21),
        .Q(s_axi_rdata[10]),
        .R(p_0_in));
  FDRE \s_axi_rdata_reg[11] 
       (.C(s_axi_aclk),
        .CE(s_axi_arready),
        .D(u_dec_out_buf_n_20),
        .Q(s_axi_rdata[11]),
        .R(p_0_in));
  FDRE \s_axi_rdata_reg[12] 
       (.C(s_axi_aclk),
        .CE(s_axi_arready),
        .D(u_dec_out_buf_n_19),
        .Q(s_axi_rdata[12]),
        .R(p_0_in));
  FDRE \s_axi_rdata_reg[13] 
       (.C(s_axi_aclk),
        .CE(s_axi_arready),
        .D(u_dec_out_buf_n_18),
        .Q(s_axi_rdata[13]),
        .R(p_0_in));
  FDRE \s_axi_rdata_reg[14] 
       (.C(s_axi_aclk),
        .CE(s_axi_arready),
        .D(u_dec_out_buf_n_17),
        .Q(s_axi_rdata[14]),
        .R(p_0_in));
  FDRE \s_axi_rdata_reg[15] 
       (.C(s_axi_aclk),
        .CE(s_axi_arready),
        .D(u_dec_out_buf_n_16),
        .Q(s_axi_rdata[15]),
        .R(p_0_in));
  FDRE \s_axi_rdata_reg[16] 
       (.C(s_axi_aclk),
        .CE(s_axi_arready),
        .D(u_dec_out_buf_n_15),
        .Q(s_axi_rdata[16]),
        .R(p_0_in));
  FDRE \s_axi_rdata_reg[17] 
       (.C(s_axi_aclk),
        .CE(s_axi_arready),
        .D(u_dec_out_buf_n_14),
        .Q(s_axi_rdata[17]),
        .R(p_0_in));
  FDRE \s_axi_rdata_reg[18] 
       (.C(s_axi_aclk),
        .CE(s_axi_arready),
        .D(u_dec_out_buf_n_13),
        .Q(s_axi_rdata[18]),
        .R(p_0_in));
  FDRE \s_axi_rdata_reg[19] 
       (.C(s_axi_aclk),
        .CE(s_axi_arready),
        .D(u_dec_out_buf_n_12),
        .Q(s_axi_rdata[19]),
        .R(p_0_in));
  FDRE \s_axi_rdata_reg[1] 
       (.C(s_axi_aclk),
        .CE(s_axi_arready),
        .D(u_dec_out_buf_n_30),
        .Q(s_axi_rdata[1]),
        .R(p_0_in));
  FDRE \s_axi_rdata_reg[20] 
       (.C(s_axi_aclk),
        .CE(s_axi_arready),
        .D(u_dec_out_buf_n_11),
        .Q(s_axi_rdata[20]),
        .R(p_0_in));
  FDRE \s_axi_rdata_reg[21] 
       (.C(s_axi_aclk),
        .CE(s_axi_arready),
        .D(u_dec_out_buf_n_10),
        .Q(s_axi_rdata[21]),
        .R(p_0_in));
  FDRE \s_axi_rdata_reg[22] 
       (.C(s_axi_aclk),
        .CE(s_axi_arready),
        .D(u_dec_out_buf_n_9),
        .Q(s_axi_rdata[22]),
        .R(p_0_in));
  FDRE \s_axi_rdata_reg[23] 
       (.C(s_axi_aclk),
        .CE(s_axi_arready),
        .D(u_dec_out_buf_n_8),
        .Q(s_axi_rdata[23]),
        .R(p_0_in));
  FDRE \s_axi_rdata_reg[24] 
       (.C(s_axi_aclk),
        .CE(s_axi_arready),
        .D(u_dec_out_buf_n_7),
        .Q(s_axi_rdata[24]),
        .R(p_0_in));
  FDRE \s_axi_rdata_reg[25] 
       (.C(s_axi_aclk),
        .CE(s_axi_arready),
        .D(u_dec_out_buf_n_6),
        .Q(s_axi_rdata[25]),
        .R(p_0_in));
  FDRE \s_axi_rdata_reg[26] 
       (.C(s_axi_aclk),
        .CE(s_axi_arready),
        .D(u_dec_out_buf_n_5),
        .Q(s_axi_rdata[26]),
        .R(p_0_in));
  FDRE \s_axi_rdata_reg[27] 
       (.C(s_axi_aclk),
        .CE(s_axi_arready),
        .D(u_dec_out_buf_n_4),
        .Q(s_axi_rdata[27]),
        .R(p_0_in));
  FDRE \s_axi_rdata_reg[28] 
       (.C(s_axi_aclk),
        .CE(s_axi_arready),
        .D(u_dec_out_buf_n_3),
        .Q(s_axi_rdata[28]),
        .R(p_0_in));
  FDRE \s_axi_rdata_reg[29] 
       (.C(s_axi_aclk),
        .CE(s_axi_arready),
        .D(u_dec_out_buf_n_2),
        .Q(s_axi_rdata[29]),
        .R(p_0_in));
  FDRE \s_axi_rdata_reg[2] 
       (.C(s_axi_aclk),
        .CE(s_axi_arready),
        .D(u_dec_out_buf_n_29),
        .Q(s_axi_rdata[2]),
        .R(p_0_in));
  FDRE \s_axi_rdata_reg[30] 
       (.C(s_axi_aclk),
        .CE(s_axi_arready),
        .D(u_dec_out_buf_n_1),
        .Q(s_axi_rdata[30]),
        .R(p_0_in));
  FDRE \s_axi_rdata_reg[31] 
       (.C(s_axi_aclk),
        .CE(s_axi_arready),
        .D(u_dec_out_buf_n_0),
        .Q(s_axi_rdata[31]),
        .R(p_0_in));
  FDRE \s_axi_rdata_reg[3] 
       (.C(s_axi_aclk),
        .CE(s_axi_arready),
        .D(u_dec_out_buf_n_28),
        .Q(s_axi_rdata[3]),
        .R(p_0_in));
  FDRE \s_axi_rdata_reg[4] 
       (.C(s_axi_aclk),
        .CE(s_axi_arready),
        .D(u_dec_out_buf_n_27),
        .Q(s_axi_rdata[4]),
        .R(p_0_in));
  FDRE \s_axi_rdata_reg[5] 
       (.C(s_axi_aclk),
        .CE(s_axi_arready),
        .D(u_dec_out_buf_n_26),
        .Q(s_axi_rdata[5]),
        .R(p_0_in));
  FDRE \s_axi_rdata_reg[6] 
       (.C(s_axi_aclk),
        .CE(s_axi_arready),
        .D(u_dec_out_buf_n_25),
        .Q(s_axi_rdata[6]),
        .R(p_0_in));
  FDRE \s_axi_rdata_reg[7] 
       (.C(s_axi_aclk),
        .CE(s_axi_arready),
        .D(u_dec_out_buf_n_24),
        .Q(s_axi_rdata[7]),
        .R(p_0_in));
  FDRE \s_axi_rdata_reg[8] 
       (.C(s_axi_aclk),
        .CE(s_axi_arready),
        .D(u_dec_out_buf_n_23),
        .Q(s_axi_rdata[8]),
        .R(p_0_in));
  FDRE \s_axi_rdata_reg[9] 
       (.C(s_axi_aclk),
        .CE(s_axi_arready),
        .D(u_dec_out_buf_n_22),
        .Q(s_axi_rdata[9]),
        .R(p_0_in));
  LUT3 #(
    .INIT(8'h08)) 
    s_axi_rvalid_i_1
       (.I0(s_axi_aresetn),
        .I1(s_axi_arready),
        .I2(s_axi_rvalid),
        .O(s_axi_rvalid_i_1_n_0));
  FDRE s_axi_rvalid_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(s_axi_rvalid_i_1_n_0),
        .Q(s_axi_rvalid),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair98" *) 
  LUT3 #(
    .INIT(8'h40)) 
    s_axi_wready_i_1
       (.I0(s_axi_wready),
        .I1(s_axi_awvalid),
        .I2(s_axi_wvalid),
        .O(s_axi_wready0));
  FDRE s_axi_wready_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(s_axi_wready0),
        .Q(s_axi_wready),
        .R(p_0_in));
  design_1_ckks_dec_axi_ip_0_0_ckks_dec_top u_dec_core
       (.\C2_rel_out_reg[36] (\reg_control_reg[0]_rep__0_n_0 ),
        .\C2_rel_out_reg[36]_0 (\reg_control_reg[1]_rep__0_n_0 ),
        .D({\reg_c2_hi_reg_n_0_[19] ,\reg_c2_hi_reg_n_0_[18] ,\reg_c2_hi_reg_n_0_[17] ,\reg_c2_hi_reg_n_0_[16] ,\reg_c2_hi_reg_n_0_[15] ,\reg_c2_hi_reg_n_0_[14] ,\reg_c2_hi_reg_n_0_[13] ,\reg_c2_hi_reg_n_0_[12] ,\reg_c2_hi_reg_n_0_[11] ,\reg_c2_hi_reg_n_0_[10] ,\reg_c2_hi_reg_n_0_[9] ,\reg_c2_hi_reg_n_0_[8] ,\reg_c2_hi_reg_n_0_[7] ,\reg_c2_hi_reg_n_0_[6] ,\reg_c2_hi_reg_n_0_[5] ,\reg_c2_hi_reg_n_0_[4] ,\reg_c2_hi_reg_n_0_[3] ,\reg_c2_hi_reg_n_0_[2] ,\reg_c2_hi_reg_n_0_[1] ,\reg_c2_hi_reg_n_0_[0] ,\reg_c2_lo_reg_n_0_[31] ,\reg_c2_lo_reg_n_0_[30] ,\reg_c2_lo_reg_n_0_[29] ,\reg_c2_lo_reg_n_0_[28] ,\reg_c2_lo_reg_n_0_[27] ,\reg_c2_lo_reg_n_0_[26] ,\reg_c2_lo_reg_n_0_[25] ,\reg_c2_lo_reg_n_0_[24] ,\reg_c2_lo_reg_n_0_[23] ,\reg_c2_lo_reg_n_0_[22] ,\reg_c2_lo_reg_n_0_[21] ,\reg_c2_lo_reg_n_0_[20] ,\reg_c2_lo_reg_n_0_[19] ,\reg_c2_lo_reg_n_0_[18] ,\reg_c2_lo_reg_n_0_[17] ,\reg_c2_lo_reg_n_0_[16] ,\reg_c2_lo_reg_n_0_[15] ,\reg_c2_lo_reg_n_0_[14] ,\reg_c2_lo_reg_n_0_[13] ,\reg_c2_lo_reg_n_0_[12] ,\reg_c2_lo_reg_n_0_[11] ,\reg_c2_lo_reg_n_0_[10] ,\reg_c2_lo_reg_n_0_[9] ,\reg_c2_lo_reg_n_0_[8] ,\reg_c2_lo_reg_n_0_[7] ,\reg_c2_lo_reg_n_0_[6] ,\reg_c2_lo_reg_n_0_[5] ,\reg_c2_lo_reg_n_0_[4] ,\reg_c2_lo_reg_n_0_[3] ,\reg_c2_lo_reg_n_0_[2] ,\reg_c2_lo_reg_n_0_[1] ,\reg_c2_lo_reg_n_0_[0] }),
        .Q({\reg_control_reg_n_0_[1] ,\reg_control_reg_n_0_[0] }),
        .SR(u_dec_core_n_15),
        .addr({u_dec_core_n_3,u_dec_core_n_4,u_dec_core_n_5,u_dec_core_n_6,u_dec_core_n_7,u_dec_core_n_8,u_dec_core_n_9,u_dec_core_n_10,u_dec_core_n_11,u_dec_core_n_12}),
        .\c2s_acc_reg[48] (\reg_control_reg[1]_rep_n_0 ),
        .\c2s_acc_reg[48]_0 (\reg_control_reg[0]_rep_n_0 ),
        .\d1_din_reg[51] ({\reg_c1_hi_reg_n_0_[19] ,\reg_c1_hi_reg_n_0_[18] ,\reg_c1_hi_reg_n_0_[17] ,\reg_c1_hi_reg_n_0_[16] ,\reg_c1_hi_reg_n_0_[15] ,\reg_c1_hi_reg_n_0_[14] ,\reg_c1_hi_reg_n_0_[13] ,\reg_c1_hi_reg_n_0_[12] ,\reg_c1_hi_reg_n_0_[11] ,\reg_c1_hi_reg_n_0_[10] ,\reg_c1_hi_reg_n_0_[9] ,\reg_c1_hi_reg_n_0_[8] ,\reg_c1_hi_reg_n_0_[7] ,\reg_c1_hi_reg_n_0_[6] ,\reg_c1_hi_reg_n_0_[5] ,\reg_c1_hi_reg_n_0_[4] ,\reg_c1_hi_reg_n_0_[3] ,\reg_c1_hi_reg_n_0_[2] ,\reg_c1_hi_reg_n_0_[1] ,\reg_c1_hi_reg_n_0_[0] ,\reg_c1_lo_reg_n_0_[31] ,\reg_c1_lo_reg_n_0_[30] ,\reg_c1_lo_reg_n_0_[29] ,\reg_c1_lo_reg_n_0_[28] ,\reg_c1_lo_reg_n_0_[27] ,\reg_c1_lo_reg_n_0_[26] ,\reg_c1_lo_reg_n_0_[25] ,\reg_c1_lo_reg_n_0_[24] ,\reg_c1_lo_reg_n_0_[23] ,\reg_c1_lo_reg_n_0_[22] ,\reg_c1_lo_reg_n_0_[21] ,\reg_c1_lo_reg_n_0_[20] ,\reg_c1_lo_reg_n_0_[19] ,\reg_c1_lo_reg_n_0_[18] ,\reg_c1_lo_reg_n_0_[17] ,\reg_c1_lo_reg_n_0_[16] ,\reg_c1_lo_reg_n_0_[15] ,\reg_c1_lo_reg_n_0_[14] ,\reg_c1_lo_reg_n_0_[13] ,\reg_c1_lo_reg_n_0_[12] ,\reg_c1_lo_reg_n_0_[11] ,\reg_c1_lo_reg_n_0_[10] ,\reg_c1_lo_reg_n_0_[9] ,\reg_c1_lo_reg_n_0_[8] ,\reg_c1_lo_reg_n_0_[7] ,\reg_c1_lo_reg_n_0_[6] ,\reg_c1_lo_reg_n_0_[5] ,\reg_c1_lo_reg_n_0_[4] ,\reg_c1_lo_reg_n_0_[3] ,\reg_c1_lo_reg_n_0_[2] ,\reg_c1_lo_reg_n_0_[1] ,\reg_c1_lo_reg_n_0_[0] }),
        .\d3_din_reg[51] ({\reg_d3_hi_reg_n_0_[19] ,\reg_d3_hi_reg_n_0_[18] ,\reg_d3_hi_reg_n_0_[17] ,\reg_d3_hi_reg_n_0_[16] ,\reg_d3_hi_reg_n_0_[15] ,\reg_d3_hi_reg_n_0_[14] ,\reg_d3_hi_reg_n_0_[13] ,\reg_d3_hi_reg_n_0_[12] ,\reg_d3_hi_reg_n_0_[11] ,\reg_d3_hi_reg_n_0_[10] ,\reg_d3_hi_reg_n_0_[9] ,\reg_d3_hi_reg_n_0_[8] ,\reg_d3_hi_reg_n_0_[7] ,\reg_d3_hi_reg_n_0_[6] ,\reg_d3_hi_reg_n_0_[5] ,\reg_d3_hi_reg_n_0_[4] ,\reg_d3_hi_reg_n_0_[3] ,\reg_d3_hi_reg_n_0_[2] ,\reg_d3_hi_reg_n_0_[1] ,\reg_d3_hi_reg_n_0_[0] ,\reg_d3_lo_reg_n_0_[31] ,\reg_d3_lo_reg_n_0_[30] ,\reg_d3_lo_reg_n_0_[29] ,\reg_d3_lo_reg_n_0_[28] ,\reg_d3_lo_reg_n_0_[27] ,\reg_d3_lo_reg_n_0_[26] ,\reg_d3_lo_reg_n_0_[25] ,\reg_d3_lo_reg_n_0_[24] ,\reg_d3_lo_reg_n_0_[23] ,\reg_d3_lo_reg_n_0_[22] ,\reg_d3_lo_reg_n_0_[21] ,\reg_d3_lo_reg_n_0_[20] ,\reg_d3_lo_reg_n_0_[19] ,\reg_d3_lo_reg_n_0_[18] ,\reg_d3_lo_reg_n_0_[17] ,\reg_d3_lo_reg_n_0_[16] ,\reg_d3_lo_reg_n_0_[15] ,\reg_d3_lo_reg_n_0_[14] ,\reg_d3_lo_reg_n_0_[13] ,\reg_d3_lo_reg_n_0_[12] ,\reg_d3_lo_reg_n_0_[11] ,\reg_d3_lo_reg_n_0_[10] ,\reg_d3_lo_reg_n_0_[9] ,\reg_d3_lo_reg_n_0_[8] ,\reg_d3_lo_reg_n_0_[7] ,\reg_d3_lo_reg_n_0_[6] ,\reg_d3_lo_reg_n_0_[5] ,\reg_d3_lo_reg_n_0_[4] ,\reg_d3_lo_reg_n_0_[3] ,\reg_d3_lo_reg_n_0_[2] ,\reg_d3_lo_reg_n_0_[1] ,\reg_d3_lo_reg_n_0_[0] }),
        .din({x_dec_w,m_signed_w}),
        .frame_done_latched(frame_done_latched),
        .frame_done_reg(u_dec_core_n_13),
        .mem_reg_1({\reg_rd_idx_reg_n_0_[9] ,\reg_rd_idx_reg_n_0_[8] ,\reg_rd_idx_reg_n_0_[7] ,\reg_rd_idx_reg_n_0_[6] ,\reg_rd_idx_reg_n_0_[5] ,\reg_rd_idx_reg_n_0_[4] ,\reg_rd_idx_reg_n_0_[3] ,\reg_rd_idx_reg_n_0_[2] ,\reg_rd_idx_reg_n_0_[1] ,\reg_rd_idx_reg_n_0_[0] }),
        .p_0_in(p_0_in),
        .push_pulse(push_pulse),
        .\reg_control_reg[0]_rep__0 (s_axi_awready),
        .\reg_control_reg[0]_rep__0_0 (s_axi_wready),
        .\reg_control_reg[1]_rep__0 (u_dec_core_n_2),
        .s_axi_aclk(s_axi_aclk),
        .s_axi_aresetn(s_axi_aresetn),
        .s_axi_awaddr(s_axi_awaddr[5:2]),
        .s_axi_awaddr_2_sp_1(u_dec_core_n_14),
        .s_axi_wdata(s_axi_wdata[2]),
        .valid_w(valid_w));
  design_1_ckks_dec_axi_ip_0_0_ckks_poly_mem64 u_dec_out_buf
       (.D({u_dec_out_buf_n_0,u_dec_out_buf_n_1,u_dec_out_buf_n_2,u_dec_out_buf_n_3,u_dec_out_buf_n_4,u_dec_out_buf_n_5,u_dec_out_buf_n_6,u_dec_out_buf_n_7,u_dec_out_buf_n_8,u_dec_out_buf_n_9,u_dec_out_buf_n_10,u_dec_out_buf_n_11,u_dec_out_buf_n_12,u_dec_out_buf_n_13,u_dec_out_buf_n_14,u_dec_out_buf_n_15,u_dec_out_buf_n_16,u_dec_out_buf_n_17,u_dec_out_buf_n_18,u_dec_out_buf_n_19,u_dec_out_buf_n_20,u_dec_out_buf_n_21,u_dec_out_buf_n_22,u_dec_out_buf_n_23,u_dec_out_buf_n_24,u_dec_out_buf_n_25,u_dec_out_buf_n_26,u_dec_out_buf_n_27,u_dec_out_buf_n_28,u_dec_out_buf_n_29,u_dec_out_buf_n_30,u_dec_out_buf_n_31}),
        .E(valid_w),
        .Q({\reg_control_reg_n_0_[31] ,\reg_control_reg_n_0_[30] ,\reg_control_reg_n_0_[29] ,\reg_control_reg_n_0_[28] ,\reg_control_reg_n_0_[27] ,\reg_control_reg_n_0_[26] ,\reg_control_reg_n_0_[25] ,\reg_control_reg_n_0_[24] ,\reg_control_reg_n_0_[23] ,\reg_control_reg_n_0_[22] ,\reg_control_reg_n_0_[21] ,\reg_control_reg_n_0_[20] ,\reg_control_reg_n_0_[19] ,\reg_control_reg_n_0_[18] ,\reg_control_reg_n_0_[17] ,\reg_control_reg_n_0_[16] ,\reg_control_reg_n_0_[15] ,\reg_control_reg_n_0_[14] ,\reg_control_reg_n_0_[13] ,\reg_control_reg_n_0_[12] ,\reg_control_reg_n_0_[11] ,\reg_control_reg_n_0_[10] ,\reg_control_reg_n_0_[9] ,\reg_control_reg_n_0_[8] ,\reg_control_reg_n_0_[7] ,\reg_control_reg_n_0_[6] ,\reg_control_reg_n_0_[5] ,\reg_control_reg_n_0_[4] ,\reg_control_reg_n_0_[3] ,\reg_control_reg_n_0_[2] }),
        .addr({u_dec_core_n_3,u_dec_core_n_4,u_dec_core_n_5,u_dec_core_n_6,u_dec_core_n_7,u_dec_core_n_8,u_dec_core_n_9,u_dec_core_n_10,u_dec_core_n_11,u_dec_core_n_12}),
        .din({x_dec_w,m_signed_w}),
        .frame_done_latched(frame_done_latched),
        .s_axi_aclk(s_axi_aclk),
        .s_axi_araddr(s_axi_araddr[5:2]),
        .\s_axi_rdata_reg[0] (\reg_control_reg[0]_rep_n_0 ),
        .\s_axi_rdata_reg[11] (dec_cnt_reg),
        .\s_axi_rdata_reg[1] (\reg_control_reg[1]_rep_n_0 ),
        .\s_axi_rdata_reg[9] ({\reg_rd_idx_reg_n_0_[9] ,\reg_rd_idx_reg_n_0_[8] ,\reg_rd_idx_reg_n_0_[7] ,\reg_rd_idx_reg_n_0_[6] ,\reg_rd_idx_reg_n_0_[5] ,\reg_rd_idx_reg_n_0_[4] ,\reg_rd_idx_reg_n_0_[3] ,\reg_rd_idx_reg_n_0_[2] ,\reg_rd_idx_reg_n_0_[1] ,\reg_rd_idx_reg_n_0_[0] }));
endmodule

(* ORIG_REF_NAME = "ckks_dec_top" *) 
module design_1_ckks_dec_axi_ip_0_0_ckks_dec_top
   (p_0_in,
    valid_w,
    \reg_control_reg[1]_rep__0 ,
    addr,
    frame_done_reg,
    s_axi_awaddr_2_sp_1,
    SR,
    din,
    s_axi_aclk,
    push_pulse,
    \C2_rel_out_reg[36] ,
    \C2_rel_out_reg[36]_0 ,
    D,
    \d1_din_reg[51] ,
    s_axi_aresetn,
    Q,
    \c2s_acc_reg[48] ,
    \c2s_acc_reg[48]_0 ,
    mem_reg_1,
    s_axi_wdata,
    frame_done_latched,
    s_axi_awaddr,
    \reg_control_reg[0]_rep__0 ,
    \reg_control_reg[0]_rep__0_0 ,
    \d3_din_reg[51] );
  output p_0_in;
  output valid_w;
  output \reg_control_reg[1]_rep__0 ;
  output [9:0]addr;
  output frame_done_reg;
  output s_axi_awaddr_2_sp_1;
  output [0:0]SR;
  output [47:0]din;
  input s_axi_aclk;
  input push_pulse;
  input \C2_rel_out_reg[36] ;
  input \C2_rel_out_reg[36]_0 ;
  input [51:0]D;
  input [51:0]\d1_din_reg[51] ;
  input s_axi_aresetn;
  input [1:0]Q;
  input \c2s_acc_reg[48] ;
  input \c2s_acc_reg[48]_0 ;
  input [9:0]mem_reg_1;
  input [0:0]s_axi_wdata;
  input frame_done_latched;
  input [3:0]s_axi_awaddr;
  input \reg_control_reg[0]_rep__0 ;
  input \reg_control_reg[0]_rep__0_0 ;
  input [51:0]\d3_din_reg[51] ;

  wire \C2_rel_out_reg[36] ;
  wire \C2_rel_out_reg[36]_0 ;
  wire [51:0]D;
  wire [1:0]Q;
  wire [0:0]SR;
  wire [9:0]addr;
  wire [51:37]c1_din0;
  wire [36:0]c1_rel_w;
  wire [51:37]c2_din0;
  wire [36:0]c2_rel_w;
  wire \c2s_acc_reg[48] ;
  wire \c2s_acc_reg[48]_0 ;
  wire [51:0]\d1_din_reg[51] ;
  wire [51:0]\d3_din_reg[51] ;
  wire [9:0]dec_idx_w;
  wire dec_valid_w;
  wire [47:0]din;
  wire frame_done_latched;
  wire frame_done_reg;
  wire [31:0]m_prime_w;
  wire [9:0]mem_reg_1;
  wire p_0_in;
  wire push_pulse;
  wire \reg_control_reg[0]_rep__0 ;
  wire \reg_control_reg[0]_rep__0_0 ;
  wire \reg_control_reg[1]_rep__0 ;
  wire rel_valid_w;
  wire s_axi_aclk;
  wire s_axi_aresetn;
  wire [3:0]s_axi_awaddr;
  wire s_axi_awaddr_2_sn_1;
  wire [0:0]s_axi_wdata;
  wire u_decryptor_n_1;
  wire u_decryptor_n_100;
  wire u_decryptor_n_101;
  wire u_decryptor_n_102;
  wire u_decryptor_n_103;
  wire u_decryptor_n_104;
  wire u_decryptor_n_105;
  wire u_decryptor_n_106;
  wire u_decryptor_n_107;
  wire u_decryptor_n_108;
  wire u_decryptor_n_109;
  wire u_decryptor_n_110;
  wire u_decryptor_n_111;
  wire u_decryptor_n_112;
  wire u_decryptor_n_113;
  wire u_decryptor_n_114;
  wire u_decryptor_n_115;
  wire u_decryptor_n_116;
  wire u_decryptor_n_117;
  wire u_decryptor_n_118;
  wire u_decryptor_n_119;
  wire u_decryptor_n_120;
  wire u_decryptor_n_121;
  wire u_decryptor_n_122;
  wire u_decryptor_n_123;
  wire u_decryptor_n_124;
  wire u_decryptor_n_125;
  wire u_decryptor_n_126;
  wire u_decryptor_n_127;
  wire u_decryptor_n_128;
  wire u_decryptor_n_129;
  wire u_decryptor_n_2;
  wire u_decryptor_n_3;
  wire u_decryptor_n_37;
  wire u_decryptor_n_38;
  wire u_decryptor_n_39;
  wire u_decryptor_n_4;
  wire u_decryptor_n_40;
  wire u_decryptor_n_41;
  wire u_decryptor_n_42;
  wire u_decryptor_n_43;
  wire u_decryptor_n_44;
  wire u_decryptor_n_45;
  wire u_decryptor_n_46;
  wire u_decryptor_n_47;
  wire u_decryptor_n_48;
  wire u_decryptor_n_49;
  wire u_decryptor_n_50;
  wire u_decryptor_n_51;
  wire u_decryptor_n_52;
  wire u_decryptor_n_53;
  wire u_decryptor_n_54;
  wire u_decryptor_n_55;
  wire u_decryptor_n_56;
  wire u_decryptor_n_57;
  wire u_decryptor_n_58;
  wire u_decryptor_n_59;
  wire u_decryptor_n_60;
  wire u_decryptor_n_61;
  wire u_decryptor_n_62;
  wire u_decryptor_n_63;
  wire u_decryptor_n_64;
  wire u_decryptor_n_65;
  wire u_decryptor_n_66;
  wire u_decryptor_n_67;
  wire u_decryptor_n_68;
  wire u_decryptor_n_69;
  wire u_decryptor_n_70;
  wire u_decryptor_n_71;
  wire u_decryptor_n_72;
  wire u_decryptor_n_73;
  wire u_decryptor_n_74;
  wire u_decryptor_n_75;
  wire u_decryptor_n_76;
  wire u_decryptor_n_77;
  wire u_decryptor_n_78;
  wire u_decryptor_n_79;
  wire u_decryptor_n_80;
  wire u_decryptor_n_81;
  wire u_decryptor_n_82;
  wire u_decryptor_n_83;
  wire u_decryptor_n_84;
  wire u_decryptor_n_85;
  wire u_decryptor_n_86;
  wire u_decryptor_n_87;
  wire u_decryptor_n_88;
  wire u_decryptor_n_89;
  wire u_decryptor_n_90;
  wire u_decryptor_n_91;
  wire u_decryptor_n_92;
  wire u_decryptor_n_93;
  wire u_decryptor_n_94;
  wire u_decryptor_n_95;
  wire u_decryptor_n_96;
  wire u_decryptor_n_97;
  wire u_decryptor_n_98;
  wire u_decryptor_n_99;
  wire valid_w;

  assign s_axi_awaddr_2_sp_1 = s_axi_awaddr_2_sn_1;
  design_1_ckks_dec_axi_ip_0_0_ckks_decoder u_decoder
       (.DI({u_decryptor_n_86,u_decryptor_n_87,u_decryptor_n_88,u_decryptor_n_89}),
        .Q({m_prime_w[31:16],m_prime_w[14:0]}),
        .S({u_decryptor_n_82,u_decryptor_n_83,u_decryptor_n_84,u_decryptor_n_85}),
        .SR(p_0_in),
        .X_dec_out1_carry__1_0({u_decryptor_n_90,u_decryptor_n_91,u_decryptor_n_92,u_decryptor_n_93}),
        .X_dec_out1_carry__1_1({u_decryptor_n_94,u_decryptor_n_95,u_decryptor_n_96,u_decryptor_n_97}),
        .X_dec_out1_carry__2_0({u_decryptor_n_74,u_decryptor_n_75,u_decryptor_n_76,u_decryptor_n_77}),
        .X_dec_out1_carry__2_1({u_decryptor_n_78,u_decryptor_n_79,u_decryptor_n_80,u_decryptor_n_81}),
        .X_dec_out1_carry__3_0({u_decryptor_n_70,u_decryptor_n_71,u_decryptor_n_72,u_decryptor_n_73}),
        .X_dec_out1_carry__3_1({u_decryptor_n_66,u_decryptor_n_67,u_decryptor_n_68,u_decryptor_n_69}),
        .X_dec_out1_carry__4_0({u_decryptor_n_57,u_decryptor_n_58,u_decryptor_n_59,u_decryptor_n_60}),
        .X_dec_out1_carry__4_1({u_decryptor_n_53,u_decryptor_n_54,u_decryptor_n_55,u_decryptor_n_56}),
        .X_dec_out1_carry__5_0({u_decryptor_n_121,u_decryptor_n_122,u_decryptor_n_123,u_decryptor_n_124}),
        .X_dec_out1_carry__5_1({u_decryptor_n_117,u_decryptor_n_118,u_decryptor_n_119,u_decryptor_n_120}),
        .\X_dec_out1_inferred__0/i__carry__0_0 ({u_decryptor_n_102,u_decryptor_n_103,u_decryptor_n_104,m_prime_w[15]}),
        .\X_dec_out1_inferred__0/i__carry__0_1 ({u_decryptor_n_98,u_decryptor_n_99,u_decryptor_n_100,u_decryptor_n_101}),
        .\X_dec_out1_inferred__0/i__carry__1_0 ({u_decryptor_n_105,u_decryptor_n_106,u_decryptor_n_107,u_decryptor_n_108}),
        .\X_dec_out1_inferred__0/i__carry__1_1 ({u_decryptor_n_109,u_decryptor_n_110,u_decryptor_n_111,u_decryptor_n_112}),
        .\X_dec_out1_inferred__0/i__carry__2_0 ({u_decryptor_n_49,u_decryptor_n_50,u_decryptor_n_51,u_decryptor_n_52}),
        .\X_dec_out1_inferred__0/i__carry__2_1 ({u_decryptor_n_113,u_decryptor_n_114,u_decryptor_n_115,u_decryptor_n_116}),
        .\X_dec_out1_inferred__0/i__carry__3_0 ({u_decryptor_n_41,u_decryptor_n_42,u_decryptor_n_43,u_decryptor_n_44}),
        .\X_dec_out1_inferred__0/i__carry__3_1 ({u_decryptor_n_45,u_decryptor_n_46,u_decryptor_n_47,u_decryptor_n_48}),
        .\X_dec_out1_inferred__0/i__carry__4_0 ({u_decryptor_n_1,u_decryptor_n_2,u_decryptor_n_3,u_decryptor_n_4}),
        .\X_dec_out1_inferred__0/i__carry__4_1 ({u_decryptor_n_37,u_decryptor_n_38,u_decryptor_n_39,u_decryptor_n_40}),
        .\X_dec_out1_inferred__0/i__carry__5_0 ({u_decryptor_n_61,u_decryptor_n_62,u_decryptor_n_63,u_decryptor_n_64}),
        .\X_dec_out1_inferred__0/i__carry__5_1 ({u_decryptor_n_126,u_decryptor_n_127,u_decryptor_n_128,u_decryptor_n_129}),
        .\X_dec_out_reg[0]_0 (u_decryptor_n_125),
        .\X_dec_out_reg[0]_1 (u_decryptor_n_65),
        .addr(addr),
        .\coeff_idx_out_reg[9]_0 (dec_idx_w),
        .dec_valid_w(dec_valid_w),
        .din(din),
        .mem_reg_1(mem_reg_1),
        .\reg_control_reg[0]_rep__0 (\reg_control_reg[0]_rep__0 ),
        .\reg_control_reg[0]_rep__0_0 (\reg_control_reg[0]_rep__0_0 ),
        .s_axi_aclk(s_axi_aclk),
        .s_axi_aresetn(s_axi_aresetn),
        .s_axi_awaddr(s_axi_awaddr),
        .s_axi_awaddr_2_sp_1(s_axi_awaddr_2_sn_1),
        .s_axi_wdata(s_axi_wdata),
        .valid_out_reg_0(valid_w),
        .valid_out_reg_1(SR));
  design_1_ckks_dec_axi_ip_0_0_ckks_decryptor u_decryptor
       (.D({c2_din0,c2_rel_w}),
        .DI({u_decryptor_n_86,u_decryptor_n_87,u_decryptor_n_88,u_decryptor_n_89}),
        .\M_prime_out_reg[20]_0 ({u_decryptor_n_102,u_decryptor_n_103,u_decryptor_n_104}),
        .\M_prime_out_reg[21]_0 ({u_decryptor_n_98,u_decryptor_n_99,u_decryptor_n_100,u_decryptor_n_101}),
        .\M_prime_out_reg[28]_0 ({u_decryptor_n_90,u_decryptor_n_91,u_decryptor_n_92,u_decryptor_n_93}),
        .\M_prime_out_reg[28]_1 ({u_decryptor_n_105,u_decryptor_n_106,u_decryptor_n_107,u_decryptor_n_108}),
        .\M_prime_out_reg[29]_0 ({u_decryptor_n_94,u_decryptor_n_95,u_decryptor_n_96,u_decryptor_n_97}),
        .\M_prime_out_reg[29]_1 ({u_decryptor_n_109,u_decryptor_n_110,u_decryptor_n_111,u_decryptor_n_112}),
        .\M_prime_out_reg[31]_0 (m_prime_w),
        .\M_prime_out_reg[36]_0 ({u_decryptor_n_37,u_decryptor_n_38,u_decryptor_n_39,u_decryptor_n_40}),
        .\M_prime_out_reg[36]_1 ({u_decryptor_n_45,u_decryptor_n_46,u_decryptor_n_47,u_decryptor_n_48}),
        .\M_prime_out_reg[36]_2 ({u_decryptor_n_57,u_decryptor_n_58,u_decryptor_n_59,u_decryptor_n_60}),
        .\M_prime_out_reg[36]_3 (u_decryptor_n_65),
        .\M_prime_out_reg[36]_4 ({u_decryptor_n_66,u_decryptor_n_67,u_decryptor_n_68,u_decryptor_n_69}),
        .\M_prime_out_reg[36]_5 ({u_decryptor_n_78,u_decryptor_n_79,u_decryptor_n_80,u_decryptor_n_81}),
        .\M_prime_out_reg[36]_6 ({u_decryptor_n_113,u_decryptor_n_114,u_decryptor_n_115,u_decryptor_n_116}),
        .\M_prime_out_reg[36]_7 ({u_decryptor_n_121,u_decryptor_n_122,u_decryptor_n_123,u_decryptor_n_124}),
        .\M_prime_out_reg[36]_8 ({u_decryptor_n_126,u_decryptor_n_127,u_decryptor_n_128,u_decryptor_n_129}),
        .\M_prime_out_reg[37]_0 ({u_decryptor_n_49,u_decryptor_n_50,u_decryptor_n_51,u_decryptor_n_52}),
        .\M_prime_out_reg[44]_0 ({u_decryptor_n_70,u_decryptor_n_71,u_decryptor_n_72,u_decryptor_n_73}),
        .\M_prime_out_reg[51]_0 ({u_decryptor_n_1,u_decryptor_n_2,u_decryptor_n_3,u_decryptor_n_4}),
        .\M_prime_out_reg[51]_1 ({u_decryptor_n_53,u_decryptor_n_54,u_decryptor_n_55,u_decryptor_n_56}),
        .\M_prime_out_reg[51]_2 ({u_decryptor_n_61,u_decryptor_n_62,u_decryptor_n_63,u_decryptor_n_64}),
        .\M_prime_out_reg[51]_3 ({u_decryptor_n_117,u_decryptor_n_118,u_decryptor_n_119,u_decryptor_n_120}),
        .\M_prime_out_reg[51]_4 (u_decryptor_n_125),
        .Q(Q),
        .S({u_decryptor_n_82,u_decryptor_n_83,u_decryptor_n_84,u_decryptor_n_85}),
        .SR(p_0_in),
        .\c1_din_reg[51]_0 ({c1_din0,c1_rel_w}),
        .\c2s_acc_reg[48]_0 (\c2s_acc_reg[48] ),
        .\c2s_acc_reg[48]_1 (\c2s_acc_reg[48]_0 ),
        .\coeff_idx_out_reg[9]_0 (dec_idx_w),
        .dec_valid_w(dec_valid_w),
        .frame_done_latched(frame_done_latched),
        .frame_done_latched_reg(s_axi_awaddr_2_sn_1),
        .frame_done_reg_0(frame_done_reg),
        .\reg_control_reg[0] ({u_decryptor_n_41,u_decryptor_n_42,u_decryptor_n_43,u_decryptor_n_44}),
        .\reg_control_reg[0]_0 ({u_decryptor_n_74,u_decryptor_n_75,u_decryptor_n_76,u_decryptor_n_77}),
        .rel_valid_w(rel_valid_w),
        .s_axi_aclk(s_axi_aclk),
        .s_axi_wdata(s_axi_wdata));
  design_1_ckks_dec_axi_ip_0_0_ckks_relin_unit u_relin
       (.\C1_rel_out_reg[51]_0 ({c1_din0,c1_rel_w}),
        .\C2_rel_out_reg[36]_0 (\C2_rel_out_reg[36] ),
        .\C2_rel_out_reg[36]_1 (\C2_rel_out_reg[36]_0 ),
        .\C2_rel_out_reg[51]_0 ({c2_din0,c2_rel_w}),
        .D(D),
        .SR(p_0_in),
        .\d1_din_reg[51]_0 (\d1_din_reg[51] ),
        .\d3_din_reg[51]_0 (\d3_din_reg[51] ),
        .push_pulse(push_pulse),
        .\reg_control_reg[1]_rep__0 (\reg_control_reg[1]_rep__0 ),
        .rel_valid_w(rel_valid_w),
        .s_axi_aclk(s_axi_aclk),
        .s_axi_aresetn(s_axi_aresetn));
endmodule

(* ORIG_REF_NAME = "ckks_decoder" *) 
module design_1_ckks_dec_axi_ip_0_0_ckks_decoder
   (valid_out_reg_0,
    addr,
    valid_out_reg_1,
    s_axi_awaddr_2_sp_1,
    din,
    SR,
    dec_valid_w,
    s_axi_aclk,
    DI,
    S,
    X_dec_out1_carry__1_0,
    X_dec_out1_carry__1_1,
    X_dec_out1_carry__2_0,
    X_dec_out1_carry__2_1,
    X_dec_out1_carry__3_0,
    X_dec_out1_carry__3_1,
    X_dec_out1_carry__4_0,
    X_dec_out1_carry__4_1,
    X_dec_out1_carry__5_0,
    X_dec_out1_carry__5_1,
    \X_dec_out_reg[0]_0 ,
    \X_dec_out1_inferred__0/i__carry__0_0 ,
    \X_dec_out1_inferred__0/i__carry__0_1 ,
    \X_dec_out1_inferred__0/i__carry__1_0 ,
    \X_dec_out1_inferred__0/i__carry__1_1 ,
    \X_dec_out1_inferred__0/i__carry__2_0 ,
    \X_dec_out1_inferred__0/i__carry__2_1 ,
    \X_dec_out1_inferred__0/i__carry__3_0 ,
    \X_dec_out1_inferred__0/i__carry__3_1 ,
    \X_dec_out1_inferred__0/i__carry__4_0 ,
    \X_dec_out1_inferred__0/i__carry__4_1 ,
    \X_dec_out1_inferred__0/i__carry__5_0 ,
    \X_dec_out1_inferred__0/i__carry__5_1 ,
    \X_dec_out_reg[0]_1 ,
    mem_reg_1,
    s_axi_wdata,
    s_axi_aresetn,
    s_axi_awaddr,
    \reg_control_reg[0]_rep__0 ,
    \reg_control_reg[0]_rep__0_0 ,
    Q,
    \coeff_idx_out_reg[9]_0 );
  output valid_out_reg_0;
  output [9:0]addr;
  output [0:0]valid_out_reg_1;
  output s_axi_awaddr_2_sp_1;
  output [47:0]din;
  input [0:0]SR;
  input dec_valid_w;
  input s_axi_aclk;
  input [3:0]DI;
  input [3:0]S;
  input [3:0]X_dec_out1_carry__1_0;
  input [3:0]X_dec_out1_carry__1_1;
  input [3:0]X_dec_out1_carry__2_0;
  input [3:0]X_dec_out1_carry__2_1;
  input [3:0]X_dec_out1_carry__3_0;
  input [3:0]X_dec_out1_carry__3_1;
  input [3:0]X_dec_out1_carry__4_0;
  input [3:0]X_dec_out1_carry__4_1;
  input [3:0]X_dec_out1_carry__5_0;
  input [3:0]X_dec_out1_carry__5_1;
  input [0:0]\X_dec_out_reg[0]_0 ;
  input [3:0]\X_dec_out1_inferred__0/i__carry__0_0 ;
  input [3:0]\X_dec_out1_inferred__0/i__carry__0_1 ;
  input [3:0]\X_dec_out1_inferred__0/i__carry__1_0 ;
  input [3:0]\X_dec_out1_inferred__0/i__carry__1_1 ;
  input [3:0]\X_dec_out1_inferred__0/i__carry__2_0 ;
  input [3:0]\X_dec_out1_inferred__0/i__carry__2_1 ;
  input [3:0]\X_dec_out1_inferred__0/i__carry__3_0 ;
  input [3:0]\X_dec_out1_inferred__0/i__carry__3_1 ;
  input [3:0]\X_dec_out1_inferred__0/i__carry__4_0 ;
  input [3:0]\X_dec_out1_inferred__0/i__carry__4_1 ;
  input [3:0]\X_dec_out1_inferred__0/i__carry__5_0 ;
  input [3:0]\X_dec_out1_inferred__0/i__carry__5_1 ;
  input [0:0]\X_dec_out_reg[0]_1 ;
  input [9:0]mem_reg_1;
  input [0:0]s_axi_wdata;
  input s_axi_aresetn;
  input [3:0]s_axi_awaddr;
  input \reg_control_reg[0]_rep__0 ;
  input \reg_control_reg[0]_rep__0_0 ;
  input [30:0]Q;
  input [9:0]\coeff_idx_out_reg[9]_0 ;

  wire [3:0]DI;
  wire [30:0]Q;
  wire [3:0]S;
  wire [0:0]SR;
  wire X_dec_out1;
  wire X_dec_out10_in;
  wire X_dec_out1_carry__0_n_0;
  wire X_dec_out1_carry__0_n_1;
  wire X_dec_out1_carry__0_n_2;
  wire X_dec_out1_carry__0_n_3;
  wire [3:0]X_dec_out1_carry__1_0;
  wire [3:0]X_dec_out1_carry__1_1;
  wire X_dec_out1_carry__1_n_0;
  wire X_dec_out1_carry__1_n_1;
  wire X_dec_out1_carry__1_n_2;
  wire X_dec_out1_carry__1_n_3;
  wire [3:0]X_dec_out1_carry__2_0;
  wire [3:0]X_dec_out1_carry__2_1;
  wire X_dec_out1_carry__2_n_0;
  wire X_dec_out1_carry__2_n_1;
  wire X_dec_out1_carry__2_n_2;
  wire X_dec_out1_carry__2_n_3;
  wire [3:0]X_dec_out1_carry__3_0;
  wire [3:0]X_dec_out1_carry__3_1;
  wire X_dec_out1_carry__3_n_0;
  wire X_dec_out1_carry__3_n_1;
  wire X_dec_out1_carry__3_n_2;
  wire X_dec_out1_carry__3_n_3;
  wire [3:0]X_dec_out1_carry__4_0;
  wire [3:0]X_dec_out1_carry__4_1;
  wire X_dec_out1_carry__4_n_0;
  wire X_dec_out1_carry__4_n_1;
  wire X_dec_out1_carry__4_n_2;
  wire X_dec_out1_carry__4_n_3;
  wire [3:0]X_dec_out1_carry__5_0;
  wire [3:0]X_dec_out1_carry__5_1;
  wire X_dec_out1_carry_n_0;
  wire X_dec_out1_carry_n_1;
  wire X_dec_out1_carry_n_2;
  wire X_dec_out1_carry_n_3;
  wire [3:0]\X_dec_out1_inferred__0/i__carry__0_0 ;
  wire [3:0]\X_dec_out1_inferred__0/i__carry__0_1 ;
  wire \X_dec_out1_inferred__0/i__carry__0_n_0 ;
  wire \X_dec_out1_inferred__0/i__carry__0_n_1 ;
  wire \X_dec_out1_inferred__0/i__carry__0_n_2 ;
  wire \X_dec_out1_inferred__0/i__carry__0_n_3 ;
  wire [3:0]\X_dec_out1_inferred__0/i__carry__1_0 ;
  wire [3:0]\X_dec_out1_inferred__0/i__carry__1_1 ;
  wire \X_dec_out1_inferred__0/i__carry__1_n_0 ;
  wire \X_dec_out1_inferred__0/i__carry__1_n_1 ;
  wire \X_dec_out1_inferred__0/i__carry__1_n_2 ;
  wire \X_dec_out1_inferred__0/i__carry__1_n_3 ;
  wire [3:0]\X_dec_out1_inferred__0/i__carry__2_0 ;
  wire [3:0]\X_dec_out1_inferred__0/i__carry__2_1 ;
  wire \X_dec_out1_inferred__0/i__carry__2_n_0 ;
  wire \X_dec_out1_inferred__0/i__carry__2_n_1 ;
  wire \X_dec_out1_inferred__0/i__carry__2_n_2 ;
  wire \X_dec_out1_inferred__0/i__carry__2_n_3 ;
  wire [3:0]\X_dec_out1_inferred__0/i__carry__3_0 ;
  wire [3:0]\X_dec_out1_inferred__0/i__carry__3_1 ;
  wire \X_dec_out1_inferred__0/i__carry__3_n_0 ;
  wire \X_dec_out1_inferred__0/i__carry__3_n_1 ;
  wire \X_dec_out1_inferred__0/i__carry__3_n_2 ;
  wire \X_dec_out1_inferred__0/i__carry__3_n_3 ;
  wire [3:0]\X_dec_out1_inferred__0/i__carry__4_0 ;
  wire [3:0]\X_dec_out1_inferred__0/i__carry__4_1 ;
  wire \X_dec_out1_inferred__0/i__carry__4_n_0 ;
  wire \X_dec_out1_inferred__0/i__carry__4_n_1 ;
  wire \X_dec_out1_inferred__0/i__carry__4_n_2 ;
  wire \X_dec_out1_inferred__0/i__carry__4_n_3 ;
  wire [3:0]\X_dec_out1_inferred__0/i__carry__5_0 ;
  wire [3:0]\X_dec_out1_inferred__0/i__carry__5_1 ;
  wire \X_dec_out1_inferred__0/i__carry_n_0 ;
  wire \X_dec_out1_inferred__0/i__carry_n_1 ;
  wire \X_dec_out1_inferred__0/i__carry_n_2 ;
  wire \X_dec_out1_inferred__0/i__carry_n_3 ;
  wire \X_dec_out[0]_i_1_n_0 ;
  wire \X_dec_out[10]_i_1_n_0 ;
  wire \X_dec_out[11]_i_1_n_0 ;
  wire \X_dec_out[12]_i_1_n_0 ;
  wire \X_dec_out[13]_i_1_n_0 ;
  wire \X_dec_out[14]_i_1_n_0 ;
  wire \X_dec_out[15]_i_1_n_0 ;
  wire \X_dec_out[1]_i_1_n_0 ;
  wire \X_dec_out[2]_i_1_n_0 ;
  wire \X_dec_out[3]_i_1_n_0 ;
  wire \X_dec_out[4]_i_1_n_0 ;
  wire \X_dec_out[5]_i_1_n_0 ;
  wire \X_dec_out[6]_i_1_n_0 ;
  wire \X_dec_out[7]_i_1_n_0 ;
  wire \X_dec_out[8]_i_1_n_0 ;
  wire \X_dec_out[9]_i_1_n_0 ;
  wire [0:0]\X_dec_out_reg[0]_0 ;
  wire [0:0]\X_dec_out_reg[0]_1 ;
  wire [9:0]addr;
  wire [9:0]\coeff_idx_out_reg[9]_0 ;
  wire [9:0]coeff_idx_w;
  wire dec_valid_w;
  wire [47:0]din;
  wire [9:0]mem_reg_1;
  wire \reg_control_reg[0]_rep__0 ;
  wire \reg_control_reg[0]_rep__0_0 ;
  wire s_axi_aclk;
  wire s_axi_aresetn;
  wire [3:0]s_axi_awaddr;
  wire s_axi_awaddr_2_sn_1;
  wire [0:0]s_axi_wdata;
  wire valid_out_reg_0;
  wire [0:0]valid_out_reg_1;
  wire [3:0]NLW_X_dec_out1_carry_O_UNCONNECTED;
  wire [3:0]NLW_X_dec_out1_carry__0_O_UNCONNECTED;
  wire [3:0]NLW_X_dec_out1_carry__1_O_UNCONNECTED;
  wire [3:0]NLW_X_dec_out1_carry__2_O_UNCONNECTED;
  wire [3:0]NLW_X_dec_out1_carry__3_O_UNCONNECTED;
  wire [3:0]NLW_X_dec_out1_carry__4_O_UNCONNECTED;
  wire [3:1]NLW_X_dec_out1_carry__5_CO_UNCONNECTED;
  wire [3:0]NLW_X_dec_out1_carry__5_O_UNCONNECTED;
  wire [3:0]\NLW_X_dec_out1_inferred__0/i__carry_O_UNCONNECTED ;
  wire [3:0]\NLW_X_dec_out1_inferred__0/i__carry__0_O_UNCONNECTED ;
  wire [3:0]\NLW_X_dec_out1_inferred__0/i__carry__1_O_UNCONNECTED ;
  wire [3:0]\NLW_X_dec_out1_inferred__0/i__carry__2_O_UNCONNECTED ;
  wire [3:0]\NLW_X_dec_out1_inferred__0/i__carry__3_O_UNCONNECTED ;
  wire [3:0]\NLW_X_dec_out1_inferred__0/i__carry__4_O_UNCONNECTED ;
  wire [3:1]\NLW_X_dec_out1_inferred__0/i__carry__5_CO_UNCONNECTED ;
  wire [3:0]\NLW_X_dec_out1_inferred__0/i__carry__5_O_UNCONNECTED ;

  assign s_axi_awaddr_2_sp_1 = s_axi_awaddr_2_sn_1;
  FDRE \M_signed_out_reg[0] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(Q[0]),
        .Q(din[0]),
        .R(SR));
  FDRE \M_signed_out_reg[10] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(Q[10]),
        .Q(din[10]),
        .R(SR));
  FDRE \M_signed_out_reg[11] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(Q[11]),
        .Q(din[11]),
        .R(SR));
  FDRE \M_signed_out_reg[12] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(Q[12]),
        .Q(din[12]),
        .R(SR));
  FDRE \M_signed_out_reg[13] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(Q[13]),
        .Q(din[13]),
        .R(SR));
  FDRE \M_signed_out_reg[14] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(Q[14]),
        .Q(din[14]),
        .R(SR));
  FDRE \M_signed_out_reg[15] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(\X_dec_out1_inferred__0/i__carry__0_0 [0]),
        .Q(din[15]),
        .R(SR));
  FDRE \M_signed_out_reg[16] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(Q[15]),
        .Q(din[16]),
        .R(SR));
  FDRE \M_signed_out_reg[17] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(Q[16]),
        .Q(din[17]),
        .R(SR));
  FDRE \M_signed_out_reg[18] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(Q[17]),
        .Q(din[18]),
        .R(SR));
  FDRE \M_signed_out_reg[19] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(Q[18]),
        .Q(din[19]),
        .R(SR));
  FDRE \M_signed_out_reg[1] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(Q[1]),
        .Q(din[1]),
        .R(SR));
  FDRE \M_signed_out_reg[20] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(Q[19]),
        .Q(din[20]),
        .R(SR));
  FDRE \M_signed_out_reg[21] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(Q[20]),
        .Q(din[21]),
        .R(SR));
  FDRE \M_signed_out_reg[22] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(Q[21]),
        .Q(din[22]),
        .R(SR));
  FDRE \M_signed_out_reg[23] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(Q[22]),
        .Q(din[23]),
        .R(SR));
  FDRE \M_signed_out_reg[24] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(Q[23]),
        .Q(din[24]),
        .R(SR));
  FDRE \M_signed_out_reg[25] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(Q[24]),
        .Q(din[25]),
        .R(SR));
  FDRE \M_signed_out_reg[26] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(Q[25]),
        .Q(din[26]),
        .R(SR));
  FDRE \M_signed_out_reg[27] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(Q[26]),
        .Q(din[27]),
        .R(SR));
  FDRE \M_signed_out_reg[28] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(Q[27]),
        .Q(din[28]),
        .R(SR));
  FDRE \M_signed_out_reg[29] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(Q[28]),
        .Q(din[29]),
        .R(SR));
  FDRE \M_signed_out_reg[2] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(Q[2]),
        .Q(din[2]),
        .R(SR));
  FDRE \M_signed_out_reg[30] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(Q[29]),
        .Q(din[30]),
        .R(SR));
  FDRE \M_signed_out_reg[31] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(Q[30]),
        .Q(din[31]),
        .R(SR));
  FDRE \M_signed_out_reg[3] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(Q[3]),
        .Q(din[3]),
        .R(SR));
  FDRE \M_signed_out_reg[4] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(Q[4]),
        .Q(din[4]),
        .R(SR));
  FDRE \M_signed_out_reg[5] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(Q[5]),
        .Q(din[5]),
        .R(SR));
  FDRE \M_signed_out_reg[6] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(Q[6]),
        .Q(din[6]),
        .R(SR));
  FDRE \M_signed_out_reg[7] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(Q[7]),
        .Q(din[7]),
        .R(SR));
  FDRE \M_signed_out_reg[8] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(Q[8]),
        .Q(din[8]),
        .R(SR));
  FDRE \M_signed_out_reg[9] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(Q[9]),
        .Q(din[9]),
        .R(SR));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 X_dec_out1_carry
       (.CI(1'b0),
        .CO({X_dec_out1_carry_n_0,X_dec_out1_carry_n_1,X_dec_out1_carry_n_2,X_dec_out1_carry_n_3}),
        .CYINIT(1'b0),
        .DI(DI),
        .O(NLW_X_dec_out1_carry_O_UNCONNECTED[3:0]),
        .S(S));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 X_dec_out1_carry__0
       (.CI(X_dec_out1_carry_n_0),
        .CO({X_dec_out1_carry__0_n_0,X_dec_out1_carry__0_n_1,X_dec_out1_carry__0_n_2,X_dec_out1_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI(X_dec_out1_carry__1_0),
        .O(NLW_X_dec_out1_carry__0_O_UNCONNECTED[3:0]),
        .S(X_dec_out1_carry__1_1));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 X_dec_out1_carry__1
       (.CI(X_dec_out1_carry__0_n_0),
        .CO({X_dec_out1_carry__1_n_0,X_dec_out1_carry__1_n_1,X_dec_out1_carry__1_n_2,X_dec_out1_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI(X_dec_out1_carry__2_0),
        .O(NLW_X_dec_out1_carry__1_O_UNCONNECTED[3:0]),
        .S(X_dec_out1_carry__2_1));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 X_dec_out1_carry__2
       (.CI(X_dec_out1_carry__1_n_0),
        .CO({X_dec_out1_carry__2_n_0,X_dec_out1_carry__2_n_1,X_dec_out1_carry__2_n_2,X_dec_out1_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI(X_dec_out1_carry__3_0),
        .O(NLW_X_dec_out1_carry__2_O_UNCONNECTED[3:0]),
        .S(X_dec_out1_carry__3_1));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 X_dec_out1_carry__3
       (.CI(X_dec_out1_carry__2_n_0),
        .CO({X_dec_out1_carry__3_n_0,X_dec_out1_carry__3_n_1,X_dec_out1_carry__3_n_2,X_dec_out1_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI(X_dec_out1_carry__4_0),
        .O(NLW_X_dec_out1_carry__3_O_UNCONNECTED[3:0]),
        .S(X_dec_out1_carry__4_1));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 X_dec_out1_carry__4
       (.CI(X_dec_out1_carry__3_n_0),
        .CO({X_dec_out1_carry__4_n_0,X_dec_out1_carry__4_n_1,X_dec_out1_carry__4_n_2,X_dec_out1_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI(X_dec_out1_carry__5_0),
        .O(NLW_X_dec_out1_carry__4_O_UNCONNECTED[3:0]),
        .S(X_dec_out1_carry__5_1));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 X_dec_out1_carry__5
       (.CI(X_dec_out1_carry__4_n_0),
        .CO({NLW_X_dec_out1_carry__5_CO_UNCONNECTED[3:1],X_dec_out1}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_X_dec_out1_carry__5_O_UNCONNECTED[3:0]),
        .S({1'b0,1'b0,1'b0,\X_dec_out_reg[0]_0 }));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \X_dec_out1_inferred__0/i__carry 
       (.CI(1'b0),
        .CO({\X_dec_out1_inferred__0/i__carry_n_0 ,\X_dec_out1_inferred__0/i__carry_n_1 ,\X_dec_out1_inferred__0/i__carry_n_2 ,\X_dec_out1_inferred__0/i__carry_n_3 }),
        .CYINIT(1'b0),
        .DI(\X_dec_out1_inferred__0/i__carry__0_0 ),
        .O(\NLW_X_dec_out1_inferred__0/i__carry_O_UNCONNECTED [3:0]),
        .S(\X_dec_out1_inferred__0/i__carry__0_1 ));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \X_dec_out1_inferred__0/i__carry__0 
       (.CI(\X_dec_out1_inferred__0/i__carry_n_0 ),
        .CO({\X_dec_out1_inferred__0/i__carry__0_n_0 ,\X_dec_out1_inferred__0/i__carry__0_n_1 ,\X_dec_out1_inferred__0/i__carry__0_n_2 ,\X_dec_out1_inferred__0/i__carry__0_n_3 }),
        .CYINIT(1'b0),
        .DI(\X_dec_out1_inferred__0/i__carry__1_0 ),
        .O(\NLW_X_dec_out1_inferred__0/i__carry__0_O_UNCONNECTED [3:0]),
        .S(\X_dec_out1_inferred__0/i__carry__1_1 ));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \X_dec_out1_inferred__0/i__carry__1 
       (.CI(\X_dec_out1_inferred__0/i__carry__0_n_0 ),
        .CO({\X_dec_out1_inferred__0/i__carry__1_n_0 ,\X_dec_out1_inferred__0/i__carry__1_n_1 ,\X_dec_out1_inferred__0/i__carry__1_n_2 ,\X_dec_out1_inferred__0/i__carry__1_n_3 }),
        .CYINIT(1'b0),
        .DI(\X_dec_out1_inferred__0/i__carry__2_0 ),
        .O(\NLW_X_dec_out1_inferred__0/i__carry__1_O_UNCONNECTED [3:0]),
        .S(\X_dec_out1_inferred__0/i__carry__2_1 ));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \X_dec_out1_inferred__0/i__carry__2 
       (.CI(\X_dec_out1_inferred__0/i__carry__1_n_0 ),
        .CO({\X_dec_out1_inferred__0/i__carry__2_n_0 ,\X_dec_out1_inferred__0/i__carry__2_n_1 ,\X_dec_out1_inferred__0/i__carry__2_n_2 ,\X_dec_out1_inferred__0/i__carry__2_n_3 }),
        .CYINIT(1'b0),
        .DI(\X_dec_out1_inferred__0/i__carry__3_0 ),
        .O(\NLW_X_dec_out1_inferred__0/i__carry__2_O_UNCONNECTED [3:0]),
        .S(\X_dec_out1_inferred__0/i__carry__3_1 ));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \X_dec_out1_inferred__0/i__carry__3 
       (.CI(\X_dec_out1_inferred__0/i__carry__2_n_0 ),
        .CO({\X_dec_out1_inferred__0/i__carry__3_n_0 ,\X_dec_out1_inferred__0/i__carry__3_n_1 ,\X_dec_out1_inferred__0/i__carry__3_n_2 ,\X_dec_out1_inferred__0/i__carry__3_n_3 }),
        .CYINIT(1'b0),
        .DI(\X_dec_out1_inferred__0/i__carry__4_0 ),
        .O(\NLW_X_dec_out1_inferred__0/i__carry__3_O_UNCONNECTED [3:0]),
        .S(\X_dec_out1_inferred__0/i__carry__4_1 ));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \X_dec_out1_inferred__0/i__carry__4 
       (.CI(\X_dec_out1_inferred__0/i__carry__3_n_0 ),
        .CO({\X_dec_out1_inferred__0/i__carry__4_n_0 ,\X_dec_out1_inferred__0/i__carry__4_n_1 ,\X_dec_out1_inferred__0/i__carry__4_n_2 ,\X_dec_out1_inferred__0/i__carry__4_n_3 }),
        .CYINIT(1'b0),
        .DI(\X_dec_out1_inferred__0/i__carry__5_0 ),
        .O(\NLW_X_dec_out1_inferred__0/i__carry__4_O_UNCONNECTED [3:0]),
        .S(\X_dec_out1_inferred__0/i__carry__5_1 ));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \X_dec_out1_inferred__0/i__carry__5 
       (.CI(\X_dec_out1_inferred__0/i__carry__4_n_0 ),
        .CO({\NLW_X_dec_out1_inferred__0/i__carry__5_CO_UNCONNECTED [3:1],X_dec_out10_in}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(\NLW_X_dec_out1_inferred__0/i__carry__5_O_UNCONNECTED [3:0]),
        .S({1'b0,1'b0,1'b0,\X_dec_out_reg[0]_1 }));
  LUT3 #(
    .INIT(8'hBA)) 
    \X_dec_out[0]_i_1 
       (.I0(X_dec_out10_in),
        .I1(X_dec_out1),
        .I2(Q[0]),
        .O(\X_dec_out[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \X_dec_out[10]_i_1 
       (.I0(X_dec_out10_in),
        .I1(X_dec_out1),
        .I2(Q[10]),
        .O(\X_dec_out[10]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \X_dec_out[11]_i_1 
       (.I0(X_dec_out10_in),
        .I1(X_dec_out1),
        .I2(Q[11]),
        .O(\X_dec_out[11]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \X_dec_out[12]_i_1 
       (.I0(X_dec_out10_in),
        .I1(X_dec_out1),
        .I2(Q[12]),
        .O(\X_dec_out[12]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \X_dec_out[13]_i_1 
       (.I0(X_dec_out10_in),
        .I1(X_dec_out1),
        .I2(Q[13]),
        .O(\X_dec_out[13]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \X_dec_out[14]_i_1 
       (.I0(X_dec_out10_in),
        .I1(X_dec_out1),
        .I2(Q[14]),
        .O(\X_dec_out[14]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0EFF00000E000000)) 
    \X_dec_out[15]_i_1 
       (.I0(X_dec_out1),
        .I1(\X_dec_out1_inferred__0/i__carry__0_0 [0]),
        .I2(X_dec_out10_in),
        .I3(dec_valid_w),
        .I4(s_axi_aresetn),
        .I5(din[47]),
        .O(\X_dec_out[15]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \X_dec_out[1]_i_1 
       (.I0(X_dec_out10_in),
        .I1(X_dec_out1),
        .I2(Q[1]),
        .O(\X_dec_out[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \X_dec_out[2]_i_1 
       (.I0(X_dec_out10_in),
        .I1(X_dec_out1),
        .I2(Q[2]),
        .O(\X_dec_out[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \X_dec_out[3]_i_1 
       (.I0(X_dec_out10_in),
        .I1(X_dec_out1),
        .I2(Q[3]),
        .O(\X_dec_out[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \X_dec_out[4]_i_1 
       (.I0(X_dec_out10_in),
        .I1(X_dec_out1),
        .I2(Q[4]),
        .O(\X_dec_out[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \X_dec_out[5]_i_1 
       (.I0(X_dec_out10_in),
        .I1(X_dec_out1),
        .I2(Q[5]),
        .O(\X_dec_out[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \X_dec_out[6]_i_1 
       (.I0(X_dec_out10_in),
        .I1(X_dec_out1),
        .I2(Q[6]),
        .O(\X_dec_out[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \X_dec_out[7]_i_1 
       (.I0(X_dec_out10_in),
        .I1(X_dec_out1),
        .I2(Q[7]),
        .O(\X_dec_out[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \X_dec_out[8]_i_1 
       (.I0(X_dec_out10_in),
        .I1(X_dec_out1),
        .I2(Q[8]),
        .O(\X_dec_out[8]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \X_dec_out[9]_i_1 
       (.I0(X_dec_out10_in),
        .I1(X_dec_out1),
        .I2(Q[9]),
        .O(\X_dec_out[9]_i_1_n_0 ));
  FDRE \X_dec_out_reg[0] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(\X_dec_out[0]_i_1_n_0 ),
        .Q(din[32]),
        .R(SR));
  FDRE \X_dec_out_reg[10] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(\X_dec_out[10]_i_1_n_0 ),
        .Q(din[42]),
        .R(SR));
  FDRE \X_dec_out_reg[11] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(\X_dec_out[11]_i_1_n_0 ),
        .Q(din[43]),
        .R(SR));
  FDRE \X_dec_out_reg[12] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(\X_dec_out[12]_i_1_n_0 ),
        .Q(din[44]),
        .R(SR));
  FDRE \X_dec_out_reg[13] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(\X_dec_out[13]_i_1_n_0 ),
        .Q(din[45]),
        .R(SR));
  FDRE \X_dec_out_reg[14] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(\X_dec_out[14]_i_1_n_0 ),
        .Q(din[46]),
        .R(SR));
  FDRE \X_dec_out_reg[15] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\X_dec_out[15]_i_1_n_0 ),
        .Q(din[47]),
        .R(1'b0));
  FDRE \X_dec_out_reg[1] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(\X_dec_out[1]_i_1_n_0 ),
        .Q(din[33]),
        .R(SR));
  FDRE \X_dec_out_reg[2] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(\X_dec_out[2]_i_1_n_0 ),
        .Q(din[34]),
        .R(SR));
  FDRE \X_dec_out_reg[3] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(\X_dec_out[3]_i_1_n_0 ),
        .Q(din[35]),
        .R(SR));
  FDRE \X_dec_out_reg[4] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(\X_dec_out[4]_i_1_n_0 ),
        .Q(din[36]),
        .R(SR));
  FDRE \X_dec_out_reg[5] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(\X_dec_out[5]_i_1_n_0 ),
        .Q(din[37]),
        .R(SR));
  FDRE \X_dec_out_reg[6] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(\X_dec_out[6]_i_1_n_0 ),
        .Q(din[38]),
        .R(SR));
  FDRE \X_dec_out_reg[7] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(\X_dec_out[7]_i_1_n_0 ),
        .Q(din[39]),
        .R(SR));
  FDRE \X_dec_out_reg[8] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(\X_dec_out[8]_i_1_n_0 ),
        .Q(din[40]),
        .R(SR));
  FDRE \X_dec_out_reg[9] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(\X_dec_out[9]_i_1_n_0 ),
        .Q(din[41]),
        .R(SR));
  FDRE \coeff_idx_out_reg[0] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(\coeff_idx_out_reg[9]_0 [0]),
        .Q(coeff_idx_w[0]),
        .R(SR));
  FDRE \coeff_idx_out_reg[1] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(\coeff_idx_out_reg[9]_0 [1]),
        .Q(coeff_idx_w[1]),
        .R(SR));
  FDRE \coeff_idx_out_reg[2] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(\coeff_idx_out_reg[9]_0 [2]),
        .Q(coeff_idx_w[2]),
        .R(SR));
  FDRE \coeff_idx_out_reg[3] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(\coeff_idx_out_reg[9]_0 [3]),
        .Q(coeff_idx_w[3]),
        .R(SR));
  FDRE \coeff_idx_out_reg[4] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(\coeff_idx_out_reg[9]_0 [4]),
        .Q(coeff_idx_w[4]),
        .R(SR));
  FDRE \coeff_idx_out_reg[5] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(\coeff_idx_out_reg[9]_0 [5]),
        .Q(coeff_idx_w[5]),
        .R(SR));
  FDRE \coeff_idx_out_reg[6] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(\coeff_idx_out_reg[9]_0 [6]),
        .Q(coeff_idx_w[6]),
        .R(SR));
  FDRE \coeff_idx_out_reg[7] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(\coeff_idx_out_reg[9]_0 [7]),
        .Q(coeff_idx_w[7]),
        .R(SR));
  FDRE \coeff_idx_out_reg[8] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(\coeff_idx_out_reg[9]_0 [8]),
        .Q(coeff_idx_w[8]),
        .R(SR));
  FDRE \coeff_idx_out_reg[9] 
       (.C(s_axi_aclk),
        .CE(dec_valid_w),
        .D(\coeff_idx_out_reg[9]_0 [9]),
        .Q(coeff_idx_w[9]),
        .R(SR));
  LUT4 #(
    .INIT(16'h40FF)) 
    \dec_cnt[10]_i_1 
       (.I0(valid_out_reg_0),
        .I1(s_axi_wdata),
        .I2(s_axi_awaddr_2_sn_1),
        .I3(s_axi_aresetn),
        .O(valid_out_reg_1));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_0_i_1
       (.I0(coeff_idx_w[9]),
        .I1(valid_out_reg_0),
        .I2(mem_reg_1[9]),
        .O(addr[9]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_0_i_10
       (.I0(coeff_idx_w[0]),
        .I1(valid_out_reg_0),
        .I2(mem_reg_1[0]),
        .O(addr[0]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_0_i_2
       (.I0(coeff_idx_w[8]),
        .I1(valid_out_reg_0),
        .I2(mem_reg_1[8]),
        .O(addr[8]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_0_i_3
       (.I0(coeff_idx_w[7]),
        .I1(valid_out_reg_0),
        .I2(mem_reg_1[7]),
        .O(addr[7]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_0_i_4
       (.I0(coeff_idx_w[6]),
        .I1(valid_out_reg_0),
        .I2(mem_reg_1[6]),
        .O(addr[6]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_0_i_5
       (.I0(coeff_idx_w[5]),
        .I1(valid_out_reg_0),
        .I2(mem_reg_1[5]),
        .O(addr[5]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_0_i_6
       (.I0(coeff_idx_w[4]),
        .I1(valid_out_reg_0),
        .I2(mem_reg_1[4]),
        .O(addr[4]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_0_i_7
       (.I0(coeff_idx_w[3]),
        .I1(valid_out_reg_0),
        .I2(mem_reg_1[3]),
        .O(addr[3]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_0_i_8
       (.I0(coeff_idx_w[2]),
        .I1(valid_out_reg_0),
        .I2(mem_reg_1[2]),
        .O(addr[2]));
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_0_i_9
       (.I0(coeff_idx_w[1]),
        .I1(valid_out_reg_0),
        .I2(mem_reg_1[1]),
        .O(addr[1]));
  LUT6 #(
    .INIT(64'h0000000000001000)) 
    \reg_control[31]_i_1 
       (.I0(s_axi_awaddr[0]),
        .I1(s_axi_awaddr[1]),
        .I2(\reg_control_reg[0]_rep__0 ),
        .I3(\reg_control_reg[0]_rep__0_0 ),
        .I4(s_axi_awaddr[2]),
        .I5(s_axi_awaddr[3]),
        .O(s_axi_awaddr_2_sn_1));
  FDRE valid_out_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(dec_valid_w),
        .Q(valid_out_reg_0),
        .R(SR));
endmodule

(* ORIG_REF_NAME = "ckks_decryptor" *) 
module design_1_ckks_dec_axi_ip_0_0_ckks_decryptor
   (dec_valid_w,
    \M_prime_out_reg[51]_0 ,
    \M_prime_out_reg[31]_0 ,
    \M_prime_out_reg[36]_0 ,
    \reg_control_reg[0] ,
    \M_prime_out_reg[36]_1 ,
    \M_prime_out_reg[37]_0 ,
    \M_prime_out_reg[51]_1 ,
    \M_prime_out_reg[36]_2 ,
    \M_prime_out_reg[51]_2 ,
    \M_prime_out_reg[36]_3 ,
    \M_prime_out_reg[36]_4 ,
    \M_prime_out_reg[44]_0 ,
    \reg_control_reg[0]_0 ,
    \M_prime_out_reg[36]_5 ,
    S,
    DI,
    \M_prime_out_reg[28]_0 ,
    \M_prime_out_reg[29]_0 ,
    \M_prime_out_reg[21]_0 ,
    \M_prime_out_reg[20]_0 ,
    \M_prime_out_reg[28]_1 ,
    \M_prime_out_reg[29]_1 ,
    \M_prime_out_reg[36]_6 ,
    \M_prime_out_reg[51]_3 ,
    \M_prime_out_reg[36]_7 ,
    \M_prime_out_reg[51]_4 ,
    \M_prime_out_reg[36]_8 ,
    frame_done_reg_0,
    \coeff_idx_out_reg[9]_0 ,
    SR,
    s_axi_aclk,
    rel_valid_w,
    Q,
    \c2s_acc_reg[48]_0 ,
    \c2s_acc_reg[48]_1 ,
    frame_done_latched_reg,
    s_axi_wdata,
    frame_done_latched,
    D,
    \c1_din_reg[51]_0 );
  output dec_valid_w;
  output [3:0]\M_prime_out_reg[51]_0 ;
  output [31:0]\M_prime_out_reg[31]_0 ;
  output [3:0]\M_prime_out_reg[36]_0 ;
  output [3:0]\reg_control_reg[0] ;
  output [3:0]\M_prime_out_reg[36]_1 ;
  output [3:0]\M_prime_out_reg[37]_0 ;
  output [3:0]\M_prime_out_reg[51]_1 ;
  output [3:0]\M_prime_out_reg[36]_2 ;
  output [3:0]\M_prime_out_reg[51]_2 ;
  output [0:0]\M_prime_out_reg[36]_3 ;
  output [3:0]\M_prime_out_reg[36]_4 ;
  output [3:0]\M_prime_out_reg[44]_0 ;
  output [3:0]\reg_control_reg[0]_0 ;
  output [3:0]\M_prime_out_reg[36]_5 ;
  output [3:0]S;
  output [3:0]DI;
  output [3:0]\M_prime_out_reg[28]_0 ;
  output [3:0]\M_prime_out_reg[29]_0 ;
  output [3:0]\M_prime_out_reg[21]_0 ;
  output [2:0]\M_prime_out_reg[20]_0 ;
  output [3:0]\M_prime_out_reg[28]_1 ;
  output [3:0]\M_prime_out_reg[29]_1 ;
  output [3:0]\M_prime_out_reg[36]_6 ;
  output [3:0]\M_prime_out_reg[51]_3 ;
  output [3:0]\M_prime_out_reg[36]_7 ;
  output [0:0]\M_prime_out_reg[51]_4 ;
  output [3:0]\M_prime_out_reg[36]_8 ;
  output frame_done_reg_0;
  output [9:0]\coeff_idx_out_reg[9]_0 ;
  input [0:0]SR;
  input s_axi_aclk;
  input rel_valid_w;
  input [1:0]Q;
  input \c2s_acc_reg[48]_0 ;
  input \c2s_acc_reg[48]_1 ;
  input frame_done_latched_reg;
  input [0:0]s_axi_wdata;
  input frame_done_latched;
  input [51:0]D;
  input [51:0]\c1_din_reg[51]_0 ;

  wire [51:0]D;
  wire [3:0]DI;
  wire \FSM_sequential_state[0]_i_1__0_n_0 ;
  wire \FSM_sequential_state[0]_i_2__0_n_0 ;
  wire \FSM_sequential_state[0]_i_3_n_0 ;
  wire \FSM_sequential_state[0]_i_4_n_0 ;
  wire \FSM_sequential_state[1]_i_1__0_n_0 ;
  wire [51:37]M_prime_out0;
  wire [36:0]M_prime_out1;
  wire [51:37]M_prime_out1__0;
  wire M_prime_out1_carry__0_n_0;
  wire M_prime_out1_carry__0_n_1;
  wire M_prime_out1_carry__0_n_2;
  wire M_prime_out1_carry__0_n_3;
  wire M_prime_out1_carry__10_n_0;
  wire M_prime_out1_carry__10_n_1;
  wire M_prime_out1_carry__10_n_2;
  wire M_prime_out1_carry__10_n_3;
  wire M_prime_out1_carry__11_n_1;
  wire M_prime_out1_carry__11_n_2;
  wire M_prime_out1_carry__11_n_3;
  wire M_prime_out1_carry__1_n_0;
  wire M_prime_out1_carry__1_n_1;
  wire M_prime_out1_carry__1_n_2;
  wire M_prime_out1_carry__1_n_3;
  wire M_prime_out1_carry__2_n_0;
  wire M_prime_out1_carry__2_n_1;
  wire M_prime_out1_carry__2_n_2;
  wire M_prime_out1_carry__2_n_3;
  wire M_prime_out1_carry__3_n_0;
  wire M_prime_out1_carry__3_n_1;
  wire M_prime_out1_carry__3_n_2;
  wire M_prime_out1_carry__3_n_3;
  wire M_prime_out1_carry__4_n_0;
  wire M_prime_out1_carry__4_n_1;
  wire M_prime_out1_carry__4_n_2;
  wire M_prime_out1_carry__4_n_3;
  wire M_prime_out1_carry__5_n_0;
  wire M_prime_out1_carry__5_n_1;
  wire M_prime_out1_carry__5_n_2;
  wire M_prime_out1_carry__5_n_3;
  wire M_prime_out1_carry__6_n_0;
  wire M_prime_out1_carry__6_n_1;
  wire M_prime_out1_carry__6_n_2;
  wire M_prime_out1_carry__6_n_3;
  wire M_prime_out1_carry__7_n_0;
  wire M_prime_out1_carry__7_n_1;
  wire M_prime_out1_carry__7_n_2;
  wire M_prime_out1_carry__7_n_3;
  wire M_prime_out1_carry__8_n_0;
  wire M_prime_out1_carry__8_n_1;
  wire M_prime_out1_carry__8_n_2;
  wire M_prime_out1_carry__8_n_3;
  wire M_prime_out1_carry__9_n_0;
  wire M_prime_out1_carry__9_n_1;
  wire M_prime_out1_carry__9_n_2;
  wire M_prime_out1_carry__9_n_3;
  wire M_prime_out1_carry_n_0;
  wire M_prime_out1_carry_n_1;
  wire M_prime_out1_carry_n_2;
  wire M_prime_out1_carry_n_3;
  wire \M_prime_out[51]_i_1_n_0 ;
  wire [2:0]\M_prime_out_reg[20]_0 ;
  wire [3:0]\M_prime_out_reg[21]_0 ;
  wire [3:0]\M_prime_out_reg[28]_0 ;
  wire [3:0]\M_prime_out_reg[28]_1 ;
  wire [3:0]\M_prime_out_reg[29]_0 ;
  wire [3:0]\M_prime_out_reg[29]_1 ;
  wire [31:0]\M_prime_out_reg[31]_0 ;
  wire [3:0]\M_prime_out_reg[36]_0 ;
  wire [3:0]\M_prime_out_reg[36]_1 ;
  wire [3:0]\M_prime_out_reg[36]_2 ;
  wire [0:0]\M_prime_out_reg[36]_3 ;
  wire [3:0]\M_prime_out_reg[36]_4 ;
  wire [3:0]\M_prime_out_reg[36]_5 ;
  wire [3:0]\M_prime_out_reg[36]_6 ;
  wire [3:0]\M_prime_out_reg[36]_7 ;
  wire [3:0]\M_prime_out_reg[36]_8 ;
  wire [3:0]\M_prime_out_reg[37]_0 ;
  wire [3:0]\M_prime_out_reg[44]_0 ;
  wire [3:0]\M_prime_out_reg[51]_0 ;
  wire [3:0]\M_prime_out_reg[51]_1 ;
  wire [3:0]\M_prime_out_reg[51]_2 ;
  wire [3:0]\M_prime_out_reg[51]_3 ;
  wire [0:0]\M_prime_out_reg[51]_4 ;
  wire [1:0]Q;
  wire [3:0]S;
  wire [0:0]SR;
  wire [9:0]c1_addr1_in;
  wire \c1_addr[9]_i_1_n_0 ;
  wire \c1_addr_reg_n_0_[0] ;
  wire \c1_addr_reg_n_0_[1] ;
  wire \c1_addr_reg_n_0_[2] ;
  wire \c1_addr_reg_n_0_[3] ;
  wire \c1_addr_reg_n_0_[4] ;
  wire \c1_addr_reg_n_0_[5] ;
  wire \c1_addr_reg_n_0_[6] ;
  wire \c1_addr_reg_n_0_[7] ;
  wire \c1_addr_reg_n_0_[8] ;
  wire \c1_addr_reg_n_0_[9] ;
  wire [51:0]c1_din;
  wire [51:0]\c1_din_reg[51]_0 ;
  wire [50:0]c1_dout;
  wire c2_addr1_carry__0_i_1_n_0;
  wire c2_addr1_carry__0_i_2_n_0;
  wire c2_addr1_carry__0_i_3_n_0;
  wire c2_addr1_carry__0_i_4_n_0;
  wire c2_addr1_carry__0_n_0;
  wire c2_addr1_carry__0_n_1;
  wire c2_addr1_carry__0_n_2;
  wire c2_addr1_carry__0_n_3;
  wire c2_addr1_carry__1_i_1_n_0;
  wire c2_addr1_carry_i_1_n_0;
  wire c2_addr1_carry_i_2_n_0;
  wire c2_addr1_carry_i_3_n_0;
  wire c2_addr1_carry_i_4_n_0;
  wire c2_addr1_carry_n_0;
  wire c2_addr1_carry_n_1;
  wire c2_addr1_carry_n_2;
  wire c2_addr1_carry_n_3;
  wire [9:0]c2_addr1_in;
  wire \c2_addr[2]_i_2_n_0 ;
  wire \c2_addr[3]_i_2_n_0 ;
  wire \c2_addr[5]_i_2_n_0 ;
  wire \c2_addr[6]_i_2_n_0 ;
  wire \c2_addr[8]_i_2_n_0 ;
  wire \c2_addr[9]_i_1_n_0 ;
  wire \c2_addr[9]_i_3_n_0 ;
  wire \c2_addr[9]_i_4_n_0 ;
  wire \c2_addr_reg_n_0_[0] ;
  wire \c2_addr_reg_n_0_[1] ;
  wire \c2_addr_reg_n_0_[2] ;
  wire \c2_addr_reg_n_0_[3] ;
  wire \c2_addr_reg_n_0_[4] ;
  wire \c2_addr_reg_n_0_[5] ;
  wire \c2_addr_reg_n_0_[6] ;
  wire \c2_addr_reg_n_0_[7] ;
  wire \c2_addr_reg_n_0_[8] ;
  wire \c2_addr_reg_n_0_[9] ;
  wire [51:0]c2_din;
  wire [0:0]c2_dout;
  wire [51:37]c2s_acc;
  wire [51:0]c2s_acc1;
  wire [51:1]c2s_acc10_out;
  wire \c2s_acc1_inferred__0/i__carry__0_n_0 ;
  wire \c2s_acc1_inferred__0/i__carry__0_n_1 ;
  wire \c2s_acc1_inferred__0/i__carry__0_n_2 ;
  wire \c2s_acc1_inferred__0/i__carry__0_n_3 ;
  wire \c2s_acc1_inferred__0/i__carry__10_n_0 ;
  wire \c2s_acc1_inferred__0/i__carry__10_n_1 ;
  wire \c2s_acc1_inferred__0/i__carry__10_n_2 ;
  wire \c2s_acc1_inferred__0/i__carry__10_n_3 ;
  wire \c2s_acc1_inferred__0/i__carry__11_n_1 ;
  wire \c2s_acc1_inferred__0/i__carry__11_n_2 ;
  wire \c2s_acc1_inferred__0/i__carry__11_n_3 ;
  wire \c2s_acc1_inferred__0/i__carry__1_n_0 ;
  wire \c2s_acc1_inferred__0/i__carry__1_n_1 ;
  wire \c2s_acc1_inferred__0/i__carry__1_n_2 ;
  wire \c2s_acc1_inferred__0/i__carry__1_n_3 ;
  wire \c2s_acc1_inferred__0/i__carry__2_n_0 ;
  wire \c2s_acc1_inferred__0/i__carry__2_n_1 ;
  wire \c2s_acc1_inferred__0/i__carry__2_n_2 ;
  wire \c2s_acc1_inferred__0/i__carry__2_n_3 ;
  wire \c2s_acc1_inferred__0/i__carry__3_n_0 ;
  wire \c2s_acc1_inferred__0/i__carry__3_n_1 ;
  wire \c2s_acc1_inferred__0/i__carry__3_n_2 ;
  wire \c2s_acc1_inferred__0/i__carry__3_n_3 ;
  wire \c2s_acc1_inferred__0/i__carry__4_n_0 ;
  wire \c2s_acc1_inferred__0/i__carry__4_n_1 ;
  wire \c2s_acc1_inferred__0/i__carry__4_n_2 ;
  wire \c2s_acc1_inferred__0/i__carry__4_n_3 ;
  wire \c2s_acc1_inferred__0/i__carry__5_n_0 ;
  wire \c2s_acc1_inferred__0/i__carry__5_n_1 ;
  wire \c2s_acc1_inferred__0/i__carry__5_n_2 ;
  wire \c2s_acc1_inferred__0/i__carry__5_n_3 ;
  wire \c2s_acc1_inferred__0/i__carry__6_n_0 ;
  wire \c2s_acc1_inferred__0/i__carry__6_n_1 ;
  wire \c2s_acc1_inferred__0/i__carry__6_n_2 ;
  wire \c2s_acc1_inferred__0/i__carry__6_n_3 ;
  wire \c2s_acc1_inferred__0/i__carry__7_n_0 ;
  wire \c2s_acc1_inferred__0/i__carry__7_n_1 ;
  wire \c2s_acc1_inferred__0/i__carry__7_n_2 ;
  wire \c2s_acc1_inferred__0/i__carry__7_n_3 ;
  wire \c2s_acc1_inferred__0/i__carry__8_n_0 ;
  wire \c2s_acc1_inferred__0/i__carry__8_n_1 ;
  wire \c2s_acc1_inferred__0/i__carry__8_n_2 ;
  wire \c2s_acc1_inferred__0/i__carry__8_n_3 ;
  wire \c2s_acc1_inferred__0/i__carry__9_n_0 ;
  wire \c2s_acc1_inferred__0/i__carry__9_n_1 ;
  wire \c2s_acc1_inferred__0/i__carry__9_n_2 ;
  wire \c2s_acc1_inferred__0/i__carry__9_n_3 ;
  wire \c2s_acc1_inferred__0/i__carry_n_0 ;
  wire \c2s_acc1_inferred__0/i__carry_n_1 ;
  wire \c2s_acc1_inferred__0/i__carry_n_2 ;
  wire \c2s_acc1_inferred__0/i__carry_n_3 ;
  wire \c2s_acc1_inferred__1/i__carry__0_n_0 ;
  wire \c2s_acc1_inferred__1/i__carry__0_n_1 ;
  wire \c2s_acc1_inferred__1/i__carry__0_n_2 ;
  wire \c2s_acc1_inferred__1/i__carry__0_n_3 ;
  wire \c2s_acc1_inferred__1/i__carry__10_n_0 ;
  wire \c2s_acc1_inferred__1/i__carry__10_n_1 ;
  wire \c2s_acc1_inferred__1/i__carry__10_n_2 ;
  wire \c2s_acc1_inferred__1/i__carry__10_n_3 ;
  wire \c2s_acc1_inferred__1/i__carry__11_n_1 ;
  wire \c2s_acc1_inferred__1/i__carry__11_n_2 ;
  wire \c2s_acc1_inferred__1/i__carry__11_n_3 ;
  wire \c2s_acc1_inferred__1/i__carry__1_n_0 ;
  wire \c2s_acc1_inferred__1/i__carry__1_n_1 ;
  wire \c2s_acc1_inferred__1/i__carry__1_n_2 ;
  wire \c2s_acc1_inferred__1/i__carry__1_n_3 ;
  wire \c2s_acc1_inferred__1/i__carry__2_n_0 ;
  wire \c2s_acc1_inferred__1/i__carry__2_n_1 ;
  wire \c2s_acc1_inferred__1/i__carry__2_n_2 ;
  wire \c2s_acc1_inferred__1/i__carry__2_n_3 ;
  wire \c2s_acc1_inferred__1/i__carry__3_n_0 ;
  wire \c2s_acc1_inferred__1/i__carry__3_n_1 ;
  wire \c2s_acc1_inferred__1/i__carry__3_n_2 ;
  wire \c2s_acc1_inferred__1/i__carry__3_n_3 ;
  wire \c2s_acc1_inferred__1/i__carry__4_n_0 ;
  wire \c2s_acc1_inferred__1/i__carry__4_n_1 ;
  wire \c2s_acc1_inferred__1/i__carry__4_n_2 ;
  wire \c2s_acc1_inferred__1/i__carry__4_n_3 ;
  wire \c2s_acc1_inferred__1/i__carry__5_n_0 ;
  wire \c2s_acc1_inferred__1/i__carry__5_n_1 ;
  wire \c2s_acc1_inferred__1/i__carry__5_n_2 ;
  wire \c2s_acc1_inferred__1/i__carry__5_n_3 ;
  wire \c2s_acc1_inferred__1/i__carry__6_n_0 ;
  wire \c2s_acc1_inferred__1/i__carry__6_n_1 ;
  wire \c2s_acc1_inferred__1/i__carry__6_n_2 ;
  wire \c2s_acc1_inferred__1/i__carry__6_n_3 ;
  wire \c2s_acc1_inferred__1/i__carry__7_n_0 ;
  wire \c2s_acc1_inferred__1/i__carry__7_n_1 ;
  wire \c2s_acc1_inferred__1/i__carry__7_n_2 ;
  wire \c2s_acc1_inferred__1/i__carry__7_n_3 ;
  wire \c2s_acc1_inferred__1/i__carry__8_n_0 ;
  wire \c2s_acc1_inferred__1/i__carry__8_n_1 ;
  wire \c2s_acc1_inferred__1/i__carry__8_n_2 ;
  wire \c2s_acc1_inferred__1/i__carry__8_n_3 ;
  wire \c2s_acc1_inferred__1/i__carry__9_n_0 ;
  wire \c2s_acc1_inferred__1/i__carry__9_n_1 ;
  wire \c2s_acc1_inferred__1/i__carry__9_n_2 ;
  wire \c2s_acc1_inferred__1/i__carry__9_n_3 ;
  wire \c2s_acc1_inferred__1/i__carry_n_0 ;
  wire \c2s_acc1_inferred__1/i__carry_n_1 ;
  wire \c2s_acc1_inferred__1/i__carry_n_2 ;
  wire \c2s_acc1_inferred__1/i__carry_n_3 ;
  wire \c2s_acc[0]_i_1_n_0 ;
  wire \c2s_acc[10]_i_1_n_0 ;
  wire \c2s_acc[11]_i_1_n_0 ;
  wire \c2s_acc[12]_i_1_n_0 ;
  wire \c2s_acc[13]_i_1_n_0 ;
  wire \c2s_acc[14]_i_1_n_0 ;
  wire \c2s_acc[15]_i_1_n_0 ;
  wire \c2s_acc[16]_i_1_n_0 ;
  wire \c2s_acc[17]_i_1_n_0 ;
  wire \c2s_acc[18]_i_1_n_0 ;
  wire \c2s_acc[19]_i_1_n_0 ;
  wire \c2s_acc[1]_i_1_n_0 ;
  wire \c2s_acc[20]_i_1_n_0 ;
  wire \c2s_acc[21]_i_1_n_0 ;
  wire \c2s_acc[22]_i_1_n_0 ;
  wire \c2s_acc[23]_i_1_n_0 ;
  wire \c2s_acc[24]_i_1_n_0 ;
  wire \c2s_acc[25]_i_1_n_0 ;
  wire \c2s_acc[26]_i_1_n_0 ;
  wire \c2s_acc[27]_i_1_n_0 ;
  wire \c2s_acc[28]_i_1_n_0 ;
  wire \c2s_acc[29]_i_1_n_0 ;
  wire \c2s_acc[2]_i_1_n_0 ;
  wire \c2s_acc[30]_i_1_n_0 ;
  wire \c2s_acc[31]_i_1_n_0 ;
  wire \c2s_acc[32]_i_1_n_0 ;
  wire \c2s_acc[33]_i_1_n_0 ;
  wire \c2s_acc[34]_i_1_n_0 ;
  wire \c2s_acc[35]_i_1_n_0 ;
  wire \c2s_acc[36]_i_1_n_0 ;
  wire \c2s_acc[3]_i_1_n_0 ;
  wire \c2s_acc[4]_i_1_n_0 ;
  wire \c2s_acc[51]_i_1_n_0 ;
  wire \c2s_acc[51]_i_3_n_0 ;
  wire \c2s_acc[5]_i_1_n_0 ;
  wire \c2s_acc[6]_i_1_n_0 ;
  wire \c2s_acc[7]_i_1_n_0 ;
  wire \c2s_acc[8]_i_1_n_0 ;
  wire \c2s_acc[9]_i_1_n_0 ;
  wire \c2s_acc_reg[48]_0 ;
  wire \c2s_acc_reg[48]_1 ;
  wire \c2s_acc_reg_n_0_[0] ;
  wire \c2s_acc_reg_n_0_[10] ;
  wire \c2s_acc_reg_n_0_[11] ;
  wire \c2s_acc_reg_n_0_[12] ;
  wire \c2s_acc_reg_n_0_[13] ;
  wire \c2s_acc_reg_n_0_[14] ;
  wire \c2s_acc_reg_n_0_[15] ;
  wire \c2s_acc_reg_n_0_[16] ;
  wire \c2s_acc_reg_n_0_[17] ;
  wire \c2s_acc_reg_n_0_[18] ;
  wire \c2s_acc_reg_n_0_[19] ;
  wire \c2s_acc_reg_n_0_[1] ;
  wire \c2s_acc_reg_n_0_[20] ;
  wire \c2s_acc_reg_n_0_[21] ;
  wire \c2s_acc_reg_n_0_[22] ;
  wire \c2s_acc_reg_n_0_[23] ;
  wire \c2s_acc_reg_n_0_[24] ;
  wire \c2s_acc_reg_n_0_[25] ;
  wire \c2s_acc_reg_n_0_[26] ;
  wire \c2s_acc_reg_n_0_[27] ;
  wire \c2s_acc_reg_n_0_[28] ;
  wire \c2s_acc_reg_n_0_[29] ;
  wire \c2s_acc_reg_n_0_[2] ;
  wire \c2s_acc_reg_n_0_[30] ;
  wire \c2s_acc_reg_n_0_[31] ;
  wire \c2s_acc_reg_n_0_[32] ;
  wire \c2s_acc_reg_n_0_[33] ;
  wire \c2s_acc_reg_n_0_[34] ;
  wire \c2s_acc_reg_n_0_[35] ;
  wire \c2s_acc_reg_n_0_[36] ;
  wire \c2s_acc_reg_n_0_[37] ;
  wire \c2s_acc_reg_n_0_[38] ;
  wire \c2s_acc_reg_n_0_[39] ;
  wire \c2s_acc_reg_n_0_[3] ;
  wire \c2s_acc_reg_n_0_[40] ;
  wire \c2s_acc_reg_n_0_[41] ;
  wire \c2s_acc_reg_n_0_[42] ;
  wire \c2s_acc_reg_n_0_[43] ;
  wire \c2s_acc_reg_n_0_[44] ;
  wire \c2s_acc_reg_n_0_[45] ;
  wire \c2s_acc_reg_n_0_[46] ;
  wire \c2s_acc_reg_n_0_[47] ;
  wire \c2s_acc_reg_n_0_[48] ;
  wire \c2s_acc_reg_n_0_[49] ;
  wire \c2s_acc_reg_n_0_[4] ;
  wire \c2s_acc_reg_n_0_[50] ;
  wire \c2s_acc_reg_n_0_[51] ;
  wire \c2s_acc_reg_n_0_[5] ;
  wire \c2s_acc_reg_n_0_[6] ;
  wire \c2s_acc_reg_n_0_[7] ;
  wire \c2s_acc_reg_n_0_[8] ;
  wire \c2s_acc_reg_n_0_[9] ;
  wire c_we_reg_n_0;
  wire [9:0]\coeff_idx_out_reg[9]_0 ;
  wire dec_valid_w;
  wire frame_done_i_1_n_0;
  wire frame_done_latched;
  wire frame_done_latched_reg;
  wire frame_done_reg_0;
  wire frame_done_w;
  wire i__carry__0_i_1__0_n_0;
  wire i__carry__0_i_2__8_n_0;
  wire i__carry_i_1_n_0;
  wire i__carry_i_2__0_n_0;
  wire i__carry_i_3__0_n_0;
  wire i__carry_i_4_n_0;
  wire i__carry_i_5__0_n_0;
  wire i__carry_i_6__0_n_0;
  wire i__carry_i_7__0_n_0;
  wire i__carry_i_8_n_0;
  wire [9:1]in17;
  wire level_q1_w;
  wire [0:0]load_cnt;
  wire \load_cnt[0]_i_1__0_n_0 ;
  wire \load_cnt[1]_i_1__0_n_0 ;
  wire \load_cnt[2]_i_1__0_n_0 ;
  wire \load_cnt[3]_i_1__0_n_0 ;
  wire \load_cnt[4]_i_1_n_0 ;
  wire \load_cnt[5]_i_1__0_n_0 ;
  wire \load_cnt[6]_i_1__0_n_0 ;
  wire \load_cnt[7]_i_1__0_n_0 ;
  wire \load_cnt[8]_i_1__0_n_0 ;
  wire \load_cnt[9]_i_2__0_n_0 ;
  wire \load_cnt[9]_i_3__0_n_0 ;
  wire \load_cnt_reg_n_0_[0] ;
  wire \load_cnt_reg_n_0_[1] ;
  wire \load_cnt_reg_n_0_[2] ;
  wire \load_cnt_reg_n_0_[3] ;
  wire \load_cnt_reg_n_0_[4] ;
  wire \load_cnt_reg_n_0_[5] ;
  wire \load_cnt_reg_n_0_[6] ;
  wire \load_cnt_reg_n_0_[7] ;
  wire \load_cnt_reg_n_0_[8] ;
  wire \load_cnt_reg_n_0_[9] ;
  wire [51:32]m_prime_w;
  wire \n_idx[0]_i_1__0_n_0 ;
  wire \n_idx[1]_i_1__0_n_0 ;
  wire \n_idx[2]_i_1__0_n_0 ;
  wire \n_idx[3]_i_1__0_n_0 ;
  wire \n_idx[4]_i_1__0_n_0 ;
  wire \n_idx[5]_i_1_n_0 ;
  wire \n_idx[5]_i_2__0_n_0 ;
  wire \n_idx[6]_i_1_n_0 ;
  wire \n_idx[7]_i_1_n_0 ;
  wire \n_idx[8]_i_1__0_n_0 ;
  wire \n_idx[9]_i_1__0_n_0 ;
  wire \n_idx[9]_i_2__0_n_0 ;
  wire \n_idx[9]_i_3_n_0 ;
  wire \n_idx[9]_i_4__0_n_0 ;
  wire \n_idx_reg_n_0_[0] ;
  wire \n_idx_reg_n_0_[1] ;
  wire \n_idx_reg_n_0_[2] ;
  wire \n_idx_reg_n_0_[3] ;
  wire \n_idx_reg_n_0_[4] ;
  wire \n_idx_reg_n_0_[5] ;
  wire \n_idx_reg_n_0_[6] ;
  wire \n_idx_reg_n_0_[7] ;
  wire \n_idx_reg_n_0_[8] ;
  wire \n_idx_reg_n_0_[9] ;
  wire \neg_d10_inferred__0/i__carry__0_n_3 ;
  wire \neg_d10_inferred__0/i__carry_n_0 ;
  wire \neg_d10_inferred__0/i__carry_n_1 ;
  wire \neg_d10_inferred__0/i__carry_n_2 ;
  wire \neg_d10_inferred__0/i__carry_n_3 ;
  wire neg_d1_i_1__0_n_0;
  wire neg_d1_reg_n_0;
  wire neg_d2_i_1__0_n_0;
  wire neg_d2_reg_n_0;
  wire [3:0]\reg_control_reg[0] ;
  wire [3:0]\reg_control_reg[0]_0 ;
  wire rel_valid_w;
  wire s_axi_aclk;
  wire [0:0]s_axi_wdata;
  wire sgn_d1_i_1__0_n_0;
  wire sgn_d1_i_2__0_n_0;
  wire sgn_d1_reg_n_0;
  wire sgn_d2;
  wire sgn_d2_i_1__0_n_0;
  wire [1:0]state;
  wire [3:0]tap_req;
  wire \tap_req[1]_i_1__0_n_0 ;
  wire \tap_req[3]_i_1__0_n_0 ;
  wire \tap_req_reg_n_0_[0] ;
  wire \tap_req_reg_n_0_[1] ;
  wire \tap_req_reg_n_0_[2] ;
  wire \tap_req_reg_n_0_[3] ;
  wire u_c1_buf_n_100;
  wire u_c1_buf_n_101;
  wire u_c1_buf_n_102;
  wire u_c1_buf_n_103;
  wire u_c1_buf_n_104;
  wire u_c1_buf_n_105;
  wire u_c1_buf_n_106;
  wire u_c1_buf_n_4;
  wire u_c1_buf_n_5;
  wire u_c1_buf_n_59;
  wire u_c1_buf_n_6;
  wire u_c1_buf_n_60;
  wire u_c1_buf_n_61;
  wire u_c1_buf_n_62;
  wire u_c1_buf_n_63;
  wire u_c1_buf_n_64;
  wire u_c1_buf_n_65;
  wire u_c1_buf_n_66;
  wire u_c1_buf_n_67;
  wire u_c1_buf_n_68;
  wire u_c1_buf_n_69;
  wire u_c1_buf_n_7;
  wire u_c1_buf_n_70;
  wire u_c1_buf_n_71;
  wire u_c1_buf_n_72;
  wire u_c1_buf_n_73;
  wire u_c1_buf_n_74;
  wire u_c1_buf_n_75;
  wire u_c1_buf_n_76;
  wire u_c1_buf_n_77;
  wire u_c1_buf_n_78;
  wire u_c1_buf_n_79;
  wire u_c1_buf_n_80;
  wire u_c1_buf_n_81;
  wire u_c1_buf_n_82;
  wire u_c1_buf_n_83;
  wire u_c1_buf_n_84;
  wire u_c1_buf_n_85;
  wire u_c1_buf_n_86;
  wire u_c1_buf_n_87;
  wire u_c1_buf_n_88;
  wire u_c1_buf_n_89;
  wire u_c1_buf_n_90;
  wire u_c1_buf_n_91;
  wire u_c1_buf_n_92;
  wire u_c1_buf_n_93;
  wire u_c1_buf_n_94;
  wire u_c1_buf_n_95;
  wire u_c1_buf_n_96;
  wire u_c1_buf_n_97;
  wire u_c1_buf_n_98;
  wire u_c1_buf_n_99;
  wire u_c2_buf_n_10;
  wire u_c2_buf_n_100;
  wire u_c2_buf_n_101;
  wire u_c2_buf_n_102;
  wire u_c2_buf_n_103;
  wire u_c2_buf_n_104;
  wire u_c2_buf_n_105;
  wire u_c2_buf_n_106;
  wire u_c2_buf_n_107;
  wire u_c2_buf_n_108;
  wire u_c2_buf_n_11;
  wire u_c2_buf_n_12;
  wire u_c2_buf_n_13;
  wire u_c2_buf_n_14;
  wire u_c2_buf_n_15;
  wire u_c2_buf_n_16;
  wire u_c2_buf_n_17;
  wire u_c2_buf_n_18;
  wire u_c2_buf_n_19;
  wire u_c2_buf_n_20;
  wire u_c2_buf_n_21;
  wire u_c2_buf_n_22;
  wire u_c2_buf_n_23;
  wire u_c2_buf_n_24;
  wire u_c2_buf_n_25;
  wire u_c2_buf_n_26;
  wire u_c2_buf_n_27;
  wire u_c2_buf_n_28;
  wire u_c2_buf_n_29;
  wire u_c2_buf_n_30;
  wire u_c2_buf_n_31;
  wire u_c2_buf_n_32;
  wire u_c2_buf_n_33;
  wire u_c2_buf_n_34;
  wire u_c2_buf_n_35;
  wire u_c2_buf_n_36;
  wire u_c2_buf_n_37;
  wire u_c2_buf_n_38;
  wire u_c2_buf_n_39;
  wire u_c2_buf_n_40;
  wire u_c2_buf_n_41;
  wire u_c2_buf_n_42;
  wire u_c2_buf_n_43;
  wire u_c2_buf_n_44;
  wire u_c2_buf_n_45;
  wire u_c2_buf_n_46;
  wire u_c2_buf_n_47;
  wire u_c2_buf_n_48;
  wire u_c2_buf_n_49;
  wire u_c2_buf_n_5;
  wire u_c2_buf_n_50;
  wire u_c2_buf_n_51;
  wire u_c2_buf_n_52;
  wire u_c2_buf_n_53;
  wire u_c2_buf_n_54;
  wire u_c2_buf_n_55;
  wire u_c2_buf_n_56;
  wire u_c2_buf_n_57;
  wire u_c2_buf_n_58;
  wire u_c2_buf_n_59;
  wire u_c2_buf_n_6;
  wire u_c2_buf_n_60;
  wire u_c2_buf_n_61;
  wire u_c2_buf_n_62;
  wire u_c2_buf_n_63;
  wire u_c2_buf_n_64;
  wire u_c2_buf_n_65;
  wire u_c2_buf_n_66;
  wire u_c2_buf_n_67;
  wire u_c2_buf_n_68;
  wire u_c2_buf_n_69;
  wire u_c2_buf_n_7;
  wire u_c2_buf_n_70;
  wire u_c2_buf_n_71;
  wire u_c2_buf_n_72;
  wire u_c2_buf_n_73;
  wire u_c2_buf_n_74;
  wire u_c2_buf_n_75;
  wire u_c2_buf_n_76;
  wire u_c2_buf_n_77;
  wire u_c2_buf_n_78;
  wire u_c2_buf_n_79;
  wire u_c2_buf_n_8;
  wire u_c2_buf_n_80;
  wire u_c2_buf_n_81;
  wire u_c2_buf_n_82;
  wire u_c2_buf_n_83;
  wire u_c2_buf_n_84;
  wire u_c2_buf_n_85;
  wire u_c2_buf_n_86;
  wire u_c2_buf_n_87;
  wire u_c2_buf_n_88;
  wire u_c2_buf_n_89;
  wire u_c2_buf_n_9;
  wire u_c2_buf_n_90;
  wire u_c2_buf_n_91;
  wire u_c2_buf_n_92;
  wire u_c2_buf_n_93;
  wire u_c2_buf_n_94;
  wire u_c2_buf_n_95;
  wire u_c2_buf_n_96;
  wire u_c2_buf_n_97;
  wire u_c2_buf_n_98;
  wire u_c2_buf_n_99;
  wire [3:3]NLW_M_prime_out1_carry__11_CO_UNCONNECTED;
  wire [3:0]NLW_c2_addr1_carry__1_CO_UNCONNECTED;
  wire [3:1]NLW_c2_addr1_carry__1_O_UNCONNECTED;
  wire [3:3]\NLW_c2s_acc1_inferred__0/i__carry__11_CO_UNCONNECTED ;
  wire [0:0]\NLW_c2s_acc1_inferred__1/i__carry_O_UNCONNECTED ;
  wire [3:3]\NLW_c2s_acc1_inferred__1/i__carry__11_CO_UNCONNECTED ;
  wire [3:0]\NLW_neg_d10_inferred__0/i__carry_O_UNCONNECTED ;
  wire [3:1]\NLW_neg_d10_inferred__0/i__carry__0_CO_UNCONNECTED ;
  wire [3:0]\NLW_neg_d10_inferred__0/i__carry__0_O_UNCONNECTED ;

  LUT6 #(
    .INIT(64'h00000000FF00F044)) 
    \FSM_sequential_state[0]_i_1__0 
       (.I0(\FSM_sequential_state[0]_i_2__0_n_0 ),
        .I1(rel_valid_w),
        .I2(\FSM_sequential_state[0]_i_3_n_0 ),
        .I3(state[1]),
        .I4(state[0]),
        .I5(\FSM_sequential_state[0]_i_4_n_0 ),
        .O(\FSM_sequential_state[0]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT5 #(
    .INIT(32'hF7FFFFFF)) 
    \FSM_sequential_state[0]_i_2__0 
       (.I0(\load_cnt_reg_n_0_[9] ),
        .I1(\load_cnt_reg_n_0_[7] ),
        .I2(\load_cnt[9]_i_3__0_n_0 ),
        .I3(\load_cnt_reg_n_0_[6] ),
        .I4(\load_cnt_reg_n_0_[8] ),
        .O(\FSM_sequential_state[0]_i_2__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT4 #(
    .INIT(16'h0100)) 
    \FSM_sequential_state[0]_i_3 
       (.I0(\tap_req_reg_n_0_[1] ),
        .I1(\tap_req_reg_n_0_[0] ),
        .I2(\tap_req_reg_n_0_[2] ),
        .I3(\tap_req_reg_n_0_[3] ),
        .O(\FSM_sequential_state[0]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h4000000000000000)) 
    \FSM_sequential_state[0]_i_4 
       (.I0(\n_idx[9]_i_4__0_n_0 ),
        .I1(\n_idx_reg_n_0_[7] ),
        .I2(\n_idx_reg_n_0_[6] ),
        .I3(\n_idx_reg_n_0_[8] ),
        .I4(\n_idx_reg_n_0_[9] ),
        .I5(state[0]),
        .O(\FSM_sequential_state[0]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \FSM_sequential_state[1]_i_1__0 
       (.I0(state[1]),
        .I1(state[0]),
        .O(\FSM_sequential_state[1]_i_1__0_n_0 ));
  (* FSM_ENCODED_STATES = "D_PIPE_MUL:10,D_EMIT:11,D_ADDR_TAP:01,D_LOAD:00" *) 
  FDRE \FSM_sequential_state_reg[0] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\FSM_sequential_state[0]_i_1__0_n_0 ),
        .Q(state[0]),
        .R(SR));
  (* FSM_ENCODED_STATES = "D_PIPE_MUL:10,D_EMIT:11,D_ADDR_TAP:01,D_LOAD:00" *) 
  FDRE \FSM_sequential_state_reg[1] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\FSM_sequential_state[1]_i_1__0_n_0 ),
        .Q(state[1]),
        .R(SR));
  CARRY4 M_prime_out1_carry
       (.CI(1'b0),
        .CO({M_prime_out1_carry_n_0,M_prime_out1_carry_n_1,M_prime_out1_carry_n_2,M_prime_out1_carry_n_3}),
        .CYINIT(1'b0),
        .DI(c1_dout[3:0]),
        .O(M_prime_out1[3:0]),
        .S({u_c1_buf_n_59,u_c1_buf_n_60,u_c1_buf_n_61,u_c1_buf_n_62}));
  CARRY4 M_prime_out1_carry__0
       (.CI(M_prime_out1_carry_n_0),
        .CO({M_prime_out1_carry__0_n_0,M_prime_out1_carry__0_n_1,M_prime_out1_carry__0_n_2,M_prime_out1_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI(c1_dout[7:4]),
        .O(M_prime_out1[7:4]),
        .S({u_c1_buf_n_63,u_c1_buf_n_64,u_c1_buf_n_65,u_c1_buf_n_66}));
  CARRY4 M_prime_out1_carry__1
       (.CI(M_prime_out1_carry__0_n_0),
        .CO({M_prime_out1_carry__1_n_0,M_prime_out1_carry__1_n_1,M_prime_out1_carry__1_n_2,M_prime_out1_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI(c1_dout[11:8]),
        .O(M_prime_out1[11:8]),
        .S({u_c1_buf_n_67,u_c1_buf_n_68,u_c1_buf_n_69,u_c1_buf_n_70}));
  CARRY4 M_prime_out1_carry__10
       (.CI(M_prime_out1_carry__9_n_0),
        .CO({M_prime_out1_carry__10_n_0,M_prime_out1_carry__10_n_1,M_prime_out1_carry__10_n_2,M_prime_out1_carry__10_n_3}),
        .CYINIT(1'b0),
        .DI(c1_dout[47:44]),
        .O(M_prime_out1__0[47:44]),
        .S({u_c1_buf_n_103,u_c1_buf_n_104,u_c1_buf_n_105,u_c1_buf_n_106}));
  CARRY4 M_prime_out1_carry__11
       (.CI(M_prime_out1_carry__10_n_0),
        .CO({NLW_M_prime_out1_carry__11_CO_UNCONNECTED[3],M_prime_out1_carry__11_n_1,M_prime_out1_carry__11_n_2,M_prime_out1_carry__11_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,c1_dout[50:48]}),
        .O(M_prime_out1__0[51:48]),
        .S({u_c1_buf_n_4,u_c1_buf_n_5,u_c1_buf_n_6,u_c1_buf_n_7}));
  CARRY4 M_prime_out1_carry__2
       (.CI(M_prime_out1_carry__1_n_0),
        .CO({M_prime_out1_carry__2_n_0,M_prime_out1_carry__2_n_1,M_prime_out1_carry__2_n_2,M_prime_out1_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI(c1_dout[15:12]),
        .O(M_prime_out1[15:12]),
        .S({u_c1_buf_n_71,u_c1_buf_n_72,u_c1_buf_n_73,u_c1_buf_n_74}));
  CARRY4 M_prime_out1_carry__3
       (.CI(M_prime_out1_carry__2_n_0),
        .CO({M_prime_out1_carry__3_n_0,M_prime_out1_carry__3_n_1,M_prime_out1_carry__3_n_2,M_prime_out1_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI(c1_dout[19:16]),
        .O(M_prime_out1[19:16]),
        .S({u_c1_buf_n_75,u_c1_buf_n_76,u_c1_buf_n_77,u_c1_buf_n_78}));
  CARRY4 M_prime_out1_carry__4
       (.CI(M_prime_out1_carry__3_n_0),
        .CO({M_prime_out1_carry__4_n_0,M_prime_out1_carry__4_n_1,M_prime_out1_carry__4_n_2,M_prime_out1_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI(c1_dout[23:20]),
        .O(M_prime_out1[23:20]),
        .S({u_c1_buf_n_79,u_c1_buf_n_80,u_c1_buf_n_81,u_c1_buf_n_82}));
  CARRY4 M_prime_out1_carry__5
       (.CI(M_prime_out1_carry__4_n_0),
        .CO({M_prime_out1_carry__5_n_0,M_prime_out1_carry__5_n_1,M_prime_out1_carry__5_n_2,M_prime_out1_carry__5_n_3}),
        .CYINIT(1'b0),
        .DI(c1_dout[27:24]),
        .O(M_prime_out1[27:24]),
        .S({u_c1_buf_n_83,u_c1_buf_n_84,u_c1_buf_n_85,u_c1_buf_n_86}));
  CARRY4 M_prime_out1_carry__6
       (.CI(M_prime_out1_carry__5_n_0),
        .CO({M_prime_out1_carry__6_n_0,M_prime_out1_carry__6_n_1,M_prime_out1_carry__6_n_2,M_prime_out1_carry__6_n_3}),
        .CYINIT(1'b0),
        .DI(c1_dout[31:28]),
        .O(M_prime_out1[31:28]),
        .S({u_c1_buf_n_87,u_c1_buf_n_88,u_c1_buf_n_89,u_c1_buf_n_90}));
  CARRY4 M_prime_out1_carry__7
       (.CI(M_prime_out1_carry__6_n_0),
        .CO({M_prime_out1_carry__7_n_0,M_prime_out1_carry__7_n_1,M_prime_out1_carry__7_n_2,M_prime_out1_carry__7_n_3}),
        .CYINIT(1'b0),
        .DI(c1_dout[35:32]),
        .O(M_prime_out1[35:32]),
        .S({u_c1_buf_n_91,u_c1_buf_n_92,u_c1_buf_n_93,u_c1_buf_n_94}));
  CARRY4 M_prime_out1_carry__8
       (.CI(M_prime_out1_carry__7_n_0),
        .CO({M_prime_out1_carry__8_n_0,M_prime_out1_carry__8_n_1,M_prime_out1_carry__8_n_2,M_prime_out1_carry__8_n_3}),
        .CYINIT(1'b0),
        .DI(c1_dout[39:36]),
        .O({M_prime_out1__0[39:37],M_prime_out1[36]}),
        .S({u_c1_buf_n_95,u_c1_buf_n_96,u_c1_buf_n_97,u_c1_buf_n_98}));
  CARRY4 M_prime_out1_carry__9
       (.CI(M_prime_out1_carry__8_n_0),
        .CO({M_prime_out1_carry__9_n_0,M_prime_out1_carry__9_n_1,M_prime_out1_carry__9_n_2,M_prime_out1_carry__9_n_3}),
        .CYINIT(1'b0),
        .DI(c1_dout[43:40]),
        .O(M_prime_out1__0[43:40]),
        .S({u_c1_buf_n_99,u_c1_buf_n_100,u_c1_buf_n_101,u_c1_buf_n_102}));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \M_prime_out[37]_i_1 
       (.I0(M_prime_out1__0[37]),
        .I1(Q[0]),
        .I2(Q[1]),
        .O(M_prime_out0[37]));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \M_prime_out[38]_i_1 
       (.I0(M_prime_out1__0[38]),
        .I1(Q[0]),
        .I2(Q[1]),
        .O(M_prime_out0[38]));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \M_prime_out[39]_i_1 
       (.I0(M_prime_out1__0[39]),
        .I1(Q[0]),
        .I2(Q[1]),
        .O(M_prime_out0[39]));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \M_prime_out[40]_i_1 
       (.I0(M_prime_out1__0[40]),
        .I1(Q[0]),
        .I2(Q[1]),
        .O(M_prime_out0[40]));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \M_prime_out[41]_i_1 
       (.I0(M_prime_out1__0[41]),
        .I1(Q[0]),
        .I2(Q[1]),
        .O(M_prime_out0[41]));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \M_prime_out[42]_i_1 
       (.I0(M_prime_out1__0[42]),
        .I1(Q[0]),
        .I2(Q[1]),
        .O(M_prime_out0[42]));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \M_prime_out[43]_i_1 
       (.I0(M_prime_out1__0[43]),
        .I1(Q[0]),
        .I2(Q[1]),
        .O(M_prime_out0[43]));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \M_prime_out[44]_i_1 
       (.I0(M_prime_out1__0[44]),
        .I1(Q[0]),
        .I2(Q[1]),
        .O(M_prime_out0[44]));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \M_prime_out[45]_i_1 
       (.I0(M_prime_out1__0[45]),
        .I1(Q[0]),
        .I2(Q[1]),
        .O(M_prime_out0[45]));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \M_prime_out[46]_i_1 
       (.I0(M_prime_out1__0[46]),
        .I1(Q[0]),
        .I2(Q[1]),
        .O(M_prime_out0[46]));
  LUT3 #(
    .INIT(8'h02)) 
    \M_prime_out[47]_i_1 
       (.I0(M_prime_out1__0[47]),
        .I1(Q[0]),
        .I2(Q[1]),
        .O(M_prime_out0[47]));
  LUT2 #(
    .INIT(4'h8)) 
    \M_prime_out[51]_i_1 
       (.I0(state[1]),
        .I1(state[0]),
        .O(\M_prime_out[51]_i_1_n_0 ));
  FDRE \M_prime_out_reg[0] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(M_prime_out1[0]),
        .Q(\M_prime_out_reg[31]_0 [0]),
        .R(SR));
  FDRE \M_prime_out_reg[10] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(M_prime_out1[10]),
        .Q(\M_prime_out_reg[31]_0 [10]),
        .R(SR));
  FDRE \M_prime_out_reg[11] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(M_prime_out1[11]),
        .Q(\M_prime_out_reg[31]_0 [11]),
        .R(SR));
  FDRE \M_prime_out_reg[12] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(M_prime_out1[12]),
        .Q(\M_prime_out_reg[31]_0 [12]),
        .R(SR));
  FDRE \M_prime_out_reg[13] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(M_prime_out1[13]),
        .Q(\M_prime_out_reg[31]_0 [13]),
        .R(SR));
  FDRE \M_prime_out_reg[14] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(M_prime_out1[14]),
        .Q(\M_prime_out_reg[31]_0 [14]),
        .R(SR));
  FDRE \M_prime_out_reg[15] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(M_prime_out1[15]),
        .Q(\M_prime_out_reg[31]_0 [15]),
        .R(SR));
  FDRE \M_prime_out_reg[16] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(M_prime_out1[16]),
        .Q(\M_prime_out_reg[31]_0 [16]),
        .R(SR));
  FDRE \M_prime_out_reg[17] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(M_prime_out1[17]),
        .Q(\M_prime_out_reg[31]_0 [17]),
        .R(SR));
  FDRE \M_prime_out_reg[18] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(M_prime_out1[18]),
        .Q(\M_prime_out_reg[31]_0 [18]),
        .R(SR));
  FDRE \M_prime_out_reg[19] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(M_prime_out1[19]),
        .Q(\M_prime_out_reg[31]_0 [19]),
        .R(SR));
  FDRE \M_prime_out_reg[1] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(M_prime_out1[1]),
        .Q(\M_prime_out_reg[31]_0 [1]),
        .R(SR));
  FDRE \M_prime_out_reg[20] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(M_prime_out1[20]),
        .Q(\M_prime_out_reg[31]_0 [20]),
        .R(SR));
  FDRE \M_prime_out_reg[21] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(M_prime_out1[21]),
        .Q(\M_prime_out_reg[31]_0 [21]),
        .R(SR));
  FDRE \M_prime_out_reg[22] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(M_prime_out1[22]),
        .Q(\M_prime_out_reg[31]_0 [22]),
        .R(SR));
  FDRE \M_prime_out_reg[23] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(M_prime_out1[23]),
        .Q(\M_prime_out_reg[31]_0 [23]),
        .R(SR));
  FDRE \M_prime_out_reg[24] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(M_prime_out1[24]),
        .Q(\M_prime_out_reg[31]_0 [24]),
        .R(SR));
  FDRE \M_prime_out_reg[25] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(M_prime_out1[25]),
        .Q(\M_prime_out_reg[31]_0 [25]),
        .R(SR));
  FDRE \M_prime_out_reg[26] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(M_prime_out1[26]),
        .Q(\M_prime_out_reg[31]_0 [26]),
        .R(SR));
  FDRE \M_prime_out_reg[27] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(M_prime_out1[27]),
        .Q(\M_prime_out_reg[31]_0 [27]),
        .R(SR));
  FDRE \M_prime_out_reg[28] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(M_prime_out1[28]),
        .Q(\M_prime_out_reg[31]_0 [28]),
        .R(SR));
  FDRE \M_prime_out_reg[29] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(M_prime_out1[29]),
        .Q(\M_prime_out_reg[31]_0 [29]),
        .R(SR));
  FDRE \M_prime_out_reg[2] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(M_prime_out1[2]),
        .Q(\M_prime_out_reg[31]_0 [2]),
        .R(SR));
  FDRE \M_prime_out_reg[30] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(M_prime_out1[30]),
        .Q(\M_prime_out_reg[31]_0 [30]),
        .R(SR));
  FDRE \M_prime_out_reg[31] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(M_prime_out1[31]),
        .Q(\M_prime_out_reg[31]_0 [31]),
        .R(SR));
  FDRE \M_prime_out_reg[32] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(M_prime_out1[32]),
        .Q(m_prime_w[32]),
        .R(SR));
  FDRE \M_prime_out_reg[33] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(M_prime_out1[33]),
        .Q(m_prime_w[33]),
        .R(SR));
  FDRE \M_prime_out_reg[34] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(M_prime_out1[34]),
        .Q(m_prime_w[34]),
        .R(SR));
  FDRE \M_prime_out_reg[35] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(M_prime_out1[35]),
        .Q(m_prime_w[35]),
        .R(SR));
  FDRE \M_prime_out_reg[36] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(M_prime_out1[36]),
        .Q(m_prime_w[36]),
        .R(SR));
  FDRE \M_prime_out_reg[37] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(M_prime_out0[37]),
        .Q(m_prime_w[37]),
        .R(SR));
  FDRE \M_prime_out_reg[38] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(M_prime_out0[38]),
        .Q(m_prime_w[38]),
        .R(SR));
  FDRE \M_prime_out_reg[39] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(M_prime_out0[39]),
        .Q(m_prime_w[39]),
        .R(SR));
  FDRE \M_prime_out_reg[3] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(M_prime_out1[3]),
        .Q(\M_prime_out_reg[31]_0 [3]),
        .R(SR));
  FDRE \M_prime_out_reg[40] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(M_prime_out0[40]),
        .Q(m_prime_w[40]),
        .R(SR));
  FDRE \M_prime_out_reg[41] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(M_prime_out0[41]),
        .Q(m_prime_w[41]),
        .R(SR));
  FDRE \M_prime_out_reg[42] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(M_prime_out0[42]),
        .Q(m_prime_w[42]),
        .R(SR));
  FDRE \M_prime_out_reg[43] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(M_prime_out0[43]),
        .Q(m_prime_w[43]),
        .R(SR));
  FDRE \M_prime_out_reg[44] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(M_prime_out0[44]),
        .Q(m_prime_w[44]),
        .R(SR));
  FDRE \M_prime_out_reg[45] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(M_prime_out0[45]),
        .Q(m_prime_w[45]),
        .R(SR));
  FDRE \M_prime_out_reg[46] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(M_prime_out0[46]),
        .Q(m_prime_w[46]),
        .R(SR));
  FDRE \M_prime_out_reg[47] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(M_prime_out0[47]),
        .Q(m_prime_w[47]),
        .R(SR));
  FDRE \M_prime_out_reg[48] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(M_prime_out0[48]),
        .Q(m_prime_w[48]),
        .R(SR));
  FDRE \M_prime_out_reg[49] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(M_prime_out0[49]),
        .Q(m_prime_w[49]),
        .R(SR));
  FDRE \M_prime_out_reg[4] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(M_prime_out1[4]),
        .Q(\M_prime_out_reg[31]_0 [4]),
        .R(SR));
  FDRE \M_prime_out_reg[50] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(M_prime_out0[50]),
        .Q(m_prime_w[50]),
        .R(SR));
  FDRE \M_prime_out_reg[51] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(M_prime_out0[51]),
        .Q(m_prime_w[51]),
        .R(SR));
  FDRE \M_prime_out_reg[5] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(M_prime_out1[5]),
        .Q(\M_prime_out_reg[31]_0 [5]),
        .R(SR));
  FDRE \M_prime_out_reg[6] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(M_prime_out1[6]),
        .Q(\M_prime_out_reg[31]_0 [6]),
        .R(SR));
  FDRE \M_prime_out_reg[7] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(M_prime_out1[7]),
        .Q(\M_prime_out_reg[31]_0 [7]),
        .R(SR));
  FDRE \M_prime_out_reg[8] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(M_prime_out1[8]),
        .Q(\M_prime_out_reg[31]_0 [8]),
        .R(SR));
  FDRE \M_prime_out_reg[9] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(M_prime_out1[9]),
        .Q(\M_prime_out_reg[31]_0 [9]),
        .R(SR));
  LUT2 #(
    .INIT(4'h7)) 
    X_dec_out1_carry__0_i_1
       (.I0(\M_prime_out_reg[31]_0 [28]),
        .I1(\M_prime_out_reg[31]_0 [29]),
        .O(\M_prime_out_reg[28]_0 [3]));
  LUT2 #(
    .INIT(4'h7)) 
    X_dec_out1_carry__0_i_2
       (.I0(\M_prime_out_reg[31]_0 [26]),
        .I1(\M_prime_out_reg[31]_0 [27]),
        .O(\M_prime_out_reg[28]_0 [2]));
  LUT2 #(
    .INIT(4'h7)) 
    X_dec_out1_carry__0_i_3
       (.I0(\M_prime_out_reg[31]_0 [24]),
        .I1(\M_prime_out_reg[31]_0 [25]),
        .O(\M_prime_out_reg[28]_0 [1]));
  LUT2 #(
    .INIT(4'h7)) 
    X_dec_out1_carry__0_i_4
       (.I0(\M_prime_out_reg[31]_0 [22]),
        .I1(\M_prime_out_reg[31]_0 [23]),
        .O(\M_prime_out_reg[28]_0 [0]));
  LUT2 #(
    .INIT(4'h8)) 
    X_dec_out1_carry__0_i_5
       (.I0(\M_prime_out_reg[31]_0 [29]),
        .I1(\M_prime_out_reg[31]_0 [28]),
        .O(\M_prime_out_reg[29]_0 [3]));
  LUT2 #(
    .INIT(4'h8)) 
    X_dec_out1_carry__0_i_6
       (.I0(\M_prime_out_reg[31]_0 [27]),
        .I1(\M_prime_out_reg[31]_0 [26]),
        .O(\M_prime_out_reg[29]_0 [2]));
  LUT2 #(
    .INIT(4'h8)) 
    X_dec_out1_carry__0_i_7
       (.I0(\M_prime_out_reg[31]_0 [25]),
        .I1(\M_prime_out_reg[31]_0 [24]),
        .O(\M_prime_out_reg[29]_0 [1]));
  LUT2 #(
    .INIT(4'h8)) 
    X_dec_out1_carry__0_i_8
       (.I0(\M_prime_out_reg[31]_0 [23]),
        .I1(\M_prime_out_reg[31]_0 [22]),
        .O(\M_prime_out_reg[29]_0 [0]));
  LUT4 #(
    .INIT(16'h01FF)) 
    X_dec_out1_carry__1_i_1
       (.I0(Q[0]),
        .I1(Q[1]),
        .I2(m_prime_w[37]),
        .I3(m_prime_w[36]),
        .O(\reg_control_reg[0]_0 [3]));
  LUT2 #(
    .INIT(4'h7)) 
    X_dec_out1_carry__1_i_2
       (.I0(m_prime_w[34]),
        .I1(m_prime_w[35]),
        .O(\reg_control_reg[0]_0 [2]));
  LUT2 #(
    .INIT(4'h7)) 
    X_dec_out1_carry__1_i_3
       (.I0(m_prime_w[32]),
        .I1(m_prime_w[33]),
        .O(\reg_control_reg[0]_0 [1]));
  LUT2 #(
    .INIT(4'h7)) 
    X_dec_out1_carry__1_i_4
       (.I0(\M_prime_out_reg[31]_0 [30]),
        .I1(\M_prime_out_reg[31]_0 [31]),
        .O(\reg_control_reg[0]_0 [0]));
  LUT4 #(
    .INIT(16'hAAA8)) 
    X_dec_out1_carry__1_i_5
       (.I0(m_prime_w[36]),
        .I1(m_prime_w[37]),
        .I2(Q[1]),
        .I3(Q[0]),
        .O(\M_prime_out_reg[36]_5 [3]));
  LUT2 #(
    .INIT(4'h8)) 
    X_dec_out1_carry__1_i_6
       (.I0(m_prime_w[35]),
        .I1(m_prime_w[34]),
        .O(\M_prime_out_reg[36]_5 [2]));
  LUT2 #(
    .INIT(4'h8)) 
    X_dec_out1_carry__1_i_7
       (.I0(m_prime_w[33]),
        .I1(m_prime_w[32]),
        .O(\M_prime_out_reg[36]_5 [1]));
  LUT2 #(
    .INIT(4'h8)) 
    X_dec_out1_carry__1_i_8
       (.I0(\M_prime_out_reg[31]_0 [31]),
        .I1(\M_prime_out_reg[31]_0 [30]),
        .O(\M_prime_out_reg[36]_5 [0]));
  LUT5 #(
    .INIT(32'h0007FFF7)) 
    X_dec_out1_carry__2_i_1
       (.I0(m_prime_w[44]),
        .I1(m_prime_w[45]),
        .I2(Q[1]),
        .I3(Q[0]),
        .I4(m_prime_w[36]),
        .O(\M_prime_out_reg[44]_0 [3]));
  LUT5 #(
    .INIT(32'h0007FFF7)) 
    X_dec_out1_carry__2_i_2
       (.I0(m_prime_w[42]),
        .I1(m_prime_w[43]),
        .I2(Q[1]),
        .I3(Q[0]),
        .I4(m_prime_w[36]),
        .O(\M_prime_out_reg[44]_0 [2]));
  LUT5 #(
    .INIT(32'h0007FFF7)) 
    X_dec_out1_carry__2_i_3
       (.I0(m_prime_w[40]),
        .I1(m_prime_w[41]),
        .I2(Q[1]),
        .I3(Q[0]),
        .I4(m_prime_w[36]),
        .O(\M_prime_out_reg[44]_0 [1]));
  LUT5 #(
    .INIT(32'h0007FFF7)) 
    X_dec_out1_carry__2_i_4
       (.I0(m_prime_w[38]),
        .I1(m_prime_w[39]),
        .I2(Q[1]),
        .I3(Q[0]),
        .I4(m_prime_w[36]),
        .O(\M_prime_out_reg[44]_0 [0]));
  LUT5 #(
    .INIT(32'hABA8A8A8)) 
    X_dec_out1_carry__2_i_5
       (.I0(m_prime_w[36]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(m_prime_w[45]),
        .I4(m_prime_w[44]),
        .O(\M_prime_out_reg[36]_4 [3]));
  LUT5 #(
    .INIT(32'hABA8A8A8)) 
    X_dec_out1_carry__2_i_6
       (.I0(m_prime_w[36]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(m_prime_w[43]),
        .I4(m_prime_w[42]),
        .O(\M_prime_out_reg[36]_4 [2]));
  LUT5 #(
    .INIT(32'hABA8A8A8)) 
    X_dec_out1_carry__2_i_7
       (.I0(m_prime_w[36]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(m_prime_w[41]),
        .I4(m_prime_w[40]),
        .O(\M_prime_out_reg[36]_4 [1]));
  LUT5 #(
    .INIT(32'hABA8A8A8)) 
    X_dec_out1_carry__2_i_8
       (.I0(m_prime_w[36]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(m_prime_w[39]),
        .I4(m_prime_w[38]),
        .O(\M_prime_out_reg[36]_4 [0]));
  LUT4 #(
    .INIT(16'h5457)) 
    X_dec_out1_carry__3_i_1
       (.I0(m_prime_w[36]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(m_prime_w[51]),
        .O(\M_prime_out_reg[36]_2 [3]));
  LUT5 #(
    .INIT(32'h0007FFF7)) 
    X_dec_out1_carry__3_i_2
       (.I0(m_prime_w[51]),
        .I1(m_prime_w[50]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(m_prime_w[36]),
        .O(\M_prime_out_reg[36]_2 [2]));
  LUT5 #(
    .INIT(32'h0007FFF7)) 
    X_dec_out1_carry__3_i_3
       (.I0(m_prime_w[48]),
        .I1(m_prime_w[49]),
        .I2(Q[1]),
        .I3(Q[0]),
        .I4(m_prime_w[36]),
        .O(\M_prime_out_reg[36]_2 [1]));
  LUT5 #(
    .INIT(32'h0007FFF7)) 
    X_dec_out1_carry__3_i_4
       (.I0(m_prime_w[46]),
        .I1(m_prime_w[47]),
        .I2(Q[1]),
        .I3(Q[0]),
        .I4(m_prime_w[36]),
        .O(\M_prime_out_reg[36]_2 [0]));
  LUT4 #(
    .INIT(16'hFE02)) 
    X_dec_out1_carry__3_i_5
       (.I0(m_prime_w[51]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(m_prime_w[36]),
        .O(\M_prime_out_reg[51]_1 [3]));
  LUT5 #(
    .INIT(32'hABA8A8A8)) 
    X_dec_out1_carry__3_i_6
       (.I0(m_prime_w[36]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(m_prime_w[50]),
        .I4(m_prime_w[51]),
        .O(\M_prime_out_reg[51]_1 [2]));
  LUT5 #(
    .INIT(32'hABA8A8A8)) 
    X_dec_out1_carry__3_i_7
       (.I0(m_prime_w[36]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(m_prime_w[49]),
        .I4(m_prime_w[48]),
        .O(\M_prime_out_reg[51]_1 [1]));
  LUT5 #(
    .INIT(32'hABA8A8A8)) 
    X_dec_out1_carry__3_i_8
       (.I0(m_prime_w[36]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(m_prime_w[47]),
        .I4(m_prime_w[46]),
        .O(\M_prime_out_reg[51]_1 [0]));
  LUT4 #(
    .INIT(16'h5457)) 
    X_dec_out1_carry__4_i_1
       (.I0(m_prime_w[36]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(m_prime_w[51]),
        .O(\M_prime_out_reg[36]_7 [3]));
  LUT4 #(
    .INIT(16'h5457)) 
    X_dec_out1_carry__4_i_2
       (.I0(m_prime_w[36]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(m_prime_w[51]),
        .O(\M_prime_out_reg[36]_7 [2]));
  LUT4 #(
    .INIT(16'h5457)) 
    X_dec_out1_carry__4_i_3
       (.I0(m_prime_w[36]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(m_prime_w[51]),
        .O(\M_prime_out_reg[36]_7 [1]));
  LUT4 #(
    .INIT(16'h5457)) 
    X_dec_out1_carry__4_i_4
       (.I0(m_prime_w[36]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(m_prime_w[51]),
        .O(\M_prime_out_reg[36]_7 [0]));
  LUT4 #(
    .INIT(16'hFE02)) 
    X_dec_out1_carry__4_i_5
       (.I0(m_prime_w[51]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(m_prime_w[36]),
        .O(\M_prime_out_reg[51]_3 [3]));
  LUT4 #(
    .INIT(16'hFE02)) 
    X_dec_out1_carry__4_i_6
       (.I0(m_prime_w[51]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(m_prime_w[36]),
        .O(\M_prime_out_reg[51]_3 [2]));
  LUT4 #(
    .INIT(16'hFE02)) 
    X_dec_out1_carry__4_i_7
       (.I0(m_prime_w[51]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(m_prime_w[36]),
        .O(\M_prime_out_reg[51]_3 [1]));
  LUT4 #(
    .INIT(16'hFE02)) 
    X_dec_out1_carry__4_i_8
       (.I0(m_prime_w[51]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(m_prime_w[36]),
        .O(\M_prime_out_reg[51]_3 [0]));
  LUT4 #(
    .INIT(16'hFE02)) 
    X_dec_out1_carry__5_i_1
       (.I0(m_prime_w[51]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(m_prime_w[36]),
        .O(\M_prime_out_reg[51]_4 ));
  LUT2 #(
    .INIT(4'h7)) 
    X_dec_out1_carry_i_1
       (.I0(\M_prime_out_reg[31]_0 [20]),
        .I1(\M_prime_out_reg[31]_0 [21]),
        .O(DI[3]));
  LUT2 #(
    .INIT(4'h7)) 
    X_dec_out1_carry_i_2
       (.I0(\M_prime_out_reg[31]_0 [18]),
        .I1(\M_prime_out_reg[31]_0 [19]),
        .O(DI[2]));
  LUT2 #(
    .INIT(4'h7)) 
    X_dec_out1_carry_i_3
       (.I0(\M_prime_out_reg[31]_0 [16]),
        .I1(\M_prime_out_reg[31]_0 [17]),
        .O(DI[1]));
  LUT1 #(
    .INIT(2'h1)) 
    X_dec_out1_carry_i_4
       (.I0(\M_prime_out_reg[31]_0 [15]),
        .O(DI[0]));
  LUT2 #(
    .INIT(4'h8)) 
    X_dec_out1_carry_i_5
       (.I0(\M_prime_out_reg[31]_0 [21]),
        .I1(\M_prime_out_reg[31]_0 [20]),
        .O(S[3]));
  LUT2 #(
    .INIT(4'h8)) 
    X_dec_out1_carry_i_6
       (.I0(\M_prime_out_reg[31]_0 [19]),
        .I1(\M_prime_out_reg[31]_0 [18]),
        .O(S[2]));
  LUT2 #(
    .INIT(4'h8)) 
    X_dec_out1_carry_i_7
       (.I0(\M_prime_out_reg[31]_0 [17]),
        .I1(\M_prime_out_reg[31]_0 [16]),
        .O(S[1]));
  LUT2 #(
    .INIT(4'h2)) 
    X_dec_out1_carry_i_8
       (.I0(\M_prime_out_reg[31]_0 [15]),
        .I1(\M_prime_out_reg[31]_0 [14]),
        .O(S[0]));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \c1_addr[0]_i_1 
       (.I0(\n_idx_reg_n_0_[0] ),
        .I1(state[0]),
        .I2(\load_cnt_reg_n_0_[0] ),
        .O(c1_addr1_in[0]));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \c1_addr[1]_i_1 
       (.I0(\n_idx_reg_n_0_[1] ),
        .I1(state[0]),
        .I2(\load_cnt_reg_n_0_[1] ),
        .O(c1_addr1_in[1]));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \c1_addr[2]_i_1 
       (.I0(\n_idx_reg_n_0_[2] ),
        .I1(state[0]),
        .I2(\load_cnt_reg_n_0_[2] ),
        .O(c1_addr1_in[2]));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \c1_addr[3]_i_1 
       (.I0(\n_idx_reg_n_0_[3] ),
        .I1(state[0]),
        .I2(\load_cnt_reg_n_0_[3] ),
        .O(c1_addr1_in[3]));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \c1_addr[4]_i_1 
       (.I0(\n_idx_reg_n_0_[4] ),
        .I1(state[0]),
        .I2(\load_cnt_reg_n_0_[4] ),
        .O(c1_addr1_in[4]));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \c1_addr[5]_i_1 
       (.I0(\n_idx_reg_n_0_[5] ),
        .I1(state[0]),
        .I2(\load_cnt_reg_n_0_[5] ),
        .O(c1_addr1_in[5]));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \c1_addr[6]_i_1 
       (.I0(\n_idx_reg_n_0_[6] ),
        .I1(state[0]),
        .I2(\load_cnt_reg_n_0_[6] ),
        .O(c1_addr1_in[6]));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \c1_addr[7]_i_1 
       (.I0(\n_idx_reg_n_0_[7] ),
        .I1(state[0]),
        .I2(\load_cnt_reg_n_0_[7] ),
        .O(c1_addr1_in[7]));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \c1_addr[8]_i_1 
       (.I0(\n_idx_reg_n_0_[8] ),
        .I1(state[0]),
        .I2(\load_cnt_reg_n_0_[8] ),
        .O(c1_addr1_in[8]));
  LUT3 #(
    .INIT(8'h32)) 
    \c1_addr[9]_i_1 
       (.I0(rel_valid_w),
        .I1(state[1]),
        .I2(state[0]),
        .O(\c1_addr[9]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \c1_addr[9]_i_2 
       (.I0(\n_idx_reg_n_0_[9] ),
        .I1(state[0]),
        .I2(\load_cnt_reg_n_0_[9] ),
        .O(c1_addr1_in[9]));
  FDRE \c1_addr_reg[0] 
       (.C(s_axi_aclk),
        .CE(\c1_addr[9]_i_1_n_0 ),
        .D(c1_addr1_in[0]),
        .Q(\c1_addr_reg_n_0_[0] ),
        .R(SR));
  FDRE \c1_addr_reg[1] 
       (.C(s_axi_aclk),
        .CE(\c1_addr[9]_i_1_n_0 ),
        .D(c1_addr1_in[1]),
        .Q(\c1_addr_reg_n_0_[1] ),
        .R(SR));
  FDRE \c1_addr_reg[2] 
       (.C(s_axi_aclk),
        .CE(\c1_addr[9]_i_1_n_0 ),
        .D(c1_addr1_in[2]),
        .Q(\c1_addr_reg_n_0_[2] ),
        .R(SR));
  FDRE \c1_addr_reg[3] 
       (.C(s_axi_aclk),
        .CE(\c1_addr[9]_i_1_n_0 ),
        .D(c1_addr1_in[3]),
        .Q(\c1_addr_reg_n_0_[3] ),
        .R(SR));
  FDRE \c1_addr_reg[4] 
       (.C(s_axi_aclk),
        .CE(\c1_addr[9]_i_1_n_0 ),
        .D(c1_addr1_in[4]),
        .Q(\c1_addr_reg_n_0_[4] ),
        .R(SR));
  FDRE \c1_addr_reg[5] 
       (.C(s_axi_aclk),
        .CE(\c1_addr[9]_i_1_n_0 ),
        .D(c1_addr1_in[5]),
        .Q(\c1_addr_reg_n_0_[5] ),
        .R(SR));
  FDRE \c1_addr_reg[6] 
       (.C(s_axi_aclk),
        .CE(\c1_addr[9]_i_1_n_0 ),
        .D(c1_addr1_in[6]),
        .Q(\c1_addr_reg_n_0_[6] ),
        .R(SR));
  FDRE \c1_addr_reg[7] 
       (.C(s_axi_aclk),
        .CE(\c1_addr[9]_i_1_n_0 ),
        .D(c1_addr1_in[7]),
        .Q(\c1_addr_reg_n_0_[7] ),
        .R(SR));
  FDRE \c1_addr_reg[8] 
       (.C(s_axi_aclk),
        .CE(\c1_addr[9]_i_1_n_0 ),
        .D(c1_addr1_in[8]),
        .Q(\c1_addr_reg_n_0_[8] ),
        .R(SR));
  FDRE \c1_addr_reg[9] 
       (.C(s_axi_aclk),
        .CE(\c1_addr[9]_i_1_n_0 ),
        .D(c1_addr1_in[9]),
        .Q(\c1_addr_reg_n_0_[9] ),
        .R(SR));
  FDRE \c1_din_reg[0] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\c1_din_reg[51]_0 [0]),
        .Q(c1_din[0]),
        .R(SR));
  FDRE \c1_din_reg[10] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\c1_din_reg[51]_0 [10]),
        .Q(c1_din[10]),
        .R(SR));
  FDRE \c1_din_reg[11] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\c1_din_reg[51]_0 [11]),
        .Q(c1_din[11]),
        .R(SR));
  FDRE \c1_din_reg[12] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\c1_din_reg[51]_0 [12]),
        .Q(c1_din[12]),
        .R(SR));
  FDRE \c1_din_reg[13] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\c1_din_reg[51]_0 [13]),
        .Q(c1_din[13]),
        .R(SR));
  FDRE \c1_din_reg[14] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\c1_din_reg[51]_0 [14]),
        .Q(c1_din[14]),
        .R(SR));
  FDRE \c1_din_reg[15] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\c1_din_reg[51]_0 [15]),
        .Q(c1_din[15]),
        .R(SR));
  FDRE \c1_din_reg[16] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\c1_din_reg[51]_0 [16]),
        .Q(c1_din[16]),
        .R(SR));
  FDRE \c1_din_reg[17] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\c1_din_reg[51]_0 [17]),
        .Q(c1_din[17]),
        .R(SR));
  FDRE \c1_din_reg[18] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\c1_din_reg[51]_0 [18]),
        .Q(c1_din[18]),
        .R(SR));
  FDRE \c1_din_reg[19] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\c1_din_reg[51]_0 [19]),
        .Q(c1_din[19]),
        .R(SR));
  FDRE \c1_din_reg[1] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\c1_din_reg[51]_0 [1]),
        .Q(c1_din[1]),
        .R(SR));
  FDRE \c1_din_reg[20] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\c1_din_reg[51]_0 [20]),
        .Q(c1_din[20]),
        .R(SR));
  FDRE \c1_din_reg[21] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\c1_din_reg[51]_0 [21]),
        .Q(c1_din[21]),
        .R(SR));
  FDRE \c1_din_reg[22] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\c1_din_reg[51]_0 [22]),
        .Q(c1_din[22]),
        .R(SR));
  FDRE \c1_din_reg[23] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\c1_din_reg[51]_0 [23]),
        .Q(c1_din[23]),
        .R(SR));
  FDRE \c1_din_reg[24] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\c1_din_reg[51]_0 [24]),
        .Q(c1_din[24]),
        .R(SR));
  FDRE \c1_din_reg[25] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\c1_din_reg[51]_0 [25]),
        .Q(c1_din[25]),
        .R(SR));
  FDRE \c1_din_reg[26] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\c1_din_reg[51]_0 [26]),
        .Q(c1_din[26]),
        .R(SR));
  FDRE \c1_din_reg[27] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\c1_din_reg[51]_0 [27]),
        .Q(c1_din[27]),
        .R(SR));
  FDRE \c1_din_reg[28] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\c1_din_reg[51]_0 [28]),
        .Q(c1_din[28]),
        .R(SR));
  FDRE \c1_din_reg[29] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\c1_din_reg[51]_0 [29]),
        .Q(c1_din[29]),
        .R(SR));
  FDRE \c1_din_reg[2] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\c1_din_reg[51]_0 [2]),
        .Q(c1_din[2]),
        .R(SR));
  FDRE \c1_din_reg[30] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\c1_din_reg[51]_0 [30]),
        .Q(c1_din[30]),
        .R(SR));
  FDRE \c1_din_reg[31] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\c1_din_reg[51]_0 [31]),
        .Q(c1_din[31]),
        .R(SR));
  FDRE \c1_din_reg[32] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\c1_din_reg[51]_0 [32]),
        .Q(c1_din[32]),
        .R(SR));
  FDRE \c1_din_reg[33] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\c1_din_reg[51]_0 [33]),
        .Q(c1_din[33]),
        .R(SR));
  FDRE \c1_din_reg[34] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\c1_din_reg[51]_0 [34]),
        .Q(c1_din[34]),
        .R(SR));
  FDRE \c1_din_reg[35] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\c1_din_reg[51]_0 [35]),
        .Q(c1_din[35]),
        .R(SR));
  FDRE \c1_din_reg[36] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\c1_din_reg[51]_0 [36]),
        .Q(c1_din[36]),
        .R(SR));
  FDRE \c1_din_reg[37] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\c1_din_reg[51]_0 [37]),
        .Q(c1_din[37]),
        .R(SR));
  FDRE \c1_din_reg[38] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\c1_din_reg[51]_0 [38]),
        .Q(c1_din[38]),
        .R(SR));
  FDRE \c1_din_reg[39] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\c1_din_reg[51]_0 [39]),
        .Q(c1_din[39]),
        .R(SR));
  FDRE \c1_din_reg[3] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\c1_din_reg[51]_0 [3]),
        .Q(c1_din[3]),
        .R(SR));
  FDRE \c1_din_reg[40] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\c1_din_reg[51]_0 [40]),
        .Q(c1_din[40]),
        .R(SR));
  FDRE \c1_din_reg[41] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\c1_din_reg[51]_0 [41]),
        .Q(c1_din[41]),
        .R(SR));
  FDRE \c1_din_reg[42] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\c1_din_reg[51]_0 [42]),
        .Q(c1_din[42]),
        .R(SR));
  FDRE \c1_din_reg[43] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\c1_din_reg[51]_0 [43]),
        .Q(c1_din[43]),
        .R(SR));
  FDRE \c1_din_reg[44] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\c1_din_reg[51]_0 [44]),
        .Q(c1_din[44]),
        .R(SR));
  FDRE \c1_din_reg[45] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\c1_din_reg[51]_0 [45]),
        .Q(c1_din[45]),
        .R(SR));
  FDRE \c1_din_reg[46] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\c1_din_reg[51]_0 [46]),
        .Q(c1_din[46]),
        .R(SR));
  FDRE \c1_din_reg[47] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\c1_din_reg[51]_0 [47]),
        .Q(c1_din[47]),
        .R(SR));
  FDRE \c1_din_reg[48] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\c1_din_reg[51]_0 [48]),
        .Q(c1_din[48]),
        .R(SR));
  FDRE \c1_din_reg[49] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\c1_din_reg[51]_0 [49]),
        .Q(c1_din[49]),
        .R(SR));
  FDRE \c1_din_reg[4] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\c1_din_reg[51]_0 [4]),
        .Q(c1_din[4]),
        .R(SR));
  FDRE \c1_din_reg[50] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\c1_din_reg[51]_0 [50]),
        .Q(c1_din[50]),
        .R(SR));
  FDRE \c1_din_reg[51] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\c1_din_reg[51]_0 [51]),
        .Q(c1_din[51]),
        .R(SR));
  FDRE \c1_din_reg[5] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\c1_din_reg[51]_0 [5]),
        .Q(c1_din[5]),
        .R(SR));
  FDRE \c1_din_reg[6] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\c1_din_reg[51]_0 [6]),
        .Q(c1_din[6]),
        .R(SR));
  FDRE \c1_din_reg[7] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\c1_din_reg[51]_0 [7]),
        .Q(c1_din[7]),
        .R(SR));
  FDRE \c1_din_reg[8] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\c1_din_reg[51]_0 [8]),
        .Q(c1_din[8]),
        .R(SR));
  FDRE \c1_din_reg[9] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\c1_din_reg[51]_0 [9]),
        .Q(c1_din[9]),
        .R(SR));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 c2_addr1_carry
       (.CI(1'b0),
        .CO({c2_addr1_carry_n_0,c2_addr1_carry_n_1,c2_addr1_carry_n_2,c2_addr1_carry_n_3}),
        .CYINIT(\n_idx_reg_n_0_[0] ),
        .DI({\n_idx_reg_n_0_[4] ,\n_idx_reg_n_0_[3] ,\n_idx_reg_n_0_[2] ,\n_idx_reg_n_0_[1] }),
        .O(in17[4:1]),
        .S({c2_addr1_carry_i_1_n_0,c2_addr1_carry_i_2_n_0,c2_addr1_carry_i_3_n_0,c2_addr1_carry_i_4_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 c2_addr1_carry__0
       (.CI(c2_addr1_carry_n_0),
        .CO({c2_addr1_carry__0_n_0,c2_addr1_carry__0_n_1,c2_addr1_carry__0_n_2,c2_addr1_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({\n_idx_reg_n_0_[8] ,\n_idx_reg_n_0_[7] ,\n_idx_reg_n_0_[6] ,\n_idx_reg_n_0_[5] }),
        .O(in17[8:5]),
        .S({c2_addr1_carry__0_i_1_n_0,c2_addr1_carry__0_i_2_n_0,c2_addr1_carry__0_i_3_n_0,c2_addr1_carry__0_i_4_n_0}));
  LUT4 #(
    .INIT(16'h7887)) 
    c2_addr1_carry__0_i_1
       (.I0(\tap_req_reg_n_0_[0] ),
        .I1(\tap_req_reg_n_0_[2] ),
        .I2(\tap_req_reg_n_0_[1] ),
        .I3(\n_idx_reg_n_0_[8] ),
        .O(c2_addr1_carry__0_i_1_n_0));
  LUT3 #(
    .INIT(8'h69)) 
    c2_addr1_carry__0_i_2
       (.I0(\n_idx_reg_n_0_[7] ),
        .I1(\tap_req_reg_n_0_[2] ),
        .I2(\tap_req_reg_n_0_[0] ),
        .O(c2_addr1_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    c2_addr1_carry__0_i_3
       (.I0(\n_idx_reg_n_0_[6] ),
        .I1(\tap_req_reg_n_0_[2] ),
        .O(c2_addr1_carry__0_i_3_n_0));
  LUT4 #(
    .INIT(16'h5596)) 
    c2_addr1_carry__0_i_4
       (.I0(\n_idx_reg_n_0_[5] ),
        .I1(\tap_req_reg_n_0_[1] ),
        .I2(\tap_req_reg_n_0_[0] ),
        .I3(\tap_req_reg_n_0_[2] ),
        .O(c2_addr1_carry__0_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 c2_addr1_carry__1
       (.CI(c2_addr1_carry__0_n_0),
        .CO(NLW_c2_addr1_carry__1_CO_UNCONNECTED[3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({NLW_c2_addr1_carry__1_O_UNCONNECTED[3:1],in17[9]}),
        .S({1'b0,1'b0,1'b0,c2_addr1_carry__1_i_1_n_0}));
  LUT4 #(
    .INIT(16'h2AD5)) 
    c2_addr1_carry__1_i_1
       (.I0(\tap_req_reg_n_0_[2] ),
        .I1(\tap_req_reg_n_0_[0] ),
        .I2(\tap_req_reg_n_0_[1] ),
        .I3(\n_idx_reg_n_0_[9] ),
        .O(c2_addr1_carry__1_i_1_n_0));
  LUT4 #(
    .INIT(16'h6A99)) 
    c2_addr1_carry_i_1
       (.I0(\n_idx_reg_n_0_[4] ),
        .I1(\tap_req_reg_n_0_[1] ),
        .I2(\tap_req_reg_n_0_[2] ),
        .I3(\tap_req_reg_n_0_[0] ),
        .O(c2_addr1_carry_i_1_n_0));
  LUT4 #(
    .INIT(16'h9559)) 
    c2_addr1_carry_i_2
       (.I0(\n_idx_reg_n_0_[3] ),
        .I1(\tap_req_reg_n_0_[1] ),
        .I2(\tap_req_reg_n_0_[0] ),
        .I3(\tap_req_reg_n_0_[2] ),
        .O(c2_addr1_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    c2_addr1_carry_i_3
       (.I0(\n_idx_reg_n_0_[2] ),
        .I1(\tap_req_reg_n_0_[1] ),
        .O(c2_addr1_carry_i_3_n_0));
  LUT4 #(
    .INIT(16'h6A95)) 
    c2_addr1_carry_i_4
       (.I0(\n_idx_reg_n_0_[1] ),
        .I1(\tap_req_reg_n_0_[1] ),
        .I2(\tap_req_reg_n_0_[2] ),
        .I3(\tap_req_reg_n_0_[0] ),
        .O(c2_addr1_carry_i_4_n_0));
  LUT4 #(
    .INIT(16'h5754)) 
    \c2_addr[0]_i_1 
       (.I0(\n_idx_reg_n_0_[0] ),
        .I1(state[1]),
        .I2(state[0]),
        .I3(\load_cnt_reg_n_0_[0] ),
        .O(c2_addr1_in[0]));
  LUT6 #(
    .INIT(64'hFFFF99F0000099F0)) 
    \c2_addr[1]_i_1 
       (.I0(\n_idx_reg_n_0_[1] ),
        .I1(\n_idx_reg_n_0_[0] ),
        .I2(\load_cnt_reg_n_0_[1] ),
        .I3(state[0]),
        .I4(state[1]),
        .I5(in17[1]),
        .O(c2_addr1_in[1]));
  LUT6 #(
    .INIT(64'hB88BBBBBB88B8888)) 
    \c2_addr[2]_i_1 
       (.I0(in17[2]),
        .I1(state[1]),
        .I2(\n_idx_reg_n_0_[2] ),
        .I3(\c2_addr[2]_i_2_n_0 ),
        .I4(state[0]),
        .I5(\load_cnt_reg_n_0_[2] ),
        .O(c2_addr1_in[2]));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \c2_addr[2]_i_2 
       (.I0(\n_idx_reg_n_0_[1] ),
        .I1(\n_idx_reg_n_0_[0] ),
        .O(\c2_addr[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hB88BBBBBB88B8888)) 
    \c2_addr[3]_i_1 
       (.I0(in17[3]),
        .I1(state[1]),
        .I2(\n_idx_reg_n_0_[3] ),
        .I3(\c2_addr[3]_i_2_n_0 ),
        .I4(state[0]),
        .I5(\load_cnt_reg_n_0_[3] ),
        .O(c2_addr1_in[3]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'h1F)) 
    \c2_addr[3]_i_2 
       (.I0(\n_idx_reg_n_0_[0] ),
        .I1(\n_idx_reg_n_0_[1] ),
        .I2(\n_idx_reg_n_0_[2] ),
        .O(\c2_addr[3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8BB88BBB8BB888B8)) 
    \c2_addr[4]_i_1 
       (.I0(in17[4]),
        .I1(state[1]),
        .I2(\c2_addr[5]_i_2_n_0 ),
        .I3(\n_idx_reg_n_0_[4] ),
        .I4(state[0]),
        .I5(\load_cnt_reg_n_0_[4] ),
        .O(c2_addr1_in[4]));
  LUT6 #(
    .INIT(64'hBBBB8BBB88888B88)) 
    \c2_addr[5]_i_1 
       (.I0(in17[5]),
        .I1(state[1]),
        .I2(\n_idx_reg_n_0_[5] ),
        .I3(\c2_addr[5]_i_2_n_0 ),
        .I4(\n_idx_reg_n_0_[4] ),
        .I5(c1_addr1_in[5]),
        .O(c2_addr1_in[5]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT5 #(
    .INIT(32'h02AAAAAA)) 
    \c2_addr[5]_i_2 
       (.I0(state[0]),
        .I1(\n_idx_reg_n_0_[0] ),
        .I2(\n_idx_reg_n_0_[1] ),
        .I3(\n_idx_reg_n_0_[2] ),
        .I4(\n_idx_reg_n_0_[3] ),
        .O(\c2_addr[5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hBB88B8B888BBB8B8)) 
    \c2_addr[6]_i_1 
       (.I0(in17[6]),
        .I1(state[1]),
        .I2(\load_cnt_reg_n_0_[6] ),
        .I3(\c2_addr[6]_i_2_n_0 ),
        .I4(state[0]),
        .I5(\n_idx_reg_n_0_[6] ),
        .O(c2_addr1_in[6]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFE000)) 
    \c2_addr[6]_i_2 
       (.I0(\n_idx_reg_n_0_[0] ),
        .I1(\n_idx_reg_n_0_[1] ),
        .I2(\n_idx_reg_n_0_[2] ),
        .I3(\n_idx_reg_n_0_[3] ),
        .I4(\n_idx_reg_n_0_[5] ),
        .I5(\n_idx_reg_n_0_[4] ),
        .O(\c2_addr[6]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8BB88BBB8BB888B8)) 
    \c2_addr[7]_i_1 
       (.I0(in17[7]),
        .I1(state[1]),
        .I2(\c2_addr[8]_i_2_n_0 ),
        .I3(\n_idx_reg_n_0_[7] ),
        .I4(state[0]),
        .I5(\load_cnt_reg_n_0_[7] ),
        .O(c2_addr1_in[7]));
  LUT6 #(
    .INIT(64'hBBBB8BBB88888B88)) 
    \c2_addr[8]_i_1 
       (.I0(in17[8]),
        .I1(state[1]),
        .I2(\n_idx_reg_n_0_[8] ),
        .I3(\c2_addr[8]_i_2_n_0 ),
        .I4(\n_idx_reg_n_0_[7] ),
        .I5(c1_addr1_in[8]),
        .O(c2_addr1_in[8]));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT3 #(
    .INIT(8'h04)) 
    \c2_addr[8]_i_2 
       (.I0(\n_idx_reg_n_0_[6] ),
        .I1(state[0]),
        .I2(\c2_addr[6]_i_2_n_0 ),
        .O(\c2_addr[8]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0015FFFF0015FF00)) 
    \c2_addr[9]_i_1 
       (.I0(\tap_req_reg_n_0_[3] ),
        .I1(\tap_req_reg_n_0_[2] ),
        .I2(\c2_addr[9]_i_3_n_0 ),
        .I3(state[0]),
        .I4(state[1]),
        .I5(rel_valid_w),
        .O(\c2_addr[9]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h8BB8BBBB8BB88888)) 
    \c2_addr[9]_i_2 
       (.I0(in17[9]),
        .I1(state[1]),
        .I2(\n_idx_reg_n_0_[9] ),
        .I3(\c2_addr[9]_i_4_n_0 ),
        .I4(state[0]),
        .I5(\load_cnt_reg_n_0_[9] ),
        .O(c2_addr1_in[9]));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \c2_addr[9]_i_3 
       (.I0(\tap_req_reg_n_0_[1] ),
        .I1(\tap_req_reg_n_0_[0] ),
        .O(\c2_addr[9]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT4 #(
    .INIT(16'h0001)) 
    \c2_addr[9]_i_4 
       (.I0(\c2_addr[6]_i_2_n_0 ),
        .I1(\n_idx_reg_n_0_[7] ),
        .I2(\n_idx_reg_n_0_[8] ),
        .I3(\n_idx_reg_n_0_[6] ),
        .O(\c2_addr[9]_i_4_n_0 ));
  FDRE \c2_addr_reg[0] 
       (.C(s_axi_aclk),
        .CE(\c2_addr[9]_i_1_n_0 ),
        .D(c2_addr1_in[0]),
        .Q(\c2_addr_reg_n_0_[0] ),
        .R(SR));
  FDRE \c2_addr_reg[1] 
       (.C(s_axi_aclk),
        .CE(\c2_addr[9]_i_1_n_0 ),
        .D(c2_addr1_in[1]),
        .Q(\c2_addr_reg_n_0_[1] ),
        .R(SR));
  FDRE \c2_addr_reg[2] 
       (.C(s_axi_aclk),
        .CE(\c2_addr[9]_i_1_n_0 ),
        .D(c2_addr1_in[2]),
        .Q(\c2_addr_reg_n_0_[2] ),
        .R(SR));
  FDRE \c2_addr_reg[3] 
       (.C(s_axi_aclk),
        .CE(\c2_addr[9]_i_1_n_0 ),
        .D(c2_addr1_in[3]),
        .Q(\c2_addr_reg_n_0_[3] ),
        .R(SR));
  FDRE \c2_addr_reg[4] 
       (.C(s_axi_aclk),
        .CE(\c2_addr[9]_i_1_n_0 ),
        .D(c2_addr1_in[4]),
        .Q(\c2_addr_reg_n_0_[4] ),
        .R(SR));
  FDRE \c2_addr_reg[5] 
       (.C(s_axi_aclk),
        .CE(\c2_addr[9]_i_1_n_0 ),
        .D(c2_addr1_in[5]),
        .Q(\c2_addr_reg_n_0_[5] ),
        .R(SR));
  FDRE \c2_addr_reg[6] 
       (.C(s_axi_aclk),
        .CE(\c2_addr[9]_i_1_n_0 ),
        .D(c2_addr1_in[6]),
        .Q(\c2_addr_reg_n_0_[6] ),
        .R(SR));
  FDRE \c2_addr_reg[7] 
       (.C(s_axi_aclk),
        .CE(\c2_addr[9]_i_1_n_0 ),
        .D(c2_addr1_in[7]),
        .Q(\c2_addr_reg_n_0_[7] ),
        .R(SR));
  FDRE \c2_addr_reg[8] 
       (.C(s_axi_aclk),
        .CE(\c2_addr[9]_i_1_n_0 ),
        .D(c2_addr1_in[8]),
        .Q(\c2_addr_reg_n_0_[8] ),
        .R(SR));
  FDRE \c2_addr_reg[9] 
       (.C(s_axi_aclk),
        .CE(\c2_addr[9]_i_1_n_0 ),
        .D(c2_addr1_in[9]),
        .Q(\c2_addr_reg_n_0_[9] ),
        .R(SR));
  FDRE \c2_din_reg[0] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(D[0]),
        .Q(c2_din[0]),
        .R(SR));
  FDRE \c2_din_reg[10] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(D[10]),
        .Q(c2_din[10]),
        .R(SR));
  FDRE \c2_din_reg[11] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(D[11]),
        .Q(c2_din[11]),
        .R(SR));
  FDRE \c2_din_reg[12] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(D[12]),
        .Q(c2_din[12]),
        .R(SR));
  FDRE \c2_din_reg[13] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(D[13]),
        .Q(c2_din[13]),
        .R(SR));
  FDRE \c2_din_reg[14] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(D[14]),
        .Q(c2_din[14]),
        .R(SR));
  FDRE \c2_din_reg[15] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(D[15]),
        .Q(c2_din[15]),
        .R(SR));
  FDRE \c2_din_reg[16] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(D[16]),
        .Q(c2_din[16]),
        .R(SR));
  FDRE \c2_din_reg[17] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(D[17]),
        .Q(c2_din[17]),
        .R(SR));
  FDRE \c2_din_reg[18] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(D[18]),
        .Q(c2_din[18]),
        .R(SR));
  FDRE \c2_din_reg[19] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(D[19]),
        .Q(c2_din[19]),
        .R(SR));
  FDRE \c2_din_reg[1] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(D[1]),
        .Q(c2_din[1]),
        .R(SR));
  FDRE \c2_din_reg[20] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(D[20]),
        .Q(c2_din[20]),
        .R(SR));
  FDRE \c2_din_reg[21] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(D[21]),
        .Q(c2_din[21]),
        .R(SR));
  FDRE \c2_din_reg[22] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(D[22]),
        .Q(c2_din[22]),
        .R(SR));
  FDRE \c2_din_reg[23] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(D[23]),
        .Q(c2_din[23]),
        .R(SR));
  FDRE \c2_din_reg[24] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(D[24]),
        .Q(c2_din[24]),
        .R(SR));
  FDRE \c2_din_reg[25] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(D[25]),
        .Q(c2_din[25]),
        .R(SR));
  FDRE \c2_din_reg[26] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(D[26]),
        .Q(c2_din[26]),
        .R(SR));
  FDRE \c2_din_reg[27] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(D[27]),
        .Q(c2_din[27]),
        .R(SR));
  FDRE \c2_din_reg[28] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(D[28]),
        .Q(c2_din[28]),
        .R(SR));
  FDRE \c2_din_reg[29] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(D[29]),
        .Q(c2_din[29]),
        .R(SR));
  FDRE \c2_din_reg[2] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(D[2]),
        .Q(c2_din[2]),
        .R(SR));
  FDRE \c2_din_reg[30] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(D[30]),
        .Q(c2_din[30]),
        .R(SR));
  FDRE \c2_din_reg[31] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(D[31]),
        .Q(c2_din[31]),
        .R(SR));
  FDRE \c2_din_reg[32] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(D[32]),
        .Q(c2_din[32]),
        .R(SR));
  FDRE \c2_din_reg[33] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(D[33]),
        .Q(c2_din[33]),
        .R(SR));
  FDRE \c2_din_reg[34] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(D[34]),
        .Q(c2_din[34]),
        .R(SR));
  FDRE \c2_din_reg[35] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(D[35]),
        .Q(c2_din[35]),
        .R(SR));
  FDRE \c2_din_reg[36] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(D[36]),
        .Q(c2_din[36]),
        .R(SR));
  FDRE \c2_din_reg[37] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(D[37]),
        .Q(c2_din[37]),
        .R(SR));
  FDRE \c2_din_reg[38] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(D[38]),
        .Q(c2_din[38]),
        .R(SR));
  FDRE \c2_din_reg[39] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(D[39]),
        .Q(c2_din[39]),
        .R(SR));
  FDRE \c2_din_reg[3] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(D[3]),
        .Q(c2_din[3]),
        .R(SR));
  FDRE \c2_din_reg[40] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(D[40]),
        .Q(c2_din[40]),
        .R(SR));
  FDRE \c2_din_reg[41] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(D[41]),
        .Q(c2_din[41]),
        .R(SR));
  FDRE \c2_din_reg[42] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(D[42]),
        .Q(c2_din[42]),
        .R(SR));
  FDRE \c2_din_reg[43] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(D[43]),
        .Q(c2_din[43]),
        .R(SR));
  FDRE \c2_din_reg[44] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(D[44]),
        .Q(c2_din[44]),
        .R(SR));
  FDRE \c2_din_reg[45] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(D[45]),
        .Q(c2_din[45]),
        .R(SR));
  FDRE \c2_din_reg[46] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(D[46]),
        .Q(c2_din[46]),
        .R(SR));
  FDRE \c2_din_reg[47] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(D[47]),
        .Q(c2_din[47]),
        .R(SR));
  FDRE \c2_din_reg[48] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(D[48]),
        .Q(c2_din[48]),
        .R(SR));
  FDRE \c2_din_reg[49] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(D[49]),
        .Q(c2_din[49]),
        .R(SR));
  FDRE \c2_din_reg[4] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(D[4]),
        .Q(c2_din[4]),
        .R(SR));
  FDRE \c2_din_reg[50] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(D[50]),
        .Q(c2_din[50]),
        .R(SR));
  FDRE \c2_din_reg[51] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(D[51]),
        .Q(c2_din[51]),
        .R(SR));
  FDRE \c2_din_reg[5] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(D[5]),
        .Q(c2_din[5]),
        .R(SR));
  FDRE \c2_din_reg[6] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(D[6]),
        .Q(c2_din[6]),
        .R(SR));
  FDRE \c2_din_reg[7] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(D[7]),
        .Q(c2_din[7]),
        .R(SR));
  FDRE \c2_din_reg[8] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(D[8]),
        .Q(c2_din[8]),
        .R(SR));
  FDRE \c2_din_reg[9] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(D[9]),
        .Q(c2_din[9]),
        .R(SR));
  CARRY4 \c2s_acc1_inferred__0/i__carry 
       (.CI(1'b0),
        .CO({\c2s_acc1_inferred__0/i__carry_n_0 ,\c2s_acc1_inferred__0/i__carry_n_1 ,\c2s_acc1_inferred__0/i__carry_n_2 ,\c2s_acc1_inferred__0/i__carry_n_3 }),
        .CYINIT(1'b0),
        .DI({\c2s_acc_reg_n_0_[3] ,\c2s_acc_reg_n_0_[2] ,\c2s_acc_reg_n_0_[1] ,\c2s_acc_reg_n_0_[0] }),
        .O(c2s_acc1[3:0]),
        .S({u_c2_buf_n_13,u_c2_buf_n_14,u_c2_buf_n_15,u_c2_buf_n_16}));
  CARRY4 \c2s_acc1_inferred__0/i__carry__0 
       (.CI(\c2s_acc1_inferred__0/i__carry_n_0 ),
        .CO({\c2s_acc1_inferred__0/i__carry__0_n_0 ,\c2s_acc1_inferred__0/i__carry__0_n_1 ,\c2s_acc1_inferred__0/i__carry__0_n_2 ,\c2s_acc1_inferred__0/i__carry__0_n_3 }),
        .CYINIT(1'b0),
        .DI({\c2s_acc_reg_n_0_[7] ,\c2s_acc_reg_n_0_[6] ,\c2s_acc_reg_n_0_[5] ,\c2s_acc_reg_n_0_[4] }),
        .O(c2s_acc1[7:4]),
        .S({u_c2_buf_n_17,u_c2_buf_n_18,u_c2_buf_n_19,u_c2_buf_n_20}));
  CARRY4 \c2s_acc1_inferred__0/i__carry__1 
       (.CI(\c2s_acc1_inferred__0/i__carry__0_n_0 ),
        .CO({\c2s_acc1_inferred__0/i__carry__1_n_0 ,\c2s_acc1_inferred__0/i__carry__1_n_1 ,\c2s_acc1_inferred__0/i__carry__1_n_2 ,\c2s_acc1_inferred__0/i__carry__1_n_3 }),
        .CYINIT(1'b0),
        .DI({\c2s_acc_reg_n_0_[11] ,\c2s_acc_reg_n_0_[10] ,\c2s_acc_reg_n_0_[9] ,\c2s_acc_reg_n_0_[8] }),
        .O(c2s_acc1[11:8]),
        .S({u_c2_buf_n_21,u_c2_buf_n_22,u_c2_buf_n_23,u_c2_buf_n_24}));
  CARRY4 \c2s_acc1_inferred__0/i__carry__10 
       (.CI(\c2s_acc1_inferred__0/i__carry__9_n_0 ),
        .CO({\c2s_acc1_inferred__0/i__carry__10_n_0 ,\c2s_acc1_inferred__0/i__carry__10_n_1 ,\c2s_acc1_inferred__0/i__carry__10_n_2 ,\c2s_acc1_inferred__0/i__carry__10_n_3 }),
        .CYINIT(1'b0),
        .DI({\c2s_acc_reg_n_0_[47] ,\c2s_acc_reg_n_0_[46] ,\c2s_acc_reg_n_0_[45] ,\c2s_acc_reg_n_0_[44] }),
        .O(c2s_acc1[47:44]),
        .S({u_c2_buf_n_57,u_c2_buf_n_58,u_c2_buf_n_59,u_c2_buf_n_60}));
  CARRY4 \c2s_acc1_inferred__0/i__carry__11 
       (.CI(\c2s_acc1_inferred__0/i__carry__10_n_0 ),
        .CO({\NLW_c2s_acc1_inferred__0/i__carry__11_CO_UNCONNECTED [3],\c2s_acc1_inferred__0/i__carry__11_n_1 ,\c2s_acc1_inferred__0/i__carry__11_n_2 ,\c2s_acc1_inferred__0/i__carry__11_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,\c2s_acc_reg_n_0_[50] ,\c2s_acc_reg_n_0_[49] ,\c2s_acc_reg_n_0_[48] }),
        .O(c2s_acc1[51:48]),
        .S({u_c2_buf_n_9,u_c2_buf_n_10,u_c2_buf_n_11,u_c2_buf_n_12}));
  CARRY4 \c2s_acc1_inferred__0/i__carry__2 
       (.CI(\c2s_acc1_inferred__0/i__carry__1_n_0 ),
        .CO({\c2s_acc1_inferred__0/i__carry__2_n_0 ,\c2s_acc1_inferred__0/i__carry__2_n_1 ,\c2s_acc1_inferred__0/i__carry__2_n_2 ,\c2s_acc1_inferred__0/i__carry__2_n_3 }),
        .CYINIT(1'b0),
        .DI({\c2s_acc_reg_n_0_[15] ,\c2s_acc_reg_n_0_[14] ,\c2s_acc_reg_n_0_[13] ,\c2s_acc_reg_n_0_[12] }),
        .O(c2s_acc1[15:12]),
        .S({u_c2_buf_n_25,u_c2_buf_n_26,u_c2_buf_n_27,u_c2_buf_n_28}));
  CARRY4 \c2s_acc1_inferred__0/i__carry__3 
       (.CI(\c2s_acc1_inferred__0/i__carry__2_n_0 ),
        .CO({\c2s_acc1_inferred__0/i__carry__3_n_0 ,\c2s_acc1_inferred__0/i__carry__3_n_1 ,\c2s_acc1_inferred__0/i__carry__3_n_2 ,\c2s_acc1_inferred__0/i__carry__3_n_3 }),
        .CYINIT(1'b0),
        .DI({\c2s_acc_reg_n_0_[19] ,\c2s_acc_reg_n_0_[18] ,\c2s_acc_reg_n_0_[17] ,\c2s_acc_reg_n_0_[16] }),
        .O(c2s_acc1[19:16]),
        .S({u_c2_buf_n_29,u_c2_buf_n_30,u_c2_buf_n_31,u_c2_buf_n_32}));
  CARRY4 \c2s_acc1_inferred__0/i__carry__4 
       (.CI(\c2s_acc1_inferred__0/i__carry__3_n_0 ),
        .CO({\c2s_acc1_inferred__0/i__carry__4_n_0 ,\c2s_acc1_inferred__0/i__carry__4_n_1 ,\c2s_acc1_inferred__0/i__carry__4_n_2 ,\c2s_acc1_inferred__0/i__carry__4_n_3 }),
        .CYINIT(1'b0),
        .DI({\c2s_acc_reg_n_0_[23] ,\c2s_acc_reg_n_0_[22] ,\c2s_acc_reg_n_0_[21] ,\c2s_acc_reg_n_0_[20] }),
        .O(c2s_acc1[23:20]),
        .S({u_c2_buf_n_33,u_c2_buf_n_34,u_c2_buf_n_35,u_c2_buf_n_36}));
  CARRY4 \c2s_acc1_inferred__0/i__carry__5 
       (.CI(\c2s_acc1_inferred__0/i__carry__4_n_0 ),
        .CO({\c2s_acc1_inferred__0/i__carry__5_n_0 ,\c2s_acc1_inferred__0/i__carry__5_n_1 ,\c2s_acc1_inferred__0/i__carry__5_n_2 ,\c2s_acc1_inferred__0/i__carry__5_n_3 }),
        .CYINIT(1'b0),
        .DI({\c2s_acc_reg_n_0_[27] ,\c2s_acc_reg_n_0_[26] ,\c2s_acc_reg_n_0_[25] ,\c2s_acc_reg_n_0_[24] }),
        .O(c2s_acc1[27:24]),
        .S({u_c2_buf_n_37,u_c2_buf_n_38,u_c2_buf_n_39,u_c2_buf_n_40}));
  CARRY4 \c2s_acc1_inferred__0/i__carry__6 
       (.CI(\c2s_acc1_inferred__0/i__carry__5_n_0 ),
        .CO({\c2s_acc1_inferred__0/i__carry__6_n_0 ,\c2s_acc1_inferred__0/i__carry__6_n_1 ,\c2s_acc1_inferred__0/i__carry__6_n_2 ,\c2s_acc1_inferred__0/i__carry__6_n_3 }),
        .CYINIT(1'b0),
        .DI({\c2s_acc_reg_n_0_[31] ,\c2s_acc_reg_n_0_[30] ,\c2s_acc_reg_n_0_[29] ,\c2s_acc_reg_n_0_[28] }),
        .O(c2s_acc1[31:28]),
        .S({u_c2_buf_n_41,u_c2_buf_n_42,u_c2_buf_n_43,u_c2_buf_n_44}));
  CARRY4 \c2s_acc1_inferred__0/i__carry__7 
       (.CI(\c2s_acc1_inferred__0/i__carry__6_n_0 ),
        .CO({\c2s_acc1_inferred__0/i__carry__7_n_0 ,\c2s_acc1_inferred__0/i__carry__7_n_1 ,\c2s_acc1_inferred__0/i__carry__7_n_2 ,\c2s_acc1_inferred__0/i__carry__7_n_3 }),
        .CYINIT(1'b0),
        .DI({\c2s_acc_reg_n_0_[35] ,\c2s_acc_reg_n_0_[34] ,\c2s_acc_reg_n_0_[33] ,\c2s_acc_reg_n_0_[32] }),
        .O(c2s_acc1[35:32]),
        .S({u_c2_buf_n_45,u_c2_buf_n_46,u_c2_buf_n_47,u_c2_buf_n_48}));
  CARRY4 \c2s_acc1_inferred__0/i__carry__8 
       (.CI(\c2s_acc1_inferred__0/i__carry__7_n_0 ),
        .CO({\c2s_acc1_inferred__0/i__carry__8_n_0 ,\c2s_acc1_inferred__0/i__carry__8_n_1 ,\c2s_acc1_inferred__0/i__carry__8_n_2 ,\c2s_acc1_inferred__0/i__carry__8_n_3 }),
        .CYINIT(1'b0),
        .DI({\c2s_acc_reg_n_0_[39] ,\c2s_acc_reg_n_0_[38] ,\c2s_acc_reg_n_0_[37] ,\c2s_acc_reg_n_0_[36] }),
        .O(c2s_acc1[39:36]),
        .S({u_c2_buf_n_49,u_c2_buf_n_50,u_c2_buf_n_51,u_c2_buf_n_52}));
  CARRY4 \c2s_acc1_inferred__0/i__carry__9 
       (.CI(\c2s_acc1_inferred__0/i__carry__8_n_0 ),
        .CO({\c2s_acc1_inferred__0/i__carry__9_n_0 ,\c2s_acc1_inferred__0/i__carry__9_n_1 ,\c2s_acc1_inferred__0/i__carry__9_n_2 ,\c2s_acc1_inferred__0/i__carry__9_n_3 }),
        .CYINIT(1'b0),
        .DI({\c2s_acc_reg_n_0_[43] ,\c2s_acc_reg_n_0_[42] ,\c2s_acc_reg_n_0_[41] ,\c2s_acc_reg_n_0_[40] }),
        .O(c2s_acc1[43:40]),
        .S({u_c2_buf_n_53,u_c2_buf_n_54,u_c2_buf_n_55,u_c2_buf_n_56}));
  CARRY4 \c2s_acc1_inferred__1/i__carry 
       (.CI(1'b0),
        .CO({\c2s_acc1_inferred__1/i__carry_n_0 ,\c2s_acc1_inferred__1/i__carry_n_1 ,\c2s_acc1_inferred__1/i__carry_n_2 ,\c2s_acc1_inferred__1/i__carry_n_3 }),
        .CYINIT(1'b0),
        .DI({\c2s_acc_reg_n_0_[3] ,\c2s_acc_reg_n_0_[2] ,\c2s_acc_reg_n_0_[1] ,\c2s_acc_reg_n_0_[0] }),
        .O({c2s_acc10_out[3:1],\NLW_c2s_acc1_inferred__1/i__carry_O_UNCONNECTED [0]}),
        .S({u_c2_buf_n_61,u_c2_buf_n_62,u_c2_buf_n_63,u_c2_buf_n_64}));
  CARRY4 \c2s_acc1_inferred__1/i__carry__0 
       (.CI(\c2s_acc1_inferred__1/i__carry_n_0 ),
        .CO({\c2s_acc1_inferred__1/i__carry__0_n_0 ,\c2s_acc1_inferred__1/i__carry__0_n_1 ,\c2s_acc1_inferred__1/i__carry__0_n_2 ,\c2s_acc1_inferred__1/i__carry__0_n_3 }),
        .CYINIT(1'b0),
        .DI({\c2s_acc_reg_n_0_[7] ,\c2s_acc_reg_n_0_[6] ,\c2s_acc_reg_n_0_[5] ,\c2s_acc_reg_n_0_[4] }),
        .O(c2s_acc10_out[7:4]),
        .S({u_c2_buf_n_65,u_c2_buf_n_66,u_c2_buf_n_67,u_c2_buf_n_68}));
  CARRY4 \c2s_acc1_inferred__1/i__carry__1 
       (.CI(\c2s_acc1_inferred__1/i__carry__0_n_0 ),
        .CO({\c2s_acc1_inferred__1/i__carry__1_n_0 ,\c2s_acc1_inferred__1/i__carry__1_n_1 ,\c2s_acc1_inferred__1/i__carry__1_n_2 ,\c2s_acc1_inferred__1/i__carry__1_n_3 }),
        .CYINIT(1'b0),
        .DI({\c2s_acc_reg_n_0_[11] ,\c2s_acc_reg_n_0_[10] ,\c2s_acc_reg_n_0_[9] ,\c2s_acc_reg_n_0_[8] }),
        .O(c2s_acc10_out[11:8]),
        .S({u_c2_buf_n_69,u_c2_buf_n_70,u_c2_buf_n_71,u_c2_buf_n_72}));
  CARRY4 \c2s_acc1_inferred__1/i__carry__10 
       (.CI(\c2s_acc1_inferred__1/i__carry__9_n_0 ),
        .CO({\c2s_acc1_inferred__1/i__carry__10_n_0 ,\c2s_acc1_inferred__1/i__carry__10_n_1 ,\c2s_acc1_inferred__1/i__carry__10_n_2 ,\c2s_acc1_inferred__1/i__carry__10_n_3 }),
        .CYINIT(1'b0),
        .DI({\c2s_acc_reg_n_0_[47] ,\c2s_acc_reg_n_0_[46] ,\c2s_acc_reg_n_0_[45] ,\c2s_acc_reg_n_0_[44] }),
        .O(c2s_acc10_out[47:44]),
        .S({u_c2_buf_n_105,u_c2_buf_n_106,u_c2_buf_n_107,u_c2_buf_n_108}));
  CARRY4 \c2s_acc1_inferred__1/i__carry__11 
       (.CI(\c2s_acc1_inferred__1/i__carry__10_n_0 ),
        .CO({\NLW_c2s_acc1_inferred__1/i__carry__11_CO_UNCONNECTED [3],\c2s_acc1_inferred__1/i__carry__11_n_1 ,\c2s_acc1_inferred__1/i__carry__11_n_2 ,\c2s_acc1_inferred__1/i__carry__11_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,\c2s_acc_reg_n_0_[50] ,\c2s_acc_reg_n_0_[49] ,\c2s_acc_reg_n_0_[48] }),
        .O(c2s_acc10_out[51:48]),
        .S({u_c2_buf_n_5,u_c2_buf_n_6,u_c2_buf_n_7,u_c2_buf_n_8}));
  CARRY4 \c2s_acc1_inferred__1/i__carry__2 
       (.CI(\c2s_acc1_inferred__1/i__carry__1_n_0 ),
        .CO({\c2s_acc1_inferred__1/i__carry__2_n_0 ,\c2s_acc1_inferred__1/i__carry__2_n_1 ,\c2s_acc1_inferred__1/i__carry__2_n_2 ,\c2s_acc1_inferred__1/i__carry__2_n_3 }),
        .CYINIT(1'b0),
        .DI({\c2s_acc_reg_n_0_[15] ,\c2s_acc_reg_n_0_[14] ,\c2s_acc_reg_n_0_[13] ,\c2s_acc_reg_n_0_[12] }),
        .O(c2s_acc10_out[15:12]),
        .S({u_c2_buf_n_73,u_c2_buf_n_74,u_c2_buf_n_75,u_c2_buf_n_76}));
  CARRY4 \c2s_acc1_inferred__1/i__carry__3 
       (.CI(\c2s_acc1_inferred__1/i__carry__2_n_0 ),
        .CO({\c2s_acc1_inferred__1/i__carry__3_n_0 ,\c2s_acc1_inferred__1/i__carry__3_n_1 ,\c2s_acc1_inferred__1/i__carry__3_n_2 ,\c2s_acc1_inferred__1/i__carry__3_n_3 }),
        .CYINIT(1'b0),
        .DI({\c2s_acc_reg_n_0_[19] ,\c2s_acc_reg_n_0_[18] ,\c2s_acc_reg_n_0_[17] ,\c2s_acc_reg_n_0_[16] }),
        .O(c2s_acc10_out[19:16]),
        .S({u_c2_buf_n_77,u_c2_buf_n_78,u_c2_buf_n_79,u_c2_buf_n_80}));
  CARRY4 \c2s_acc1_inferred__1/i__carry__4 
       (.CI(\c2s_acc1_inferred__1/i__carry__3_n_0 ),
        .CO({\c2s_acc1_inferred__1/i__carry__4_n_0 ,\c2s_acc1_inferred__1/i__carry__4_n_1 ,\c2s_acc1_inferred__1/i__carry__4_n_2 ,\c2s_acc1_inferred__1/i__carry__4_n_3 }),
        .CYINIT(1'b0),
        .DI({\c2s_acc_reg_n_0_[23] ,\c2s_acc_reg_n_0_[22] ,\c2s_acc_reg_n_0_[21] ,\c2s_acc_reg_n_0_[20] }),
        .O(c2s_acc10_out[23:20]),
        .S({u_c2_buf_n_81,u_c2_buf_n_82,u_c2_buf_n_83,u_c2_buf_n_84}));
  CARRY4 \c2s_acc1_inferred__1/i__carry__5 
       (.CI(\c2s_acc1_inferred__1/i__carry__4_n_0 ),
        .CO({\c2s_acc1_inferred__1/i__carry__5_n_0 ,\c2s_acc1_inferred__1/i__carry__5_n_1 ,\c2s_acc1_inferred__1/i__carry__5_n_2 ,\c2s_acc1_inferred__1/i__carry__5_n_3 }),
        .CYINIT(1'b0),
        .DI({\c2s_acc_reg_n_0_[27] ,\c2s_acc_reg_n_0_[26] ,\c2s_acc_reg_n_0_[25] ,\c2s_acc_reg_n_0_[24] }),
        .O(c2s_acc10_out[27:24]),
        .S({u_c2_buf_n_85,u_c2_buf_n_86,u_c2_buf_n_87,u_c2_buf_n_88}));
  CARRY4 \c2s_acc1_inferred__1/i__carry__6 
       (.CI(\c2s_acc1_inferred__1/i__carry__5_n_0 ),
        .CO({\c2s_acc1_inferred__1/i__carry__6_n_0 ,\c2s_acc1_inferred__1/i__carry__6_n_1 ,\c2s_acc1_inferred__1/i__carry__6_n_2 ,\c2s_acc1_inferred__1/i__carry__6_n_3 }),
        .CYINIT(1'b0),
        .DI({\c2s_acc_reg_n_0_[31] ,\c2s_acc_reg_n_0_[30] ,\c2s_acc_reg_n_0_[29] ,\c2s_acc_reg_n_0_[28] }),
        .O(c2s_acc10_out[31:28]),
        .S({u_c2_buf_n_89,u_c2_buf_n_90,u_c2_buf_n_91,u_c2_buf_n_92}));
  CARRY4 \c2s_acc1_inferred__1/i__carry__7 
       (.CI(\c2s_acc1_inferred__1/i__carry__6_n_0 ),
        .CO({\c2s_acc1_inferred__1/i__carry__7_n_0 ,\c2s_acc1_inferred__1/i__carry__7_n_1 ,\c2s_acc1_inferred__1/i__carry__7_n_2 ,\c2s_acc1_inferred__1/i__carry__7_n_3 }),
        .CYINIT(1'b0),
        .DI({\c2s_acc_reg_n_0_[35] ,\c2s_acc_reg_n_0_[34] ,\c2s_acc_reg_n_0_[33] ,\c2s_acc_reg_n_0_[32] }),
        .O(c2s_acc10_out[35:32]),
        .S({u_c2_buf_n_93,u_c2_buf_n_94,u_c2_buf_n_95,u_c2_buf_n_96}));
  CARRY4 \c2s_acc1_inferred__1/i__carry__8 
       (.CI(\c2s_acc1_inferred__1/i__carry__7_n_0 ),
        .CO({\c2s_acc1_inferred__1/i__carry__8_n_0 ,\c2s_acc1_inferred__1/i__carry__8_n_1 ,\c2s_acc1_inferred__1/i__carry__8_n_2 ,\c2s_acc1_inferred__1/i__carry__8_n_3 }),
        .CYINIT(1'b0),
        .DI({\c2s_acc_reg_n_0_[39] ,\c2s_acc_reg_n_0_[38] ,\c2s_acc_reg_n_0_[37] ,\c2s_acc_reg_n_0_[36] }),
        .O(c2s_acc10_out[39:36]),
        .S({u_c2_buf_n_97,u_c2_buf_n_98,u_c2_buf_n_99,u_c2_buf_n_100}));
  CARRY4 \c2s_acc1_inferred__1/i__carry__9 
       (.CI(\c2s_acc1_inferred__1/i__carry__8_n_0 ),
        .CO({\c2s_acc1_inferred__1/i__carry__9_n_0 ,\c2s_acc1_inferred__1/i__carry__9_n_1 ,\c2s_acc1_inferred__1/i__carry__9_n_2 ,\c2s_acc1_inferred__1/i__carry__9_n_3 }),
        .CYINIT(1'b0),
        .DI({\c2s_acc_reg_n_0_[43] ,\c2s_acc_reg_n_0_[42] ,\c2s_acc_reg_n_0_[41] ,\c2s_acc_reg_n_0_[40] }),
        .O(c2s_acc10_out[43:40]),
        .S({u_c2_buf_n_101,u_c2_buf_n_102,u_c2_buf_n_103,u_c2_buf_n_104}));
  LUT6 #(
    .INIT(64'h82BEBE8200000000)) 
    \c2s_acc[0]_i_1 
       (.I0(c2s_acc1[0]),
        .I1(sgn_d2),
        .I2(neg_d2_reg_n_0),
        .I3(c2_dout),
        .I4(\c2s_acc_reg_n_0_[0] ),
        .I5(state[1]),
        .O(\c2s_acc[0]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hBE820000)) 
    \c2s_acc[10]_i_1 
       (.I0(c2s_acc1[10]),
        .I1(sgn_d2),
        .I2(neg_d2_reg_n_0),
        .I3(c2s_acc10_out[10]),
        .I4(state[1]),
        .O(\c2s_acc[10]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hBE820000)) 
    \c2s_acc[11]_i_1 
       (.I0(c2s_acc1[11]),
        .I1(sgn_d2),
        .I2(neg_d2_reg_n_0),
        .I3(c2s_acc10_out[11]),
        .I4(state[1]),
        .O(\c2s_acc[11]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hBE820000)) 
    \c2s_acc[12]_i_1 
       (.I0(c2s_acc1[12]),
        .I1(sgn_d2),
        .I2(neg_d2_reg_n_0),
        .I3(c2s_acc10_out[12]),
        .I4(state[1]),
        .O(\c2s_acc[12]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hBE820000)) 
    \c2s_acc[13]_i_1 
       (.I0(c2s_acc1[13]),
        .I1(sgn_d2),
        .I2(neg_d2_reg_n_0),
        .I3(c2s_acc10_out[13]),
        .I4(state[1]),
        .O(\c2s_acc[13]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hBE820000)) 
    \c2s_acc[14]_i_1 
       (.I0(c2s_acc1[14]),
        .I1(sgn_d2),
        .I2(neg_d2_reg_n_0),
        .I3(c2s_acc10_out[14]),
        .I4(state[1]),
        .O(\c2s_acc[14]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hBE820000)) 
    \c2s_acc[15]_i_1 
       (.I0(c2s_acc1[15]),
        .I1(sgn_d2),
        .I2(neg_d2_reg_n_0),
        .I3(c2s_acc10_out[15]),
        .I4(state[1]),
        .O(\c2s_acc[15]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hBE820000)) 
    \c2s_acc[16]_i_1 
       (.I0(c2s_acc1[16]),
        .I1(sgn_d2),
        .I2(neg_d2_reg_n_0),
        .I3(c2s_acc10_out[16]),
        .I4(state[1]),
        .O(\c2s_acc[16]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hBE820000)) 
    \c2s_acc[17]_i_1 
       (.I0(c2s_acc1[17]),
        .I1(sgn_d2),
        .I2(neg_d2_reg_n_0),
        .I3(c2s_acc10_out[17]),
        .I4(state[1]),
        .O(\c2s_acc[17]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hBE820000)) 
    \c2s_acc[18]_i_1 
       (.I0(c2s_acc1[18]),
        .I1(sgn_d2),
        .I2(neg_d2_reg_n_0),
        .I3(c2s_acc10_out[18]),
        .I4(state[1]),
        .O(\c2s_acc[18]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hBE820000)) 
    \c2s_acc[19]_i_1 
       (.I0(c2s_acc1[19]),
        .I1(sgn_d2),
        .I2(neg_d2_reg_n_0),
        .I3(c2s_acc10_out[19]),
        .I4(state[1]),
        .O(\c2s_acc[19]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hBE820000)) 
    \c2s_acc[1]_i_1 
       (.I0(c2s_acc1[1]),
        .I1(sgn_d2),
        .I2(neg_d2_reg_n_0),
        .I3(c2s_acc10_out[1]),
        .I4(state[1]),
        .O(\c2s_acc[1]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hBE820000)) 
    \c2s_acc[20]_i_1 
       (.I0(c2s_acc1[20]),
        .I1(sgn_d2),
        .I2(neg_d2_reg_n_0),
        .I3(c2s_acc10_out[20]),
        .I4(state[1]),
        .O(\c2s_acc[20]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hBE820000)) 
    \c2s_acc[21]_i_1 
       (.I0(c2s_acc1[21]),
        .I1(sgn_d2),
        .I2(neg_d2_reg_n_0),
        .I3(c2s_acc10_out[21]),
        .I4(state[1]),
        .O(\c2s_acc[21]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hBE820000)) 
    \c2s_acc[22]_i_1 
       (.I0(c2s_acc1[22]),
        .I1(sgn_d2),
        .I2(neg_d2_reg_n_0),
        .I3(c2s_acc10_out[22]),
        .I4(state[1]),
        .O(\c2s_acc[22]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hBE820000)) 
    \c2s_acc[23]_i_1 
       (.I0(c2s_acc1[23]),
        .I1(sgn_d2),
        .I2(neg_d2_reg_n_0),
        .I3(c2s_acc10_out[23]),
        .I4(state[1]),
        .O(\c2s_acc[23]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hBE820000)) 
    \c2s_acc[24]_i_1 
       (.I0(c2s_acc1[24]),
        .I1(sgn_d2),
        .I2(neg_d2_reg_n_0),
        .I3(c2s_acc10_out[24]),
        .I4(state[1]),
        .O(\c2s_acc[24]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hBE820000)) 
    \c2s_acc[25]_i_1 
       (.I0(c2s_acc1[25]),
        .I1(sgn_d2),
        .I2(neg_d2_reg_n_0),
        .I3(c2s_acc10_out[25]),
        .I4(state[1]),
        .O(\c2s_acc[25]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hBE820000)) 
    \c2s_acc[26]_i_1 
       (.I0(c2s_acc1[26]),
        .I1(sgn_d2),
        .I2(neg_d2_reg_n_0),
        .I3(c2s_acc10_out[26]),
        .I4(state[1]),
        .O(\c2s_acc[26]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hBE820000)) 
    \c2s_acc[27]_i_1 
       (.I0(c2s_acc1[27]),
        .I1(sgn_d2),
        .I2(neg_d2_reg_n_0),
        .I3(c2s_acc10_out[27]),
        .I4(state[1]),
        .O(\c2s_acc[27]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hBE820000)) 
    \c2s_acc[28]_i_1 
       (.I0(c2s_acc1[28]),
        .I1(sgn_d2),
        .I2(neg_d2_reg_n_0),
        .I3(c2s_acc10_out[28]),
        .I4(state[1]),
        .O(\c2s_acc[28]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hBE820000)) 
    \c2s_acc[29]_i_1 
       (.I0(c2s_acc1[29]),
        .I1(sgn_d2),
        .I2(neg_d2_reg_n_0),
        .I3(c2s_acc10_out[29]),
        .I4(state[1]),
        .O(\c2s_acc[29]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hBE820000)) 
    \c2s_acc[2]_i_1 
       (.I0(c2s_acc1[2]),
        .I1(sgn_d2),
        .I2(neg_d2_reg_n_0),
        .I3(c2s_acc10_out[2]),
        .I4(state[1]),
        .O(\c2s_acc[2]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hBE820000)) 
    \c2s_acc[30]_i_1 
       (.I0(c2s_acc1[30]),
        .I1(sgn_d2),
        .I2(neg_d2_reg_n_0),
        .I3(c2s_acc10_out[30]),
        .I4(state[1]),
        .O(\c2s_acc[30]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hBE820000)) 
    \c2s_acc[31]_i_1 
       (.I0(c2s_acc1[31]),
        .I1(sgn_d2),
        .I2(neg_d2_reg_n_0),
        .I3(c2s_acc10_out[31]),
        .I4(state[1]),
        .O(\c2s_acc[31]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hBE820000)) 
    \c2s_acc[32]_i_1 
       (.I0(c2s_acc1[32]),
        .I1(sgn_d2),
        .I2(neg_d2_reg_n_0),
        .I3(c2s_acc10_out[32]),
        .I4(state[1]),
        .O(\c2s_acc[32]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hBE820000)) 
    \c2s_acc[33]_i_1 
       (.I0(c2s_acc1[33]),
        .I1(sgn_d2),
        .I2(neg_d2_reg_n_0),
        .I3(c2s_acc10_out[33]),
        .I4(state[1]),
        .O(\c2s_acc[33]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hBE820000)) 
    \c2s_acc[34]_i_1 
       (.I0(c2s_acc1[34]),
        .I1(sgn_d2),
        .I2(neg_d2_reg_n_0),
        .I3(c2s_acc10_out[34]),
        .I4(state[1]),
        .O(\c2s_acc[34]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hBE820000)) 
    \c2s_acc[35]_i_1 
       (.I0(c2s_acc1[35]),
        .I1(sgn_d2),
        .I2(neg_d2_reg_n_0),
        .I3(c2s_acc10_out[35]),
        .I4(state[1]),
        .O(\c2s_acc[35]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hBE820000)) 
    \c2s_acc[36]_i_1 
       (.I0(c2s_acc1[36]),
        .I1(sgn_d2),
        .I2(neg_d2_reg_n_0),
        .I3(c2s_acc10_out[36]),
        .I4(state[1]),
        .O(\c2s_acc[36]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hCAAC000000000000)) 
    \c2s_acc[37]_i_1 
       (.I0(c2s_acc10_out[37]),
        .I1(c2s_acc1[37]),
        .I2(sgn_d2),
        .I3(neg_d2_reg_n_0),
        .I4(state[1]),
        .I5(\c2s_acc[51]_i_3_n_0 ),
        .O(c2s_acc[37]));
  LUT6 #(
    .INIT(64'hCAAC000000000000)) 
    \c2s_acc[38]_i_1 
       (.I0(c2s_acc10_out[38]),
        .I1(c2s_acc1[38]),
        .I2(sgn_d2),
        .I3(neg_d2_reg_n_0),
        .I4(state[1]),
        .I5(\c2s_acc[51]_i_3_n_0 ),
        .O(c2s_acc[38]));
  LUT6 #(
    .INIT(64'hCAAC000000000000)) 
    \c2s_acc[39]_i_1 
       (.I0(c2s_acc10_out[39]),
        .I1(c2s_acc1[39]),
        .I2(sgn_d2),
        .I3(neg_d2_reg_n_0),
        .I4(state[1]),
        .I5(\c2s_acc[51]_i_3_n_0 ),
        .O(c2s_acc[39]));
  LUT5 #(
    .INIT(32'hBE820000)) 
    \c2s_acc[3]_i_1 
       (.I0(c2s_acc1[3]),
        .I1(sgn_d2),
        .I2(neg_d2_reg_n_0),
        .I3(c2s_acc10_out[3]),
        .I4(state[1]),
        .O(\c2s_acc[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hCAAC000000000000)) 
    \c2s_acc[40]_i_1 
       (.I0(c2s_acc10_out[40]),
        .I1(c2s_acc1[40]),
        .I2(sgn_d2),
        .I3(neg_d2_reg_n_0),
        .I4(state[1]),
        .I5(\c2s_acc[51]_i_3_n_0 ),
        .O(c2s_acc[40]));
  LUT6 #(
    .INIT(64'hCAAC000000000000)) 
    \c2s_acc[41]_i_1 
       (.I0(c2s_acc10_out[41]),
        .I1(c2s_acc1[41]),
        .I2(sgn_d2),
        .I3(neg_d2_reg_n_0),
        .I4(state[1]),
        .I5(\c2s_acc[51]_i_3_n_0 ),
        .O(c2s_acc[41]));
  LUT6 #(
    .INIT(64'hCAAC000000000000)) 
    \c2s_acc[42]_i_1 
       (.I0(c2s_acc10_out[42]),
        .I1(c2s_acc1[42]),
        .I2(sgn_d2),
        .I3(neg_d2_reg_n_0),
        .I4(state[1]),
        .I5(\c2s_acc[51]_i_3_n_0 ),
        .O(c2s_acc[42]));
  LUT6 #(
    .INIT(64'hCAAC000000000000)) 
    \c2s_acc[43]_i_1 
       (.I0(c2s_acc10_out[43]),
        .I1(c2s_acc1[43]),
        .I2(sgn_d2),
        .I3(neg_d2_reg_n_0),
        .I4(state[1]),
        .I5(\c2s_acc[51]_i_3_n_0 ),
        .O(c2s_acc[43]));
  LUT6 #(
    .INIT(64'hCAAC000000000000)) 
    \c2s_acc[44]_i_1 
       (.I0(c2s_acc10_out[44]),
        .I1(c2s_acc1[44]),
        .I2(sgn_d2),
        .I3(neg_d2_reg_n_0),
        .I4(state[1]),
        .I5(\c2s_acc[51]_i_3_n_0 ),
        .O(c2s_acc[44]));
  LUT6 #(
    .INIT(64'hCAAC000000000000)) 
    \c2s_acc[45]_i_1 
       (.I0(c2s_acc10_out[45]),
        .I1(c2s_acc1[45]),
        .I2(sgn_d2),
        .I3(neg_d2_reg_n_0),
        .I4(state[1]),
        .I5(\c2s_acc[51]_i_3_n_0 ),
        .O(c2s_acc[45]));
  LUT6 #(
    .INIT(64'hCAAC000000000000)) 
    \c2s_acc[46]_i_1 
       (.I0(c2s_acc10_out[46]),
        .I1(c2s_acc1[46]),
        .I2(sgn_d2),
        .I3(neg_d2_reg_n_0),
        .I4(state[1]),
        .I5(\c2s_acc[51]_i_3_n_0 ),
        .O(c2s_acc[46]));
  LUT6 #(
    .INIT(64'hCAAC000000000000)) 
    \c2s_acc[47]_i_1 
       (.I0(c2s_acc10_out[47]),
        .I1(c2s_acc1[47]),
        .I2(sgn_d2),
        .I3(neg_d2_reg_n_0),
        .I4(state[1]),
        .I5(\c2s_acc[51]_i_3_n_0 ),
        .O(c2s_acc[47]));
  LUT5 #(
    .INIT(32'hBE820000)) 
    \c2s_acc[4]_i_1 
       (.I0(c2s_acc1[4]),
        .I1(sgn_d2),
        .I2(neg_d2_reg_n_0),
        .I3(c2s_acc10_out[4]),
        .I4(state[1]),
        .O(\c2s_acc[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h6666666666666664)) 
    \c2s_acc[51]_i_1 
       (.I0(state[1]),
        .I1(state[0]),
        .I2(\tap_req_reg_n_0_[3] ),
        .I3(\tap_req_reg_n_0_[2] ),
        .I4(\tap_req_reg_n_0_[0] ),
        .I5(\tap_req_reg_n_0_[1] ),
        .O(\c2s_acc[51]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \c2s_acc[51]_i_3 
       (.I0(\c2s_acc_reg[48]_0 ),
        .I1(\c2s_acc_reg[48]_1 ),
        .O(\c2s_acc[51]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hBE820000)) 
    \c2s_acc[5]_i_1 
       (.I0(c2s_acc1[5]),
        .I1(sgn_d2),
        .I2(neg_d2_reg_n_0),
        .I3(c2s_acc10_out[5]),
        .I4(state[1]),
        .O(\c2s_acc[5]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hBE820000)) 
    \c2s_acc[6]_i_1 
       (.I0(c2s_acc1[6]),
        .I1(sgn_d2),
        .I2(neg_d2_reg_n_0),
        .I3(c2s_acc10_out[6]),
        .I4(state[1]),
        .O(\c2s_acc[6]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hBE820000)) 
    \c2s_acc[7]_i_1 
       (.I0(c2s_acc1[7]),
        .I1(sgn_d2),
        .I2(neg_d2_reg_n_0),
        .I3(c2s_acc10_out[7]),
        .I4(state[1]),
        .O(\c2s_acc[7]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hBE820000)) 
    \c2s_acc[8]_i_1 
       (.I0(c2s_acc1[8]),
        .I1(sgn_d2),
        .I2(neg_d2_reg_n_0),
        .I3(c2s_acc10_out[8]),
        .I4(state[1]),
        .O(\c2s_acc[8]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hBE820000)) 
    \c2s_acc[9]_i_1 
       (.I0(c2s_acc1[9]),
        .I1(sgn_d2),
        .I2(neg_d2_reg_n_0),
        .I3(c2s_acc10_out[9]),
        .I4(state[1]),
        .O(\c2s_acc[9]_i_1_n_0 ));
  FDRE \c2s_acc_reg[0] 
       (.C(s_axi_aclk),
        .CE(\c2s_acc[51]_i_1_n_0 ),
        .D(\c2s_acc[0]_i_1_n_0 ),
        .Q(\c2s_acc_reg_n_0_[0] ),
        .R(SR));
  FDRE \c2s_acc_reg[10] 
       (.C(s_axi_aclk),
        .CE(\c2s_acc[51]_i_1_n_0 ),
        .D(\c2s_acc[10]_i_1_n_0 ),
        .Q(\c2s_acc_reg_n_0_[10] ),
        .R(SR));
  FDRE \c2s_acc_reg[11] 
       (.C(s_axi_aclk),
        .CE(\c2s_acc[51]_i_1_n_0 ),
        .D(\c2s_acc[11]_i_1_n_0 ),
        .Q(\c2s_acc_reg_n_0_[11] ),
        .R(SR));
  FDRE \c2s_acc_reg[12] 
       (.C(s_axi_aclk),
        .CE(\c2s_acc[51]_i_1_n_0 ),
        .D(\c2s_acc[12]_i_1_n_0 ),
        .Q(\c2s_acc_reg_n_0_[12] ),
        .R(SR));
  FDRE \c2s_acc_reg[13] 
       (.C(s_axi_aclk),
        .CE(\c2s_acc[51]_i_1_n_0 ),
        .D(\c2s_acc[13]_i_1_n_0 ),
        .Q(\c2s_acc_reg_n_0_[13] ),
        .R(SR));
  FDRE \c2s_acc_reg[14] 
       (.C(s_axi_aclk),
        .CE(\c2s_acc[51]_i_1_n_0 ),
        .D(\c2s_acc[14]_i_1_n_0 ),
        .Q(\c2s_acc_reg_n_0_[14] ),
        .R(SR));
  FDRE \c2s_acc_reg[15] 
       (.C(s_axi_aclk),
        .CE(\c2s_acc[51]_i_1_n_0 ),
        .D(\c2s_acc[15]_i_1_n_0 ),
        .Q(\c2s_acc_reg_n_0_[15] ),
        .R(SR));
  FDRE \c2s_acc_reg[16] 
       (.C(s_axi_aclk),
        .CE(\c2s_acc[51]_i_1_n_0 ),
        .D(\c2s_acc[16]_i_1_n_0 ),
        .Q(\c2s_acc_reg_n_0_[16] ),
        .R(SR));
  FDRE \c2s_acc_reg[17] 
       (.C(s_axi_aclk),
        .CE(\c2s_acc[51]_i_1_n_0 ),
        .D(\c2s_acc[17]_i_1_n_0 ),
        .Q(\c2s_acc_reg_n_0_[17] ),
        .R(SR));
  FDRE \c2s_acc_reg[18] 
       (.C(s_axi_aclk),
        .CE(\c2s_acc[51]_i_1_n_0 ),
        .D(\c2s_acc[18]_i_1_n_0 ),
        .Q(\c2s_acc_reg_n_0_[18] ),
        .R(SR));
  FDRE \c2s_acc_reg[19] 
       (.C(s_axi_aclk),
        .CE(\c2s_acc[51]_i_1_n_0 ),
        .D(\c2s_acc[19]_i_1_n_0 ),
        .Q(\c2s_acc_reg_n_0_[19] ),
        .R(SR));
  FDRE \c2s_acc_reg[1] 
       (.C(s_axi_aclk),
        .CE(\c2s_acc[51]_i_1_n_0 ),
        .D(\c2s_acc[1]_i_1_n_0 ),
        .Q(\c2s_acc_reg_n_0_[1] ),
        .R(SR));
  FDRE \c2s_acc_reg[20] 
       (.C(s_axi_aclk),
        .CE(\c2s_acc[51]_i_1_n_0 ),
        .D(\c2s_acc[20]_i_1_n_0 ),
        .Q(\c2s_acc_reg_n_0_[20] ),
        .R(SR));
  FDRE \c2s_acc_reg[21] 
       (.C(s_axi_aclk),
        .CE(\c2s_acc[51]_i_1_n_0 ),
        .D(\c2s_acc[21]_i_1_n_0 ),
        .Q(\c2s_acc_reg_n_0_[21] ),
        .R(SR));
  FDRE \c2s_acc_reg[22] 
       (.C(s_axi_aclk),
        .CE(\c2s_acc[51]_i_1_n_0 ),
        .D(\c2s_acc[22]_i_1_n_0 ),
        .Q(\c2s_acc_reg_n_0_[22] ),
        .R(SR));
  FDRE \c2s_acc_reg[23] 
       (.C(s_axi_aclk),
        .CE(\c2s_acc[51]_i_1_n_0 ),
        .D(\c2s_acc[23]_i_1_n_0 ),
        .Q(\c2s_acc_reg_n_0_[23] ),
        .R(SR));
  FDRE \c2s_acc_reg[24] 
       (.C(s_axi_aclk),
        .CE(\c2s_acc[51]_i_1_n_0 ),
        .D(\c2s_acc[24]_i_1_n_0 ),
        .Q(\c2s_acc_reg_n_0_[24] ),
        .R(SR));
  FDRE \c2s_acc_reg[25] 
       (.C(s_axi_aclk),
        .CE(\c2s_acc[51]_i_1_n_0 ),
        .D(\c2s_acc[25]_i_1_n_0 ),
        .Q(\c2s_acc_reg_n_0_[25] ),
        .R(SR));
  FDRE \c2s_acc_reg[26] 
       (.C(s_axi_aclk),
        .CE(\c2s_acc[51]_i_1_n_0 ),
        .D(\c2s_acc[26]_i_1_n_0 ),
        .Q(\c2s_acc_reg_n_0_[26] ),
        .R(SR));
  FDRE \c2s_acc_reg[27] 
       (.C(s_axi_aclk),
        .CE(\c2s_acc[51]_i_1_n_0 ),
        .D(\c2s_acc[27]_i_1_n_0 ),
        .Q(\c2s_acc_reg_n_0_[27] ),
        .R(SR));
  FDRE \c2s_acc_reg[28] 
       (.C(s_axi_aclk),
        .CE(\c2s_acc[51]_i_1_n_0 ),
        .D(\c2s_acc[28]_i_1_n_0 ),
        .Q(\c2s_acc_reg_n_0_[28] ),
        .R(SR));
  FDRE \c2s_acc_reg[29] 
       (.C(s_axi_aclk),
        .CE(\c2s_acc[51]_i_1_n_0 ),
        .D(\c2s_acc[29]_i_1_n_0 ),
        .Q(\c2s_acc_reg_n_0_[29] ),
        .R(SR));
  FDRE \c2s_acc_reg[2] 
       (.C(s_axi_aclk),
        .CE(\c2s_acc[51]_i_1_n_0 ),
        .D(\c2s_acc[2]_i_1_n_0 ),
        .Q(\c2s_acc_reg_n_0_[2] ),
        .R(SR));
  FDRE \c2s_acc_reg[30] 
       (.C(s_axi_aclk),
        .CE(\c2s_acc[51]_i_1_n_0 ),
        .D(\c2s_acc[30]_i_1_n_0 ),
        .Q(\c2s_acc_reg_n_0_[30] ),
        .R(SR));
  FDRE \c2s_acc_reg[31] 
       (.C(s_axi_aclk),
        .CE(\c2s_acc[51]_i_1_n_0 ),
        .D(\c2s_acc[31]_i_1_n_0 ),
        .Q(\c2s_acc_reg_n_0_[31] ),
        .R(SR));
  FDRE \c2s_acc_reg[32] 
       (.C(s_axi_aclk),
        .CE(\c2s_acc[51]_i_1_n_0 ),
        .D(\c2s_acc[32]_i_1_n_0 ),
        .Q(\c2s_acc_reg_n_0_[32] ),
        .R(SR));
  FDRE \c2s_acc_reg[33] 
       (.C(s_axi_aclk),
        .CE(\c2s_acc[51]_i_1_n_0 ),
        .D(\c2s_acc[33]_i_1_n_0 ),
        .Q(\c2s_acc_reg_n_0_[33] ),
        .R(SR));
  FDRE \c2s_acc_reg[34] 
       (.C(s_axi_aclk),
        .CE(\c2s_acc[51]_i_1_n_0 ),
        .D(\c2s_acc[34]_i_1_n_0 ),
        .Q(\c2s_acc_reg_n_0_[34] ),
        .R(SR));
  FDRE \c2s_acc_reg[35] 
       (.C(s_axi_aclk),
        .CE(\c2s_acc[51]_i_1_n_0 ),
        .D(\c2s_acc[35]_i_1_n_0 ),
        .Q(\c2s_acc_reg_n_0_[35] ),
        .R(SR));
  FDRE \c2s_acc_reg[36] 
       (.C(s_axi_aclk),
        .CE(\c2s_acc[51]_i_1_n_0 ),
        .D(\c2s_acc[36]_i_1_n_0 ),
        .Q(\c2s_acc_reg_n_0_[36] ),
        .R(SR));
  FDRE \c2s_acc_reg[37] 
       (.C(s_axi_aclk),
        .CE(\c2s_acc[51]_i_1_n_0 ),
        .D(c2s_acc[37]),
        .Q(\c2s_acc_reg_n_0_[37] ),
        .R(SR));
  FDRE \c2s_acc_reg[38] 
       (.C(s_axi_aclk),
        .CE(\c2s_acc[51]_i_1_n_0 ),
        .D(c2s_acc[38]),
        .Q(\c2s_acc_reg_n_0_[38] ),
        .R(SR));
  FDRE \c2s_acc_reg[39] 
       (.C(s_axi_aclk),
        .CE(\c2s_acc[51]_i_1_n_0 ),
        .D(c2s_acc[39]),
        .Q(\c2s_acc_reg_n_0_[39] ),
        .R(SR));
  FDRE \c2s_acc_reg[3] 
       (.C(s_axi_aclk),
        .CE(\c2s_acc[51]_i_1_n_0 ),
        .D(\c2s_acc[3]_i_1_n_0 ),
        .Q(\c2s_acc_reg_n_0_[3] ),
        .R(SR));
  FDRE \c2s_acc_reg[40] 
       (.C(s_axi_aclk),
        .CE(\c2s_acc[51]_i_1_n_0 ),
        .D(c2s_acc[40]),
        .Q(\c2s_acc_reg_n_0_[40] ),
        .R(SR));
  FDRE \c2s_acc_reg[41] 
       (.C(s_axi_aclk),
        .CE(\c2s_acc[51]_i_1_n_0 ),
        .D(c2s_acc[41]),
        .Q(\c2s_acc_reg_n_0_[41] ),
        .R(SR));
  FDRE \c2s_acc_reg[42] 
       (.C(s_axi_aclk),
        .CE(\c2s_acc[51]_i_1_n_0 ),
        .D(c2s_acc[42]),
        .Q(\c2s_acc_reg_n_0_[42] ),
        .R(SR));
  FDRE \c2s_acc_reg[43] 
       (.C(s_axi_aclk),
        .CE(\c2s_acc[51]_i_1_n_0 ),
        .D(c2s_acc[43]),
        .Q(\c2s_acc_reg_n_0_[43] ),
        .R(SR));
  FDRE \c2s_acc_reg[44] 
       (.C(s_axi_aclk),
        .CE(\c2s_acc[51]_i_1_n_0 ),
        .D(c2s_acc[44]),
        .Q(\c2s_acc_reg_n_0_[44] ),
        .R(SR));
  FDRE \c2s_acc_reg[45] 
       (.C(s_axi_aclk),
        .CE(\c2s_acc[51]_i_1_n_0 ),
        .D(c2s_acc[45]),
        .Q(\c2s_acc_reg_n_0_[45] ),
        .R(SR));
  FDRE \c2s_acc_reg[46] 
       (.C(s_axi_aclk),
        .CE(\c2s_acc[51]_i_1_n_0 ),
        .D(c2s_acc[46]),
        .Q(\c2s_acc_reg_n_0_[46] ),
        .R(SR));
  FDRE \c2s_acc_reg[47] 
       (.C(s_axi_aclk),
        .CE(\c2s_acc[51]_i_1_n_0 ),
        .D(c2s_acc[47]),
        .Q(\c2s_acc_reg_n_0_[47] ),
        .R(SR));
  FDRE \c2s_acc_reg[48] 
       (.C(s_axi_aclk),
        .CE(\c2s_acc[51]_i_1_n_0 ),
        .D(c2s_acc[48]),
        .Q(\c2s_acc_reg_n_0_[48] ),
        .R(SR));
  FDRE \c2s_acc_reg[49] 
       (.C(s_axi_aclk),
        .CE(\c2s_acc[51]_i_1_n_0 ),
        .D(c2s_acc[49]),
        .Q(\c2s_acc_reg_n_0_[49] ),
        .R(SR));
  FDRE \c2s_acc_reg[4] 
       (.C(s_axi_aclk),
        .CE(\c2s_acc[51]_i_1_n_0 ),
        .D(\c2s_acc[4]_i_1_n_0 ),
        .Q(\c2s_acc_reg_n_0_[4] ),
        .R(SR));
  FDRE \c2s_acc_reg[50] 
       (.C(s_axi_aclk),
        .CE(\c2s_acc[51]_i_1_n_0 ),
        .D(c2s_acc[50]),
        .Q(\c2s_acc_reg_n_0_[50] ),
        .R(SR));
  FDRE \c2s_acc_reg[51] 
       (.C(s_axi_aclk),
        .CE(\c2s_acc[51]_i_1_n_0 ),
        .D(c2s_acc[51]),
        .Q(\c2s_acc_reg_n_0_[51] ),
        .R(SR));
  FDRE \c2s_acc_reg[5] 
       (.C(s_axi_aclk),
        .CE(\c2s_acc[51]_i_1_n_0 ),
        .D(\c2s_acc[5]_i_1_n_0 ),
        .Q(\c2s_acc_reg_n_0_[5] ),
        .R(SR));
  FDRE \c2s_acc_reg[6] 
       (.C(s_axi_aclk),
        .CE(\c2s_acc[51]_i_1_n_0 ),
        .D(\c2s_acc[6]_i_1_n_0 ),
        .Q(\c2s_acc_reg_n_0_[6] ),
        .R(SR));
  FDRE \c2s_acc_reg[7] 
       (.C(s_axi_aclk),
        .CE(\c2s_acc[51]_i_1_n_0 ),
        .D(\c2s_acc[7]_i_1_n_0 ),
        .Q(\c2s_acc_reg_n_0_[7] ),
        .R(SR));
  FDRE \c2s_acc_reg[8] 
       (.C(s_axi_aclk),
        .CE(\c2s_acc[51]_i_1_n_0 ),
        .D(\c2s_acc[8]_i_1_n_0 ),
        .Q(\c2s_acc_reg_n_0_[8] ),
        .R(SR));
  FDRE \c2s_acc_reg[9] 
       (.C(s_axi_aclk),
        .CE(\c2s_acc[51]_i_1_n_0 ),
        .D(\c2s_acc[9]_i_1_n_0 ),
        .Q(\c2s_acc_reg_n_0_[9] ),
        .R(SR));
  FDRE c_we_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(load_cnt),
        .Q(c_we_reg_n_0),
        .R(SR));
  FDRE \coeff_idx_out_reg[0] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(\n_idx_reg_n_0_[0] ),
        .Q(\coeff_idx_out_reg[9]_0 [0]),
        .R(SR));
  FDRE \coeff_idx_out_reg[1] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(\n_idx_reg_n_0_[1] ),
        .Q(\coeff_idx_out_reg[9]_0 [1]),
        .R(SR));
  FDRE \coeff_idx_out_reg[2] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(\n_idx_reg_n_0_[2] ),
        .Q(\coeff_idx_out_reg[9]_0 [2]),
        .R(SR));
  FDRE \coeff_idx_out_reg[3] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(\n_idx_reg_n_0_[3] ),
        .Q(\coeff_idx_out_reg[9]_0 [3]),
        .R(SR));
  FDRE \coeff_idx_out_reg[4] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(\n_idx_reg_n_0_[4] ),
        .Q(\coeff_idx_out_reg[9]_0 [4]),
        .R(SR));
  FDRE \coeff_idx_out_reg[5] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(\n_idx_reg_n_0_[5] ),
        .Q(\coeff_idx_out_reg[9]_0 [5]),
        .R(SR));
  FDRE \coeff_idx_out_reg[6] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(\n_idx_reg_n_0_[6] ),
        .Q(\coeff_idx_out_reg[9]_0 [6]),
        .R(SR));
  FDRE \coeff_idx_out_reg[7] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(\n_idx_reg_n_0_[7] ),
        .Q(\coeff_idx_out_reg[9]_0 [7]),
        .R(SR));
  FDRE \coeff_idx_out_reg[8] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(\n_idx_reg_n_0_[8] ),
        .Q(\coeff_idx_out_reg[9]_0 [8]),
        .R(SR));
  FDRE \coeff_idx_out_reg[9] 
       (.C(s_axi_aclk),
        .CE(\M_prime_out[51]_i_1_n_0 ),
        .D(\n_idx_reg_n_0_[9] ),
        .Q(\coeff_idx_out_reg[9]_0 [9]),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT2 #(
    .INIT(4'h8)) 
    frame_done_i_1
       (.I0(\FSM_sequential_state[0]_i_4_n_0 ),
        .I1(state[1]),
        .O(frame_done_i_1_n_0));
  LUT4 #(
    .INIT(16'hBFAA)) 
    frame_done_latched_i_1
       (.I0(frame_done_w),
        .I1(frame_done_latched_reg),
        .I2(s_axi_wdata),
        .I3(frame_done_latched),
        .O(frame_done_reg_0));
  FDRE frame_done_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(frame_done_i_1_n_0),
        .Q(frame_done_w),
        .R(SR));
  LUT5 #(
    .INIT(32'h15003D44)) 
    i__carry__0_i_1__0
       (.I0(\n_idx_reg_n_0_[9] ),
        .I1(\tap_req_reg_n_0_[1] ),
        .I2(\tap_req_reg_n_0_[0] ),
        .I3(\tap_req_reg_n_0_[2] ),
        .I4(\n_idx_reg_n_0_[8] ),
        .O(i__carry__0_i_1__0_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    i__carry__0_i_1__1
       (.I0(\M_prime_out_reg[31]_0 [28]),
        .I1(\M_prime_out_reg[31]_0 [29]),
        .O(\M_prime_out_reg[28]_1 [3]));
  LUT2 #(
    .INIT(4'hE)) 
    i__carry__0_i_2
       (.I0(\M_prime_out_reg[31]_0 [26]),
        .I1(\M_prime_out_reg[31]_0 [27]),
        .O(\M_prime_out_reg[28]_1 [2]));
  LUT5 #(
    .INIT(32'h25804025)) 
    i__carry__0_i_2__8
       (.I0(\n_idx_reg_n_0_[9] ),
        .I1(\tap_req_reg_n_0_[0] ),
        .I2(\tap_req_reg_n_0_[2] ),
        .I3(\tap_req_reg_n_0_[1] ),
        .I4(\n_idx_reg_n_0_[8] ),
        .O(i__carry__0_i_2__8_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    i__carry__0_i_3
       (.I0(\M_prime_out_reg[31]_0 [24]),
        .I1(\M_prime_out_reg[31]_0 [25]),
        .O(\M_prime_out_reg[28]_1 [1]));
  LUT2 #(
    .INIT(4'hE)) 
    i__carry__0_i_4
       (.I0(\M_prime_out_reg[31]_0 [22]),
        .I1(\M_prime_out_reg[31]_0 [23]),
        .O(\M_prime_out_reg[28]_1 [0]));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__0_i_5
       (.I0(\M_prime_out_reg[31]_0 [29]),
        .I1(\M_prime_out_reg[31]_0 [28]),
        .O(\M_prime_out_reg[29]_1 [3]));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__0_i_6
       (.I0(\M_prime_out_reg[31]_0 [27]),
        .I1(\M_prime_out_reg[31]_0 [26]),
        .O(\M_prime_out_reg[29]_1 [2]));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__0_i_7
       (.I0(\M_prime_out_reg[31]_0 [25]),
        .I1(\M_prime_out_reg[31]_0 [24]),
        .O(\M_prime_out_reg[29]_1 [1]));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__0_i_8
       (.I0(\M_prime_out_reg[31]_0 [23]),
        .I1(\M_prime_out_reg[31]_0 [22]),
        .O(\M_prime_out_reg[29]_1 [0]));
  LUT4 #(
    .INIT(16'hFF02)) 
    i__carry__1_i_1__0
       (.I0(m_prime_w[37]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(m_prime_w[36]),
        .O(\M_prime_out_reg[37]_0 [3]));
  LUT2 #(
    .INIT(4'hE)) 
    i__carry__1_i_2
       (.I0(m_prime_w[34]),
        .I1(m_prime_w[35]),
        .O(\M_prime_out_reg[37]_0 [2]));
  LUT2 #(
    .INIT(4'hE)) 
    i__carry__1_i_3
       (.I0(m_prime_w[32]),
        .I1(m_prime_w[33]),
        .O(\M_prime_out_reg[37]_0 [1]));
  LUT2 #(
    .INIT(4'hE)) 
    i__carry__1_i_4
       (.I0(\M_prime_out_reg[31]_0 [30]),
        .I1(\M_prime_out_reg[31]_0 [31]),
        .O(\M_prime_out_reg[37]_0 [0]));
  LUT4 #(
    .INIT(16'h5455)) 
    i__carry__1_i_5__2
       (.I0(m_prime_w[36]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(m_prime_w[37]),
        .O(\M_prime_out_reg[36]_6 [3]));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__1_i_6
       (.I0(m_prime_w[35]),
        .I1(m_prime_w[34]),
        .O(\M_prime_out_reg[36]_6 [2]));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__1_i_7
       (.I0(m_prime_w[33]),
        .I1(m_prime_w[32]),
        .O(\M_prime_out_reg[36]_6 [1]));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry__1_i_8
       (.I0(\M_prime_out_reg[31]_0 [31]),
        .I1(\M_prime_out_reg[31]_0 [30]),
        .O(\M_prime_out_reg[36]_6 [0]));
  LUT5 #(
    .INIT(32'hFFFE1110)) 
    i__carry__2_i_1
       (.I0(Q[0]),
        .I1(Q[1]),
        .I2(m_prime_w[45]),
        .I3(m_prime_w[44]),
        .I4(m_prime_w[36]),
        .O(\reg_control_reg[0] [3]));
  LUT5 #(
    .INIT(32'hFFFE1110)) 
    i__carry__2_i_2
       (.I0(Q[0]),
        .I1(Q[1]),
        .I2(m_prime_w[43]),
        .I3(m_prime_w[42]),
        .I4(m_prime_w[36]),
        .O(\reg_control_reg[0] [2]));
  LUT5 #(
    .INIT(32'hFFFE1110)) 
    i__carry__2_i_3
       (.I0(Q[0]),
        .I1(Q[1]),
        .I2(m_prime_w[41]),
        .I3(m_prime_w[40]),
        .I4(m_prime_w[36]),
        .O(\reg_control_reg[0] [1]));
  LUT5 #(
    .INIT(32'hFFFE1110)) 
    i__carry__2_i_4
       (.I0(Q[0]),
        .I1(Q[1]),
        .I2(m_prime_w[39]),
        .I3(m_prime_w[38]),
        .I4(m_prime_w[36]),
        .O(\reg_control_reg[0] [0]));
  LUT5 #(
    .INIT(32'h55555503)) 
    i__carry__2_i_5
       (.I0(m_prime_w[36]),
        .I1(m_prime_w[44]),
        .I2(m_prime_w[45]),
        .I3(Q[1]),
        .I4(Q[0]),
        .O(\M_prime_out_reg[36]_1 [3]));
  LUT5 #(
    .INIT(32'h55555503)) 
    i__carry__2_i_6
       (.I0(m_prime_w[36]),
        .I1(m_prime_w[42]),
        .I2(m_prime_w[43]),
        .I3(Q[1]),
        .I4(Q[0]),
        .O(\M_prime_out_reg[36]_1 [2]));
  LUT5 #(
    .INIT(32'h55555503)) 
    i__carry__2_i_7
       (.I0(m_prime_w[36]),
        .I1(m_prime_w[40]),
        .I2(m_prime_w[41]),
        .I3(Q[1]),
        .I4(Q[0]),
        .O(\M_prime_out_reg[36]_1 [1]));
  LUT5 #(
    .INIT(32'h55555503)) 
    i__carry__2_i_8
       (.I0(m_prime_w[36]),
        .I1(m_prime_w[38]),
        .I2(m_prime_w[39]),
        .I3(Q[1]),
        .I4(Q[0]),
        .O(\M_prime_out_reg[36]_1 [0]));
  LUT4 #(
    .INIT(16'hFE02)) 
    i__carry__3_i_1
       (.I0(m_prime_w[51]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(m_prime_w[36]),
        .O(\M_prime_out_reg[51]_0 [3]));
  LUT5 #(
    .INIT(32'hFF03FE02)) 
    i__carry__3_i_2
       (.I0(m_prime_w[50]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(m_prime_w[36]),
        .I4(m_prime_w[51]),
        .O(\M_prime_out_reg[51]_0 [2]));
  LUT5 #(
    .INIT(32'hFFFE1110)) 
    i__carry__3_i_3
       (.I0(Q[0]),
        .I1(Q[1]),
        .I2(m_prime_w[49]),
        .I3(m_prime_w[48]),
        .I4(m_prime_w[36]),
        .O(\M_prime_out_reg[51]_0 [1]));
  LUT5 #(
    .INIT(32'hFFFE1110)) 
    i__carry__3_i_4
       (.I0(Q[0]),
        .I1(Q[1]),
        .I2(m_prime_w[47]),
        .I3(m_prime_w[46]),
        .I4(m_prime_w[36]),
        .O(\M_prime_out_reg[51]_0 [0]));
  LUT4 #(
    .INIT(16'h5457)) 
    i__carry__3_i_5
       (.I0(m_prime_w[36]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(m_prime_w[51]),
        .O(\M_prime_out_reg[36]_0 [3]));
  LUT5 #(
    .INIT(32'h33303335)) 
    i__carry__3_i_6
       (.I0(m_prime_w[51]),
        .I1(m_prime_w[36]),
        .I2(Q[1]),
        .I3(Q[0]),
        .I4(m_prime_w[50]),
        .O(\M_prime_out_reg[36]_0 [2]));
  LUT5 #(
    .INIT(32'h55555503)) 
    i__carry__3_i_7
       (.I0(m_prime_w[36]),
        .I1(m_prime_w[48]),
        .I2(m_prime_w[49]),
        .I3(Q[1]),
        .I4(Q[0]),
        .O(\M_prime_out_reg[36]_0 [1]));
  LUT5 #(
    .INIT(32'h55555503)) 
    i__carry__3_i_8
       (.I0(m_prime_w[36]),
        .I1(m_prime_w[46]),
        .I2(m_prime_w[47]),
        .I3(Q[1]),
        .I4(Q[0]),
        .O(\M_prime_out_reg[36]_0 [0]));
  LUT4 #(
    .INIT(16'hFE02)) 
    i__carry__4_i_1
       (.I0(m_prime_w[51]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(m_prime_w[36]),
        .O(\M_prime_out_reg[51]_2 [3]));
  LUT4 #(
    .INIT(16'hFE02)) 
    i__carry__4_i_2
       (.I0(m_prime_w[51]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(m_prime_w[36]),
        .O(\M_prime_out_reg[51]_2 [2]));
  LUT4 #(
    .INIT(16'hFE02)) 
    i__carry__4_i_3
       (.I0(m_prime_w[51]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(m_prime_w[36]),
        .O(\M_prime_out_reg[51]_2 [1]));
  LUT4 #(
    .INIT(16'hFE02)) 
    i__carry__4_i_4
       (.I0(m_prime_w[51]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(m_prime_w[36]),
        .O(\M_prime_out_reg[51]_2 [0]));
  LUT4 #(
    .INIT(16'h5457)) 
    i__carry__4_i_5
       (.I0(m_prime_w[36]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(m_prime_w[51]),
        .O(\M_prime_out_reg[36]_8 [3]));
  LUT4 #(
    .INIT(16'h5457)) 
    i__carry__4_i_6__2
       (.I0(m_prime_w[36]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(m_prime_w[51]),
        .O(\M_prime_out_reg[36]_8 [2]));
  LUT4 #(
    .INIT(16'h5457)) 
    i__carry__4_i_7__2
       (.I0(m_prime_w[36]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(m_prime_w[51]),
        .O(\M_prime_out_reg[36]_8 [1]));
  LUT4 #(
    .INIT(16'h5457)) 
    i__carry__4_i_8__2
       (.I0(m_prime_w[36]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(m_prime_w[51]),
        .O(\M_prime_out_reg[36]_8 [0]));
  LUT4 #(
    .INIT(16'h5457)) 
    i__carry__5_i_1
       (.I0(m_prime_w[36]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(m_prime_w[51]),
        .O(\M_prime_out_reg[36]_3 ));
  LUT2 #(
    .INIT(4'hE)) 
    i__carry__8_i_6
       (.I0(\c2s_acc_reg[48]_1 ),
        .I1(\c2s_acc_reg[48]_0 ),
        .O(level_q1_w));
  LUT4 #(
    .INIT(16'h1435)) 
    i__carry_i_1
       (.I0(\n_idx_reg_n_0_[7] ),
        .I1(\tap_req_reg_n_0_[2] ),
        .I2(\tap_req_reg_n_0_[0] ),
        .I3(\n_idx_reg_n_0_[6] ),
        .O(i__carry_i_1_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    i__carry_i_1__1
       (.I0(\M_prime_out_reg[31]_0 [20]),
        .I1(\M_prime_out_reg[31]_0 [21]),
        .O(\M_prime_out_reg[20]_0 [2]));
  LUT5 #(
    .INIT(32'h004114D5)) 
    i__carry_i_2__0
       (.I0(\n_idx_reg_n_0_[5] ),
        .I1(\tap_req_reg_n_0_[1] ),
        .I2(\tap_req_reg_n_0_[0] ),
        .I3(\tap_req_reg_n_0_[2] ),
        .I4(\n_idx_reg_n_0_[4] ),
        .O(i__carry_i_2__0_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    i__carry_i_2__1
       (.I0(\M_prime_out_reg[31]_0 [18]),
        .I1(\M_prime_out_reg[31]_0 [19]),
        .O(\M_prime_out_reg[20]_0 [1]));
  LUT5 #(
    .INIT(32'h4004C44C)) 
    i__carry_i_3__0
       (.I0(\n_idx_reg_n_0_[3] ),
        .I1(\tap_req_reg_n_0_[1] ),
        .I2(\tap_req_reg_n_0_[0] ),
        .I3(\tap_req_reg_n_0_[2] ),
        .I4(\n_idx_reg_n_0_[2] ),
        .O(i__carry_i_3__0_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    i__carry_i_3__1
       (.I0(\M_prime_out_reg[31]_0 [16]),
        .I1(\M_prime_out_reg[31]_0 [17]),
        .O(\M_prime_out_reg[20]_0 [0]));
  LUT5 #(
    .INIT(32'h006A6AFF)) 
    i__carry_i_4
       (.I0(\tap_req_reg_n_0_[0] ),
        .I1(\tap_req_reg_n_0_[2] ),
        .I2(\tap_req_reg_n_0_[1] ),
        .I3(\n_idx_reg_n_0_[1] ),
        .I4(\n_idx_reg_n_0_[0] ),
        .O(i__carry_i_4_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry_i_4__1
       (.I0(\M_prime_out_reg[31]_0 [21]),
        .I1(\M_prime_out_reg[31]_0 [20]),
        .O(\M_prime_out_reg[21]_0 [3]));
  LUT4 #(
    .INIT(16'h0690)) 
    i__carry_i_5__0
       (.I0(\tap_req_reg_n_0_[0] ),
        .I1(\n_idx_reg_n_0_[7] ),
        .I2(\n_idx_reg_n_0_[6] ),
        .I3(\tap_req_reg_n_0_[2] ),
        .O(i__carry_i_5__0_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry_i_5__1
       (.I0(\M_prime_out_reg[31]_0 [19]),
        .I1(\M_prime_out_reg[31]_0 [18]),
        .O(\M_prime_out_reg[21]_0 [2]));
  LUT5 #(
    .INIT(32'h14844142)) 
    i__carry_i_6__0
       (.I0(\n_idx_reg_n_0_[5] ),
        .I1(\n_idx_reg_n_0_[4] ),
        .I2(\tap_req_reg_n_0_[1] ),
        .I3(\tap_req_reg_n_0_[2] ),
        .I4(\tap_req_reg_n_0_[0] ),
        .O(i__carry_i_6__0_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    i__carry_i_6__1
       (.I0(\M_prime_out_reg[31]_0 [17]),
        .I1(\M_prime_out_reg[31]_0 [16]),
        .O(\M_prime_out_reg[21]_0 [1]));
  LUT5 #(
    .INIT(32'h9600000F)) 
    i__carry_i_7__0
       (.I0(\tap_req_reg_n_0_[2] ),
        .I1(\tap_req_reg_n_0_[0] ),
        .I2(\n_idx_reg_n_0_[3] ),
        .I3(\n_idx_reg_n_0_[2] ),
        .I4(\tap_req_reg_n_0_[1] ),
        .O(i__carry_i_7__0_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    i__carry_i_7__1
       (.I0(\M_prime_out_reg[31]_0 [14]),
        .I1(\M_prime_out_reg[31]_0 [15]),
        .O(\M_prime_out_reg[21]_0 [0]));
  LUT5 #(
    .INIT(32'h28888222)) 
    i__carry_i_8
       (.I0(\n_idx_reg_n_0_[0] ),
        .I1(\n_idx_reg_n_0_[1] ),
        .I2(\tap_req_reg_n_0_[1] ),
        .I3(\tap_req_reg_n_0_[2] ),
        .I4(\tap_req_reg_n_0_[0] ),
        .O(i__carry_i_8_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    \load_cnt[0]_i_1__0 
       (.I0(\load_cnt_reg_n_0_[0] ),
        .O(\load_cnt[0]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \load_cnt[1]_i_1__0 
       (.I0(\load_cnt_reg_n_0_[1] ),
        .I1(\load_cnt_reg_n_0_[0] ),
        .O(\load_cnt[1]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \load_cnt[2]_i_1__0 
       (.I0(\load_cnt_reg_n_0_[2] ),
        .I1(\load_cnt_reg_n_0_[1] ),
        .I2(\load_cnt_reg_n_0_[0] ),
        .O(\load_cnt[2]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \load_cnt[3]_i_1__0 
       (.I0(\load_cnt_reg_n_0_[3] ),
        .I1(\load_cnt_reg_n_0_[0] ),
        .I2(\load_cnt_reg_n_0_[1] ),
        .I3(\load_cnt_reg_n_0_[2] ),
        .O(\load_cnt[3]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \load_cnt[4]_i_1 
       (.I0(\load_cnt_reg_n_0_[4] ),
        .I1(\load_cnt_reg_n_0_[2] ),
        .I2(\load_cnt_reg_n_0_[1] ),
        .I3(\load_cnt_reg_n_0_[0] ),
        .I4(\load_cnt_reg_n_0_[3] ),
        .O(\load_cnt[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h6AAAAAAAAAAAAAAA)) 
    \load_cnt[5]_i_1__0 
       (.I0(\load_cnt_reg_n_0_[5] ),
        .I1(\load_cnt_reg_n_0_[3] ),
        .I2(\load_cnt_reg_n_0_[0] ),
        .I3(\load_cnt_reg_n_0_[1] ),
        .I4(\load_cnt_reg_n_0_[2] ),
        .I5(\load_cnt_reg_n_0_[4] ),
        .O(\load_cnt[5]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair35" *) 
  LUT2 #(
    .INIT(4'h9)) 
    \load_cnt[6]_i_1__0 
       (.I0(\load_cnt[9]_i_3__0_n_0 ),
        .I1(\load_cnt_reg_n_0_[6] ),
        .O(\load_cnt[6]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT3 #(
    .INIT(8'h9A)) 
    \load_cnt[7]_i_1__0 
       (.I0(\load_cnt_reg_n_0_[7] ),
        .I1(\load_cnt[9]_i_3__0_n_0 ),
        .I2(\load_cnt_reg_n_0_[6] ),
        .O(\load_cnt[7]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT4 #(
    .INIT(16'hA6AA)) 
    \load_cnt[8]_i_1__0 
       (.I0(\load_cnt_reg_n_0_[8] ),
        .I1(\load_cnt_reg_n_0_[6] ),
        .I2(\load_cnt[9]_i_3__0_n_0 ),
        .I3(\load_cnt_reg_n_0_[7] ),
        .O(\load_cnt[8]_i_1__0_n_0 ));
  LUT3 #(
    .INIT(8'h04)) 
    \load_cnt[9]_i_1__0 
       (.I0(state[1]),
        .I1(rel_valid_w),
        .I2(state[0]),
        .O(load_cnt));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT5 #(
    .INIT(32'hA6AAAAAA)) 
    \load_cnt[9]_i_2__0 
       (.I0(\load_cnt_reg_n_0_[9] ),
        .I1(\load_cnt_reg_n_0_[7] ),
        .I2(\load_cnt[9]_i_3__0_n_0 ),
        .I3(\load_cnt_reg_n_0_[6] ),
        .I4(\load_cnt_reg_n_0_[8] ),
        .O(\load_cnt[9]_i_2__0_n_0 ));
  LUT6 #(
    .INIT(64'h7FFFFFFFFFFFFFFF)) 
    \load_cnt[9]_i_3__0 
       (.I0(\load_cnt_reg_n_0_[4] ),
        .I1(\load_cnt_reg_n_0_[2] ),
        .I2(\load_cnt_reg_n_0_[1] ),
        .I3(\load_cnt_reg_n_0_[0] ),
        .I4(\load_cnt_reg_n_0_[3] ),
        .I5(\load_cnt_reg_n_0_[5] ),
        .O(\load_cnt[9]_i_3__0_n_0 ));
  FDRE \load_cnt_reg[0] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\load_cnt[0]_i_1__0_n_0 ),
        .Q(\load_cnt_reg_n_0_[0] ),
        .R(SR));
  FDRE \load_cnt_reg[1] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\load_cnt[1]_i_1__0_n_0 ),
        .Q(\load_cnt_reg_n_0_[1] ),
        .R(SR));
  FDRE \load_cnt_reg[2] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\load_cnt[2]_i_1__0_n_0 ),
        .Q(\load_cnt_reg_n_0_[2] ),
        .R(SR));
  FDRE \load_cnt_reg[3] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\load_cnt[3]_i_1__0_n_0 ),
        .Q(\load_cnt_reg_n_0_[3] ),
        .R(SR));
  FDRE \load_cnt_reg[4] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\load_cnt[4]_i_1_n_0 ),
        .Q(\load_cnt_reg_n_0_[4] ),
        .R(SR));
  FDRE \load_cnt_reg[5] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\load_cnt[5]_i_1__0_n_0 ),
        .Q(\load_cnt_reg_n_0_[5] ),
        .R(SR));
  FDRE \load_cnt_reg[6] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\load_cnt[6]_i_1__0_n_0 ),
        .Q(\load_cnt_reg_n_0_[6] ),
        .R(SR));
  FDRE \load_cnt_reg[7] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\load_cnt[7]_i_1__0_n_0 ),
        .Q(\load_cnt_reg_n_0_[7] ),
        .R(SR));
  FDRE \load_cnt_reg[8] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\load_cnt[8]_i_1__0_n_0 ),
        .Q(\load_cnt_reg_n_0_[8] ),
        .R(SR));
  FDRE \load_cnt_reg[9] 
       (.C(s_axi_aclk),
        .CE(load_cnt),
        .D(\load_cnt[9]_i_2__0_n_0 ),
        .Q(\load_cnt_reg_n_0_[9] ),
        .R(SR));
  FDRE m_valid_out_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\M_prime_out[51]_i_1_n_0 ),
        .Q(dec_valid_w),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \n_idx[0]_i_1__0 
       (.I0(state[1]),
        .I1(\n_idx_reg_n_0_[0] ),
        .O(\n_idx[0]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT3 #(
    .INIT(8'h60)) 
    \n_idx[1]_i_1__0 
       (.I0(\n_idx_reg_n_0_[0] ),
        .I1(\n_idx_reg_n_0_[1] ),
        .I2(state[1]),
        .O(\n_idx[1]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT4 #(
    .INIT(16'h2A80)) 
    \n_idx[2]_i_1__0 
       (.I0(state[1]),
        .I1(\n_idx_reg_n_0_[1] ),
        .I2(\n_idx_reg_n_0_[0] ),
        .I3(\n_idx_reg_n_0_[2] ),
        .O(\n_idx[2]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT5 #(
    .INIT(32'h2AAA8000)) 
    \n_idx[3]_i_1__0 
       (.I0(state[1]),
        .I1(\n_idx_reg_n_0_[0] ),
        .I2(\n_idx_reg_n_0_[1] ),
        .I3(\n_idx_reg_n_0_[2] ),
        .I4(\n_idx_reg_n_0_[3] ),
        .O(\n_idx[3]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'h2AAAAAAA80000000)) 
    \n_idx[4]_i_1__0 
       (.I0(state[1]),
        .I1(\n_idx_reg_n_0_[2] ),
        .I2(\n_idx_reg_n_0_[1] ),
        .I3(\n_idx_reg_n_0_[0] ),
        .I4(\n_idx_reg_n_0_[3] ),
        .I5(\n_idx_reg_n_0_[4] ),
        .O(\n_idx[4]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT3 #(
    .INIT(8'h82)) 
    \n_idx[5]_i_1 
       (.I0(state[1]),
        .I1(\n_idx[5]_i_2__0_n_0 ),
        .I2(\n_idx_reg_n_0_[5] ),
        .O(\n_idx[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT5 #(
    .INIT(32'h7FFFFFFF)) 
    \n_idx[5]_i_2__0 
       (.I0(\n_idx_reg_n_0_[3] ),
        .I1(\n_idx_reg_n_0_[0] ),
        .I2(\n_idx_reg_n_0_[1] ),
        .I3(\n_idx_reg_n_0_[2] ),
        .I4(\n_idx_reg_n_0_[4] ),
        .O(\n_idx[5]_i_2__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT3 #(
    .INIT(8'h82)) 
    \n_idx[6]_i_1 
       (.I0(state[1]),
        .I1(\n_idx[9]_i_4__0_n_0 ),
        .I2(\n_idx_reg_n_0_[6] ),
        .O(\n_idx[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT4 #(
    .INIT(16'hA208)) 
    \n_idx[7]_i_1 
       (.I0(state[1]),
        .I1(\n_idx_reg_n_0_[6] ),
        .I2(\n_idx[9]_i_4__0_n_0 ),
        .I3(\n_idx_reg_n_0_[7] ),
        .O(\n_idx[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT5 #(
    .INIT(32'h8AAA2000)) 
    \n_idx[8]_i_1__0 
       (.I0(state[1]),
        .I1(\n_idx[9]_i_4__0_n_0 ),
        .I2(\n_idx_reg_n_0_[7] ),
        .I3(\n_idx_reg_n_0_[6] ),
        .I4(\n_idx_reg_n_0_[8] ),
        .O(\n_idx[8]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'hEAAAAAAAAAAAAAAA)) 
    \n_idx[9]_i_1__0 
       (.I0(\M_prime_out[51]_i_1_n_0 ),
        .I1(\load_cnt_reg_n_0_[9] ),
        .I2(\load_cnt_reg_n_0_[7] ),
        .I3(\n_idx[9]_i_3_n_0 ),
        .I4(\load_cnt_reg_n_0_[8] ),
        .I5(load_cnt),
        .O(\n_idx[9]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'hFF7F008000000000)) 
    \n_idx[9]_i_2__0 
       (.I0(\n_idx_reg_n_0_[8] ),
        .I1(\n_idx_reg_n_0_[6] ),
        .I2(\n_idx_reg_n_0_[7] ),
        .I3(\n_idx[9]_i_4__0_n_0 ),
        .I4(\n_idx_reg_n_0_[9] ),
        .I5(state[1]),
        .O(\n_idx[9]_i_2__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair35" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \n_idx[9]_i_3 
       (.I0(\load_cnt_reg_n_0_[6] ),
        .I1(\load_cnt[9]_i_3__0_n_0 ),
        .O(\n_idx[9]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h7FFFFFFFFFFFFFFF)) 
    \n_idx[9]_i_4__0 
       (.I0(\n_idx_reg_n_0_[4] ),
        .I1(\n_idx_reg_n_0_[2] ),
        .I2(\n_idx_reg_n_0_[1] ),
        .I3(\n_idx_reg_n_0_[0] ),
        .I4(\n_idx_reg_n_0_[3] ),
        .I5(\n_idx_reg_n_0_[5] ),
        .O(\n_idx[9]_i_4__0_n_0 ));
  FDRE \n_idx_reg[0] 
       (.C(s_axi_aclk),
        .CE(\n_idx[9]_i_1__0_n_0 ),
        .D(\n_idx[0]_i_1__0_n_0 ),
        .Q(\n_idx_reg_n_0_[0] ),
        .R(SR));
  FDRE \n_idx_reg[1] 
       (.C(s_axi_aclk),
        .CE(\n_idx[9]_i_1__0_n_0 ),
        .D(\n_idx[1]_i_1__0_n_0 ),
        .Q(\n_idx_reg_n_0_[1] ),
        .R(SR));
  FDRE \n_idx_reg[2] 
       (.C(s_axi_aclk),
        .CE(\n_idx[9]_i_1__0_n_0 ),
        .D(\n_idx[2]_i_1__0_n_0 ),
        .Q(\n_idx_reg_n_0_[2] ),
        .R(SR));
  FDRE \n_idx_reg[3] 
       (.C(s_axi_aclk),
        .CE(\n_idx[9]_i_1__0_n_0 ),
        .D(\n_idx[3]_i_1__0_n_0 ),
        .Q(\n_idx_reg_n_0_[3] ),
        .R(SR));
  FDRE \n_idx_reg[4] 
       (.C(s_axi_aclk),
        .CE(\n_idx[9]_i_1__0_n_0 ),
        .D(\n_idx[4]_i_1__0_n_0 ),
        .Q(\n_idx_reg_n_0_[4] ),
        .R(SR));
  FDRE \n_idx_reg[5] 
       (.C(s_axi_aclk),
        .CE(\n_idx[9]_i_1__0_n_0 ),
        .D(\n_idx[5]_i_1_n_0 ),
        .Q(\n_idx_reg_n_0_[5] ),
        .R(SR));
  FDRE \n_idx_reg[6] 
       (.C(s_axi_aclk),
        .CE(\n_idx[9]_i_1__0_n_0 ),
        .D(\n_idx[6]_i_1_n_0 ),
        .Q(\n_idx_reg_n_0_[6] ),
        .R(SR));
  FDRE \n_idx_reg[7] 
       (.C(s_axi_aclk),
        .CE(\n_idx[9]_i_1__0_n_0 ),
        .D(\n_idx[7]_i_1_n_0 ),
        .Q(\n_idx_reg_n_0_[7] ),
        .R(SR));
  FDRE \n_idx_reg[8] 
       (.C(s_axi_aclk),
        .CE(\n_idx[9]_i_1__0_n_0 ),
        .D(\n_idx[8]_i_1__0_n_0 ),
        .Q(\n_idx_reg_n_0_[8] ),
        .R(SR));
  FDRE \n_idx_reg[9] 
       (.C(s_axi_aclk),
        .CE(\n_idx[9]_i_1__0_n_0 ),
        .D(\n_idx[9]_i_2__0_n_0 ),
        .Q(\n_idx_reg_n_0_[9] ),
        .R(SR));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \neg_d10_inferred__0/i__carry 
       (.CI(1'b0),
        .CO({\neg_d10_inferred__0/i__carry_n_0 ,\neg_d10_inferred__0/i__carry_n_1 ,\neg_d10_inferred__0/i__carry_n_2 ,\neg_d10_inferred__0/i__carry_n_3 }),
        .CYINIT(1'b0),
        .DI({i__carry_i_1_n_0,i__carry_i_2__0_n_0,i__carry_i_3__0_n_0,i__carry_i_4_n_0}),
        .O(\NLW_neg_d10_inferred__0/i__carry_O_UNCONNECTED [3:0]),
        .S({i__carry_i_5__0_n_0,i__carry_i_6__0_n_0,i__carry_i_7__0_n_0,i__carry_i_8_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \neg_d10_inferred__0/i__carry__0 
       (.CI(\neg_d10_inferred__0/i__carry_n_0 ),
        .CO({\NLW_neg_d10_inferred__0/i__carry__0_CO_UNCONNECTED [3:1],\neg_d10_inferred__0/i__carry__0_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,i__carry__0_i_1__0_n_0}),
        .O(\NLW_neg_d10_inferred__0/i__carry__0_O_UNCONNECTED [3:0]),
        .S({1'b0,1'b0,1'b0,i__carry__0_i_2__8_n_0}));
  LUT6 #(
    .INIT(64'h8B88FFFF8B880000)) 
    neg_d1_i_1__0
       (.I0(\neg_d10_inferred__0/i__carry__0_n_3 ),
        .I1(state[1]),
        .I2(\n_idx_reg_n_0_[9] ),
        .I3(\c2_addr[9]_i_4_n_0 ),
        .I4(sgn_d1_i_2__0_n_0),
        .I5(neg_d1_reg_n_0),
        .O(neg_d1_i_1__0_n_0));
  FDRE neg_d1_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(neg_d1_i_1__0_n_0),
        .Q(neg_d1_reg_n_0),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT4 #(
    .INIT(16'hFB08)) 
    neg_d2_i_1__0
       (.I0(neg_d1_reg_n_0),
        .I1(state[1]),
        .I2(state[0]),
        .I3(neg_d2_reg_n_0),
        .O(neg_d2_i_1__0_n_0));
  FDRE neg_d2_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(neg_d2_i_1__0_n_0),
        .Q(neg_d2_reg_n_0),
        .R(SR));
  LUT6 #(
    .INIT(64'h0844FFFF08440000)) 
    sgn_d1_i_1__0
       (.I0(\tap_req_reg_n_0_[2] ),
        .I1(state[1]),
        .I2(\tap_req_reg_n_0_[1] ),
        .I3(\tap_req_reg_n_0_[0] ),
        .I4(sgn_d1_i_2__0_n_0),
        .I5(sgn_d1_reg_n_0),
        .O(sgn_d1_i_1__0_n_0));
  LUT6 #(
    .INIT(64'h0000FFFF15550000)) 
    sgn_d1_i_2__0
       (.I0(\tap_req_reg_n_0_[3] ),
        .I1(\tap_req_reg_n_0_[2] ),
        .I2(\tap_req_reg_n_0_[1] ),
        .I3(\tap_req_reg_n_0_[0] ),
        .I4(state[1]),
        .I5(state[0]),
        .O(sgn_d1_i_2__0_n_0));
  FDRE sgn_d1_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(sgn_d1_i_1__0_n_0),
        .Q(sgn_d1_reg_n_0),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT4 #(
    .INIT(16'hFB08)) 
    sgn_d2_i_1__0
       (.I0(sgn_d1_reg_n_0),
        .I1(state[1]),
        .I2(state[0]),
        .I3(sgn_d2),
        .O(sgn_d2_i_1__0_n_0));
  FDRE sgn_d2_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(sgn_d2_i_1__0_n_0),
        .Q(sgn_d2),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \tap_req[0]_i_1__0 
       (.I0(state[1]),
        .I1(\tap_req_reg_n_0_[0] ),
        .O(tap_req[0]));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT3 #(
    .INIT(8'h60)) 
    \tap_req[1]_i_1__0 
       (.I0(\tap_req_reg_n_0_[0] ),
        .I1(\tap_req_reg_n_0_[1] ),
        .I2(state[1]),
        .O(\tap_req[1]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT4 #(
    .INIT(16'h2A80)) 
    \tap_req[2]_i_1__0 
       (.I0(state[1]),
        .I1(\tap_req_reg_n_0_[1] ),
        .I2(\tap_req_reg_n_0_[0] ),
        .I3(\tap_req_reg_n_0_[2] ),
        .O(tap_req[2]));
  LUT6 #(
    .INIT(64'h6666666266666666)) 
    \tap_req[3]_i_1__0 
       (.I0(state[0]),
        .I1(state[1]),
        .I2(\tap_req_reg_n_0_[1] ),
        .I3(\tap_req_reg_n_0_[0] ),
        .I4(\tap_req_reg_n_0_[2] ),
        .I5(\tap_req_reg_n_0_[3] ),
        .O(\tap_req[3]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT5 #(
    .INIT(32'h2AAA8000)) 
    \tap_req[3]_i_2__0 
       (.I0(state[1]),
        .I1(\tap_req_reg_n_0_[0] ),
        .I2(\tap_req_reg_n_0_[1] ),
        .I3(\tap_req_reg_n_0_[2] ),
        .I4(\tap_req_reg_n_0_[3] ),
        .O(tap_req[3]));
  FDRE \tap_req_reg[0] 
       (.C(s_axi_aclk),
        .CE(\tap_req[3]_i_1__0_n_0 ),
        .D(tap_req[0]),
        .Q(\tap_req_reg_n_0_[0] ),
        .R(SR));
  FDRE \tap_req_reg[1] 
       (.C(s_axi_aclk),
        .CE(\tap_req[3]_i_1__0_n_0 ),
        .D(\tap_req[1]_i_1__0_n_0 ),
        .Q(\tap_req_reg_n_0_[1] ),
        .R(SR));
  FDRE \tap_req_reg[2] 
       (.C(s_axi_aclk),
        .CE(\tap_req[3]_i_1__0_n_0 ),
        .D(tap_req[2]),
        .Q(\tap_req_reg_n_0_[2] ),
        .R(SR));
  FDRE \tap_req_reg[3] 
       (.C(s_axi_aclk),
        .CE(\tap_req[3]_i_1__0_n_0 ),
        .D(tap_req[3]),
        .Q(\tap_req_reg_n_0_[3] ),
        .R(SR));
  design_1_ckks_dec_axi_ip_0_0_ckks_poly_mem64_4 u_c1_buf
       (.D(M_prime_out0[51:48]),
        .M_prime_out1_carry__11({\c2s_acc_reg_n_0_[51] ,\c2s_acc_reg_n_0_[50] ,\c2s_acc_reg_n_0_[49] ,\c2s_acc_reg_n_0_[48] ,\c2s_acc_reg_n_0_[47] ,\c2s_acc_reg_n_0_[46] ,\c2s_acc_reg_n_0_[45] ,\c2s_acc_reg_n_0_[44] ,\c2s_acc_reg_n_0_[43] ,\c2s_acc_reg_n_0_[42] ,\c2s_acc_reg_n_0_[41] ,\c2s_acc_reg_n_0_[40] ,\c2s_acc_reg_n_0_[39] ,\c2s_acc_reg_n_0_[38] ,\c2s_acc_reg_n_0_[37] ,\c2s_acc_reg_n_0_[36] ,\c2s_acc_reg_n_0_[35] ,\c2s_acc_reg_n_0_[34] ,\c2s_acc_reg_n_0_[33] ,\c2s_acc_reg_n_0_[32] ,\c2s_acc_reg_n_0_[31] ,\c2s_acc_reg_n_0_[30] ,\c2s_acc_reg_n_0_[29] ,\c2s_acc_reg_n_0_[28] ,\c2s_acc_reg_n_0_[27] ,\c2s_acc_reg_n_0_[26] ,\c2s_acc_reg_n_0_[25] ,\c2s_acc_reg_n_0_[24] ,\c2s_acc_reg_n_0_[23] ,\c2s_acc_reg_n_0_[22] ,\c2s_acc_reg_n_0_[21] ,\c2s_acc_reg_n_0_[20] ,\c2s_acc_reg_n_0_[19] ,\c2s_acc_reg_n_0_[18] ,\c2s_acc_reg_n_0_[17] ,\c2s_acc_reg_n_0_[16] ,\c2s_acc_reg_n_0_[15] ,\c2s_acc_reg_n_0_[14] ,\c2s_acc_reg_n_0_[13] ,\c2s_acc_reg_n_0_[12] ,\c2s_acc_reg_n_0_[11] ,\c2s_acc_reg_n_0_[10] ,\c2s_acc_reg_n_0_[9] ,\c2s_acc_reg_n_0_[8] ,\c2s_acc_reg_n_0_[7] ,\c2s_acc_reg_n_0_[6] ,\c2s_acc_reg_n_0_[5] ,\c2s_acc_reg_n_0_[4] ,\c2s_acc_reg_n_0_[3] ,\c2s_acc_reg_n_0_[2] ,\c2s_acc_reg_n_0_[1] ,\c2s_acc_reg_n_0_[0] }),
        .O(M_prime_out1__0[51:48]),
        .Q(Q),
        .S({u_c1_buf_n_4,u_c1_buf_n_5,u_c1_buf_n_6,u_c1_buf_n_7}),
        .WEA(c_we_reg_n_0),
        .dout(c1_dout),
        .mem_reg_0_0({u_c1_buf_n_59,u_c1_buf_n_60,u_c1_buf_n_61,u_c1_buf_n_62}),
        .mem_reg_0_1({u_c1_buf_n_63,u_c1_buf_n_64,u_c1_buf_n_65,u_c1_buf_n_66}),
        .mem_reg_0_2({u_c1_buf_n_67,u_c1_buf_n_68,u_c1_buf_n_69,u_c1_buf_n_70}),
        .mem_reg_0_3({u_c1_buf_n_71,u_c1_buf_n_72,u_c1_buf_n_73,u_c1_buf_n_74}),
        .mem_reg_0_4({u_c1_buf_n_75,u_c1_buf_n_76,u_c1_buf_n_77,u_c1_buf_n_78}),
        .mem_reg_0_5({u_c1_buf_n_79,u_c1_buf_n_80,u_c1_buf_n_81,u_c1_buf_n_82}),
        .mem_reg_0_6({u_c1_buf_n_83,u_c1_buf_n_84,u_c1_buf_n_85,u_c1_buf_n_86}),
        .mem_reg_0_7({u_c1_buf_n_87,u_c1_buf_n_88,u_c1_buf_n_89,u_c1_buf_n_90}),
        .mem_reg_0_8({u_c1_buf_n_91,u_c1_buf_n_92,u_c1_buf_n_93,u_c1_buf_n_94}),
        .mem_reg_0_9({\c1_addr_reg_n_0_[9] ,\c1_addr_reg_n_0_[8] ,\c1_addr_reg_n_0_[7] ,\c1_addr_reg_n_0_[6] ,\c1_addr_reg_n_0_[5] ,\c1_addr_reg_n_0_[4] ,\c1_addr_reg_n_0_[3] ,\c1_addr_reg_n_0_[2] ,\c1_addr_reg_n_0_[1] ,\c1_addr_reg_n_0_[0] }),
        .mem_reg_1_0({u_c1_buf_n_95,u_c1_buf_n_96,u_c1_buf_n_97,u_c1_buf_n_98}),
        .mem_reg_1_1({u_c1_buf_n_99,u_c1_buf_n_100,u_c1_buf_n_101,u_c1_buf_n_102}),
        .mem_reg_1_2({u_c1_buf_n_103,u_c1_buf_n_104,u_c1_buf_n_105,u_c1_buf_n_106}),
        .mem_reg_1_3(c1_din),
        .s_axi_aclk(s_axi_aclk));
  design_1_ckks_dec_axi_ip_0_0_ckks_poly_mem64_5 u_c2_buf
       (.D(c2s_acc[51:48]),
        .DI(level_q1_w),
        .O(c2s_acc10_out[51:48]),
        .Q({\c2s_acc_reg_n_0_[51] ,\c2s_acc_reg_n_0_[50] ,\c2s_acc_reg_n_0_[49] ,\c2s_acc_reg_n_0_[48] ,\c2s_acc_reg_n_0_[47] ,\c2s_acc_reg_n_0_[46] ,\c2s_acc_reg_n_0_[45] ,\c2s_acc_reg_n_0_[44] ,\c2s_acc_reg_n_0_[43] ,\c2s_acc_reg_n_0_[42] ,\c2s_acc_reg_n_0_[41] ,\c2s_acc_reg_n_0_[40] ,\c2s_acc_reg_n_0_[39] ,\c2s_acc_reg_n_0_[38] ,\c2s_acc_reg_n_0_[37] ,\c2s_acc_reg_n_0_[36] ,\c2s_acc_reg_n_0_[35] ,\c2s_acc_reg_n_0_[34] ,\c2s_acc_reg_n_0_[33] ,\c2s_acc_reg_n_0_[32] ,\c2s_acc_reg_n_0_[31] ,\c2s_acc_reg_n_0_[30] ,\c2s_acc_reg_n_0_[29] ,\c2s_acc_reg_n_0_[28] ,\c2s_acc_reg_n_0_[27] ,\c2s_acc_reg_n_0_[26] ,\c2s_acc_reg_n_0_[25] ,\c2s_acc_reg_n_0_[24] ,\c2s_acc_reg_n_0_[23] ,\c2s_acc_reg_n_0_[22] ,\c2s_acc_reg_n_0_[21] ,\c2s_acc_reg_n_0_[20] ,\c2s_acc_reg_n_0_[19] ,\c2s_acc_reg_n_0_[18] ,\c2s_acc_reg_n_0_[17] ,\c2s_acc_reg_n_0_[16] ,\c2s_acc_reg_n_0_[15] ,\c2s_acc_reg_n_0_[14] ,\c2s_acc_reg_n_0_[13] ,\c2s_acc_reg_n_0_[12] ,\c2s_acc_reg_n_0_[11] ,\c2s_acc_reg_n_0_[10] ,\c2s_acc_reg_n_0_[9] ,\c2s_acc_reg_n_0_[8] ,\c2s_acc_reg_n_0_[7] ,\c2s_acc_reg_n_0_[6] ,\c2s_acc_reg_n_0_[5] ,\c2s_acc_reg_n_0_[4] ,\c2s_acc_reg_n_0_[3] ,\c2s_acc_reg_n_0_[2] ,\c2s_acc_reg_n_0_[1] ,\c2s_acc_reg_n_0_[0] }),
        .S({u_c2_buf_n_5,u_c2_buf_n_6,u_c2_buf_n_7,u_c2_buf_n_8}),
        .\c2s_acc1_inferred__0/i__carry__11 (\c2s_acc_reg[48]_0 ),
        .\c2s_acc1_inferred__0/i__carry__11_0 (\c2s_acc_reg[48]_1 ),
        .\c2s_acc_reg[11] ({u_c2_buf_n_21,u_c2_buf_n_22,u_c2_buf_n_23,u_c2_buf_n_24}),
        .\c2s_acc_reg[11]_0 ({u_c2_buf_n_69,u_c2_buf_n_70,u_c2_buf_n_71,u_c2_buf_n_72}),
        .\c2s_acc_reg[15] ({u_c2_buf_n_25,u_c2_buf_n_26,u_c2_buf_n_27,u_c2_buf_n_28}),
        .\c2s_acc_reg[15]_0 ({u_c2_buf_n_73,u_c2_buf_n_74,u_c2_buf_n_75,u_c2_buf_n_76}),
        .\c2s_acc_reg[19] ({u_c2_buf_n_29,u_c2_buf_n_30,u_c2_buf_n_31,u_c2_buf_n_32}),
        .\c2s_acc_reg[19]_0 ({u_c2_buf_n_77,u_c2_buf_n_78,u_c2_buf_n_79,u_c2_buf_n_80}),
        .\c2s_acc_reg[23] ({u_c2_buf_n_33,u_c2_buf_n_34,u_c2_buf_n_35,u_c2_buf_n_36}),
        .\c2s_acc_reg[23]_0 ({u_c2_buf_n_81,u_c2_buf_n_82,u_c2_buf_n_83,u_c2_buf_n_84}),
        .\c2s_acc_reg[27] ({u_c2_buf_n_37,u_c2_buf_n_38,u_c2_buf_n_39,u_c2_buf_n_40}),
        .\c2s_acc_reg[27]_0 ({u_c2_buf_n_85,u_c2_buf_n_86,u_c2_buf_n_87,u_c2_buf_n_88}),
        .\c2s_acc_reg[31] ({u_c2_buf_n_41,u_c2_buf_n_42,u_c2_buf_n_43,u_c2_buf_n_44}),
        .\c2s_acc_reg[31]_0 ({u_c2_buf_n_89,u_c2_buf_n_90,u_c2_buf_n_91,u_c2_buf_n_92}),
        .\c2s_acc_reg[35] ({u_c2_buf_n_45,u_c2_buf_n_46,u_c2_buf_n_47,u_c2_buf_n_48}),
        .\c2s_acc_reg[35]_0 ({u_c2_buf_n_93,u_c2_buf_n_94,u_c2_buf_n_95,u_c2_buf_n_96}),
        .\c2s_acc_reg[39] ({u_c2_buf_n_49,u_c2_buf_n_50,u_c2_buf_n_51,u_c2_buf_n_52}),
        .\c2s_acc_reg[39]_0 ({u_c2_buf_n_97,u_c2_buf_n_98,u_c2_buf_n_99,u_c2_buf_n_100}),
        .\c2s_acc_reg[3] ({u_c2_buf_n_13,u_c2_buf_n_14,u_c2_buf_n_15,u_c2_buf_n_16}),
        .\c2s_acc_reg[3]_0 ({u_c2_buf_n_61,u_c2_buf_n_62,u_c2_buf_n_63,u_c2_buf_n_64}),
        .\c2s_acc_reg[43] ({u_c2_buf_n_53,u_c2_buf_n_54,u_c2_buf_n_55,u_c2_buf_n_56}),
        .\c2s_acc_reg[43]_0 ({u_c2_buf_n_101,u_c2_buf_n_102,u_c2_buf_n_103,u_c2_buf_n_104}),
        .\c2s_acc_reg[47] ({u_c2_buf_n_57,u_c2_buf_n_58,u_c2_buf_n_59,u_c2_buf_n_60}),
        .\c2s_acc_reg[47]_0 ({u_c2_buf_n_105,u_c2_buf_n_106,u_c2_buf_n_107,u_c2_buf_n_108}),
        .\c2s_acc_reg[48] (neg_d2_reg_n_0),
        .\c2s_acc_reg[48]_0 (\c2s_acc[51]_i_3_n_0 ),
        .\c2s_acc_reg[51] ({u_c2_buf_n_9,u_c2_buf_n_10,u_c2_buf_n_11,u_c2_buf_n_12}),
        .\c2s_acc_reg[51]_0 (c2s_acc1[51:48]),
        .\c2s_acc_reg[7] ({u_c2_buf_n_17,u_c2_buf_n_18,u_c2_buf_n_19,u_c2_buf_n_20}),
        .\c2s_acc_reg[7]_0 ({u_c2_buf_n_65,u_c2_buf_n_66,u_c2_buf_n_67,u_c2_buf_n_68}),
        .dout(c2_dout),
        .mem_reg_0_0({\c2_addr_reg_n_0_[9] ,\c2_addr_reg_n_0_[8] ,\c2_addr_reg_n_0_[7] ,\c2_addr_reg_n_0_[6] ,\c2_addr_reg_n_0_[5] ,\c2_addr_reg_n_0_[4] ,\c2_addr_reg_n_0_[3] ,\c2_addr_reg_n_0_[2] ,\c2_addr_reg_n_0_[1] ,\c2_addr_reg_n_0_[0] }),
        .mem_reg_1_0(c2_din),
        .s_axi_aclk(s_axi_aclk),
        .sgn_d2(sgn_d2),
        .state(state[1]),
        .we(c_we_reg_n_0));
endmodule

(* ORIG_REF_NAME = "ckks_poly_mem64" *) 
module design_1_ckks_dec_axi_ip_0_0_ckks_poly_mem64
   (D,
    Q,
    s_axi_araddr,
    \s_axi_rdata_reg[11] ,
    \s_axi_rdata_reg[9] ,
    \s_axi_rdata_reg[1] ,
    frame_done_latched,
    \s_axi_rdata_reg[0] ,
    s_axi_aclk,
    addr,
    din,
    E);
  output [31:0]D;
  input [29:0]Q;
  input [3:0]s_axi_araddr;
  input [10:0]\s_axi_rdata_reg[11] ;
  input [9:0]\s_axi_rdata_reg[9] ;
  input \s_axi_rdata_reg[1] ;
  input frame_done_latched;
  input \s_axi_rdata_reg[0] ;
  input s_axi_aclk;
  input [9:0]addr;
  input [47:0]din;
  input [0:0]E;

  wire [31:0]D;
  wire [0:0]E;
  wire [29:0]Q;
  wire [9:0]addr;
  wire [47:0]din;
  wire frame_done_latched;
  wire [63:0]out_rd;
  wire s_axi_aclk;
  wire [3:0]s_axi_araddr;
  wire \s_axi_rdata[0]_i_2_n_0 ;
  wire \s_axi_rdata[10]_i_2_n_0 ;
  wire \s_axi_rdata[11]_i_2_n_0 ;
  wire \s_axi_rdata[12]_i_2_n_0 ;
  wire \s_axi_rdata[13]_i_2_n_0 ;
  wire \s_axi_rdata[14]_i_2_n_0 ;
  wire \s_axi_rdata[15]_i_2_n_0 ;
  wire \s_axi_rdata[16]_i_2_n_0 ;
  wire \s_axi_rdata[17]_i_2_n_0 ;
  wire \s_axi_rdata[18]_i_2_n_0 ;
  wire \s_axi_rdata[19]_i_2_n_0 ;
  wire \s_axi_rdata[1]_i_2_n_0 ;
  wire \s_axi_rdata[20]_i_2_n_0 ;
  wire \s_axi_rdata[21]_i_2_n_0 ;
  wire \s_axi_rdata[22]_i_2_n_0 ;
  wire \s_axi_rdata[23]_i_2_n_0 ;
  wire \s_axi_rdata[24]_i_2_n_0 ;
  wire \s_axi_rdata[25]_i_2_n_0 ;
  wire \s_axi_rdata[26]_i_2_n_0 ;
  wire \s_axi_rdata[27]_i_2_n_0 ;
  wire \s_axi_rdata[28]_i_2_n_0 ;
  wire \s_axi_rdata[29]_i_2_n_0 ;
  wire \s_axi_rdata[2]_i_2_n_0 ;
  wire \s_axi_rdata[30]_i_2_n_0 ;
  wire \s_axi_rdata[31]_i_2_n_0 ;
  wire \s_axi_rdata[3]_i_2_n_0 ;
  wire \s_axi_rdata[4]_i_2_n_0 ;
  wire \s_axi_rdata[5]_i_2_n_0 ;
  wire \s_axi_rdata[6]_i_2_n_0 ;
  wire \s_axi_rdata[7]_i_2_n_0 ;
  wire \s_axi_rdata[8]_i_2_n_0 ;
  wire \s_axi_rdata[9]_i_2_n_0 ;
  wire \s_axi_rdata_reg[0] ;
  wire [10:0]\s_axi_rdata_reg[11] ;
  wire \s_axi_rdata_reg[1] ;
  wire [9:0]\s_axi_rdata_reg[9] ;
  wire NLW_mem_reg_0_CASCADEOUTA_UNCONNECTED;
  wire NLW_mem_reg_0_CASCADEOUTB_UNCONNECTED;
  wire NLW_mem_reg_0_DBITERR_UNCONNECTED;
  wire NLW_mem_reg_0_INJECTDBITERR_UNCONNECTED;
  wire NLW_mem_reg_0_INJECTSBITERR_UNCONNECTED;
  wire NLW_mem_reg_0_SBITERR_UNCONNECTED;
  wire [31:0]NLW_mem_reg_0_DOBDO_UNCONNECTED;
  wire [3:0]NLW_mem_reg_0_DOPBDOP_UNCONNECTED;
  wire [7:0]NLW_mem_reg_0_ECCPARITY_UNCONNECTED;
  wire [8:0]NLW_mem_reg_0_RDADDRECC_UNCONNECTED;
  wire NLW_mem_reg_1_CASCADEOUTA_UNCONNECTED;
  wire NLW_mem_reg_1_CASCADEOUTB_UNCONNECTED;
  wire NLW_mem_reg_1_DBITERR_UNCONNECTED;
  wire NLW_mem_reg_1_INJECTDBITERR_UNCONNECTED;
  wire NLW_mem_reg_1_INJECTSBITERR_UNCONNECTED;
  wire NLW_mem_reg_1_SBITERR_UNCONNECTED;
  wire [31:28]NLW_mem_reg_1_DOADO_UNCONNECTED;
  wire [31:0]NLW_mem_reg_1_DOBDO_UNCONNECTED;
  wire [3:0]NLW_mem_reg_1_DOPADOP_UNCONNECTED;
  wire [3:0]NLW_mem_reg_1_DOPBDOP_UNCONNECTED;
  wire [7:0]NLW_mem_reg_1_ECCPARITY_UNCONNECTED;
  wire [8:0]NLW_mem_reg_1_RDADDRECC_UNCONNECTED;

  (* \MEM.PORTA.DATA_BIT_LAYOUT  = "p4_d32" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-6 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "65536" *) 
  (* RTL_RAM_NAME = "ckks_dec_axi_wrapper/u_dec_out_buf/mem_reg" *) 
  (* RTL_RAM_STYLE = "block" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "35" *) 
  RAMB36E1 #(
    .DOA_REG(0),
    .DOB_REG(0),
    .EN_ECC_READ("FALSE"),
    .EN_ECC_WRITE("FALSE"),
    .INITP_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_10(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_11(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_12(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_13(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_14(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_15(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_16(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_17(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_18(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_19(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_20(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_21(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_22(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_23(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_24(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_25(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_26(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_27(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_28(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_29(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_30(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_31(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_32(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_33(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_34(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_35(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_36(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_37(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_38(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_39(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_40(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_41(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_42(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_43(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_44(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_45(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_46(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_47(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_48(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_49(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_50(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_51(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_52(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_53(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_54(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_55(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_56(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_57(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_58(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_59(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_60(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_61(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_62(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_63(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_64(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_65(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_66(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_67(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_68(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_69(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_70(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_71(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_72(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_73(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_74(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_75(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_76(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_77(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_78(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_79(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_A(36'h000000000),
    .INIT_B(36'h000000000),
    .RAM_EXTENSION_A("NONE"),
    .RAM_EXTENSION_B("NONE"),
    .RAM_MODE("TDP"),
    .RDADDR_COLLISION_HWCONFIG("PERFORMANCE"),
    .READ_WIDTH_A(36),
    .READ_WIDTH_B(0),
    .RSTREG_PRIORITY_A("RSTREG"),
    .RSTREG_PRIORITY_B("RSTREG"),
    .SIM_COLLISION_CHECK("ALL"),
    .SIM_DEVICE("7SERIES"),
    .SRVAL_A(36'h000000000),
    .SRVAL_B(36'h000000000),
    .WRITE_MODE_A("READ_FIRST"),
    .WRITE_MODE_B("WRITE_FIRST"),
    .WRITE_WIDTH_A(36),
    .WRITE_WIDTH_B(0)) 
    mem_reg_0
       (.ADDRARDADDR({1'b1,addr,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ADDRBWRADDR({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CASCADEINA(1'b1),
        .CASCADEINB(1'b0),
        .CASCADEOUTA(NLW_mem_reg_0_CASCADEOUTA_UNCONNECTED),
        .CASCADEOUTB(NLW_mem_reg_0_CASCADEOUTB_UNCONNECTED),
        .CLKARDCLK(s_axi_aclk),
        .CLKBWRCLK(1'b0),
        .DBITERR(NLW_mem_reg_0_DBITERR_UNCONNECTED),
        .DIADI(din[31:0]),
        .DIBDI({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .DIPADIP(din[35:32]),
        .DIPBDIP({1'b1,1'b1,1'b1,1'b1}),
        .DOADO(out_rd[31:0]),
        .DOBDO(NLW_mem_reg_0_DOBDO_UNCONNECTED[31:0]),
        .DOPADOP(out_rd[35:32]),
        .DOPBDOP(NLW_mem_reg_0_DOPBDOP_UNCONNECTED[3:0]),
        .ECCPARITY(NLW_mem_reg_0_ECCPARITY_UNCONNECTED[7:0]),
        .ENARDEN(1'b1),
        .ENBWREN(1'b0),
        .INJECTDBITERR(NLW_mem_reg_0_INJECTDBITERR_UNCONNECTED),
        .INJECTSBITERR(NLW_mem_reg_0_INJECTSBITERR_UNCONNECTED),
        .RDADDRECC(NLW_mem_reg_0_RDADDRECC_UNCONNECTED[8:0]),
        .REGCEAREGCE(1'b0),
        .REGCEB(1'b0),
        .RSTRAMARSTRAM(1'b0),
        .RSTRAMB(1'b0),
        .RSTREGARSTREG(1'b0),
        .RSTREGB(1'b0),
        .SBITERR(NLW_mem_reg_0_SBITERR_UNCONNECTED),
        .WEA({E,E,E,E}),
        .WEBWE({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}));
  (* \MEM.PORTA.DATA_BIT_LAYOUT  = "p0_d28" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-6 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "65536" *) 
  (* RTL_RAM_NAME = "ckks_dec_axi_wrapper/u_dec_out_buf/mem_reg" *) 
  (* RTL_RAM_STYLE = "block" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "36" *) 
  (* ram_slice_end = "63" *) 
  RAMB36E1 #(
    .DOA_REG(0),
    .DOB_REG(0),
    .EN_ECC_READ("FALSE"),
    .EN_ECC_WRITE("FALSE"),
    .INITP_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_10(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_11(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_12(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_13(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_14(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_15(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_16(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_17(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_18(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_19(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_20(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_21(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_22(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_23(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_24(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_25(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_26(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_27(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_28(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_29(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_30(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_31(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_32(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_33(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_34(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_35(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_36(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_37(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_38(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_39(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_40(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_41(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_42(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_43(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_44(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_45(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_46(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_47(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_48(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_49(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_50(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_51(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_52(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_53(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_54(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_55(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_56(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_57(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_58(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_59(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_60(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_61(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_62(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_63(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_64(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_65(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_66(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_67(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_68(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_69(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_70(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_71(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_72(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_73(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_74(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_75(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_76(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_77(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_78(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_79(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_A(36'h000000000),
    .INIT_B(36'h000000000),
    .RAM_EXTENSION_A("NONE"),
    .RAM_EXTENSION_B("NONE"),
    .RAM_MODE("TDP"),
    .RDADDR_COLLISION_HWCONFIG("PERFORMANCE"),
    .READ_WIDTH_A(36),
    .READ_WIDTH_B(0),
    .RSTREG_PRIORITY_A("RSTREG"),
    .RSTREG_PRIORITY_B("RSTREG"),
    .SIM_COLLISION_CHECK("ALL"),
    .SIM_DEVICE("7SERIES"),
    .SRVAL_A(36'h000000000),
    .SRVAL_B(36'h000000000),
    .WRITE_MODE_A("READ_FIRST"),
    .WRITE_MODE_B("WRITE_FIRST"),
    .WRITE_WIDTH_A(36),
    .WRITE_WIDTH_B(0)) 
    mem_reg_1
       (.ADDRARDADDR({1'b1,addr,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ADDRBWRADDR({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CASCADEINA(1'b1),
        .CASCADEINB(1'b0),
        .CASCADEOUTA(NLW_mem_reg_1_CASCADEOUTA_UNCONNECTED),
        .CASCADEOUTB(NLW_mem_reg_1_CASCADEOUTB_UNCONNECTED),
        .CLKARDCLK(s_axi_aclk),
        .CLKBWRCLK(1'b0),
        .DBITERR(NLW_mem_reg_1_DBITERR_UNCONNECTED),
        .DIADI({1'b0,1'b0,1'b0,1'b0,din[47],din[47],din[47],din[47],din[47],din[47],din[47],din[47],din[47],din[47],din[47],din[47],din[47],din[47],din[47],din[47],din[47:36]}),
        .DIBDI({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .DIPADIP({1'b0,1'b0,1'b0,1'b0}),
        .DIPBDIP({1'b1,1'b1,1'b1,1'b1}),
        .DOADO({NLW_mem_reg_1_DOADO_UNCONNECTED[31:28],out_rd[63:36]}),
        .DOBDO(NLW_mem_reg_1_DOBDO_UNCONNECTED[31:0]),
        .DOPADOP(NLW_mem_reg_1_DOPADOP_UNCONNECTED[3:0]),
        .DOPBDOP(NLW_mem_reg_1_DOPBDOP_UNCONNECTED[3:0]),
        .ECCPARITY(NLW_mem_reg_1_ECCPARITY_UNCONNECTED[7:0]),
        .ENARDEN(1'b1),
        .ENBWREN(1'b0),
        .INJECTDBITERR(NLW_mem_reg_1_INJECTDBITERR_UNCONNECTED),
        .INJECTSBITERR(NLW_mem_reg_1_INJECTSBITERR_UNCONNECTED),
        .RDADDRECC(NLW_mem_reg_1_RDADDRECC_UNCONNECTED[8:0]),
        .REGCEAREGCE(1'b0),
        .REGCEB(1'b0),
        .RSTRAMARSTRAM(1'b0),
        .RSTRAMB(1'b0),
        .RSTREGARSTREG(1'b0),
        .RSTREGB(1'b0),
        .SBITERR(NLW_mem_reg_1_SBITERR_UNCONNECTED),
        .WEA({E,E,E,E}),
        .WEBWE({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}));
  LUT6 #(
    .INIT(64'h0404540404040404)) 
    \s_axi_rdata[0]_i_1 
       (.I0(s_axi_araddr[2]),
        .I1(\s_axi_rdata[0]_i_2_n_0 ),
        .I2(s_axi_araddr[1]),
        .I3(s_axi_araddr[3]),
        .I4(s_axi_araddr[0]),
        .I5(out_rd[32]),
        .O(D[0]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[0]_i_2 
       (.I0(out_rd[0]),
        .I1(\s_axi_rdata_reg[9] [0]),
        .I2(s_axi_araddr[3]),
        .I3(frame_done_latched),
        .I4(s_axi_araddr[0]),
        .I5(\s_axi_rdata_reg[0] ),
        .O(\s_axi_rdata[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h4444544444444444)) 
    \s_axi_rdata[10]_i_1 
       (.I0(s_axi_araddr[2]),
        .I1(\s_axi_rdata[10]_i_2_n_0 ),
        .I2(s_axi_araddr[3]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[0]),
        .I5(out_rd[42]),
        .O(D[10]));
  LUT6 #(
    .INIT(64'h00000000CCE200E2)) 
    \s_axi_rdata[10]_i_2 
       (.I0(Q[8]),
        .I1(s_axi_araddr[0]),
        .I2(\s_axi_rdata_reg[11] [9]),
        .I3(s_axi_araddr[3]),
        .I4(out_rd[10]),
        .I5(s_axi_araddr[1]),
        .O(\s_axi_rdata[10]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h4444544444444444)) 
    \s_axi_rdata[11]_i_1 
       (.I0(s_axi_araddr[2]),
        .I1(\s_axi_rdata[11]_i_2_n_0 ),
        .I2(s_axi_araddr[3]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[0]),
        .I5(out_rd[43]),
        .O(D[11]));
  LUT6 #(
    .INIT(64'h00000000CCE200E2)) 
    \s_axi_rdata[11]_i_2 
       (.I0(Q[9]),
        .I1(s_axi_araddr[0]),
        .I2(\s_axi_rdata_reg[11] [10]),
        .I3(s_axi_araddr[3]),
        .I4(out_rd[11]),
        .I5(s_axi_araddr[1]),
        .O(\s_axi_rdata[11]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair85" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \s_axi_rdata[12]_i_1 
       (.I0(s_axi_araddr[2]),
        .I1(\s_axi_rdata[12]_i_2_n_0 ),
        .O(D[12]));
  LUT6 #(
    .INIT(64'hF05FFFF3FF5FFFF3)) 
    \s_axi_rdata[12]_i_2 
       (.I0(out_rd[12]),
        .I1(Q[10]),
        .I2(s_axi_araddr[0]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[3]),
        .I5(out_rd[44]),
        .O(\s_axi_rdata[12]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair85" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \s_axi_rdata[13]_i_1 
       (.I0(s_axi_araddr[2]),
        .I1(\s_axi_rdata[13]_i_2_n_0 ),
        .O(D[13]));
  LUT6 #(
    .INIT(64'hF05FFFF3FF5FFFF3)) 
    \s_axi_rdata[13]_i_2 
       (.I0(out_rd[13]),
        .I1(Q[11]),
        .I2(s_axi_araddr[0]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[3]),
        .I5(out_rd[45]),
        .O(\s_axi_rdata[13]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair86" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \s_axi_rdata[14]_i_1 
       (.I0(s_axi_araddr[2]),
        .I1(\s_axi_rdata[14]_i_2_n_0 ),
        .O(D[14]));
  LUT6 #(
    .INIT(64'hF05FFFF3FF5FFFF3)) 
    \s_axi_rdata[14]_i_2 
       (.I0(out_rd[14]),
        .I1(Q[12]),
        .I2(s_axi_araddr[0]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[3]),
        .I5(out_rd[46]),
        .O(\s_axi_rdata[14]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair86" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \s_axi_rdata[15]_i_1 
       (.I0(s_axi_araddr[2]),
        .I1(\s_axi_rdata[15]_i_2_n_0 ),
        .O(D[15]));
  LUT6 #(
    .INIT(64'hF05FFFF3FF5FFFF3)) 
    \s_axi_rdata[15]_i_2 
       (.I0(out_rd[15]),
        .I1(Q[13]),
        .I2(s_axi_araddr[0]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[3]),
        .I5(out_rd[47]),
        .O(\s_axi_rdata[15]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair87" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \s_axi_rdata[16]_i_1 
       (.I0(s_axi_araddr[2]),
        .I1(\s_axi_rdata[16]_i_2_n_0 ),
        .O(D[16]));
  LUT6 #(
    .INIT(64'hF05FFFF3FF5FFFF3)) 
    \s_axi_rdata[16]_i_2 
       (.I0(out_rd[16]),
        .I1(Q[14]),
        .I2(s_axi_araddr[0]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[3]),
        .I5(out_rd[48]),
        .O(\s_axi_rdata[16]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair87" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \s_axi_rdata[17]_i_1 
       (.I0(s_axi_araddr[2]),
        .I1(\s_axi_rdata[17]_i_2_n_0 ),
        .O(D[17]));
  LUT6 #(
    .INIT(64'hF05FFFF3FF5FFFF3)) 
    \s_axi_rdata[17]_i_2 
       (.I0(out_rd[17]),
        .I1(Q[15]),
        .I2(s_axi_araddr[0]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[3]),
        .I5(out_rd[49]),
        .O(\s_axi_rdata[17]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair88" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \s_axi_rdata[18]_i_1 
       (.I0(s_axi_araddr[2]),
        .I1(\s_axi_rdata[18]_i_2_n_0 ),
        .O(D[18]));
  LUT6 #(
    .INIT(64'hF05FFFF3FF5FFFF3)) 
    \s_axi_rdata[18]_i_2 
       (.I0(out_rd[18]),
        .I1(Q[16]),
        .I2(s_axi_araddr[0]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[3]),
        .I5(out_rd[50]),
        .O(\s_axi_rdata[18]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair88" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \s_axi_rdata[19]_i_1 
       (.I0(s_axi_araddr[2]),
        .I1(\s_axi_rdata[19]_i_2_n_0 ),
        .O(D[19]));
  LUT6 #(
    .INIT(64'hF05FFFF3FF5FFFF3)) 
    \s_axi_rdata[19]_i_2 
       (.I0(out_rd[19]),
        .I1(Q[17]),
        .I2(s_axi_araddr[0]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[3]),
        .I5(out_rd[51]),
        .O(\s_axi_rdata[19]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0404540404040404)) 
    \s_axi_rdata[1]_i_1 
       (.I0(s_axi_araddr[2]),
        .I1(\s_axi_rdata[1]_i_2_n_0 ),
        .I2(s_axi_araddr[1]),
        .I3(s_axi_araddr[3]),
        .I4(s_axi_araddr[0]),
        .I5(out_rd[33]),
        .O(D[1]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[1]_i_2 
       (.I0(out_rd[1]),
        .I1(\s_axi_rdata_reg[9] [1]),
        .I2(s_axi_araddr[3]),
        .I3(\s_axi_rdata_reg[11] [0]),
        .I4(s_axi_araddr[0]),
        .I5(\s_axi_rdata_reg[1] ),
        .O(\s_axi_rdata[1]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair89" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \s_axi_rdata[20]_i_1 
       (.I0(s_axi_araddr[2]),
        .I1(\s_axi_rdata[20]_i_2_n_0 ),
        .O(D[20]));
  LUT6 #(
    .INIT(64'hF05FFFF3FF5FFFF3)) 
    \s_axi_rdata[20]_i_2 
       (.I0(out_rd[20]),
        .I1(Q[18]),
        .I2(s_axi_araddr[0]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[3]),
        .I5(out_rd[52]),
        .O(\s_axi_rdata[20]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair89" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \s_axi_rdata[21]_i_1 
       (.I0(s_axi_araddr[2]),
        .I1(\s_axi_rdata[21]_i_2_n_0 ),
        .O(D[21]));
  LUT6 #(
    .INIT(64'hF05FFFF3FF5FFFF3)) 
    \s_axi_rdata[21]_i_2 
       (.I0(out_rd[21]),
        .I1(Q[19]),
        .I2(s_axi_araddr[0]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[3]),
        .I5(out_rd[53]),
        .O(\s_axi_rdata[21]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair90" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \s_axi_rdata[22]_i_1 
       (.I0(s_axi_araddr[2]),
        .I1(\s_axi_rdata[22]_i_2_n_0 ),
        .O(D[22]));
  LUT6 #(
    .INIT(64'hF05FFFF3FF5FFFF3)) 
    \s_axi_rdata[22]_i_2 
       (.I0(out_rd[22]),
        .I1(Q[20]),
        .I2(s_axi_araddr[0]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[3]),
        .I5(out_rd[54]),
        .O(\s_axi_rdata[22]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair90" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \s_axi_rdata[23]_i_1 
       (.I0(s_axi_araddr[2]),
        .I1(\s_axi_rdata[23]_i_2_n_0 ),
        .O(D[23]));
  LUT6 #(
    .INIT(64'hF05FFFF3FF5FFFF3)) 
    \s_axi_rdata[23]_i_2 
       (.I0(out_rd[23]),
        .I1(Q[21]),
        .I2(s_axi_araddr[0]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[3]),
        .I5(out_rd[55]),
        .O(\s_axi_rdata[23]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair91" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \s_axi_rdata[24]_i_1 
       (.I0(s_axi_araddr[2]),
        .I1(\s_axi_rdata[24]_i_2_n_0 ),
        .O(D[24]));
  LUT6 #(
    .INIT(64'hF05FFFF3FF5FFFF3)) 
    \s_axi_rdata[24]_i_2 
       (.I0(out_rd[24]),
        .I1(Q[22]),
        .I2(s_axi_araddr[0]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[3]),
        .I5(out_rd[56]),
        .O(\s_axi_rdata[24]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair91" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \s_axi_rdata[25]_i_1 
       (.I0(s_axi_araddr[2]),
        .I1(\s_axi_rdata[25]_i_2_n_0 ),
        .O(D[25]));
  LUT6 #(
    .INIT(64'hF05FFFF3FF5FFFF3)) 
    \s_axi_rdata[25]_i_2 
       (.I0(out_rd[25]),
        .I1(Q[23]),
        .I2(s_axi_araddr[0]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[3]),
        .I5(out_rd[57]),
        .O(\s_axi_rdata[25]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair92" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \s_axi_rdata[26]_i_1 
       (.I0(s_axi_araddr[2]),
        .I1(\s_axi_rdata[26]_i_2_n_0 ),
        .O(D[26]));
  LUT6 #(
    .INIT(64'hF05FFFF3FF5FFFF3)) 
    \s_axi_rdata[26]_i_2 
       (.I0(out_rd[26]),
        .I1(Q[24]),
        .I2(s_axi_araddr[0]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[3]),
        .I5(out_rd[58]),
        .O(\s_axi_rdata[26]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair92" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \s_axi_rdata[27]_i_1 
       (.I0(s_axi_araddr[2]),
        .I1(\s_axi_rdata[27]_i_2_n_0 ),
        .O(D[27]));
  LUT6 #(
    .INIT(64'hF05FFFF3FF5FFFF3)) 
    \s_axi_rdata[27]_i_2 
       (.I0(out_rd[27]),
        .I1(Q[25]),
        .I2(s_axi_araddr[0]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[3]),
        .I5(out_rd[59]),
        .O(\s_axi_rdata[27]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair93" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \s_axi_rdata[28]_i_1 
       (.I0(s_axi_araddr[2]),
        .I1(\s_axi_rdata[28]_i_2_n_0 ),
        .O(D[28]));
  LUT6 #(
    .INIT(64'hF05FFFF3FF5FFFF3)) 
    \s_axi_rdata[28]_i_2 
       (.I0(out_rd[28]),
        .I1(Q[26]),
        .I2(s_axi_araddr[0]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[3]),
        .I5(out_rd[60]),
        .O(\s_axi_rdata[28]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair93" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \s_axi_rdata[29]_i_1 
       (.I0(s_axi_araddr[2]),
        .I1(\s_axi_rdata[29]_i_2_n_0 ),
        .O(D[29]));
  LUT6 #(
    .INIT(64'hF05FFFF3FF5FFFF3)) 
    \s_axi_rdata[29]_i_2 
       (.I0(out_rd[29]),
        .I1(Q[27]),
        .I2(s_axi_araddr[0]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[3]),
        .I5(out_rd[61]),
        .O(\s_axi_rdata[29]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0404540404040404)) 
    \s_axi_rdata[2]_i_1 
       (.I0(s_axi_araddr[2]),
        .I1(\s_axi_rdata[2]_i_2_n_0 ),
        .I2(s_axi_araddr[1]),
        .I3(s_axi_araddr[3]),
        .I4(s_axi_araddr[0]),
        .I5(out_rd[34]),
        .O(D[2]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[2]_i_2 
       (.I0(out_rd[2]),
        .I1(\s_axi_rdata_reg[9] [2]),
        .I2(s_axi_araddr[3]),
        .I3(\s_axi_rdata_reg[11] [1]),
        .I4(s_axi_araddr[0]),
        .I5(Q[0]),
        .O(\s_axi_rdata[2]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair94" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \s_axi_rdata[30]_i_1 
       (.I0(s_axi_araddr[2]),
        .I1(\s_axi_rdata[30]_i_2_n_0 ),
        .O(D[30]));
  LUT6 #(
    .INIT(64'hF05FFFF3FF5FFFF3)) 
    \s_axi_rdata[30]_i_2 
       (.I0(out_rd[30]),
        .I1(Q[28]),
        .I2(s_axi_araddr[0]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[3]),
        .I5(out_rd[62]),
        .O(\s_axi_rdata[30]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair94" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \s_axi_rdata[31]_i_1 
       (.I0(s_axi_araddr[2]),
        .I1(\s_axi_rdata[31]_i_2_n_0 ),
        .O(D[31]));
  LUT6 #(
    .INIT(64'hCCFFFFFF7777CFCF)) 
    \s_axi_rdata[31]_i_2 
       (.I0(out_rd[63]),
        .I1(s_axi_araddr[1]),
        .I2(Q[29]),
        .I3(out_rd[31]),
        .I4(s_axi_araddr[3]),
        .I5(s_axi_araddr[0]),
        .O(\s_axi_rdata[31]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0404540404040404)) 
    \s_axi_rdata[3]_i_1 
       (.I0(s_axi_araddr[2]),
        .I1(\s_axi_rdata[3]_i_2_n_0 ),
        .I2(s_axi_araddr[1]),
        .I3(s_axi_araddr[3]),
        .I4(s_axi_araddr[0]),
        .I5(out_rd[35]),
        .O(D[3]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[3]_i_2 
       (.I0(out_rd[3]),
        .I1(\s_axi_rdata_reg[9] [3]),
        .I2(s_axi_araddr[3]),
        .I3(\s_axi_rdata_reg[11] [2]),
        .I4(s_axi_araddr[0]),
        .I5(Q[1]),
        .O(\s_axi_rdata[3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0404540404040404)) 
    \s_axi_rdata[4]_i_1 
       (.I0(s_axi_araddr[2]),
        .I1(\s_axi_rdata[4]_i_2_n_0 ),
        .I2(s_axi_araddr[1]),
        .I3(s_axi_araddr[3]),
        .I4(s_axi_araddr[0]),
        .I5(out_rd[36]),
        .O(D[4]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[4]_i_2 
       (.I0(out_rd[4]),
        .I1(\s_axi_rdata_reg[9] [4]),
        .I2(s_axi_araddr[3]),
        .I3(\s_axi_rdata_reg[11] [3]),
        .I4(s_axi_araddr[0]),
        .I5(Q[2]),
        .O(\s_axi_rdata[4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0404540404040404)) 
    \s_axi_rdata[5]_i_1 
       (.I0(s_axi_araddr[2]),
        .I1(\s_axi_rdata[5]_i_2_n_0 ),
        .I2(s_axi_araddr[1]),
        .I3(s_axi_araddr[3]),
        .I4(s_axi_araddr[0]),
        .I5(out_rd[37]),
        .O(D[5]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[5]_i_2 
       (.I0(out_rd[5]),
        .I1(\s_axi_rdata_reg[9] [5]),
        .I2(s_axi_araddr[3]),
        .I3(\s_axi_rdata_reg[11] [4]),
        .I4(s_axi_araddr[0]),
        .I5(Q[3]),
        .O(\s_axi_rdata[5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0404540404040404)) 
    \s_axi_rdata[6]_i_1 
       (.I0(s_axi_araddr[2]),
        .I1(\s_axi_rdata[6]_i_2_n_0 ),
        .I2(s_axi_araddr[1]),
        .I3(s_axi_araddr[3]),
        .I4(s_axi_araddr[0]),
        .I5(out_rd[38]),
        .O(D[6]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[6]_i_2 
       (.I0(out_rd[6]),
        .I1(\s_axi_rdata_reg[9] [6]),
        .I2(s_axi_araddr[3]),
        .I3(\s_axi_rdata_reg[11] [5]),
        .I4(s_axi_araddr[0]),
        .I5(Q[4]),
        .O(\s_axi_rdata[6]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0404540404040404)) 
    \s_axi_rdata[7]_i_1 
       (.I0(s_axi_araddr[2]),
        .I1(\s_axi_rdata[7]_i_2_n_0 ),
        .I2(s_axi_araddr[1]),
        .I3(s_axi_araddr[3]),
        .I4(s_axi_araddr[0]),
        .I5(out_rd[39]),
        .O(D[7]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[7]_i_2 
       (.I0(out_rd[7]),
        .I1(\s_axi_rdata_reg[9] [7]),
        .I2(s_axi_araddr[3]),
        .I3(\s_axi_rdata_reg[11] [6]),
        .I4(s_axi_araddr[0]),
        .I5(Q[5]),
        .O(\s_axi_rdata[7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0404540404040404)) 
    \s_axi_rdata[8]_i_1 
       (.I0(s_axi_araddr[2]),
        .I1(\s_axi_rdata[8]_i_2_n_0 ),
        .I2(s_axi_araddr[1]),
        .I3(s_axi_araddr[3]),
        .I4(s_axi_araddr[0]),
        .I5(out_rd[40]),
        .O(D[8]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[8]_i_2 
       (.I0(out_rd[8]),
        .I1(\s_axi_rdata_reg[9] [8]),
        .I2(s_axi_araddr[3]),
        .I3(\s_axi_rdata_reg[11] [7]),
        .I4(s_axi_araddr[0]),
        .I5(Q[6]),
        .O(\s_axi_rdata[8]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0404540404040404)) 
    \s_axi_rdata[9]_i_1 
       (.I0(s_axi_araddr[2]),
        .I1(\s_axi_rdata[9]_i_2_n_0 ),
        .I2(s_axi_araddr[1]),
        .I3(s_axi_araddr[3]),
        .I4(s_axi_araddr[0]),
        .I5(out_rd[41]),
        .O(D[9]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[9]_i_2 
       (.I0(out_rd[9]),
        .I1(\s_axi_rdata_reg[9] [9]),
        .I2(s_axi_araddr[3]),
        .I3(\s_axi_rdata_reg[11] [8]),
        .I4(s_axi_araddr[0]),
        .I5(Q[7]),
        .O(\s_axi_rdata[9]_i_2_n_0 ));
endmodule

(* ORIG_REF_NAME = "ckks_poly_mem64" *) 
module design_1_ckks_dec_axi_ip_0_0_ckks_poly_mem64_0
   (D,
    S,
    dout,
    mem_reg_0_0,
    mem_reg_0_1,
    mem_reg_0_2,
    mem_reg_0_3,
    mem_reg_0_4,
    mem_reg_0_5,
    mem_reg_0_6,
    mem_reg_0_7,
    mem_reg_0_8,
    mem_reg_1_0,
    mem_reg_1_1,
    mem_reg_1_2,
    O,
    state,
    \C1_rel_out_reg[36] ,
    \C1_rel_out_reg[36]_0 ,
    \C1_rel_out_reg[36]_1 ,
    Q,
    s_axi_aclk,
    mem_reg_0_9,
    mem_reg_1_3,
    WEA);
  output [2:0]D;
  output [3:0]S;
  output [50:0]dout;
  output [3:0]mem_reg_0_0;
  output [3:0]mem_reg_0_1;
  output [3:0]mem_reg_0_2;
  output [3:0]mem_reg_0_3;
  output [3:0]mem_reg_0_4;
  output [3:0]mem_reg_0_5;
  output [3:0]mem_reg_0_6;
  output [3:0]mem_reg_0_7;
  output [3:0]mem_reg_0_8;
  output [3:0]mem_reg_1_0;
  output [3:0]mem_reg_1_1;
  output [3:0]mem_reg_1_2;
  input [2:0]O;
  input [0:0]state;
  input \C1_rel_out_reg[36] ;
  input \C1_rel_out_reg[36]_0 ;
  input [2:0]\C1_rel_out_reg[36]_1 ;
  input [51:0]Q;
  input s_axi_aclk;
  input [9:0]mem_reg_0_9;
  input [51:0]mem_reg_1_3;
  input [0:0]WEA;

  wire \C1_rel_out_reg[36] ;
  wire \C1_rel_out_reg[36]_0 ;
  wire [2:0]\C1_rel_out_reg[36]_1 ;
  wire [2:0]D;
  wire [2:0]O;
  wire [51:0]Q;
  wire [3:0]S;
  wire [0:0]WEA;
  wire [51:51]d1_dout;
  wire [50:0]dout;
  wire [3:0]mem_reg_0_0;
  wire [3:0]mem_reg_0_1;
  wire [3:0]mem_reg_0_2;
  wire [3:0]mem_reg_0_3;
  wire [3:0]mem_reg_0_4;
  wire [3:0]mem_reg_0_5;
  wire [3:0]mem_reg_0_6;
  wire [3:0]mem_reg_0_7;
  wire [3:0]mem_reg_0_8;
  wire [9:0]mem_reg_0_9;
  wire [3:0]mem_reg_1_0;
  wire [3:0]mem_reg_1_1;
  wire [3:0]mem_reg_1_2;
  wire [51:0]mem_reg_1_3;
  wire s_axi_aclk;
  wire [0:0]state;
  wire NLW_mem_reg_0_CASCADEOUTA_UNCONNECTED;
  wire NLW_mem_reg_0_CASCADEOUTB_UNCONNECTED;
  wire NLW_mem_reg_0_DBITERR_UNCONNECTED;
  wire NLW_mem_reg_0_INJECTDBITERR_UNCONNECTED;
  wire NLW_mem_reg_0_INJECTSBITERR_UNCONNECTED;
  wire NLW_mem_reg_0_SBITERR_UNCONNECTED;
  wire [31:0]NLW_mem_reg_0_DOBDO_UNCONNECTED;
  wire [3:0]NLW_mem_reg_0_DOPBDOP_UNCONNECTED;
  wire [7:0]NLW_mem_reg_0_ECCPARITY_UNCONNECTED;
  wire [8:0]NLW_mem_reg_0_RDADDRECC_UNCONNECTED;
  wire [15:0]NLW_mem_reg_1_DOBDO_UNCONNECTED;
  wire [1:0]NLW_mem_reg_1_DOPADOP_UNCONNECTED;
  wire [1:0]NLW_mem_reg_1_DOPBDOP_UNCONNECTED;

  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C1_rel_out[34]_i_1 
       (.I0(O[0]),
        .I1(state),
        .I2(\C1_rel_out_reg[36] ),
        .I3(\C1_rel_out_reg[36]_0 ),
        .I4(\C1_rel_out_reg[36]_1 [0]),
        .O(D[0]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C1_rel_out[35]_i_1 
       (.I0(O[1]),
        .I1(state),
        .I2(\C1_rel_out_reg[36] ),
        .I3(\C1_rel_out_reg[36]_0 ),
        .I4(\C1_rel_out_reg[36]_1 [1]),
        .O(D[1]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C1_rel_out[36]_i_1 
       (.I0(O[2]),
        .I1(state),
        .I2(\C1_rel_out_reg[36] ),
        .I3(\C1_rel_out_reg[36]_0 ),
        .I4(\C1_rel_out_reg[36]_1 [2]),
        .O(D[2]));
  LUT2 #(
    .INIT(4'h6)) 
    c1_signed1_carry__0_i_1
       (.I0(dout[7]),
        .I1(Q[7]),
        .O(mem_reg_0_1[3]));
  LUT2 #(
    .INIT(4'h6)) 
    c1_signed1_carry__0_i_2
       (.I0(dout[6]),
        .I1(Q[6]),
        .O(mem_reg_0_1[2]));
  LUT2 #(
    .INIT(4'h6)) 
    c1_signed1_carry__0_i_3
       (.I0(dout[5]),
        .I1(Q[5]),
        .O(mem_reg_0_1[1]));
  LUT2 #(
    .INIT(4'h6)) 
    c1_signed1_carry__0_i_4
       (.I0(dout[4]),
        .I1(Q[4]),
        .O(mem_reg_0_1[0]));
  LUT2 #(
    .INIT(4'h6)) 
    c1_signed1_carry__10_i_1
       (.I0(dout[47]),
        .I1(Q[47]),
        .O(mem_reg_1_2[3]));
  LUT2 #(
    .INIT(4'h6)) 
    c1_signed1_carry__10_i_2
       (.I0(dout[46]),
        .I1(Q[46]),
        .O(mem_reg_1_2[2]));
  LUT2 #(
    .INIT(4'h6)) 
    c1_signed1_carry__10_i_3
       (.I0(dout[45]),
        .I1(Q[45]),
        .O(mem_reg_1_2[1]));
  LUT2 #(
    .INIT(4'h6)) 
    c1_signed1_carry__10_i_4
       (.I0(dout[44]),
        .I1(Q[44]),
        .O(mem_reg_1_2[0]));
  LUT2 #(
    .INIT(4'h6)) 
    c1_signed1_carry__11_i_1
       (.I0(Q[51]),
        .I1(d1_dout),
        .O(S[3]));
  LUT2 #(
    .INIT(4'h6)) 
    c1_signed1_carry__11_i_2
       (.I0(dout[50]),
        .I1(Q[50]),
        .O(S[2]));
  LUT2 #(
    .INIT(4'h6)) 
    c1_signed1_carry__11_i_3
       (.I0(dout[49]),
        .I1(Q[49]),
        .O(S[1]));
  LUT2 #(
    .INIT(4'h6)) 
    c1_signed1_carry__11_i_4
       (.I0(dout[48]),
        .I1(Q[48]),
        .O(S[0]));
  LUT2 #(
    .INIT(4'h6)) 
    c1_signed1_carry__1_i_1
       (.I0(dout[11]),
        .I1(Q[11]),
        .O(mem_reg_0_2[3]));
  LUT2 #(
    .INIT(4'h6)) 
    c1_signed1_carry__1_i_2
       (.I0(dout[10]),
        .I1(Q[10]),
        .O(mem_reg_0_2[2]));
  LUT2 #(
    .INIT(4'h6)) 
    c1_signed1_carry__1_i_3
       (.I0(dout[9]),
        .I1(Q[9]),
        .O(mem_reg_0_2[1]));
  LUT2 #(
    .INIT(4'h6)) 
    c1_signed1_carry__1_i_4
       (.I0(dout[8]),
        .I1(Q[8]),
        .O(mem_reg_0_2[0]));
  LUT2 #(
    .INIT(4'h6)) 
    c1_signed1_carry__2_i_1
       (.I0(dout[15]),
        .I1(Q[15]),
        .O(mem_reg_0_3[3]));
  LUT2 #(
    .INIT(4'h6)) 
    c1_signed1_carry__2_i_2
       (.I0(dout[14]),
        .I1(Q[14]),
        .O(mem_reg_0_3[2]));
  LUT2 #(
    .INIT(4'h6)) 
    c1_signed1_carry__2_i_3
       (.I0(dout[13]),
        .I1(Q[13]),
        .O(mem_reg_0_3[1]));
  LUT2 #(
    .INIT(4'h6)) 
    c1_signed1_carry__2_i_4
       (.I0(dout[12]),
        .I1(Q[12]),
        .O(mem_reg_0_3[0]));
  LUT2 #(
    .INIT(4'h6)) 
    c1_signed1_carry__3_i_1
       (.I0(dout[19]),
        .I1(Q[19]),
        .O(mem_reg_0_4[3]));
  LUT2 #(
    .INIT(4'h6)) 
    c1_signed1_carry__3_i_2
       (.I0(dout[18]),
        .I1(Q[18]),
        .O(mem_reg_0_4[2]));
  LUT2 #(
    .INIT(4'h6)) 
    c1_signed1_carry__3_i_3
       (.I0(dout[17]),
        .I1(Q[17]),
        .O(mem_reg_0_4[1]));
  LUT2 #(
    .INIT(4'h6)) 
    c1_signed1_carry__3_i_4
       (.I0(dout[16]),
        .I1(Q[16]),
        .O(mem_reg_0_4[0]));
  LUT2 #(
    .INIT(4'h6)) 
    c1_signed1_carry__4_i_1
       (.I0(dout[23]),
        .I1(Q[23]),
        .O(mem_reg_0_5[3]));
  LUT2 #(
    .INIT(4'h6)) 
    c1_signed1_carry__4_i_2
       (.I0(dout[22]),
        .I1(Q[22]),
        .O(mem_reg_0_5[2]));
  LUT2 #(
    .INIT(4'h6)) 
    c1_signed1_carry__4_i_3
       (.I0(dout[21]),
        .I1(Q[21]),
        .O(mem_reg_0_5[1]));
  LUT2 #(
    .INIT(4'h6)) 
    c1_signed1_carry__4_i_4
       (.I0(dout[20]),
        .I1(Q[20]),
        .O(mem_reg_0_5[0]));
  LUT2 #(
    .INIT(4'h6)) 
    c1_signed1_carry__5_i_1
       (.I0(dout[27]),
        .I1(Q[27]),
        .O(mem_reg_0_6[3]));
  LUT2 #(
    .INIT(4'h6)) 
    c1_signed1_carry__5_i_2
       (.I0(dout[26]),
        .I1(Q[26]),
        .O(mem_reg_0_6[2]));
  LUT2 #(
    .INIT(4'h6)) 
    c1_signed1_carry__5_i_3
       (.I0(dout[25]),
        .I1(Q[25]),
        .O(mem_reg_0_6[1]));
  LUT2 #(
    .INIT(4'h6)) 
    c1_signed1_carry__5_i_4
       (.I0(dout[24]),
        .I1(Q[24]),
        .O(mem_reg_0_6[0]));
  LUT2 #(
    .INIT(4'h6)) 
    c1_signed1_carry__6_i_1
       (.I0(dout[31]),
        .I1(Q[31]),
        .O(mem_reg_0_7[3]));
  LUT2 #(
    .INIT(4'h6)) 
    c1_signed1_carry__6_i_2
       (.I0(dout[30]),
        .I1(Q[30]),
        .O(mem_reg_0_7[2]));
  LUT2 #(
    .INIT(4'h6)) 
    c1_signed1_carry__6_i_3
       (.I0(dout[29]),
        .I1(Q[29]),
        .O(mem_reg_0_7[1]));
  LUT2 #(
    .INIT(4'h6)) 
    c1_signed1_carry__6_i_4
       (.I0(dout[28]),
        .I1(Q[28]),
        .O(mem_reg_0_7[0]));
  LUT2 #(
    .INIT(4'h6)) 
    c1_signed1_carry__7_i_1
       (.I0(dout[35]),
        .I1(Q[35]),
        .O(mem_reg_0_8[3]));
  LUT2 #(
    .INIT(4'h6)) 
    c1_signed1_carry__7_i_2
       (.I0(dout[34]),
        .I1(Q[34]),
        .O(mem_reg_0_8[2]));
  LUT2 #(
    .INIT(4'h6)) 
    c1_signed1_carry__7_i_3
       (.I0(dout[33]),
        .I1(Q[33]),
        .O(mem_reg_0_8[1]));
  LUT2 #(
    .INIT(4'h6)) 
    c1_signed1_carry__7_i_4
       (.I0(dout[32]),
        .I1(Q[32]),
        .O(mem_reg_0_8[0]));
  LUT2 #(
    .INIT(4'h6)) 
    c1_signed1_carry__8_i_1
       (.I0(dout[39]),
        .I1(Q[39]),
        .O(mem_reg_1_0[3]));
  LUT2 #(
    .INIT(4'h6)) 
    c1_signed1_carry__8_i_2
       (.I0(dout[38]),
        .I1(Q[38]),
        .O(mem_reg_1_0[2]));
  LUT2 #(
    .INIT(4'h6)) 
    c1_signed1_carry__8_i_3
       (.I0(dout[37]),
        .I1(Q[37]),
        .O(mem_reg_1_0[1]));
  LUT2 #(
    .INIT(4'h6)) 
    c1_signed1_carry__8_i_4
       (.I0(dout[36]),
        .I1(Q[36]),
        .O(mem_reg_1_0[0]));
  LUT2 #(
    .INIT(4'h6)) 
    c1_signed1_carry__9_i_1
       (.I0(dout[43]),
        .I1(Q[43]),
        .O(mem_reg_1_1[3]));
  LUT2 #(
    .INIT(4'h6)) 
    c1_signed1_carry__9_i_2
       (.I0(dout[42]),
        .I1(Q[42]),
        .O(mem_reg_1_1[2]));
  LUT2 #(
    .INIT(4'h6)) 
    c1_signed1_carry__9_i_3
       (.I0(dout[41]),
        .I1(Q[41]),
        .O(mem_reg_1_1[1]));
  LUT2 #(
    .INIT(4'h6)) 
    c1_signed1_carry__9_i_4
       (.I0(dout[40]),
        .I1(Q[40]),
        .O(mem_reg_1_1[0]));
  LUT2 #(
    .INIT(4'h6)) 
    c1_signed1_carry_i_1
       (.I0(dout[3]),
        .I1(Q[3]),
        .O(mem_reg_0_0[3]));
  LUT2 #(
    .INIT(4'h6)) 
    c1_signed1_carry_i_2
       (.I0(dout[2]),
        .I1(Q[2]),
        .O(mem_reg_0_0[2]));
  LUT2 #(
    .INIT(4'h6)) 
    c1_signed1_carry_i_3
       (.I0(dout[1]),
        .I1(Q[1]),
        .O(mem_reg_0_0[1]));
  LUT2 #(
    .INIT(4'h6)) 
    c1_signed1_carry_i_4
       (.I0(dout[0]),
        .I1(Q[0]),
        .O(mem_reg_0_0[0]));
  (* \MEM.PORTA.DATA_BIT_LAYOUT  = "p4_d32" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-6 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "53248" *) 
  (* RTL_RAM_NAME = "ckks_dec_axi_wrapper/u_dec_core/u_relin/u_d1_mem/mem_reg" *) 
  (* RTL_RAM_STYLE = "block" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "35" *) 
  RAMB36E1 #(
    .DOA_REG(0),
    .DOB_REG(0),
    .EN_ECC_READ("FALSE"),
    .EN_ECC_WRITE("FALSE"),
    .INITP_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_10(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_11(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_12(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_13(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_14(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_15(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_16(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_17(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_18(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_19(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_20(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_21(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_22(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_23(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_24(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_25(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_26(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_27(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_28(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_29(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_30(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_31(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_32(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_33(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_34(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_35(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_36(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_37(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_38(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_39(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_40(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_41(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_42(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_43(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_44(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_45(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_46(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_47(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_48(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_49(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_50(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_51(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_52(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_53(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_54(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_55(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_56(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_57(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_58(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_59(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_60(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_61(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_62(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_63(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_64(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_65(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_66(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_67(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_68(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_69(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_70(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_71(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_72(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_73(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_74(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_75(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_76(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_77(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_78(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_79(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_A(36'h000000000),
    .INIT_B(36'h000000000),
    .RAM_EXTENSION_A("NONE"),
    .RAM_EXTENSION_B("NONE"),
    .RAM_MODE("TDP"),
    .RDADDR_COLLISION_HWCONFIG("PERFORMANCE"),
    .READ_WIDTH_A(36),
    .READ_WIDTH_B(0),
    .RSTREG_PRIORITY_A("RSTREG"),
    .RSTREG_PRIORITY_B("RSTREG"),
    .SIM_COLLISION_CHECK("ALL"),
    .SIM_DEVICE("7SERIES"),
    .SRVAL_A(36'h000000000),
    .SRVAL_B(36'h000000000),
    .WRITE_MODE_A("READ_FIRST"),
    .WRITE_MODE_B("WRITE_FIRST"),
    .WRITE_WIDTH_A(36),
    .WRITE_WIDTH_B(0)) 
    mem_reg_0
       (.ADDRARDADDR({1'b1,mem_reg_0_9,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ADDRBWRADDR({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CASCADEINA(1'b1),
        .CASCADEINB(1'b0),
        .CASCADEOUTA(NLW_mem_reg_0_CASCADEOUTA_UNCONNECTED),
        .CASCADEOUTB(NLW_mem_reg_0_CASCADEOUTB_UNCONNECTED),
        .CLKARDCLK(s_axi_aclk),
        .CLKBWRCLK(1'b0),
        .DBITERR(NLW_mem_reg_0_DBITERR_UNCONNECTED),
        .DIADI(mem_reg_1_3[31:0]),
        .DIBDI({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .DIPADIP(mem_reg_1_3[35:32]),
        .DIPBDIP({1'b1,1'b1,1'b1,1'b1}),
        .DOADO(dout[31:0]),
        .DOBDO(NLW_mem_reg_0_DOBDO_UNCONNECTED[31:0]),
        .DOPADOP(dout[35:32]),
        .DOPBDOP(NLW_mem_reg_0_DOPBDOP_UNCONNECTED[3:0]),
        .ECCPARITY(NLW_mem_reg_0_ECCPARITY_UNCONNECTED[7:0]),
        .ENARDEN(1'b1),
        .ENBWREN(1'b0),
        .INJECTDBITERR(NLW_mem_reg_0_INJECTDBITERR_UNCONNECTED),
        .INJECTSBITERR(NLW_mem_reg_0_INJECTSBITERR_UNCONNECTED),
        .RDADDRECC(NLW_mem_reg_0_RDADDRECC_UNCONNECTED[8:0]),
        .REGCEAREGCE(1'b0),
        .REGCEB(1'b0),
        .RSTRAMARSTRAM(1'b0),
        .RSTRAMB(1'b0),
        .RSTREGARSTREG(1'b0),
        .RSTREGB(1'b0),
        .SBITERR(NLW_mem_reg_0_SBITERR_UNCONNECTED),
        .WEA({WEA,WEA,WEA,WEA}),
        .WEBWE({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}));
  (* \MEM.PORTA.DATA_BIT_LAYOUT  = "p0_d16" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-6 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "53248" *) 
  (* RTL_RAM_NAME = "ckks_dec_axi_wrapper/u_dec_core/u_relin/u_d1_mem/mem_reg" *) 
  (* RTL_RAM_STYLE = "block" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "36" *) 
  (* ram_slice_end = "51" *) 
  RAMB18E1 #(
    .DOA_REG(0),
    .DOB_REG(0),
    .INITP_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_10(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_11(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_12(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_13(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_14(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_15(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_16(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_17(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_18(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_19(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_20(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_21(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_22(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_23(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_24(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_25(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_26(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_27(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_28(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_29(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_30(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_31(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_32(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_33(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_34(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_35(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_36(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_37(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_38(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_39(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_A(18'h00000),
    .INIT_B(18'h00000),
    .RAM_MODE("TDP"),
    .RDADDR_COLLISION_HWCONFIG("PERFORMANCE"),
    .READ_WIDTH_A(18),
    .READ_WIDTH_B(0),
    .RSTREG_PRIORITY_A("RSTREG"),
    .RSTREG_PRIORITY_B("RSTREG"),
    .SIM_COLLISION_CHECK("ALL"),
    .SIM_DEVICE("7SERIES"),
    .SRVAL_A(18'h00000),
    .SRVAL_B(18'h00000),
    .WRITE_MODE_A("READ_FIRST"),
    .WRITE_MODE_B("WRITE_FIRST"),
    .WRITE_WIDTH_A(18),
    .WRITE_WIDTH_B(0)) 
    mem_reg_1
       (.ADDRARDADDR({mem_reg_0_9,1'b0,1'b0,1'b0,1'b0}),
        .ADDRBWRADDR({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CLKARDCLK(s_axi_aclk),
        .CLKBWRCLK(1'b0),
        .DIADI(mem_reg_1_3[51:36]),
        .DIBDI({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .DIPADIP({1'b0,1'b0}),
        .DIPBDIP({1'b1,1'b1}),
        .DOADO({d1_dout,dout[50:36]}),
        .DOBDO(NLW_mem_reg_1_DOBDO_UNCONNECTED[15:0]),
        .DOPADOP(NLW_mem_reg_1_DOPADOP_UNCONNECTED[1:0]),
        .DOPBDOP(NLW_mem_reg_1_DOPBDOP_UNCONNECTED[1:0]),
        .ENARDEN(1'b1),
        .ENBWREN(1'b0),
        .REGCEAREGCE(1'b0),
        .REGCEB(1'b0),
        .RSTRAMARSTRAM(1'b0),
        .RSTRAMB(1'b0),
        .RSTREGARSTREG(1'b0),
        .RSTREGB(1'b0),
        .WEA({WEA,WEA}),
        .WEBWE({1'b0,1'b0,1'b0,1'b0}));
endmodule

(* ORIG_REF_NAME = "ckks_poly_mem64" *) 
module design_1_ckks_dec_axi_ip_0_0_ckks_poly_mem64_1
   (D,
    S,
    dout,
    O,
    state,
    \C2_rel_out_reg[36] ,
    \C2_rel_out_reg[36]_0 ,
    \C2_rel_out_reg[36]_1 ,
    s_axi_aclk,
    Q,
    mem_reg_1_0,
    WEA);
  output [2:0]D;
  output [3:0]S;
  output [35:0]dout;
  input [2:0]O;
  input [0:0]state;
  input \C2_rel_out_reg[36] ;
  input \C2_rel_out_reg[36]_0 ;
  input [2:0]\C2_rel_out_reg[36]_1 ;
  input s_axi_aclk;
  input [9:0]Q;
  input [51:0]mem_reg_1_0;
  input [0:0]WEA;

  wire \C2_rel_out_reg[36] ;
  wire \C2_rel_out_reg[36]_0 ;
  wire [2:0]\C2_rel_out_reg[36]_1 ;
  wire [2:0]D;
  wire [2:0]O;
  wire [9:0]Q;
  wire [3:0]S;
  wire [0:0]WEA;
  wire [35:0]dout;
  wire mem_reg_0_n_23;
  wire mem_reg_0_n_24;
  wire mem_reg_0_n_25;
  wire mem_reg_0_n_26;
  wire mem_reg_0_n_27;
  wire mem_reg_0_n_28;
  wire mem_reg_0_n_29;
  wire mem_reg_0_n_30;
  wire mem_reg_0_n_31;
  wire mem_reg_0_n_32;
  wire mem_reg_0_n_33;
  wire mem_reg_0_n_34;
  wire mem_reg_0_n_35;
  wire [51:0]mem_reg_1_0;
  wire s_axi_aclk;
  wire [0:0]state;
  wire NLW_mem_reg_0_CASCADEOUTA_UNCONNECTED;
  wire NLW_mem_reg_0_CASCADEOUTB_UNCONNECTED;
  wire NLW_mem_reg_0_DBITERR_UNCONNECTED;
  wire NLW_mem_reg_0_INJECTDBITERR_UNCONNECTED;
  wire NLW_mem_reg_0_INJECTSBITERR_UNCONNECTED;
  wire NLW_mem_reg_0_SBITERR_UNCONNECTED;
  wire [31:0]NLW_mem_reg_0_DOBDO_UNCONNECTED;
  wire [3:0]NLW_mem_reg_0_DOPBDOP_UNCONNECTED;
  wire [7:0]NLW_mem_reg_0_ECCPARITY_UNCONNECTED;
  wire [8:0]NLW_mem_reg_0_RDADDRECC_UNCONNECTED;
  wire [15:0]NLW_mem_reg_1_DOBDO_UNCONNECTED;
  wire [1:0]NLW_mem_reg_1_DOPADOP_UNCONNECTED;
  wire [1:0]NLW_mem_reg_1_DOPBDOP_UNCONNECTED;

  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C2_rel_out[34]_i_1 
       (.I0(O[0]),
        .I1(state),
        .I2(\C2_rel_out_reg[36] ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(\C2_rel_out_reg[36]_1 [0]),
        .O(D[0]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C2_rel_out[35]_i_1 
       (.I0(O[1]),
        .I1(state),
        .I2(\C2_rel_out_reg[36] ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(\C2_rel_out_reg[36]_1 [1]),
        .O(D[1]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C2_rel_out[36]_i_1 
       (.I0(O[2]),
        .I1(state),
        .I2(\C2_rel_out_reg[36] ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(\C2_rel_out_reg[36]_1 [2]),
        .O(D[2]));
  LUT1 #(
    .INIT(2'h1)) 
    c2_rescaled0_carry_i_1
       (.I0(dout[0]),
        .O(S[1]));
  (* \MEM.PORTA.DATA_BIT_LAYOUT  = "p4_d32" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-6 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "53248" *) 
  (* RTL_RAM_NAME = "ckks_dec_axi_wrapper/u_dec_core/u_relin/u_d2_mem/mem_reg" *) 
  (* RTL_RAM_STYLE = "block" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "35" *) 
  RAMB36E1 #(
    .DOA_REG(0),
    .DOB_REG(0),
    .EN_ECC_READ("FALSE"),
    .EN_ECC_WRITE("FALSE"),
    .INITP_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_10(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_11(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_12(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_13(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_14(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_15(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_16(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_17(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_18(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_19(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_20(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_21(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_22(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_23(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_24(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_25(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_26(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_27(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_28(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_29(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_30(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_31(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_32(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_33(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_34(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_35(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_36(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_37(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_38(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_39(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_40(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_41(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_42(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_43(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_44(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_45(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_46(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_47(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_48(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_49(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_50(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_51(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_52(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_53(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_54(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_55(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_56(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_57(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_58(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_59(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_60(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_61(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_62(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_63(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_64(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_65(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_66(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_67(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_68(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_69(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_70(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_71(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_72(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_73(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_74(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_75(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_76(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_77(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_78(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_79(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_A(36'h000000000),
    .INIT_B(36'h000000000),
    .RAM_EXTENSION_A("NONE"),
    .RAM_EXTENSION_B("NONE"),
    .RAM_MODE("TDP"),
    .RDADDR_COLLISION_HWCONFIG("PERFORMANCE"),
    .READ_WIDTH_A(36),
    .READ_WIDTH_B(0),
    .RSTREG_PRIORITY_A("RSTREG"),
    .RSTREG_PRIORITY_B("RSTREG"),
    .SIM_COLLISION_CHECK("ALL"),
    .SIM_DEVICE("7SERIES"),
    .SRVAL_A(36'h000000000),
    .SRVAL_B(36'h000000000),
    .WRITE_MODE_A("READ_FIRST"),
    .WRITE_MODE_B("WRITE_FIRST"),
    .WRITE_WIDTH_A(36),
    .WRITE_WIDTH_B(0)) 
    mem_reg_0
       (.ADDRARDADDR({1'b1,Q,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ADDRBWRADDR({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CASCADEINA(1'b1),
        .CASCADEINB(1'b0),
        .CASCADEOUTA(NLW_mem_reg_0_CASCADEOUTA_UNCONNECTED),
        .CASCADEOUTB(NLW_mem_reg_0_CASCADEOUTB_UNCONNECTED),
        .CLKARDCLK(s_axi_aclk),
        .CLKBWRCLK(1'b0),
        .DBITERR(NLW_mem_reg_0_DBITERR_UNCONNECTED),
        .DIADI(mem_reg_1_0[31:0]),
        .DIBDI({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .DIPADIP(mem_reg_1_0[35:32]),
        .DIPBDIP({1'b1,1'b1,1'b1,1'b1}),
        .DOADO({dout[15:1],S[3:2],dout[0],S[0],mem_reg_0_n_23,mem_reg_0_n_24,mem_reg_0_n_25,mem_reg_0_n_26,mem_reg_0_n_27,mem_reg_0_n_28,mem_reg_0_n_29,mem_reg_0_n_30,mem_reg_0_n_31,mem_reg_0_n_32,mem_reg_0_n_33,mem_reg_0_n_34,mem_reg_0_n_35}),
        .DOBDO(NLW_mem_reg_0_DOBDO_UNCONNECTED[31:0]),
        .DOPADOP(dout[19:16]),
        .DOPBDOP(NLW_mem_reg_0_DOPBDOP_UNCONNECTED[3:0]),
        .ECCPARITY(NLW_mem_reg_0_ECCPARITY_UNCONNECTED[7:0]),
        .ENARDEN(1'b1),
        .ENBWREN(1'b0),
        .INJECTDBITERR(NLW_mem_reg_0_INJECTDBITERR_UNCONNECTED),
        .INJECTSBITERR(NLW_mem_reg_0_INJECTSBITERR_UNCONNECTED),
        .RDADDRECC(NLW_mem_reg_0_RDADDRECC_UNCONNECTED[8:0]),
        .REGCEAREGCE(1'b0),
        .REGCEB(1'b0),
        .RSTRAMARSTRAM(1'b0),
        .RSTRAMB(1'b0),
        .RSTREGARSTREG(1'b0),
        .RSTREGB(1'b0),
        .SBITERR(NLW_mem_reg_0_SBITERR_UNCONNECTED),
        .WEA({WEA,WEA,WEA,WEA}),
        .WEBWE({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}));
  (* \MEM.PORTA.DATA_BIT_LAYOUT  = "p0_d16" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-6 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "53248" *) 
  (* RTL_RAM_NAME = "ckks_dec_axi_wrapper/u_dec_core/u_relin/u_d2_mem/mem_reg" *) 
  (* RTL_RAM_STYLE = "block" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "36" *) 
  (* ram_slice_end = "51" *) 
  RAMB18E1 #(
    .DOA_REG(0),
    .DOB_REG(0),
    .INITP_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_10(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_11(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_12(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_13(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_14(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_15(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_16(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_17(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_18(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_19(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_20(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_21(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_22(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_23(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_24(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_25(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_26(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_27(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_28(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_29(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_30(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_31(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_32(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_33(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_34(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_35(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_36(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_37(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_38(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_39(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_A(18'h00000),
    .INIT_B(18'h00000),
    .RAM_MODE("TDP"),
    .RDADDR_COLLISION_HWCONFIG("PERFORMANCE"),
    .READ_WIDTH_A(18),
    .READ_WIDTH_B(0),
    .RSTREG_PRIORITY_A("RSTREG"),
    .RSTREG_PRIORITY_B("RSTREG"),
    .SIM_COLLISION_CHECK("ALL"),
    .SIM_DEVICE("7SERIES"),
    .SRVAL_A(18'h00000),
    .SRVAL_B(18'h00000),
    .WRITE_MODE_A("READ_FIRST"),
    .WRITE_MODE_B("WRITE_FIRST"),
    .WRITE_WIDTH_A(18),
    .WRITE_WIDTH_B(0)) 
    mem_reg_1
       (.ADDRARDADDR({Q,1'b0,1'b0,1'b0,1'b0}),
        .ADDRBWRADDR({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CLKARDCLK(s_axi_aclk),
        .CLKBWRCLK(1'b0),
        .DIADI(mem_reg_1_0[51:36]),
        .DIBDI({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .DIPADIP({1'b0,1'b0}),
        .DIPBDIP({1'b1,1'b1}),
        .DOADO(dout[35:20]),
        .DOBDO(NLW_mem_reg_1_DOBDO_UNCONNECTED[15:0]),
        .DOPADOP(NLW_mem_reg_1_DOPADOP_UNCONNECTED[1:0]),
        .DOPBDOP(NLW_mem_reg_1_DOPBDOP_UNCONNECTED[1:0]),
        .ENARDEN(1'b1),
        .ENBWREN(1'b0),
        .REGCEAREGCE(1'b0),
        .REGCEB(1'b0),
        .RSTRAMARSTRAM(1'b0),
        .RSTRAMB(1'b0),
        .RSTREGARSTREG(1'b0),
        .RSTREGB(1'b0),
        .WEA({WEA,WEA}),
        .WEBWE({1'b0,1'b0,1'b0,1'b0}));
endmodule

(* ORIG_REF_NAME = "ckks_poly_mem64" *) 
module design_1_ckks_dec_axi_ip_0_0_ckks_poly_mem64_2
   (S,
    dout,
    \acc_reg[51] ,
    \acc_reg[3] ,
    \acc_reg[7] ,
    \acc_reg[11] ,
    \acc_reg[15] ,
    \acc_reg[19] ,
    \acc_reg[23] ,
    \acc_reg[27] ,
    \acc_reg[31] ,
    \acc_reg[35] ,
    \acc_reg[39] ,
    \acc_reg[43] ,
    \acc_reg[47] ,
    \acc_reg[3]_0 ,
    \acc_reg[7]_0 ,
    \acc_reg[11]_0 ,
    \acc_reg[15]_0 ,
    \acc_reg[19]_0 ,
    \acc_reg[23]_0 ,
    \acc_reg[27]_0 ,
    \acc_reg[31]_0 ,
    \acc_reg[35]_0 ,
    \acc_reg[39]_0 ,
    \acc_reg[43]_0 ,
    \acc_reg[47]_0 ,
    D,
    Q,
    state,
    O,
    \d3s_din_reg[48] ,
    \d3s_din_reg[51] ,
    s_axi_aclk,
    mem_reg_0_0,
    mem_reg_1_0,
    we);
  output [3:0]S;
  output [0:0]dout;
  output [3:0]\acc_reg[51] ;
  output [3:0]\acc_reg[3] ;
  output [3:0]\acc_reg[7] ;
  output [3:0]\acc_reg[11] ;
  output [3:0]\acc_reg[15] ;
  output [3:0]\acc_reg[19] ;
  output [3:0]\acc_reg[23] ;
  output [3:0]\acc_reg[27] ;
  output [3:0]\acc_reg[31] ;
  output [3:0]\acc_reg[35] ;
  output [3:0]\acc_reg[39] ;
  output [3:0]\acc_reg[43] ;
  output [3:0]\acc_reg[47] ;
  output [3:0]\acc_reg[3]_0 ;
  output [3:0]\acc_reg[7]_0 ;
  output [3:0]\acc_reg[11]_0 ;
  output [3:0]\acc_reg[15]_0 ;
  output [3:0]\acc_reg[19]_0 ;
  output [3:0]\acc_reg[23]_0 ;
  output [3:0]\acc_reg[27]_0 ;
  output [3:0]\acc_reg[31]_0 ;
  output [3:0]\acc_reg[35]_0 ;
  output [3:0]\acc_reg[39]_0 ;
  output [3:0]\acc_reg[43]_0 ;
  output [3:0]\acc_reg[47]_0 ;
  output [3:0]D;
  input [51:0]Q;
  input [0:0]state;
  input [3:0]O;
  input \d3s_din_reg[48] ;
  input [3:0]\d3s_din_reg[51] ;
  input s_axi_aclk;
  input [9:0]mem_reg_0_0;
  input [51:0]mem_reg_1_0;
  input we;

  wire [3:0]D;
  wire [3:0]O;
  wire [51:0]Q;
  wire [3:0]S;
  wire [3:0]\acc_reg[11] ;
  wire [3:0]\acc_reg[11]_0 ;
  wire [3:0]\acc_reg[15] ;
  wire [3:0]\acc_reg[15]_0 ;
  wire [3:0]\acc_reg[19] ;
  wire [3:0]\acc_reg[19]_0 ;
  wire [3:0]\acc_reg[23] ;
  wire [3:0]\acc_reg[23]_0 ;
  wire [3:0]\acc_reg[27] ;
  wire [3:0]\acc_reg[27]_0 ;
  wire [3:0]\acc_reg[31] ;
  wire [3:0]\acc_reg[31]_0 ;
  wire [3:0]\acc_reg[35] ;
  wire [3:0]\acc_reg[35]_0 ;
  wire [3:0]\acc_reg[39] ;
  wire [3:0]\acc_reg[39]_0 ;
  wire [3:0]\acc_reg[3] ;
  wire [3:0]\acc_reg[3]_0 ;
  wire [3:0]\acc_reg[43] ;
  wire [3:0]\acc_reg[43]_0 ;
  wire [3:0]\acc_reg[47] ;
  wire [3:0]\acc_reg[47]_0 ;
  wire [3:0]\acc_reg[51] ;
  wire [3:0]\acc_reg[7] ;
  wire [3:0]\acc_reg[7]_0 ;
  wire [51:1]d3_dout;
  wire \d3s_din_reg[48] ;
  wire [3:0]\d3s_din_reg[51] ;
  wire [0:0]dout;
  wire i__carry__0_i_5__1_n_0;
  wire i__carry__0_i_5__1_n_1;
  wire i__carry__0_i_5__1_n_2;
  wire i__carry__0_i_5__1_n_3;
  wire i__carry__0_i_5__1_n_4;
  wire i__carry__0_i_5__1_n_5;
  wire i__carry__0_i_5__1_n_6;
  wire i__carry__0_i_5__1_n_7;
  wire i__carry__10_i_5__0_n_0;
  wire i__carry__10_i_5__0_n_1;
  wire i__carry__10_i_5__0_n_2;
  wire i__carry__10_i_5__0_n_3;
  wire i__carry__10_i_5__0_n_4;
  wire i__carry__10_i_5__0_n_5;
  wire i__carry__10_i_5__0_n_6;
  wire i__carry__10_i_5__0_n_7;
  wire i__carry__11_i_5__0_n_2;
  wire i__carry__11_i_5__0_n_3;
  wire i__carry__11_i_5__0_n_5;
  wire i__carry__11_i_5__0_n_6;
  wire i__carry__11_i_5__0_n_7;
  wire i__carry__1_i_5__0_n_0;
  wire i__carry__1_i_5__0_n_1;
  wire i__carry__1_i_5__0_n_2;
  wire i__carry__1_i_5__0_n_3;
  wire i__carry__1_i_5__0_n_4;
  wire i__carry__1_i_5__0_n_5;
  wire i__carry__1_i_5__0_n_6;
  wire i__carry__1_i_5__0_n_7;
  wire i__carry__2_i_5__1_n_0;
  wire i__carry__2_i_5__1_n_1;
  wire i__carry__2_i_5__1_n_2;
  wire i__carry__2_i_5__1_n_3;
  wire i__carry__2_i_5__1_n_4;
  wire i__carry__2_i_5__1_n_5;
  wire i__carry__2_i_5__1_n_6;
  wire i__carry__2_i_5__1_n_7;
  wire i__carry__3_i_5__1_n_0;
  wire i__carry__3_i_5__1_n_1;
  wire i__carry__3_i_5__1_n_2;
  wire i__carry__3_i_5__1_n_3;
  wire i__carry__3_i_5__1_n_4;
  wire i__carry__3_i_5__1_n_5;
  wire i__carry__3_i_5__1_n_6;
  wire i__carry__3_i_5__1_n_7;
  wire i__carry__4_i_5__1_n_0;
  wire i__carry__4_i_5__1_n_1;
  wire i__carry__4_i_5__1_n_2;
  wire i__carry__4_i_5__1_n_3;
  wire i__carry__4_i_5__1_n_4;
  wire i__carry__4_i_5__1_n_5;
  wire i__carry__4_i_5__1_n_6;
  wire i__carry__4_i_5__1_n_7;
  wire i__carry__5_i_5__0_n_0;
  wire i__carry__5_i_5__0_n_1;
  wire i__carry__5_i_5__0_n_2;
  wire i__carry__5_i_5__0_n_3;
  wire i__carry__5_i_5__0_n_4;
  wire i__carry__5_i_5__0_n_5;
  wire i__carry__5_i_5__0_n_6;
  wire i__carry__5_i_5__0_n_7;
  wire i__carry__6_i_5__0_n_0;
  wire i__carry__6_i_5__0_n_1;
  wire i__carry__6_i_5__0_n_2;
  wire i__carry__6_i_5__0_n_3;
  wire i__carry__6_i_5__0_n_4;
  wire i__carry__6_i_5__0_n_5;
  wire i__carry__6_i_5__0_n_6;
  wire i__carry__6_i_5__0_n_7;
  wire i__carry__7_i_5__0_n_0;
  wire i__carry__7_i_5__0_n_1;
  wire i__carry__7_i_5__0_n_2;
  wire i__carry__7_i_5__0_n_3;
  wire i__carry__7_i_5__0_n_4;
  wire i__carry__7_i_5__0_n_5;
  wire i__carry__7_i_5__0_n_6;
  wire i__carry__7_i_5__0_n_7;
  wire i__carry__8_i_5__0_n_0;
  wire i__carry__8_i_5__0_n_1;
  wire i__carry__8_i_5__0_n_2;
  wire i__carry__8_i_5__0_n_3;
  wire i__carry__8_i_5__0_n_4;
  wire i__carry__8_i_5__0_n_5;
  wire i__carry__8_i_5__0_n_6;
  wire i__carry__8_i_5__0_n_7;
  wire i__carry__9_i_5__0_n_0;
  wire i__carry__9_i_5__0_n_1;
  wire i__carry__9_i_5__0_n_2;
  wire i__carry__9_i_5__0_n_3;
  wire i__carry__9_i_5__0_n_4;
  wire i__carry__9_i_5__0_n_5;
  wire i__carry__9_i_5__0_n_6;
  wire i__carry__9_i_5__0_n_7;
  wire i__carry_i_5__3_n_0;
  wire i__carry_i_5__3_n_1;
  wire i__carry_i_5__3_n_2;
  wire i__carry_i_5__3_n_3;
  wire i__carry_i_5__3_n_4;
  wire i__carry_i_5__3_n_5;
  wire i__carry_i_5__3_n_6;
  wire i__carry_i_5__3_n_7;
  wire [9:0]mem_reg_0_0;
  wire [51:0]mem_reg_1_0;
  wire [51:0]p_0_out;
  wire s_axi_aclk;
  wire [0:0]state;
  wire we;
  wire [3:2]NLW_i__carry__11_i_5__0_CO_UNCONNECTED;
  wire [3:3]NLW_i__carry__11_i_5__0_O_UNCONNECTED;
  wire NLW_mem_reg_0_CASCADEOUTA_UNCONNECTED;
  wire NLW_mem_reg_0_CASCADEOUTB_UNCONNECTED;
  wire NLW_mem_reg_0_DBITERR_UNCONNECTED;
  wire NLW_mem_reg_0_INJECTDBITERR_UNCONNECTED;
  wire NLW_mem_reg_0_INJECTSBITERR_UNCONNECTED;
  wire NLW_mem_reg_0_SBITERR_UNCONNECTED;
  wire [31:0]NLW_mem_reg_0_DOBDO_UNCONNECTED;
  wire [3:0]NLW_mem_reg_0_DOPBDOP_UNCONNECTED;
  wire [7:0]NLW_mem_reg_0_ECCPARITY_UNCONNECTED;
  wire [8:0]NLW_mem_reg_0_RDADDRECC_UNCONNECTED;
  wire [15:0]NLW_mem_reg_1_DOBDO_UNCONNECTED;
  wire [1:0]NLW_mem_reg_1_DOPADOP_UNCONNECTED;
  wire [1:0]NLW_mem_reg_1_DOPBDOP_UNCONNECTED;

  LUT4 #(
    .INIT(16'h5404)) 
    \d3s_din[48]_i_1 
       (.I0(state),
        .I1(O[0]),
        .I2(\d3s_din_reg[48] ),
        .I3(\d3s_din_reg[51] [0]),
        .O(D[0]));
  LUT4 #(
    .INIT(16'h5404)) 
    \d3s_din[49]_i_1 
       (.I0(state),
        .I1(O[1]),
        .I2(\d3s_din_reg[48] ),
        .I3(\d3s_din_reg[51] [1]),
        .O(D[1]));
  LUT4 #(
    .INIT(16'h5404)) 
    \d3s_din[50]_i_1 
       (.I0(state),
        .I1(O[2]),
        .I2(\d3s_din_reg[48] ),
        .I3(\d3s_din_reg[51] [2]),
        .O(D[2]));
  LUT4 #(
    .INIT(16'h5404)) 
    \d3s_din[51]_i_2 
       (.I0(state),
        .I1(O[3]),
        .I2(\d3s_din_reg[48] ),
        .I3(\d3s_din_reg[51] [3]),
        .O(D[3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_1__4
       (.I0(Q[7]),
        .I1(d3_dout[7]),
        .O(\acc_reg[7] [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_1__5
       (.I0(Q[7]),
        .I1(i__carry__0_i_5__1_n_5),
        .O(\acc_reg[7]_0 [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_2__2
       (.I0(Q[6]),
        .I1(d3_dout[6]),
        .O(\acc_reg[7] [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_2__3
       (.I0(Q[6]),
        .I1(i__carry__0_i_5__1_n_6),
        .O(\acc_reg[7]_0 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_3__2
       (.I0(Q[5]),
        .I1(d3_dout[5]),
        .O(\acc_reg[7] [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_3__3
       (.I0(Q[5]),
        .I1(i__carry__0_i_5__1_n_7),
        .O(\acc_reg[7]_0 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_4__2
       (.I0(Q[4]),
        .I1(d3_dout[4]),
        .O(\acc_reg[7] [0]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_4__3
       (.I0(Q[4]),
        .I1(i__carry_i_5__3_n_4),
        .O(\acc_reg[7]_0 [0]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 i__carry__0_i_5__1
       (.CI(i__carry_i_5__3_n_0),
        .CO({i__carry__0_i_5__1_n_0,i__carry__0_i_5__1_n_1,i__carry__0_i_5__1_n_2,i__carry__0_i_5__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({i__carry__0_i_5__1_n_4,i__carry__0_i_5__1_n_5,i__carry__0_i_5__1_n_6,i__carry__0_i_5__1_n_7}),
        .S(p_0_out[8:5]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__0_i_6__1
       (.I0(d3_dout[8]),
        .O(p_0_out[8]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__0_i_7__1
       (.I0(d3_dout[7]),
        .O(p_0_out[7]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__0_i_8__1
       (.I0(d3_dout[6]),
        .O(p_0_out[6]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__0_i_9__0
       (.I0(d3_dout[5]),
        .O(p_0_out[5]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__10_i_1__1
       (.I0(Q[47]),
        .I1(d3_dout[47]),
        .O(\acc_reg[47] [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__10_i_1__2
       (.I0(Q[47]),
        .I1(i__carry__10_i_5__0_n_5),
        .O(\acc_reg[47]_0 [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__10_i_2__1
       (.I0(Q[46]),
        .I1(d3_dout[46]),
        .O(\acc_reg[47] [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__10_i_2__2
       (.I0(Q[46]),
        .I1(i__carry__10_i_5__0_n_6),
        .O(\acc_reg[47]_0 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__10_i_3__1
       (.I0(Q[45]),
        .I1(d3_dout[45]),
        .O(\acc_reg[47] [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__10_i_3__2
       (.I0(Q[45]),
        .I1(i__carry__10_i_5__0_n_7),
        .O(\acc_reg[47]_0 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__10_i_4__1
       (.I0(Q[44]),
        .I1(d3_dout[44]),
        .O(\acc_reg[47] [0]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__10_i_4__2
       (.I0(Q[44]),
        .I1(i__carry__9_i_5__0_n_4),
        .O(\acc_reg[47]_0 [0]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 i__carry__10_i_5__0
       (.CI(i__carry__9_i_5__0_n_0),
        .CO({i__carry__10_i_5__0_n_0,i__carry__10_i_5__0_n_1,i__carry__10_i_5__0_n_2,i__carry__10_i_5__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({i__carry__10_i_5__0_n_4,i__carry__10_i_5__0_n_5,i__carry__10_i_5__0_n_6,i__carry__10_i_5__0_n_7}),
        .S(p_0_out[48:45]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__10_i_6__1
       (.I0(d3_dout[48]),
        .O(p_0_out[48]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__10_i_7__1
       (.I0(d3_dout[47]),
        .O(p_0_out[47]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__10_i_8__1
       (.I0(d3_dout[46]),
        .O(p_0_out[46]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__10_i_9__1
       (.I0(d3_dout[45]),
        .O(p_0_out[45]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__11_i_1__1
       (.I0(Q[51]),
        .I1(d3_dout[51]),
        .O(S[3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__11_i_1__2
       (.I0(Q[51]),
        .I1(i__carry__11_i_5__0_n_5),
        .O(\acc_reg[51] [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__11_i_2__1
       (.I0(Q[50]),
        .I1(d3_dout[50]),
        .O(S[2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__11_i_2__2
       (.I0(Q[50]),
        .I1(i__carry__11_i_5__0_n_6),
        .O(\acc_reg[51] [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__11_i_3__1
       (.I0(Q[49]),
        .I1(d3_dout[49]),
        .O(S[1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__11_i_3__2
       (.I0(Q[49]),
        .I1(i__carry__11_i_5__0_n_7),
        .O(\acc_reg[51] [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__11_i_4__1
       (.I0(Q[48]),
        .I1(d3_dout[48]),
        .O(S[0]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__11_i_4__2
       (.I0(Q[48]),
        .I1(i__carry__10_i_5__0_n_4),
        .O(\acc_reg[51] [0]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 i__carry__11_i_5__0
       (.CI(i__carry__10_i_5__0_n_0),
        .CO({NLW_i__carry__11_i_5__0_CO_UNCONNECTED[3:2],i__carry__11_i_5__0_n_2,i__carry__11_i_5__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({NLW_i__carry__11_i_5__0_O_UNCONNECTED[3],i__carry__11_i_5__0_n_5,i__carry__11_i_5__0_n_6,i__carry__11_i_5__0_n_7}),
        .S({1'b0,p_0_out[51:49]}));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__11_i_6__1
       (.I0(d3_dout[51]),
        .O(p_0_out[51]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__11_i_7__1
       (.I0(d3_dout[50]),
        .O(p_0_out[50]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__11_i_8__1
       (.I0(d3_dout[49]),
        .O(p_0_out[49]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_1__3
       (.I0(Q[11]),
        .I1(d3_dout[11]),
        .O(\acc_reg[11] [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_1__4
       (.I0(Q[11]),
        .I1(i__carry__1_i_5__0_n_5),
        .O(\acc_reg[11]_0 [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_2__2
       (.I0(Q[10]),
        .I1(d3_dout[10]),
        .O(\acc_reg[11] [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_2__3
       (.I0(Q[10]),
        .I1(i__carry__1_i_5__0_n_6),
        .O(\acc_reg[11]_0 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_3__2
       (.I0(Q[9]),
        .I1(d3_dout[9]),
        .O(\acc_reg[11] [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_3__3
       (.I0(Q[9]),
        .I1(i__carry__1_i_5__0_n_7),
        .O(\acc_reg[11]_0 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_4__2
       (.I0(Q[8]),
        .I1(d3_dout[8]),
        .O(\acc_reg[11] [0]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_4__3
       (.I0(Q[8]),
        .I1(i__carry__0_i_5__1_n_4),
        .O(\acc_reg[11]_0 [0]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 i__carry__1_i_5__0
       (.CI(i__carry__0_i_5__1_n_0),
        .CO({i__carry__1_i_5__0_n_0,i__carry__1_i_5__0_n_1,i__carry__1_i_5__0_n_2,i__carry__1_i_5__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({i__carry__1_i_5__0_n_4,i__carry__1_i_5__0_n_5,i__carry__1_i_5__0_n_6,i__carry__1_i_5__0_n_7}),
        .S(p_0_out[12:9]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__1_i_6__1
       (.I0(d3_dout[12]),
        .O(p_0_out[12]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__1_i_7__1
       (.I0(d3_dout[11]),
        .O(p_0_out[11]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__1_i_8__1
       (.I0(d3_dout[10]),
        .O(p_0_out[10]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__1_i_9__0
       (.I0(d3_dout[9]),
        .O(p_0_out[9]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_1__2
       (.I0(Q[15]),
        .I1(d3_dout[15]),
        .O(\acc_reg[15] [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_1__3
       (.I0(Q[15]),
        .I1(i__carry__2_i_5__1_n_5),
        .O(\acc_reg[15]_0 [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_2__2
       (.I0(Q[14]),
        .I1(d3_dout[14]),
        .O(\acc_reg[15] [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_2__3
       (.I0(Q[14]),
        .I1(i__carry__2_i_5__1_n_6),
        .O(\acc_reg[15]_0 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_3__2
       (.I0(Q[13]),
        .I1(d3_dout[13]),
        .O(\acc_reg[15] [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_3__3
       (.I0(Q[13]),
        .I1(i__carry__2_i_5__1_n_7),
        .O(\acc_reg[15]_0 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_4__2
       (.I0(Q[12]),
        .I1(d3_dout[12]),
        .O(\acc_reg[15] [0]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_4__3
       (.I0(Q[12]),
        .I1(i__carry__1_i_5__0_n_4),
        .O(\acc_reg[15]_0 [0]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 i__carry__2_i_5__1
       (.CI(i__carry__1_i_5__0_n_0),
        .CO({i__carry__2_i_5__1_n_0,i__carry__2_i_5__1_n_1,i__carry__2_i_5__1_n_2,i__carry__2_i_5__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({i__carry__2_i_5__1_n_4,i__carry__2_i_5__1_n_5,i__carry__2_i_5__1_n_6,i__carry__2_i_5__1_n_7}),
        .S(p_0_out[16:13]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__2_i_6__1
       (.I0(d3_dout[16]),
        .O(p_0_out[16]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__2_i_7__1
       (.I0(d3_dout[15]),
        .O(p_0_out[15]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__2_i_8__1
       (.I0(d3_dout[14]),
        .O(p_0_out[14]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__2_i_9__0
       (.I0(d3_dout[13]),
        .O(p_0_out[13]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_1__2
       (.I0(Q[19]),
        .I1(d3_dout[19]),
        .O(\acc_reg[19] [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_1__3
       (.I0(Q[19]),
        .I1(i__carry__3_i_5__1_n_5),
        .O(\acc_reg[19]_0 [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_2__2
       (.I0(Q[18]),
        .I1(d3_dout[18]),
        .O(\acc_reg[19] [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_2__3
       (.I0(Q[18]),
        .I1(i__carry__3_i_5__1_n_6),
        .O(\acc_reg[19]_0 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_3__2
       (.I0(Q[17]),
        .I1(d3_dout[17]),
        .O(\acc_reg[19] [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_3__3
       (.I0(Q[17]),
        .I1(i__carry__3_i_5__1_n_7),
        .O(\acc_reg[19]_0 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_4__2
       (.I0(Q[16]),
        .I1(d3_dout[16]),
        .O(\acc_reg[19] [0]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_4__3
       (.I0(Q[16]),
        .I1(i__carry__2_i_5__1_n_4),
        .O(\acc_reg[19]_0 [0]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 i__carry__3_i_5__1
       (.CI(i__carry__2_i_5__1_n_0),
        .CO({i__carry__3_i_5__1_n_0,i__carry__3_i_5__1_n_1,i__carry__3_i_5__1_n_2,i__carry__3_i_5__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({i__carry__3_i_5__1_n_4,i__carry__3_i_5__1_n_5,i__carry__3_i_5__1_n_6,i__carry__3_i_5__1_n_7}),
        .S(p_0_out[20:17]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__3_i_6__1
       (.I0(d3_dout[20]),
        .O(p_0_out[20]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__3_i_7__1
       (.I0(d3_dout[19]),
        .O(p_0_out[19]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__3_i_8__1
       (.I0(d3_dout[18]),
        .O(p_0_out[18]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__3_i_9__0
       (.I0(d3_dout[17]),
        .O(p_0_out[17]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_1__2
       (.I0(Q[23]),
        .I1(d3_dout[23]),
        .O(\acc_reg[23] [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_1__3
       (.I0(Q[23]),
        .I1(i__carry__4_i_5__1_n_5),
        .O(\acc_reg[23]_0 [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_2__2
       (.I0(Q[22]),
        .I1(d3_dout[22]),
        .O(\acc_reg[23] [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_2__3
       (.I0(Q[22]),
        .I1(i__carry__4_i_5__1_n_6),
        .O(\acc_reg[23]_0 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_3__2
       (.I0(Q[21]),
        .I1(d3_dout[21]),
        .O(\acc_reg[23] [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_3__3
       (.I0(Q[21]),
        .I1(i__carry__4_i_5__1_n_7),
        .O(\acc_reg[23]_0 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_4__2
       (.I0(Q[20]),
        .I1(d3_dout[20]),
        .O(\acc_reg[23] [0]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_4__3
       (.I0(Q[20]),
        .I1(i__carry__3_i_5__1_n_4),
        .O(\acc_reg[23]_0 [0]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 i__carry__4_i_5__1
       (.CI(i__carry__3_i_5__1_n_0),
        .CO({i__carry__4_i_5__1_n_0,i__carry__4_i_5__1_n_1,i__carry__4_i_5__1_n_2,i__carry__4_i_5__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({i__carry__4_i_5__1_n_4,i__carry__4_i_5__1_n_5,i__carry__4_i_5__1_n_6,i__carry__4_i_5__1_n_7}),
        .S(p_0_out[24:21]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__4_i_6__0
       (.I0(d3_dout[24]),
        .O(p_0_out[24]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__4_i_7__0
       (.I0(d3_dout[23]),
        .O(p_0_out[23]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__4_i_8__0
       (.I0(d3_dout[22]),
        .O(p_0_out[22]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__4_i_9__0
       (.I0(d3_dout[21]),
        .O(p_0_out[21]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__5_i_1__2
       (.I0(Q[27]),
        .I1(d3_dout[27]),
        .O(\acc_reg[27] [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__5_i_1__3
       (.I0(Q[27]),
        .I1(i__carry__5_i_5__0_n_5),
        .O(\acc_reg[27]_0 [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__5_i_2__1
       (.I0(Q[26]),
        .I1(d3_dout[26]),
        .O(\acc_reg[27] [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__5_i_2__2
       (.I0(Q[26]),
        .I1(i__carry__5_i_5__0_n_6),
        .O(\acc_reg[27]_0 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__5_i_3__1
       (.I0(Q[25]),
        .I1(d3_dout[25]),
        .O(\acc_reg[27] [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__5_i_3__2
       (.I0(Q[25]),
        .I1(i__carry__5_i_5__0_n_7),
        .O(\acc_reg[27]_0 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__5_i_4__1
       (.I0(Q[24]),
        .I1(d3_dout[24]),
        .O(\acc_reg[27] [0]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__5_i_4__2
       (.I0(Q[24]),
        .I1(i__carry__4_i_5__1_n_4),
        .O(\acc_reg[27]_0 [0]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 i__carry__5_i_5__0
       (.CI(i__carry__4_i_5__1_n_0),
        .CO({i__carry__5_i_5__0_n_0,i__carry__5_i_5__0_n_1,i__carry__5_i_5__0_n_2,i__carry__5_i_5__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({i__carry__5_i_5__0_n_4,i__carry__5_i_5__0_n_5,i__carry__5_i_5__0_n_6,i__carry__5_i_5__0_n_7}),
        .S(p_0_out[28:25]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__5_i_6__0
       (.I0(d3_dout[28]),
        .O(p_0_out[28]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__5_i_7__0
       (.I0(d3_dout[27]),
        .O(p_0_out[27]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__5_i_8__0
       (.I0(d3_dout[26]),
        .O(p_0_out[26]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__5_i_9__0
       (.I0(d3_dout[25]),
        .O(p_0_out[25]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__6_i_1__1
       (.I0(Q[31]),
        .I1(d3_dout[31]),
        .O(\acc_reg[31] [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__6_i_1__2
       (.I0(Q[31]),
        .I1(i__carry__6_i_5__0_n_5),
        .O(\acc_reg[31]_0 [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__6_i_2__1
       (.I0(Q[30]),
        .I1(d3_dout[30]),
        .O(\acc_reg[31] [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__6_i_2__2
       (.I0(Q[30]),
        .I1(i__carry__6_i_5__0_n_6),
        .O(\acc_reg[31]_0 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__6_i_3__1
       (.I0(Q[29]),
        .I1(d3_dout[29]),
        .O(\acc_reg[31] [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__6_i_3__2
       (.I0(Q[29]),
        .I1(i__carry__6_i_5__0_n_7),
        .O(\acc_reg[31]_0 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__6_i_4__1
       (.I0(Q[28]),
        .I1(d3_dout[28]),
        .O(\acc_reg[31] [0]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__6_i_4__2
       (.I0(Q[28]),
        .I1(i__carry__5_i_5__0_n_4),
        .O(\acc_reg[31]_0 [0]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 i__carry__6_i_5__0
       (.CI(i__carry__5_i_5__0_n_0),
        .CO({i__carry__6_i_5__0_n_0,i__carry__6_i_5__0_n_1,i__carry__6_i_5__0_n_2,i__carry__6_i_5__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({i__carry__6_i_5__0_n_4,i__carry__6_i_5__0_n_5,i__carry__6_i_5__0_n_6,i__carry__6_i_5__0_n_7}),
        .S(p_0_out[32:29]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__6_i_6__0
       (.I0(d3_dout[32]),
        .O(p_0_out[32]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__6_i_7__0
       (.I0(d3_dout[31]),
        .O(p_0_out[31]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__6_i_8__0
       (.I0(d3_dout[30]),
        .O(p_0_out[30]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__6_i_9__0
       (.I0(d3_dout[29]),
        .O(p_0_out[29]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__7_i_1__1
       (.I0(Q[35]),
        .I1(d3_dout[35]),
        .O(\acc_reg[35] [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__7_i_1__2
       (.I0(Q[35]),
        .I1(i__carry__7_i_5__0_n_5),
        .O(\acc_reg[35]_0 [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__7_i_2__1
       (.I0(Q[34]),
        .I1(d3_dout[34]),
        .O(\acc_reg[35] [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__7_i_2__2
       (.I0(Q[34]),
        .I1(i__carry__7_i_5__0_n_6),
        .O(\acc_reg[35]_0 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__7_i_3__1
       (.I0(Q[33]),
        .I1(d3_dout[33]),
        .O(\acc_reg[35] [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__7_i_3__2
       (.I0(Q[33]),
        .I1(i__carry__7_i_5__0_n_7),
        .O(\acc_reg[35]_0 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__7_i_4__1
       (.I0(Q[32]),
        .I1(d3_dout[32]),
        .O(\acc_reg[35] [0]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__7_i_4__2
       (.I0(Q[32]),
        .I1(i__carry__6_i_5__0_n_4),
        .O(\acc_reg[35]_0 [0]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 i__carry__7_i_5__0
       (.CI(i__carry__6_i_5__0_n_0),
        .CO({i__carry__7_i_5__0_n_0,i__carry__7_i_5__0_n_1,i__carry__7_i_5__0_n_2,i__carry__7_i_5__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({i__carry__7_i_5__0_n_4,i__carry__7_i_5__0_n_5,i__carry__7_i_5__0_n_6,i__carry__7_i_5__0_n_7}),
        .S(p_0_out[36:33]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__7_i_6__0
       (.I0(d3_dout[36]),
        .O(p_0_out[36]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__7_i_7__0
       (.I0(d3_dout[35]),
        .O(p_0_out[35]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__7_i_8__0
       (.I0(d3_dout[34]),
        .O(p_0_out[34]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__7_i_9__0
       (.I0(d3_dout[33]),
        .O(p_0_out[33]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__8_i_1__1
       (.I0(Q[39]),
        .I1(d3_dout[39]),
        .O(\acc_reg[39] [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__8_i_1__2
       (.I0(Q[39]),
        .I1(i__carry__8_i_5__0_n_5),
        .O(\acc_reg[39]_0 [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__8_i_2__1
       (.I0(Q[38]),
        .I1(d3_dout[38]),
        .O(\acc_reg[39] [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__8_i_2__2
       (.I0(Q[38]),
        .I1(i__carry__8_i_5__0_n_6),
        .O(\acc_reg[39]_0 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__8_i_3__1
       (.I0(Q[37]),
        .I1(d3_dout[37]),
        .O(\acc_reg[39] [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__8_i_3__2
       (.I0(Q[37]),
        .I1(i__carry__8_i_5__0_n_7),
        .O(\acc_reg[39]_0 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__8_i_4__1
       (.I0(Q[36]),
        .I1(d3_dout[36]),
        .O(\acc_reg[39] [0]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__8_i_4__2
       (.I0(Q[36]),
        .I1(i__carry__7_i_5__0_n_4),
        .O(\acc_reg[39]_0 [0]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 i__carry__8_i_5__0
       (.CI(i__carry__7_i_5__0_n_0),
        .CO({i__carry__8_i_5__0_n_0,i__carry__8_i_5__0_n_1,i__carry__8_i_5__0_n_2,i__carry__8_i_5__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({i__carry__8_i_5__0_n_4,i__carry__8_i_5__0_n_5,i__carry__8_i_5__0_n_6,i__carry__8_i_5__0_n_7}),
        .S(p_0_out[40:37]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__8_i_6__1
       (.I0(d3_dout[40]),
        .O(p_0_out[40]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__8_i_7__1
       (.I0(d3_dout[39]),
        .O(p_0_out[39]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__8_i_8__1
       (.I0(d3_dout[38]),
        .O(p_0_out[38]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__8_i_9__1
       (.I0(d3_dout[37]),
        .O(p_0_out[37]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__9_i_1__1
       (.I0(Q[43]),
        .I1(d3_dout[43]),
        .O(\acc_reg[43] [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__9_i_1__2
       (.I0(Q[43]),
        .I1(i__carry__9_i_5__0_n_5),
        .O(\acc_reg[43]_0 [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__9_i_2__1
       (.I0(Q[42]),
        .I1(d3_dout[42]),
        .O(\acc_reg[43] [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__9_i_2__2
       (.I0(Q[42]),
        .I1(i__carry__9_i_5__0_n_6),
        .O(\acc_reg[43]_0 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__9_i_3__1
       (.I0(Q[41]),
        .I1(d3_dout[41]),
        .O(\acc_reg[43] [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__9_i_3__2
       (.I0(Q[41]),
        .I1(i__carry__9_i_5__0_n_7),
        .O(\acc_reg[43]_0 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__9_i_4__1
       (.I0(Q[40]),
        .I1(d3_dout[40]),
        .O(\acc_reg[43] [0]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__9_i_4__2
       (.I0(Q[40]),
        .I1(i__carry__8_i_5__0_n_4),
        .O(\acc_reg[43]_0 [0]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 i__carry__9_i_5__0
       (.CI(i__carry__8_i_5__0_n_0),
        .CO({i__carry__9_i_5__0_n_0,i__carry__9_i_5__0_n_1,i__carry__9_i_5__0_n_2,i__carry__9_i_5__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({i__carry__9_i_5__0_n_4,i__carry__9_i_5__0_n_5,i__carry__9_i_5__0_n_6,i__carry__9_i_5__0_n_7}),
        .S(p_0_out[44:41]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__9_i_6__1
       (.I0(d3_dout[44]),
        .O(p_0_out[44]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__9_i_7__1
       (.I0(d3_dout[43]),
        .O(p_0_out[43]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__9_i_8__1
       (.I0(d3_dout[42]),
        .O(p_0_out[42]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__9_i_9__1
       (.I0(d3_dout[41]),
        .O(p_0_out[41]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry_i_10__0
       (.I0(d3_dout[1]),
        .O(p_0_out[1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_1__4
       (.I0(Q[3]),
        .I1(d3_dout[3]),
        .O(\acc_reg[3] [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_1__5
       (.I0(Q[3]),
        .I1(i__carry_i_5__3_n_5),
        .O(\acc_reg[3]_0 [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_2__4
       (.I0(Q[2]),
        .I1(d3_dout[2]),
        .O(\acc_reg[3] [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_2__5
       (.I0(Q[2]),
        .I1(i__carry_i_5__3_n_6),
        .O(\acc_reg[3]_0 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_3__4
       (.I0(Q[1]),
        .I1(d3_dout[1]),
        .O(\acc_reg[3] [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_3__5
       (.I0(Q[1]),
        .I1(i__carry_i_5__3_n_7),
        .O(\acc_reg[3]_0 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_4__4
       (.I0(Q[0]),
        .I1(dout),
        .O(\acc_reg[3]_0 [0]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_4__7
       (.I0(Q[0]),
        .I1(dout),
        .O(\acc_reg[3] [0]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 i__carry_i_5__3
       (.CI(1'b0),
        .CO({i__carry_i_5__3_n_0,i__carry_i_5__3_n_1,i__carry_i_5__3_n_2,i__carry_i_5__3_n_3}),
        .CYINIT(p_0_out[0]),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({i__carry_i_5__3_n_4,i__carry_i_5__3_n_5,i__carry_i_5__3_n_6,i__carry_i_5__3_n_7}),
        .S(p_0_out[4:1]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry_i_6__3
       (.I0(dout),
        .O(p_0_out[0]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry_i_7__3
       (.I0(d3_dout[4]),
        .O(p_0_out[4]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry_i_8__1
       (.I0(d3_dout[3]),
        .O(p_0_out[3]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry_i_9__0
       (.I0(d3_dout[2]),
        .O(p_0_out[2]));
  (* \MEM.PORTA.DATA_BIT_LAYOUT  = "p4_d32" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-6 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "53248" *) 
  (* RTL_RAM_NAME = "ckks_dec_axi_wrapper/u_dec_core/u_relin/u_d3_mem/mem_reg" *) 
  (* RTL_RAM_STYLE = "block" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "35" *) 
  RAMB36E1 #(
    .DOA_REG(0),
    .DOB_REG(0),
    .EN_ECC_READ("FALSE"),
    .EN_ECC_WRITE("FALSE"),
    .INITP_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_10(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_11(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_12(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_13(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_14(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_15(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_16(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_17(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_18(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_19(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_20(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_21(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_22(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_23(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_24(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_25(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_26(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_27(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_28(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_29(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_30(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_31(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_32(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_33(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_34(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_35(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_36(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_37(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_38(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_39(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_40(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_41(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_42(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_43(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_44(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_45(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_46(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_47(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_48(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_49(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_50(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_51(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_52(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_53(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_54(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_55(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_56(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_57(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_58(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_59(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_60(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_61(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_62(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_63(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_64(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_65(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_66(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_67(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_68(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_69(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_70(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_71(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_72(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_73(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_74(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_75(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_76(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_77(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_78(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_79(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_A(36'h000000000),
    .INIT_B(36'h000000000),
    .RAM_EXTENSION_A("NONE"),
    .RAM_EXTENSION_B("NONE"),
    .RAM_MODE("TDP"),
    .RDADDR_COLLISION_HWCONFIG("PERFORMANCE"),
    .READ_WIDTH_A(36),
    .READ_WIDTH_B(0),
    .RSTREG_PRIORITY_A("RSTREG"),
    .RSTREG_PRIORITY_B("RSTREG"),
    .SIM_COLLISION_CHECK("ALL"),
    .SIM_DEVICE("7SERIES"),
    .SRVAL_A(36'h000000000),
    .SRVAL_B(36'h000000000),
    .WRITE_MODE_A("READ_FIRST"),
    .WRITE_MODE_B("WRITE_FIRST"),
    .WRITE_WIDTH_A(36),
    .WRITE_WIDTH_B(0)) 
    mem_reg_0
       (.ADDRARDADDR({1'b1,mem_reg_0_0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ADDRBWRADDR({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CASCADEINA(1'b1),
        .CASCADEINB(1'b0),
        .CASCADEOUTA(NLW_mem_reg_0_CASCADEOUTA_UNCONNECTED),
        .CASCADEOUTB(NLW_mem_reg_0_CASCADEOUTB_UNCONNECTED),
        .CLKARDCLK(s_axi_aclk),
        .CLKBWRCLK(1'b0),
        .DBITERR(NLW_mem_reg_0_DBITERR_UNCONNECTED),
        .DIADI(mem_reg_1_0[31:0]),
        .DIBDI({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .DIPADIP(mem_reg_1_0[35:32]),
        .DIPBDIP({1'b1,1'b1,1'b1,1'b1}),
        .DOADO({d3_dout[31:1],dout}),
        .DOBDO(NLW_mem_reg_0_DOBDO_UNCONNECTED[31:0]),
        .DOPADOP(d3_dout[35:32]),
        .DOPBDOP(NLW_mem_reg_0_DOPBDOP_UNCONNECTED[3:0]),
        .ECCPARITY(NLW_mem_reg_0_ECCPARITY_UNCONNECTED[7:0]),
        .ENARDEN(1'b1),
        .ENBWREN(1'b0),
        .INJECTDBITERR(NLW_mem_reg_0_INJECTDBITERR_UNCONNECTED),
        .INJECTSBITERR(NLW_mem_reg_0_INJECTSBITERR_UNCONNECTED),
        .RDADDRECC(NLW_mem_reg_0_RDADDRECC_UNCONNECTED[8:0]),
        .REGCEAREGCE(1'b0),
        .REGCEB(1'b0),
        .RSTRAMARSTRAM(1'b0),
        .RSTRAMB(1'b0),
        .RSTREGARSTREG(1'b0),
        .RSTREGB(1'b0),
        .SBITERR(NLW_mem_reg_0_SBITERR_UNCONNECTED),
        .WEA({we,we,we,we}),
        .WEBWE({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}));
  (* \MEM.PORTA.DATA_BIT_LAYOUT  = "p0_d16" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-6 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "53248" *) 
  (* RTL_RAM_NAME = "ckks_dec_axi_wrapper/u_dec_core/u_relin/u_d3_mem/mem_reg" *) 
  (* RTL_RAM_STYLE = "block" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "36" *) 
  (* ram_slice_end = "51" *) 
  RAMB18E1 #(
    .DOA_REG(0),
    .DOB_REG(0),
    .INITP_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_10(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_11(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_12(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_13(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_14(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_15(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_16(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_17(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_18(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_19(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_20(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_21(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_22(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_23(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_24(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_25(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_26(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_27(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_28(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_29(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_30(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_31(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_32(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_33(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_34(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_35(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_36(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_37(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_38(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_39(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_A(18'h00000),
    .INIT_B(18'h00000),
    .RAM_MODE("TDP"),
    .RDADDR_COLLISION_HWCONFIG("PERFORMANCE"),
    .READ_WIDTH_A(18),
    .READ_WIDTH_B(0),
    .RSTREG_PRIORITY_A("RSTREG"),
    .RSTREG_PRIORITY_B("RSTREG"),
    .SIM_COLLISION_CHECK("ALL"),
    .SIM_DEVICE("7SERIES"),
    .SRVAL_A(18'h00000),
    .SRVAL_B(18'h00000),
    .WRITE_MODE_A("READ_FIRST"),
    .WRITE_MODE_B("WRITE_FIRST"),
    .WRITE_WIDTH_A(18),
    .WRITE_WIDTH_B(0)) 
    mem_reg_1
       (.ADDRARDADDR({mem_reg_0_0,1'b0,1'b0,1'b0,1'b0}),
        .ADDRBWRADDR({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CLKARDCLK(s_axi_aclk),
        .CLKBWRCLK(1'b0),
        .DIADI(mem_reg_1_0[51:36]),
        .DIBDI({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .DIPADIP({1'b0,1'b0}),
        .DIPBDIP({1'b1,1'b1}),
        .DOADO(d3_dout[51:36]),
        .DOBDO(NLW_mem_reg_1_DOBDO_UNCONNECTED[15:0]),
        .DOPADOP(NLW_mem_reg_1_DOPADOP_UNCONNECTED[1:0]),
        .DOPBDOP(NLW_mem_reg_1_DOPBDOP_UNCONNECTED[1:0]),
        .ENARDEN(1'b1),
        .ENBWREN(1'b0),
        .REGCEAREGCE(1'b0),
        .REGCEB(1'b0),
        .RSTRAMARSTRAM(1'b0),
        .RSTRAMB(1'b0),
        .RSTREGARSTREG(1'b0),
        .RSTREGB(1'b0),
        .WEA({we,we}),
        .WEBWE({1'b0,1'b0,1'b0,1'b0}));
endmodule

(* ORIG_REF_NAME = "ckks_poly_mem64" *) 
module design_1_ckks_dec_axi_ip_0_0_ckks_poly_mem64_3
   (S,
    \acc_reg[51] ,
    D,
    \acc_reg[3] ,
    \acc_reg[7] ,
    \acc_reg[11] ,
    \acc_reg[15] ,
    \acc_reg[19] ,
    \acc_reg[23] ,
    \acc_reg[27] ,
    \acc_reg[31] ,
    \acc_reg[35] ,
    \acc_reg[39] ,
    \acc_reg[43] ,
    \acc_reg[47] ,
    \acc_reg[3]_0 ,
    \acc_reg[7]_0 ,
    \acc_reg[11]_0 ,
    \acc_reg[15]_0 ,
    \acc_reg[19]_0 ,
    \acc_reg[23]_0 ,
    \acc_reg[27]_0 ,
    \acc_reg[31]_0 ,
    \acc_reg[35]_0 ,
    \acc_reg[39]_0 ,
    \acc_reg[43]_0 ,
    \acc_reg[47]_0 ,
    \acc_reg[0] ,
    Q,
    state,
    \acc_reg[51]_0 ,
    O,
    \acc_reg[48] ,
    \acc_reg[51]_1 ,
    s_axi_aclk,
    mem_reg_0_0,
    mem_reg_1_0,
    we);
  output [3:0]S;
  output [3:0]\acc_reg[51] ;
  output [3:0]D;
  output [3:0]\acc_reg[3] ;
  output [3:0]\acc_reg[7] ;
  output [3:0]\acc_reg[11] ;
  output [3:0]\acc_reg[15] ;
  output [3:0]\acc_reg[19] ;
  output [3:0]\acc_reg[23] ;
  output [3:0]\acc_reg[27] ;
  output [3:0]\acc_reg[31] ;
  output [3:0]\acc_reg[35] ;
  output [3:0]\acc_reg[39] ;
  output [3:0]\acc_reg[43] ;
  output [3:0]\acc_reg[47] ;
  output [3:0]\acc_reg[3]_0 ;
  output [3:0]\acc_reg[7]_0 ;
  output [3:0]\acc_reg[11]_0 ;
  output [3:0]\acc_reg[15]_0 ;
  output [3:0]\acc_reg[19]_0 ;
  output [3:0]\acc_reg[23]_0 ;
  output [3:0]\acc_reg[27]_0 ;
  output [3:0]\acc_reg[31]_0 ;
  output [3:0]\acc_reg[35]_0 ;
  output [3:0]\acc_reg[39]_0 ;
  output [3:0]\acc_reg[43]_0 ;
  output [3:0]\acc_reg[47]_0 ;
  output \acc_reg[0] ;
  input [51:0]Q;
  input [1:0]state;
  input [3:0]\acc_reg[51]_0 ;
  input [3:0]O;
  input \acc_reg[48] ;
  input [3:0]\acc_reg[51]_1 ;
  input s_axi_aclk;
  input [9:0]mem_reg_0_0;
  input [51:0]mem_reg_1_0;
  input we;

  wire [3:0]D;
  wire [3:0]O;
  wire [51:0]Q;
  wire [3:0]S;
  wire \acc_reg[0] ;
  wire [3:0]\acc_reg[11] ;
  wire [3:0]\acc_reg[11]_0 ;
  wire [3:0]\acc_reg[15] ;
  wire [3:0]\acc_reg[15]_0 ;
  wire [3:0]\acc_reg[19] ;
  wire [3:0]\acc_reg[19]_0 ;
  wire [3:0]\acc_reg[23] ;
  wire [3:0]\acc_reg[23]_0 ;
  wire [3:0]\acc_reg[27] ;
  wire [3:0]\acc_reg[27]_0 ;
  wire [3:0]\acc_reg[31] ;
  wire [3:0]\acc_reg[31]_0 ;
  wire [3:0]\acc_reg[35] ;
  wire [3:0]\acc_reg[35]_0 ;
  wire [3:0]\acc_reg[39] ;
  wire [3:0]\acc_reg[39]_0 ;
  wire [3:0]\acc_reg[3] ;
  wire [3:0]\acc_reg[3]_0 ;
  wire [3:0]\acc_reg[43] ;
  wire [3:0]\acc_reg[43]_0 ;
  wire [3:0]\acc_reg[47] ;
  wire [3:0]\acc_reg[47]_0 ;
  wire \acc_reg[48] ;
  wire [3:0]\acc_reg[51] ;
  wire [3:0]\acc_reg[51]_0 ;
  wire [3:0]\acc_reg[51]_1 ;
  wire [3:0]\acc_reg[7] ;
  wire [3:0]\acc_reg[7]_0 ;
  wire [51:0]d3s_dout;
  wire i__carry__0_i_5__0_n_0;
  wire i__carry__0_i_5__0_n_1;
  wire i__carry__0_i_5__0_n_2;
  wire i__carry__0_i_5__0_n_3;
  wire i__carry__0_i_5__0_n_4;
  wire i__carry__0_i_5__0_n_5;
  wire i__carry__0_i_5__0_n_6;
  wire i__carry__0_i_5__0_n_7;
  wire i__carry__0_i_6__0_n_0;
  wire i__carry__0_i_7__0_n_0;
  wire i__carry__0_i_8__0_n_0;
  wire i__carry__0_i_9_n_0;
  wire i__carry__10_i_5_n_0;
  wire i__carry__10_i_5_n_1;
  wire i__carry__10_i_5_n_2;
  wire i__carry__10_i_5_n_3;
  wire i__carry__10_i_5_n_4;
  wire i__carry__10_i_5_n_5;
  wire i__carry__10_i_5_n_6;
  wire i__carry__10_i_5_n_7;
  wire i__carry__10_i_6__0_n_0;
  wire i__carry__10_i_7__0_n_0;
  wire i__carry__10_i_8__0_n_0;
  wire i__carry__10_i_9__0_n_0;
  wire i__carry__11_i_5_n_2;
  wire i__carry__11_i_5_n_3;
  wire i__carry__11_i_5_n_5;
  wire i__carry__11_i_5_n_6;
  wire i__carry__11_i_5_n_7;
  wire i__carry__11_i_6__0_n_0;
  wire i__carry__11_i_7__0_n_0;
  wire i__carry__11_i_8__0_n_0;
  wire i__carry__1_i_5_n_0;
  wire i__carry__1_i_5_n_1;
  wire i__carry__1_i_5_n_2;
  wire i__carry__1_i_5_n_3;
  wire i__carry__1_i_5_n_4;
  wire i__carry__1_i_5_n_5;
  wire i__carry__1_i_5_n_6;
  wire i__carry__1_i_5_n_7;
  wire i__carry__1_i_6__0_n_0;
  wire i__carry__1_i_7__0_n_0;
  wire i__carry__1_i_8__0_n_0;
  wire i__carry__1_i_9_n_0;
  wire i__carry__2_i_5__0_n_0;
  wire i__carry__2_i_5__0_n_1;
  wire i__carry__2_i_5__0_n_2;
  wire i__carry__2_i_5__0_n_3;
  wire i__carry__2_i_5__0_n_4;
  wire i__carry__2_i_5__0_n_5;
  wire i__carry__2_i_5__0_n_6;
  wire i__carry__2_i_5__0_n_7;
  wire i__carry__2_i_6__0_n_0;
  wire i__carry__2_i_7__0_n_0;
  wire i__carry__2_i_8__0_n_0;
  wire i__carry__2_i_9_n_0;
  wire i__carry__3_i_5__0_n_0;
  wire i__carry__3_i_5__0_n_1;
  wire i__carry__3_i_5__0_n_2;
  wire i__carry__3_i_5__0_n_3;
  wire i__carry__3_i_5__0_n_4;
  wire i__carry__3_i_5__0_n_5;
  wire i__carry__3_i_5__0_n_6;
  wire i__carry__3_i_5__0_n_7;
  wire i__carry__3_i_6__0_n_0;
  wire i__carry__3_i_7__0_n_0;
  wire i__carry__3_i_8__0_n_0;
  wire i__carry__3_i_9_n_0;
  wire i__carry__4_i_5__0_n_0;
  wire i__carry__4_i_5__0_n_1;
  wire i__carry__4_i_5__0_n_2;
  wire i__carry__4_i_5__0_n_3;
  wire i__carry__4_i_5__0_n_4;
  wire i__carry__4_i_5__0_n_5;
  wire i__carry__4_i_5__0_n_6;
  wire i__carry__4_i_5__0_n_7;
  wire i__carry__4_i_6_n_0;
  wire i__carry__4_i_7_n_0;
  wire i__carry__4_i_8_n_0;
  wire i__carry__4_i_9_n_0;
  wire i__carry__5_i_5_n_0;
  wire i__carry__5_i_5_n_1;
  wire i__carry__5_i_5_n_2;
  wire i__carry__5_i_5_n_3;
  wire i__carry__5_i_5_n_4;
  wire i__carry__5_i_5_n_5;
  wire i__carry__5_i_5_n_6;
  wire i__carry__5_i_5_n_7;
  wire i__carry__5_i_6_n_0;
  wire i__carry__5_i_7_n_0;
  wire i__carry__5_i_8_n_0;
  wire i__carry__5_i_9_n_0;
  wire i__carry__6_i_5_n_0;
  wire i__carry__6_i_5_n_1;
  wire i__carry__6_i_5_n_2;
  wire i__carry__6_i_5_n_3;
  wire i__carry__6_i_5_n_4;
  wire i__carry__6_i_5_n_5;
  wire i__carry__6_i_5_n_6;
  wire i__carry__6_i_5_n_7;
  wire i__carry__6_i_6_n_0;
  wire i__carry__6_i_7_n_0;
  wire i__carry__6_i_8_n_0;
  wire i__carry__6_i_9_n_0;
  wire i__carry__7_i_5_n_0;
  wire i__carry__7_i_5_n_1;
  wire i__carry__7_i_5_n_2;
  wire i__carry__7_i_5_n_3;
  wire i__carry__7_i_5_n_4;
  wire i__carry__7_i_5_n_5;
  wire i__carry__7_i_5_n_6;
  wire i__carry__7_i_5_n_7;
  wire i__carry__7_i_6_n_0;
  wire i__carry__7_i_7_n_0;
  wire i__carry__7_i_8_n_0;
  wire i__carry__7_i_9_n_0;
  wire i__carry__8_i_5_n_0;
  wire i__carry__8_i_5_n_1;
  wire i__carry__8_i_5_n_2;
  wire i__carry__8_i_5_n_3;
  wire i__carry__8_i_5_n_4;
  wire i__carry__8_i_5_n_5;
  wire i__carry__8_i_5_n_6;
  wire i__carry__8_i_5_n_7;
  wire i__carry__8_i_6__0_n_0;
  wire i__carry__8_i_7__0_n_0;
  wire i__carry__8_i_8__0_n_0;
  wire i__carry__8_i_9__0_n_0;
  wire i__carry__9_i_5_n_0;
  wire i__carry__9_i_5_n_1;
  wire i__carry__9_i_5_n_2;
  wire i__carry__9_i_5_n_3;
  wire i__carry__9_i_5_n_4;
  wire i__carry__9_i_5_n_5;
  wire i__carry__9_i_5_n_6;
  wire i__carry__9_i_5_n_7;
  wire i__carry__9_i_6__0_n_0;
  wire i__carry__9_i_7__0_n_0;
  wire i__carry__9_i_8__0_n_0;
  wire i__carry__9_i_9__0_n_0;
  wire i__carry_i_10_n_0;
  wire i__carry_i_5__2_n_0;
  wire i__carry_i_5__2_n_1;
  wire i__carry_i_5__2_n_2;
  wire i__carry_i_5__2_n_3;
  wire i__carry_i_5__2_n_4;
  wire i__carry_i_5__2_n_5;
  wire i__carry_i_5__2_n_6;
  wire i__carry_i_5__2_n_7;
  wire i__carry_i_6__2_n_0;
  wire i__carry_i_7__2_n_0;
  wire i__carry_i_8__0_n_0;
  wire i__carry_i_9_n_0;
  wire [9:0]mem_reg_0_0;
  wire [51:0]mem_reg_1_0;
  wire s_axi_aclk;
  wire [1:0]state;
  wire we;
  wire [3:2]NLW_i__carry__11_i_5_CO_UNCONNECTED;
  wire [3:3]NLW_i__carry__11_i_5_O_UNCONNECTED;
  wire NLW_mem_reg_0_CASCADEOUTA_UNCONNECTED;
  wire NLW_mem_reg_0_CASCADEOUTB_UNCONNECTED;
  wire NLW_mem_reg_0_DBITERR_UNCONNECTED;
  wire NLW_mem_reg_0_INJECTDBITERR_UNCONNECTED;
  wire NLW_mem_reg_0_INJECTSBITERR_UNCONNECTED;
  wire NLW_mem_reg_0_SBITERR_UNCONNECTED;
  wire [31:0]NLW_mem_reg_0_DOBDO_UNCONNECTED;
  wire [3:0]NLW_mem_reg_0_DOPBDOP_UNCONNECTED;
  wire [7:0]NLW_mem_reg_0_ECCPARITY_UNCONNECTED;
  wire [8:0]NLW_mem_reg_0_RDADDRECC_UNCONNECTED;
  wire [15:0]NLW_mem_reg_1_DOBDO_UNCONNECTED;
  wire [1:0]NLW_mem_reg_1_DOPADOP_UNCONNECTED;
  wire [1:0]NLW_mem_reg_1_DOPBDOP_UNCONNECTED;

  LUT2 #(
    .INIT(4'h6)) 
    \acc[0]_i_2 
       (.I0(Q[0]),
        .I1(d3s_dout[0]),
        .O(\acc_reg[0] ));
  LUT6 #(
    .INIT(64'h8A8A8A8888888A88)) 
    \acc[48]_i_1 
       (.I0(state[0]),
        .I1(\acc_reg[51]_0 [0]),
        .I2(state[1]),
        .I3(O[0]),
        .I4(\acc_reg[48] ),
        .I5(\acc_reg[51]_1 [0]),
        .O(D[0]));
  LUT6 #(
    .INIT(64'h8A8A8A8888888A88)) 
    \acc[49]_i_1 
       (.I0(state[0]),
        .I1(\acc_reg[51]_0 [1]),
        .I2(state[1]),
        .I3(O[1]),
        .I4(\acc_reg[48] ),
        .I5(\acc_reg[51]_1 [1]),
        .O(D[1]));
  LUT6 #(
    .INIT(64'h8A8A8A8888888A88)) 
    \acc[50]_i_1 
       (.I0(state[0]),
        .I1(\acc_reg[51]_0 [2]),
        .I2(state[1]),
        .I3(O[2]),
        .I4(\acc_reg[48] ),
        .I5(\acc_reg[51]_1 [2]),
        .O(D[2]));
  LUT6 #(
    .INIT(64'h8A8A8A8888888A88)) 
    \acc[51]_i_2 
       (.I0(state[0]),
        .I1(\acc_reg[51]_0 [3]),
        .I2(state[1]),
        .I3(O[3]),
        .I4(\acc_reg[48] ),
        .I5(\acc_reg[51]_1 [3]),
        .O(D[3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_1__2
       (.I0(Q[7]),
        .I1(d3s_dout[7]),
        .O(\acc_reg[7] [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_1__3
       (.I0(Q[7]),
        .I1(i__carry__0_i_5__0_n_5),
        .O(\acc_reg[7]_0 [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_2__0
       (.I0(Q[6]),
        .I1(d3s_dout[6]),
        .O(\acc_reg[7] [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_2__1
       (.I0(Q[6]),
        .I1(i__carry__0_i_5__0_n_6),
        .O(\acc_reg[7]_0 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_3__0
       (.I0(Q[5]),
        .I1(d3s_dout[5]),
        .O(\acc_reg[7] [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_3__1
       (.I0(Q[5]),
        .I1(i__carry__0_i_5__0_n_7),
        .O(\acc_reg[7]_0 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_4__0
       (.I0(Q[4]),
        .I1(d3s_dout[4]),
        .O(\acc_reg[7] [0]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_4__1
       (.I0(Q[4]),
        .I1(i__carry_i_5__2_n_4),
        .O(\acc_reg[7]_0 [0]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 i__carry__0_i_5__0
       (.CI(i__carry_i_5__2_n_0),
        .CO({i__carry__0_i_5__0_n_0,i__carry__0_i_5__0_n_1,i__carry__0_i_5__0_n_2,i__carry__0_i_5__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({i__carry__0_i_5__0_n_4,i__carry__0_i_5__0_n_5,i__carry__0_i_5__0_n_6,i__carry__0_i_5__0_n_7}),
        .S({i__carry__0_i_6__0_n_0,i__carry__0_i_7__0_n_0,i__carry__0_i_8__0_n_0,i__carry__0_i_9_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__0_i_6__0
       (.I0(d3s_dout[8]),
        .O(i__carry__0_i_6__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__0_i_7__0
       (.I0(d3s_dout[7]),
        .O(i__carry__0_i_7__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__0_i_8__0
       (.I0(d3s_dout[6]),
        .O(i__carry__0_i_8__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__0_i_9
       (.I0(d3s_dout[5]),
        .O(i__carry__0_i_9_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__10_i_1
       (.I0(Q[47]),
        .I1(d3s_dout[47]),
        .O(\acc_reg[47] [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__10_i_1__0
       (.I0(Q[47]),
        .I1(i__carry__10_i_5_n_5),
        .O(\acc_reg[47]_0 [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__10_i_2
       (.I0(Q[46]),
        .I1(d3s_dout[46]),
        .O(\acc_reg[47] [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__10_i_2__0
       (.I0(Q[46]),
        .I1(i__carry__10_i_5_n_6),
        .O(\acc_reg[47]_0 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__10_i_3
       (.I0(Q[45]),
        .I1(d3s_dout[45]),
        .O(\acc_reg[47] [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__10_i_3__0
       (.I0(Q[45]),
        .I1(i__carry__10_i_5_n_7),
        .O(\acc_reg[47]_0 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__10_i_4
       (.I0(Q[44]),
        .I1(d3s_dout[44]),
        .O(\acc_reg[47] [0]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__10_i_4__0
       (.I0(Q[44]),
        .I1(i__carry__9_i_5_n_4),
        .O(\acc_reg[47]_0 [0]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 i__carry__10_i_5
       (.CI(i__carry__9_i_5_n_0),
        .CO({i__carry__10_i_5_n_0,i__carry__10_i_5_n_1,i__carry__10_i_5_n_2,i__carry__10_i_5_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({i__carry__10_i_5_n_4,i__carry__10_i_5_n_5,i__carry__10_i_5_n_6,i__carry__10_i_5_n_7}),
        .S({i__carry__10_i_6__0_n_0,i__carry__10_i_7__0_n_0,i__carry__10_i_8__0_n_0,i__carry__10_i_9__0_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__10_i_6__0
       (.I0(d3s_dout[48]),
        .O(i__carry__10_i_6__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__10_i_7__0
       (.I0(d3s_dout[47]),
        .O(i__carry__10_i_7__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__10_i_8__0
       (.I0(d3s_dout[46]),
        .O(i__carry__10_i_8__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__10_i_9__0
       (.I0(d3s_dout[45]),
        .O(i__carry__10_i_9__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__11_i_1
       (.I0(d3s_dout[51]),
        .I1(Q[51]),
        .O(S[3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__11_i_1__0
       (.I0(Q[51]),
        .I1(i__carry__11_i_5_n_5),
        .O(\acc_reg[51] [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__11_i_2
       (.I0(Q[50]),
        .I1(d3s_dout[50]),
        .O(S[2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__11_i_2__0
       (.I0(Q[50]),
        .I1(i__carry__11_i_5_n_6),
        .O(\acc_reg[51] [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__11_i_3
       (.I0(Q[49]),
        .I1(d3s_dout[49]),
        .O(S[1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__11_i_3__0
       (.I0(Q[49]),
        .I1(i__carry__11_i_5_n_7),
        .O(\acc_reg[51] [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__11_i_4
       (.I0(Q[48]),
        .I1(d3s_dout[48]),
        .O(S[0]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__11_i_4__0
       (.I0(Q[48]),
        .I1(i__carry__10_i_5_n_4),
        .O(\acc_reg[51] [0]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 i__carry__11_i_5
       (.CI(i__carry__10_i_5_n_0),
        .CO({NLW_i__carry__11_i_5_CO_UNCONNECTED[3:2],i__carry__11_i_5_n_2,i__carry__11_i_5_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({NLW_i__carry__11_i_5_O_UNCONNECTED[3],i__carry__11_i_5_n_5,i__carry__11_i_5_n_6,i__carry__11_i_5_n_7}),
        .S({1'b0,i__carry__11_i_6__0_n_0,i__carry__11_i_7__0_n_0,i__carry__11_i_8__0_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__11_i_6__0
       (.I0(d3s_dout[51]),
        .O(i__carry__11_i_6__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__11_i_7__0
       (.I0(d3s_dout[50]),
        .O(i__carry__11_i_7__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__11_i_8__0
       (.I0(d3s_dout[49]),
        .O(i__carry__11_i_8__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_1__1
       (.I0(Q[11]),
        .I1(d3s_dout[11]),
        .O(\acc_reg[11] [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_1__2
       (.I0(Q[11]),
        .I1(i__carry__1_i_5_n_5),
        .O(\acc_reg[11]_0 [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_2__0
       (.I0(Q[10]),
        .I1(d3s_dout[10]),
        .O(\acc_reg[11] [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_2__1
       (.I0(Q[10]),
        .I1(i__carry__1_i_5_n_6),
        .O(\acc_reg[11]_0 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_3__0
       (.I0(Q[9]),
        .I1(d3s_dout[9]),
        .O(\acc_reg[11] [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_3__1
       (.I0(Q[9]),
        .I1(i__carry__1_i_5_n_7),
        .O(\acc_reg[11]_0 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_4__0
       (.I0(Q[8]),
        .I1(d3s_dout[8]),
        .O(\acc_reg[11] [0]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_4__1
       (.I0(Q[8]),
        .I1(i__carry__0_i_5__0_n_4),
        .O(\acc_reg[11]_0 [0]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 i__carry__1_i_5
       (.CI(i__carry__0_i_5__0_n_0),
        .CO({i__carry__1_i_5_n_0,i__carry__1_i_5_n_1,i__carry__1_i_5_n_2,i__carry__1_i_5_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({i__carry__1_i_5_n_4,i__carry__1_i_5_n_5,i__carry__1_i_5_n_6,i__carry__1_i_5_n_7}),
        .S({i__carry__1_i_6__0_n_0,i__carry__1_i_7__0_n_0,i__carry__1_i_8__0_n_0,i__carry__1_i_9_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__1_i_6__0
       (.I0(d3s_dout[12]),
        .O(i__carry__1_i_6__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__1_i_7__0
       (.I0(d3s_dout[11]),
        .O(i__carry__1_i_7__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__1_i_8__0
       (.I0(d3s_dout[10]),
        .O(i__carry__1_i_8__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__1_i_9
       (.I0(d3s_dout[9]),
        .O(i__carry__1_i_9_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_1__0
       (.I0(Q[15]),
        .I1(d3s_dout[15]),
        .O(\acc_reg[15] [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_1__1
       (.I0(Q[15]),
        .I1(i__carry__2_i_5__0_n_5),
        .O(\acc_reg[15]_0 [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_2__0
       (.I0(Q[14]),
        .I1(d3s_dout[14]),
        .O(\acc_reg[15] [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_2__1
       (.I0(Q[14]),
        .I1(i__carry__2_i_5__0_n_6),
        .O(\acc_reg[15]_0 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_3__0
       (.I0(Q[13]),
        .I1(d3s_dout[13]),
        .O(\acc_reg[15] [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_3__1
       (.I0(Q[13]),
        .I1(i__carry__2_i_5__0_n_7),
        .O(\acc_reg[15]_0 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_4__0
       (.I0(Q[12]),
        .I1(d3s_dout[12]),
        .O(\acc_reg[15] [0]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_4__1
       (.I0(Q[12]),
        .I1(i__carry__1_i_5_n_4),
        .O(\acc_reg[15]_0 [0]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 i__carry__2_i_5__0
       (.CI(i__carry__1_i_5_n_0),
        .CO({i__carry__2_i_5__0_n_0,i__carry__2_i_5__0_n_1,i__carry__2_i_5__0_n_2,i__carry__2_i_5__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({i__carry__2_i_5__0_n_4,i__carry__2_i_5__0_n_5,i__carry__2_i_5__0_n_6,i__carry__2_i_5__0_n_7}),
        .S({i__carry__2_i_6__0_n_0,i__carry__2_i_7__0_n_0,i__carry__2_i_8__0_n_0,i__carry__2_i_9_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__2_i_6__0
       (.I0(d3s_dout[16]),
        .O(i__carry__2_i_6__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__2_i_7__0
       (.I0(d3s_dout[15]),
        .O(i__carry__2_i_7__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__2_i_8__0
       (.I0(d3s_dout[14]),
        .O(i__carry__2_i_8__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__2_i_9
       (.I0(d3s_dout[13]),
        .O(i__carry__2_i_9_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_1__0
       (.I0(Q[19]),
        .I1(d3s_dout[19]),
        .O(\acc_reg[19] [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_1__1
       (.I0(Q[19]),
        .I1(i__carry__3_i_5__0_n_5),
        .O(\acc_reg[19]_0 [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_2__0
       (.I0(Q[18]),
        .I1(d3s_dout[18]),
        .O(\acc_reg[19] [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_2__1
       (.I0(Q[18]),
        .I1(i__carry__3_i_5__0_n_6),
        .O(\acc_reg[19]_0 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_3__0
       (.I0(Q[17]),
        .I1(d3s_dout[17]),
        .O(\acc_reg[19] [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_3__1
       (.I0(Q[17]),
        .I1(i__carry__3_i_5__0_n_7),
        .O(\acc_reg[19]_0 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_4__0
       (.I0(Q[16]),
        .I1(d3s_dout[16]),
        .O(\acc_reg[19] [0]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_4__1
       (.I0(Q[16]),
        .I1(i__carry__2_i_5__0_n_4),
        .O(\acc_reg[19]_0 [0]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 i__carry__3_i_5__0
       (.CI(i__carry__2_i_5__0_n_0),
        .CO({i__carry__3_i_5__0_n_0,i__carry__3_i_5__0_n_1,i__carry__3_i_5__0_n_2,i__carry__3_i_5__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({i__carry__3_i_5__0_n_4,i__carry__3_i_5__0_n_5,i__carry__3_i_5__0_n_6,i__carry__3_i_5__0_n_7}),
        .S({i__carry__3_i_6__0_n_0,i__carry__3_i_7__0_n_0,i__carry__3_i_8__0_n_0,i__carry__3_i_9_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__3_i_6__0
       (.I0(d3s_dout[20]),
        .O(i__carry__3_i_6__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__3_i_7__0
       (.I0(d3s_dout[19]),
        .O(i__carry__3_i_7__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__3_i_8__0
       (.I0(d3s_dout[18]),
        .O(i__carry__3_i_8__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__3_i_9
       (.I0(d3s_dout[17]),
        .O(i__carry__3_i_9_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_1__0
       (.I0(Q[23]),
        .I1(d3s_dout[23]),
        .O(\acc_reg[23] [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_1__1
       (.I0(Q[23]),
        .I1(i__carry__4_i_5__0_n_5),
        .O(\acc_reg[23]_0 [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_2__0
       (.I0(Q[22]),
        .I1(d3s_dout[22]),
        .O(\acc_reg[23] [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_2__1
       (.I0(Q[22]),
        .I1(i__carry__4_i_5__0_n_6),
        .O(\acc_reg[23]_0 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_3__0
       (.I0(Q[21]),
        .I1(d3s_dout[21]),
        .O(\acc_reg[23] [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_3__1
       (.I0(Q[21]),
        .I1(i__carry__4_i_5__0_n_7),
        .O(\acc_reg[23]_0 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_4__0
       (.I0(Q[20]),
        .I1(d3s_dout[20]),
        .O(\acc_reg[23] [0]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_4__1
       (.I0(Q[20]),
        .I1(i__carry__3_i_5__0_n_4),
        .O(\acc_reg[23]_0 [0]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 i__carry__4_i_5__0
       (.CI(i__carry__3_i_5__0_n_0),
        .CO({i__carry__4_i_5__0_n_0,i__carry__4_i_5__0_n_1,i__carry__4_i_5__0_n_2,i__carry__4_i_5__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({i__carry__4_i_5__0_n_4,i__carry__4_i_5__0_n_5,i__carry__4_i_5__0_n_6,i__carry__4_i_5__0_n_7}),
        .S({i__carry__4_i_6_n_0,i__carry__4_i_7_n_0,i__carry__4_i_8_n_0,i__carry__4_i_9_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__4_i_6
       (.I0(d3s_dout[24]),
        .O(i__carry__4_i_6_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__4_i_7
       (.I0(d3s_dout[23]),
        .O(i__carry__4_i_7_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__4_i_8
       (.I0(d3s_dout[22]),
        .O(i__carry__4_i_8_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__4_i_9
       (.I0(d3s_dout[21]),
        .O(i__carry__4_i_9_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__5_i_1__0
       (.I0(Q[27]),
        .I1(d3s_dout[27]),
        .O(\acc_reg[27] [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__5_i_1__1
       (.I0(Q[27]),
        .I1(i__carry__5_i_5_n_5),
        .O(\acc_reg[27]_0 [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__5_i_2
       (.I0(Q[26]),
        .I1(d3s_dout[26]),
        .O(\acc_reg[27] [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__5_i_2__0
       (.I0(Q[26]),
        .I1(i__carry__5_i_5_n_6),
        .O(\acc_reg[27]_0 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__5_i_3
       (.I0(Q[25]),
        .I1(d3s_dout[25]),
        .O(\acc_reg[27] [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__5_i_3__0
       (.I0(Q[25]),
        .I1(i__carry__5_i_5_n_7),
        .O(\acc_reg[27]_0 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__5_i_4
       (.I0(Q[24]),
        .I1(d3s_dout[24]),
        .O(\acc_reg[27] [0]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__5_i_4__0
       (.I0(Q[24]),
        .I1(i__carry__4_i_5__0_n_4),
        .O(\acc_reg[27]_0 [0]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 i__carry__5_i_5
       (.CI(i__carry__4_i_5__0_n_0),
        .CO({i__carry__5_i_5_n_0,i__carry__5_i_5_n_1,i__carry__5_i_5_n_2,i__carry__5_i_5_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({i__carry__5_i_5_n_4,i__carry__5_i_5_n_5,i__carry__5_i_5_n_6,i__carry__5_i_5_n_7}),
        .S({i__carry__5_i_6_n_0,i__carry__5_i_7_n_0,i__carry__5_i_8_n_0,i__carry__5_i_9_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__5_i_6
       (.I0(d3s_dout[28]),
        .O(i__carry__5_i_6_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__5_i_7
       (.I0(d3s_dout[27]),
        .O(i__carry__5_i_7_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__5_i_8
       (.I0(d3s_dout[26]),
        .O(i__carry__5_i_8_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__5_i_9
       (.I0(d3s_dout[25]),
        .O(i__carry__5_i_9_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__6_i_1
       (.I0(Q[31]),
        .I1(d3s_dout[31]),
        .O(\acc_reg[31] [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__6_i_1__0
       (.I0(Q[31]),
        .I1(i__carry__6_i_5_n_5),
        .O(\acc_reg[31]_0 [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__6_i_2
       (.I0(Q[30]),
        .I1(d3s_dout[30]),
        .O(\acc_reg[31] [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__6_i_2__0
       (.I0(Q[30]),
        .I1(i__carry__6_i_5_n_6),
        .O(\acc_reg[31]_0 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__6_i_3
       (.I0(Q[29]),
        .I1(d3s_dout[29]),
        .O(\acc_reg[31] [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__6_i_3__0
       (.I0(Q[29]),
        .I1(i__carry__6_i_5_n_7),
        .O(\acc_reg[31]_0 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__6_i_4
       (.I0(Q[28]),
        .I1(d3s_dout[28]),
        .O(\acc_reg[31] [0]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__6_i_4__0
       (.I0(Q[28]),
        .I1(i__carry__5_i_5_n_4),
        .O(\acc_reg[31]_0 [0]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 i__carry__6_i_5
       (.CI(i__carry__5_i_5_n_0),
        .CO({i__carry__6_i_5_n_0,i__carry__6_i_5_n_1,i__carry__6_i_5_n_2,i__carry__6_i_5_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({i__carry__6_i_5_n_4,i__carry__6_i_5_n_5,i__carry__6_i_5_n_6,i__carry__6_i_5_n_7}),
        .S({i__carry__6_i_6_n_0,i__carry__6_i_7_n_0,i__carry__6_i_8_n_0,i__carry__6_i_9_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__6_i_6
       (.I0(d3s_dout[32]),
        .O(i__carry__6_i_6_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__6_i_7
       (.I0(d3s_dout[31]),
        .O(i__carry__6_i_7_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__6_i_8
       (.I0(d3s_dout[30]),
        .O(i__carry__6_i_8_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__6_i_9
       (.I0(d3s_dout[29]),
        .O(i__carry__6_i_9_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__7_i_1
       (.I0(Q[35]),
        .I1(d3s_dout[35]),
        .O(\acc_reg[35] [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__7_i_1__0
       (.I0(Q[35]),
        .I1(i__carry__7_i_5_n_5),
        .O(\acc_reg[35]_0 [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__7_i_2
       (.I0(Q[34]),
        .I1(d3s_dout[34]),
        .O(\acc_reg[35] [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__7_i_2__0
       (.I0(Q[34]),
        .I1(i__carry__7_i_5_n_6),
        .O(\acc_reg[35]_0 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__7_i_3
       (.I0(Q[33]),
        .I1(d3s_dout[33]),
        .O(\acc_reg[35] [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__7_i_3__0
       (.I0(Q[33]),
        .I1(i__carry__7_i_5_n_7),
        .O(\acc_reg[35]_0 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__7_i_4
       (.I0(Q[32]),
        .I1(d3s_dout[32]),
        .O(\acc_reg[35] [0]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__7_i_4__0
       (.I0(Q[32]),
        .I1(i__carry__6_i_5_n_4),
        .O(\acc_reg[35]_0 [0]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 i__carry__7_i_5
       (.CI(i__carry__6_i_5_n_0),
        .CO({i__carry__7_i_5_n_0,i__carry__7_i_5_n_1,i__carry__7_i_5_n_2,i__carry__7_i_5_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({i__carry__7_i_5_n_4,i__carry__7_i_5_n_5,i__carry__7_i_5_n_6,i__carry__7_i_5_n_7}),
        .S({i__carry__7_i_6_n_0,i__carry__7_i_7_n_0,i__carry__7_i_8_n_0,i__carry__7_i_9_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__7_i_6
       (.I0(d3s_dout[36]),
        .O(i__carry__7_i_6_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__7_i_7
       (.I0(d3s_dout[35]),
        .O(i__carry__7_i_7_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__7_i_8
       (.I0(d3s_dout[34]),
        .O(i__carry__7_i_8_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__7_i_9
       (.I0(d3s_dout[33]),
        .O(i__carry__7_i_9_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__8_i_1
       (.I0(Q[39]),
        .I1(d3s_dout[39]),
        .O(\acc_reg[39] [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__8_i_1__0
       (.I0(Q[39]),
        .I1(i__carry__8_i_5_n_5),
        .O(\acc_reg[39]_0 [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__8_i_2
       (.I0(Q[38]),
        .I1(d3s_dout[38]),
        .O(\acc_reg[39] [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__8_i_2__0
       (.I0(Q[38]),
        .I1(i__carry__8_i_5_n_6),
        .O(\acc_reg[39]_0 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__8_i_3
       (.I0(Q[37]),
        .I1(d3s_dout[37]),
        .O(\acc_reg[39] [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__8_i_3__0
       (.I0(Q[37]),
        .I1(i__carry__8_i_5_n_7),
        .O(\acc_reg[39]_0 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__8_i_4
       (.I0(Q[36]),
        .I1(d3s_dout[36]),
        .O(\acc_reg[39] [0]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__8_i_4__0
       (.I0(Q[36]),
        .I1(i__carry__7_i_5_n_4),
        .O(\acc_reg[39]_0 [0]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 i__carry__8_i_5
       (.CI(i__carry__7_i_5_n_0),
        .CO({i__carry__8_i_5_n_0,i__carry__8_i_5_n_1,i__carry__8_i_5_n_2,i__carry__8_i_5_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({i__carry__8_i_5_n_4,i__carry__8_i_5_n_5,i__carry__8_i_5_n_6,i__carry__8_i_5_n_7}),
        .S({i__carry__8_i_6__0_n_0,i__carry__8_i_7__0_n_0,i__carry__8_i_8__0_n_0,i__carry__8_i_9__0_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__8_i_6__0
       (.I0(d3s_dout[40]),
        .O(i__carry__8_i_6__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__8_i_7__0
       (.I0(d3s_dout[39]),
        .O(i__carry__8_i_7__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__8_i_8__0
       (.I0(d3s_dout[38]),
        .O(i__carry__8_i_8__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__8_i_9__0
       (.I0(d3s_dout[37]),
        .O(i__carry__8_i_9__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__9_i_1
       (.I0(Q[43]),
        .I1(d3s_dout[43]),
        .O(\acc_reg[43] [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__9_i_1__0
       (.I0(Q[43]),
        .I1(i__carry__9_i_5_n_5),
        .O(\acc_reg[43]_0 [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__9_i_2
       (.I0(Q[42]),
        .I1(d3s_dout[42]),
        .O(\acc_reg[43] [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__9_i_2__0
       (.I0(Q[42]),
        .I1(i__carry__9_i_5_n_6),
        .O(\acc_reg[43]_0 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__9_i_3
       (.I0(Q[41]),
        .I1(d3s_dout[41]),
        .O(\acc_reg[43] [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__9_i_3__0
       (.I0(Q[41]),
        .I1(i__carry__9_i_5_n_7),
        .O(\acc_reg[43]_0 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__9_i_4
       (.I0(Q[40]),
        .I1(d3s_dout[40]),
        .O(\acc_reg[43] [0]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__9_i_4__0
       (.I0(Q[40]),
        .I1(i__carry__8_i_5_n_4),
        .O(\acc_reg[43]_0 [0]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 i__carry__9_i_5
       (.CI(i__carry__8_i_5_n_0),
        .CO({i__carry__9_i_5_n_0,i__carry__9_i_5_n_1,i__carry__9_i_5_n_2,i__carry__9_i_5_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({i__carry__9_i_5_n_4,i__carry__9_i_5_n_5,i__carry__9_i_5_n_6,i__carry__9_i_5_n_7}),
        .S({i__carry__9_i_6__0_n_0,i__carry__9_i_7__0_n_0,i__carry__9_i_8__0_n_0,i__carry__9_i_9__0_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__9_i_6__0
       (.I0(d3s_dout[44]),
        .O(i__carry__9_i_6__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__9_i_7__0
       (.I0(d3s_dout[43]),
        .O(i__carry__9_i_7__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__9_i_8__0
       (.I0(d3s_dout[42]),
        .O(i__carry__9_i_8__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__9_i_9__0
       (.I0(d3s_dout[41]),
        .O(i__carry__9_i_9__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry_i_10
       (.I0(d3s_dout[1]),
        .O(i__carry_i_10_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_1__2
       (.I0(Q[3]),
        .I1(d3s_dout[3]),
        .O(\acc_reg[3] [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_1__3
       (.I0(Q[3]),
        .I1(i__carry_i_5__2_n_5),
        .O(\acc_reg[3]_0 [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_2__2
       (.I0(Q[2]),
        .I1(d3s_dout[2]),
        .O(\acc_reg[3] [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_2__3
       (.I0(Q[2]),
        .I1(i__carry_i_5__2_n_6),
        .O(\acc_reg[3]_0 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_3__2
       (.I0(Q[1]),
        .I1(d3s_dout[1]),
        .O(\acc_reg[3] [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_3__3
       (.I0(Q[1]),
        .I1(i__carry_i_5__2_n_7),
        .O(\acc_reg[3]_0 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_4__5
       (.I0(Q[0]),
        .I1(d3s_dout[0]),
        .O(\acc_reg[3] [0]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_4__6
       (.I0(Q[0]),
        .I1(d3s_dout[0]),
        .O(\acc_reg[3]_0 [0]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 i__carry_i_5__2
       (.CI(1'b0),
        .CO({i__carry_i_5__2_n_0,i__carry_i_5__2_n_1,i__carry_i_5__2_n_2,i__carry_i_5__2_n_3}),
        .CYINIT(i__carry_i_6__2_n_0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({i__carry_i_5__2_n_4,i__carry_i_5__2_n_5,i__carry_i_5__2_n_6,i__carry_i_5__2_n_7}),
        .S({i__carry_i_7__2_n_0,i__carry_i_8__0_n_0,i__carry_i_9_n_0,i__carry_i_10_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry_i_6__2
       (.I0(d3s_dout[0]),
        .O(i__carry_i_6__2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry_i_7__2
       (.I0(d3s_dout[4]),
        .O(i__carry_i_7__2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry_i_8__0
       (.I0(d3s_dout[3]),
        .O(i__carry_i_8__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry_i_9
       (.I0(d3s_dout[2]),
        .O(i__carry_i_9_n_0));
  (* \MEM.PORTA.DATA_BIT_LAYOUT  = "p4_d32" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-6 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "53248" *) 
  (* RTL_RAM_NAME = "ckks_dec_axi_wrapper/u_dec_core/u_relin/u_d3s_mem/mem_reg" *) 
  (* RTL_RAM_STYLE = "block" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "35" *) 
  RAMB36E1 #(
    .DOA_REG(0),
    .DOB_REG(0),
    .EN_ECC_READ("FALSE"),
    .EN_ECC_WRITE("FALSE"),
    .INITP_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_10(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_11(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_12(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_13(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_14(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_15(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_16(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_17(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_18(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_19(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_20(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_21(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_22(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_23(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_24(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_25(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_26(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_27(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_28(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_29(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_30(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_31(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_32(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_33(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_34(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_35(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_36(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_37(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_38(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_39(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_40(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_41(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_42(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_43(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_44(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_45(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_46(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_47(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_48(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_49(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_50(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_51(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_52(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_53(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_54(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_55(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_56(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_57(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_58(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_59(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_60(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_61(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_62(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_63(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_64(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_65(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_66(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_67(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_68(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_69(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_70(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_71(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_72(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_73(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_74(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_75(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_76(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_77(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_78(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_79(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_A(36'h000000000),
    .INIT_B(36'h000000000),
    .RAM_EXTENSION_A("NONE"),
    .RAM_EXTENSION_B("NONE"),
    .RAM_MODE("TDP"),
    .RDADDR_COLLISION_HWCONFIG("PERFORMANCE"),
    .READ_WIDTH_A(36),
    .READ_WIDTH_B(0),
    .RSTREG_PRIORITY_A("RSTREG"),
    .RSTREG_PRIORITY_B("RSTREG"),
    .SIM_COLLISION_CHECK("ALL"),
    .SIM_DEVICE("7SERIES"),
    .SRVAL_A(36'h000000000),
    .SRVAL_B(36'h000000000),
    .WRITE_MODE_A("READ_FIRST"),
    .WRITE_MODE_B("WRITE_FIRST"),
    .WRITE_WIDTH_A(36),
    .WRITE_WIDTH_B(0)) 
    mem_reg_0
       (.ADDRARDADDR({1'b1,mem_reg_0_0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ADDRBWRADDR({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CASCADEINA(1'b1),
        .CASCADEINB(1'b0),
        .CASCADEOUTA(NLW_mem_reg_0_CASCADEOUTA_UNCONNECTED),
        .CASCADEOUTB(NLW_mem_reg_0_CASCADEOUTB_UNCONNECTED),
        .CLKARDCLK(s_axi_aclk),
        .CLKBWRCLK(1'b0),
        .DBITERR(NLW_mem_reg_0_DBITERR_UNCONNECTED),
        .DIADI(mem_reg_1_0[31:0]),
        .DIBDI({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .DIPADIP(mem_reg_1_0[35:32]),
        .DIPBDIP({1'b1,1'b1,1'b1,1'b1}),
        .DOADO(d3s_dout[31:0]),
        .DOBDO(NLW_mem_reg_0_DOBDO_UNCONNECTED[31:0]),
        .DOPADOP(d3s_dout[35:32]),
        .DOPBDOP(NLW_mem_reg_0_DOPBDOP_UNCONNECTED[3:0]),
        .ECCPARITY(NLW_mem_reg_0_ECCPARITY_UNCONNECTED[7:0]),
        .ENARDEN(1'b1),
        .ENBWREN(1'b0),
        .INJECTDBITERR(NLW_mem_reg_0_INJECTDBITERR_UNCONNECTED),
        .INJECTSBITERR(NLW_mem_reg_0_INJECTSBITERR_UNCONNECTED),
        .RDADDRECC(NLW_mem_reg_0_RDADDRECC_UNCONNECTED[8:0]),
        .REGCEAREGCE(1'b0),
        .REGCEB(1'b0),
        .RSTRAMARSTRAM(1'b0),
        .RSTRAMB(1'b0),
        .RSTREGARSTREG(1'b0),
        .RSTREGB(1'b0),
        .SBITERR(NLW_mem_reg_0_SBITERR_UNCONNECTED),
        .WEA({we,we,we,we}),
        .WEBWE({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}));
  (* \MEM.PORTA.DATA_BIT_LAYOUT  = "p0_d16" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-6 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "53248" *) 
  (* RTL_RAM_NAME = "ckks_dec_axi_wrapper/u_dec_core/u_relin/u_d3s_mem/mem_reg" *) 
  (* RTL_RAM_STYLE = "block" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "36" *) 
  (* ram_slice_end = "51" *) 
  RAMB18E1 #(
    .DOA_REG(0),
    .DOB_REG(0),
    .INITP_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_10(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_11(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_12(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_13(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_14(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_15(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_16(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_17(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_18(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_19(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_20(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_21(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_22(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_23(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_24(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_25(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_26(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_27(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_28(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_29(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_30(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_31(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_32(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_33(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_34(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_35(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_36(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_37(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_38(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_39(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_A(18'h00000),
    .INIT_B(18'h00000),
    .RAM_MODE("TDP"),
    .RDADDR_COLLISION_HWCONFIG("PERFORMANCE"),
    .READ_WIDTH_A(18),
    .READ_WIDTH_B(0),
    .RSTREG_PRIORITY_A("RSTREG"),
    .RSTREG_PRIORITY_B("RSTREG"),
    .SIM_COLLISION_CHECK("ALL"),
    .SIM_DEVICE("7SERIES"),
    .SRVAL_A(18'h00000),
    .SRVAL_B(18'h00000),
    .WRITE_MODE_A("READ_FIRST"),
    .WRITE_MODE_B("WRITE_FIRST"),
    .WRITE_WIDTH_A(18),
    .WRITE_WIDTH_B(0)) 
    mem_reg_1
       (.ADDRARDADDR({mem_reg_0_0,1'b0,1'b0,1'b0,1'b0}),
        .ADDRBWRADDR({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CLKARDCLK(s_axi_aclk),
        .CLKBWRCLK(1'b0),
        .DIADI(mem_reg_1_0[51:36]),
        .DIBDI({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .DIPADIP({1'b0,1'b0}),
        .DIPBDIP({1'b1,1'b1}),
        .DOADO(d3s_dout[51:36]),
        .DOBDO(NLW_mem_reg_1_DOBDO_UNCONNECTED[15:0]),
        .DOPADOP(NLW_mem_reg_1_DOPADOP_UNCONNECTED[1:0]),
        .DOPBDOP(NLW_mem_reg_1_DOPBDOP_UNCONNECTED[1:0]),
        .ENARDEN(1'b1),
        .ENBWREN(1'b0),
        .REGCEAREGCE(1'b0),
        .REGCEB(1'b0),
        .RSTRAMARSTRAM(1'b0),
        .RSTRAMB(1'b0),
        .RSTREGARSTREG(1'b0),
        .RSTREGB(1'b0),
        .WEA({we,we}),
        .WEBWE({1'b0,1'b0,1'b0,1'b0}));
endmodule

(* ORIG_REF_NAME = "ckks_poly_mem64" *) 
module design_1_ckks_dec_axi_ip_0_0_ckks_poly_mem64_4
   (D,
    S,
    dout,
    mem_reg_0_0,
    mem_reg_0_1,
    mem_reg_0_2,
    mem_reg_0_3,
    mem_reg_0_4,
    mem_reg_0_5,
    mem_reg_0_6,
    mem_reg_0_7,
    mem_reg_0_8,
    mem_reg_1_0,
    mem_reg_1_1,
    mem_reg_1_2,
    O,
    Q,
    M_prime_out1_carry__11,
    s_axi_aclk,
    mem_reg_0_9,
    mem_reg_1_3,
    WEA);
  output [3:0]D;
  output [3:0]S;
  output [50:0]dout;
  output [3:0]mem_reg_0_0;
  output [3:0]mem_reg_0_1;
  output [3:0]mem_reg_0_2;
  output [3:0]mem_reg_0_3;
  output [3:0]mem_reg_0_4;
  output [3:0]mem_reg_0_5;
  output [3:0]mem_reg_0_6;
  output [3:0]mem_reg_0_7;
  output [3:0]mem_reg_0_8;
  output [3:0]mem_reg_1_0;
  output [3:0]mem_reg_1_1;
  output [3:0]mem_reg_1_2;
  input [3:0]O;
  input [1:0]Q;
  input [51:0]M_prime_out1_carry__11;
  input s_axi_aclk;
  input [9:0]mem_reg_0_9;
  input [51:0]mem_reg_1_3;
  input [0:0]WEA;

  wire [3:0]D;
  wire [51:0]M_prime_out1_carry__11;
  wire [3:0]O;
  wire [1:0]Q;
  wire [3:0]S;
  wire [0:0]WEA;
  wire [51:51]c1_dout;
  wire [50:0]dout;
  wire [3:0]mem_reg_0_0;
  wire [3:0]mem_reg_0_1;
  wire [3:0]mem_reg_0_2;
  wire [3:0]mem_reg_0_3;
  wire [3:0]mem_reg_0_4;
  wire [3:0]mem_reg_0_5;
  wire [3:0]mem_reg_0_6;
  wire [3:0]mem_reg_0_7;
  wire [3:0]mem_reg_0_8;
  wire [9:0]mem_reg_0_9;
  wire [3:0]mem_reg_1_0;
  wire [3:0]mem_reg_1_1;
  wire [3:0]mem_reg_1_2;
  wire [51:0]mem_reg_1_3;
  wire mem_reg_1_n_10;
  wire mem_reg_1_n_11;
  wire mem_reg_1_n_12;
  wire mem_reg_1_n_13;
  wire mem_reg_1_n_14;
  wire mem_reg_1_n_15;
  wire mem_reg_1_n_16;
  wire mem_reg_1_n_17;
  wire mem_reg_1_n_18;
  wire mem_reg_1_n_19;
  wire mem_reg_1_n_8;
  wire mem_reg_1_n_9;
  wire s_axi_aclk;
  wire NLW_mem_reg_0_CASCADEOUTA_UNCONNECTED;
  wire NLW_mem_reg_0_CASCADEOUTB_UNCONNECTED;
  wire NLW_mem_reg_0_DBITERR_UNCONNECTED;
  wire NLW_mem_reg_0_INJECTDBITERR_UNCONNECTED;
  wire NLW_mem_reg_0_INJECTSBITERR_UNCONNECTED;
  wire NLW_mem_reg_0_SBITERR_UNCONNECTED;
  wire [31:0]NLW_mem_reg_0_DOBDO_UNCONNECTED;
  wire [3:0]NLW_mem_reg_0_DOPBDOP_UNCONNECTED;
  wire [7:0]NLW_mem_reg_0_ECCPARITY_UNCONNECTED;
  wire [8:0]NLW_mem_reg_0_RDADDRECC_UNCONNECTED;
  wire NLW_mem_reg_1_CASCADEOUTA_UNCONNECTED;
  wire NLW_mem_reg_1_CASCADEOUTB_UNCONNECTED;
  wire NLW_mem_reg_1_DBITERR_UNCONNECTED;
  wire NLW_mem_reg_1_INJECTDBITERR_UNCONNECTED;
  wire NLW_mem_reg_1_INJECTSBITERR_UNCONNECTED;
  wire NLW_mem_reg_1_SBITERR_UNCONNECTED;
  wire [31:28]NLW_mem_reg_1_DOADO_UNCONNECTED;
  wire [31:0]NLW_mem_reg_1_DOBDO_UNCONNECTED;
  wire [3:0]NLW_mem_reg_1_DOPADOP_UNCONNECTED;
  wire [3:0]NLW_mem_reg_1_DOPBDOP_UNCONNECTED;
  wire [7:0]NLW_mem_reg_1_ECCPARITY_UNCONNECTED;
  wire [8:0]NLW_mem_reg_1_RDADDRECC_UNCONNECTED;

  LUT2 #(
    .INIT(4'h6)) 
    M_prime_out1_carry__0_i_1
       (.I0(dout[7]),
        .I1(M_prime_out1_carry__11[7]),
        .O(mem_reg_0_1[3]));
  LUT2 #(
    .INIT(4'h6)) 
    M_prime_out1_carry__0_i_2
       (.I0(dout[6]),
        .I1(M_prime_out1_carry__11[6]),
        .O(mem_reg_0_1[2]));
  LUT2 #(
    .INIT(4'h6)) 
    M_prime_out1_carry__0_i_3
       (.I0(dout[5]),
        .I1(M_prime_out1_carry__11[5]),
        .O(mem_reg_0_1[1]));
  LUT2 #(
    .INIT(4'h6)) 
    M_prime_out1_carry__0_i_4
       (.I0(dout[4]),
        .I1(M_prime_out1_carry__11[4]),
        .O(mem_reg_0_1[0]));
  LUT2 #(
    .INIT(4'h6)) 
    M_prime_out1_carry__10_i_1
       (.I0(dout[47]),
        .I1(M_prime_out1_carry__11[47]),
        .O(mem_reg_1_2[3]));
  LUT2 #(
    .INIT(4'h6)) 
    M_prime_out1_carry__10_i_2
       (.I0(dout[46]),
        .I1(M_prime_out1_carry__11[46]),
        .O(mem_reg_1_2[2]));
  LUT2 #(
    .INIT(4'h6)) 
    M_prime_out1_carry__10_i_3
       (.I0(dout[45]),
        .I1(M_prime_out1_carry__11[45]),
        .O(mem_reg_1_2[1]));
  LUT2 #(
    .INIT(4'h6)) 
    M_prime_out1_carry__10_i_4
       (.I0(dout[44]),
        .I1(M_prime_out1_carry__11[44]),
        .O(mem_reg_1_2[0]));
  LUT2 #(
    .INIT(4'h6)) 
    M_prime_out1_carry__11_i_1
       (.I0(M_prime_out1_carry__11[51]),
        .I1(c1_dout),
        .O(S[3]));
  LUT2 #(
    .INIT(4'h6)) 
    M_prime_out1_carry__11_i_2
       (.I0(dout[50]),
        .I1(M_prime_out1_carry__11[50]),
        .O(S[2]));
  LUT2 #(
    .INIT(4'h6)) 
    M_prime_out1_carry__11_i_3
       (.I0(dout[49]),
        .I1(M_prime_out1_carry__11[49]),
        .O(S[1]));
  LUT2 #(
    .INIT(4'h6)) 
    M_prime_out1_carry__11_i_4
       (.I0(dout[48]),
        .I1(M_prime_out1_carry__11[48]),
        .O(S[0]));
  LUT2 #(
    .INIT(4'h6)) 
    M_prime_out1_carry__1_i_1
       (.I0(dout[11]),
        .I1(M_prime_out1_carry__11[11]),
        .O(mem_reg_0_2[3]));
  LUT2 #(
    .INIT(4'h6)) 
    M_prime_out1_carry__1_i_2
       (.I0(dout[10]),
        .I1(M_prime_out1_carry__11[10]),
        .O(mem_reg_0_2[2]));
  LUT2 #(
    .INIT(4'h6)) 
    M_prime_out1_carry__1_i_3
       (.I0(dout[9]),
        .I1(M_prime_out1_carry__11[9]),
        .O(mem_reg_0_2[1]));
  LUT2 #(
    .INIT(4'h6)) 
    M_prime_out1_carry__1_i_4
       (.I0(dout[8]),
        .I1(M_prime_out1_carry__11[8]),
        .O(mem_reg_0_2[0]));
  LUT2 #(
    .INIT(4'h6)) 
    M_prime_out1_carry__2_i_1
       (.I0(dout[15]),
        .I1(M_prime_out1_carry__11[15]),
        .O(mem_reg_0_3[3]));
  LUT2 #(
    .INIT(4'h6)) 
    M_prime_out1_carry__2_i_2
       (.I0(dout[14]),
        .I1(M_prime_out1_carry__11[14]),
        .O(mem_reg_0_3[2]));
  LUT2 #(
    .INIT(4'h6)) 
    M_prime_out1_carry__2_i_3
       (.I0(dout[13]),
        .I1(M_prime_out1_carry__11[13]),
        .O(mem_reg_0_3[1]));
  LUT2 #(
    .INIT(4'h6)) 
    M_prime_out1_carry__2_i_4
       (.I0(dout[12]),
        .I1(M_prime_out1_carry__11[12]),
        .O(mem_reg_0_3[0]));
  LUT2 #(
    .INIT(4'h6)) 
    M_prime_out1_carry__3_i_1
       (.I0(dout[19]),
        .I1(M_prime_out1_carry__11[19]),
        .O(mem_reg_0_4[3]));
  LUT2 #(
    .INIT(4'h6)) 
    M_prime_out1_carry__3_i_2
       (.I0(dout[18]),
        .I1(M_prime_out1_carry__11[18]),
        .O(mem_reg_0_4[2]));
  LUT2 #(
    .INIT(4'h6)) 
    M_prime_out1_carry__3_i_3
       (.I0(dout[17]),
        .I1(M_prime_out1_carry__11[17]),
        .O(mem_reg_0_4[1]));
  LUT2 #(
    .INIT(4'h6)) 
    M_prime_out1_carry__3_i_4
       (.I0(dout[16]),
        .I1(M_prime_out1_carry__11[16]),
        .O(mem_reg_0_4[0]));
  LUT2 #(
    .INIT(4'h6)) 
    M_prime_out1_carry__4_i_1
       (.I0(dout[23]),
        .I1(M_prime_out1_carry__11[23]),
        .O(mem_reg_0_5[3]));
  LUT2 #(
    .INIT(4'h6)) 
    M_prime_out1_carry__4_i_2
       (.I0(dout[22]),
        .I1(M_prime_out1_carry__11[22]),
        .O(mem_reg_0_5[2]));
  LUT2 #(
    .INIT(4'h6)) 
    M_prime_out1_carry__4_i_3
       (.I0(dout[21]),
        .I1(M_prime_out1_carry__11[21]),
        .O(mem_reg_0_5[1]));
  LUT2 #(
    .INIT(4'h6)) 
    M_prime_out1_carry__4_i_4
       (.I0(dout[20]),
        .I1(M_prime_out1_carry__11[20]),
        .O(mem_reg_0_5[0]));
  LUT2 #(
    .INIT(4'h6)) 
    M_prime_out1_carry__5_i_1
       (.I0(dout[27]),
        .I1(M_prime_out1_carry__11[27]),
        .O(mem_reg_0_6[3]));
  LUT2 #(
    .INIT(4'h6)) 
    M_prime_out1_carry__5_i_2
       (.I0(dout[26]),
        .I1(M_prime_out1_carry__11[26]),
        .O(mem_reg_0_6[2]));
  LUT2 #(
    .INIT(4'h6)) 
    M_prime_out1_carry__5_i_3
       (.I0(dout[25]),
        .I1(M_prime_out1_carry__11[25]),
        .O(mem_reg_0_6[1]));
  LUT2 #(
    .INIT(4'h6)) 
    M_prime_out1_carry__5_i_4
       (.I0(dout[24]),
        .I1(M_prime_out1_carry__11[24]),
        .O(mem_reg_0_6[0]));
  LUT2 #(
    .INIT(4'h6)) 
    M_prime_out1_carry__6_i_1
       (.I0(dout[31]),
        .I1(M_prime_out1_carry__11[31]),
        .O(mem_reg_0_7[3]));
  LUT2 #(
    .INIT(4'h6)) 
    M_prime_out1_carry__6_i_2
       (.I0(dout[30]),
        .I1(M_prime_out1_carry__11[30]),
        .O(mem_reg_0_7[2]));
  LUT2 #(
    .INIT(4'h6)) 
    M_prime_out1_carry__6_i_3
       (.I0(dout[29]),
        .I1(M_prime_out1_carry__11[29]),
        .O(mem_reg_0_7[1]));
  LUT2 #(
    .INIT(4'h6)) 
    M_prime_out1_carry__6_i_4
       (.I0(dout[28]),
        .I1(M_prime_out1_carry__11[28]),
        .O(mem_reg_0_7[0]));
  LUT2 #(
    .INIT(4'h6)) 
    M_prime_out1_carry__7_i_1
       (.I0(dout[35]),
        .I1(M_prime_out1_carry__11[35]),
        .O(mem_reg_0_8[3]));
  LUT2 #(
    .INIT(4'h6)) 
    M_prime_out1_carry__7_i_2
       (.I0(dout[34]),
        .I1(M_prime_out1_carry__11[34]),
        .O(mem_reg_0_8[2]));
  LUT2 #(
    .INIT(4'h6)) 
    M_prime_out1_carry__7_i_3
       (.I0(dout[33]),
        .I1(M_prime_out1_carry__11[33]),
        .O(mem_reg_0_8[1]));
  LUT2 #(
    .INIT(4'h6)) 
    M_prime_out1_carry__7_i_4
       (.I0(dout[32]),
        .I1(M_prime_out1_carry__11[32]),
        .O(mem_reg_0_8[0]));
  LUT2 #(
    .INIT(4'h6)) 
    M_prime_out1_carry__8_i_1
       (.I0(dout[39]),
        .I1(M_prime_out1_carry__11[39]),
        .O(mem_reg_1_0[3]));
  LUT2 #(
    .INIT(4'h6)) 
    M_prime_out1_carry__8_i_2
       (.I0(dout[38]),
        .I1(M_prime_out1_carry__11[38]),
        .O(mem_reg_1_0[2]));
  LUT2 #(
    .INIT(4'h6)) 
    M_prime_out1_carry__8_i_3
       (.I0(dout[37]),
        .I1(M_prime_out1_carry__11[37]),
        .O(mem_reg_1_0[1]));
  LUT2 #(
    .INIT(4'h6)) 
    M_prime_out1_carry__8_i_4
       (.I0(dout[36]),
        .I1(M_prime_out1_carry__11[36]),
        .O(mem_reg_1_0[0]));
  LUT2 #(
    .INIT(4'h6)) 
    M_prime_out1_carry__9_i_1
       (.I0(dout[43]),
        .I1(M_prime_out1_carry__11[43]),
        .O(mem_reg_1_1[3]));
  LUT2 #(
    .INIT(4'h6)) 
    M_prime_out1_carry__9_i_2
       (.I0(dout[42]),
        .I1(M_prime_out1_carry__11[42]),
        .O(mem_reg_1_1[2]));
  LUT2 #(
    .INIT(4'h6)) 
    M_prime_out1_carry__9_i_3
       (.I0(dout[41]),
        .I1(M_prime_out1_carry__11[41]),
        .O(mem_reg_1_1[1]));
  LUT2 #(
    .INIT(4'h6)) 
    M_prime_out1_carry__9_i_4
       (.I0(dout[40]),
        .I1(M_prime_out1_carry__11[40]),
        .O(mem_reg_1_1[0]));
  LUT2 #(
    .INIT(4'h6)) 
    M_prime_out1_carry_i_1
       (.I0(dout[3]),
        .I1(M_prime_out1_carry__11[3]),
        .O(mem_reg_0_0[3]));
  LUT2 #(
    .INIT(4'h6)) 
    M_prime_out1_carry_i_2
       (.I0(dout[2]),
        .I1(M_prime_out1_carry__11[2]),
        .O(mem_reg_0_0[2]));
  LUT2 #(
    .INIT(4'h6)) 
    M_prime_out1_carry_i_3
       (.I0(dout[1]),
        .I1(M_prime_out1_carry__11[1]),
        .O(mem_reg_0_0[1]));
  LUT2 #(
    .INIT(4'h6)) 
    M_prime_out1_carry_i_4
       (.I0(dout[0]),
        .I1(M_prime_out1_carry__11[0]),
        .O(mem_reg_0_0[0]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \M_prime_out[48]_i_1 
       (.I0(O[0]),
        .I1(Q[0]),
        .I2(Q[1]),
        .O(D[0]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \M_prime_out[49]_i_1 
       (.I0(O[1]),
        .I1(Q[0]),
        .I2(Q[1]),
        .O(D[1]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \M_prime_out[50]_i_1 
       (.I0(O[2]),
        .I1(Q[0]),
        .I2(Q[1]),
        .O(D[2]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \M_prime_out[51]_i_2 
       (.I0(O[3]),
        .I1(Q[0]),
        .I2(Q[1]),
        .O(D[3]));
  (* \MEM.PORTA.DATA_BIT_LAYOUT  = "p4_d32" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-6 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "65536" *) 
  (* RTL_RAM_NAME = "ckks_dec_axi_wrapper/u_dec_core/u_decryptor/u_c1_buf/mem_reg" *) 
  (* RTL_RAM_STYLE = "block" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "35" *) 
  RAMB36E1 #(
    .DOA_REG(0),
    .DOB_REG(0),
    .EN_ECC_READ("FALSE"),
    .EN_ECC_WRITE("FALSE"),
    .INITP_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_10(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_11(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_12(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_13(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_14(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_15(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_16(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_17(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_18(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_19(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_20(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_21(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_22(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_23(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_24(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_25(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_26(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_27(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_28(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_29(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_30(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_31(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_32(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_33(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_34(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_35(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_36(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_37(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_38(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_39(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_40(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_41(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_42(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_43(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_44(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_45(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_46(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_47(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_48(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_49(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_50(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_51(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_52(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_53(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_54(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_55(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_56(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_57(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_58(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_59(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_60(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_61(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_62(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_63(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_64(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_65(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_66(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_67(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_68(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_69(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_70(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_71(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_72(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_73(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_74(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_75(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_76(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_77(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_78(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_79(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_A(36'h000000000),
    .INIT_B(36'h000000000),
    .RAM_EXTENSION_A("NONE"),
    .RAM_EXTENSION_B("NONE"),
    .RAM_MODE("TDP"),
    .RDADDR_COLLISION_HWCONFIG("PERFORMANCE"),
    .READ_WIDTH_A(36),
    .READ_WIDTH_B(0),
    .RSTREG_PRIORITY_A("RSTREG"),
    .RSTREG_PRIORITY_B("RSTREG"),
    .SIM_COLLISION_CHECK("ALL"),
    .SIM_DEVICE("7SERIES"),
    .SRVAL_A(36'h000000000),
    .SRVAL_B(36'h000000000),
    .WRITE_MODE_A("READ_FIRST"),
    .WRITE_MODE_B("WRITE_FIRST"),
    .WRITE_WIDTH_A(36),
    .WRITE_WIDTH_B(0)) 
    mem_reg_0
       (.ADDRARDADDR({1'b1,mem_reg_0_9,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ADDRBWRADDR({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CASCADEINA(1'b1),
        .CASCADEINB(1'b0),
        .CASCADEOUTA(NLW_mem_reg_0_CASCADEOUTA_UNCONNECTED),
        .CASCADEOUTB(NLW_mem_reg_0_CASCADEOUTB_UNCONNECTED),
        .CLKARDCLK(s_axi_aclk),
        .CLKBWRCLK(1'b0),
        .DBITERR(NLW_mem_reg_0_DBITERR_UNCONNECTED),
        .DIADI(mem_reg_1_3[31:0]),
        .DIBDI({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .DIPADIP(mem_reg_1_3[35:32]),
        .DIPBDIP({1'b1,1'b1,1'b1,1'b1}),
        .DOADO(dout[31:0]),
        .DOBDO(NLW_mem_reg_0_DOBDO_UNCONNECTED[31:0]),
        .DOPADOP(dout[35:32]),
        .DOPBDOP(NLW_mem_reg_0_DOPBDOP_UNCONNECTED[3:0]),
        .ECCPARITY(NLW_mem_reg_0_ECCPARITY_UNCONNECTED[7:0]),
        .ENARDEN(1'b1),
        .ENBWREN(1'b0),
        .INJECTDBITERR(NLW_mem_reg_0_INJECTDBITERR_UNCONNECTED),
        .INJECTSBITERR(NLW_mem_reg_0_INJECTSBITERR_UNCONNECTED),
        .RDADDRECC(NLW_mem_reg_0_RDADDRECC_UNCONNECTED[8:0]),
        .REGCEAREGCE(1'b0),
        .REGCEB(1'b0),
        .RSTRAMARSTRAM(1'b0),
        .RSTRAMB(1'b0),
        .RSTREGARSTREG(1'b0),
        .RSTREGB(1'b0),
        .SBITERR(NLW_mem_reg_0_SBITERR_UNCONNECTED),
        .WEA({WEA,WEA,WEA,WEA}),
        .WEBWE({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}));
  (* \MEM.PORTA.DATA_BIT_LAYOUT  = "p0_d28" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-6 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "65536" *) 
  (* RTL_RAM_NAME = "ckks_dec_axi_wrapper/u_dec_core/u_decryptor/u_c1_buf/mem_reg" *) 
  (* RTL_RAM_STYLE = "block" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "36" *) 
  (* ram_slice_end = "63" *) 
  RAMB36E1 #(
    .DOA_REG(0),
    .DOB_REG(0),
    .EN_ECC_READ("FALSE"),
    .EN_ECC_WRITE("FALSE"),
    .INITP_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_10(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_11(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_12(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_13(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_14(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_15(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_16(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_17(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_18(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_19(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_20(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_21(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_22(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_23(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_24(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_25(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_26(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_27(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_28(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_29(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_30(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_31(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_32(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_33(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_34(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_35(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_36(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_37(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_38(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_39(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_40(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_41(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_42(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_43(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_44(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_45(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_46(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_47(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_48(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_49(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_50(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_51(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_52(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_53(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_54(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_55(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_56(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_57(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_58(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_59(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_60(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_61(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_62(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_63(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_64(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_65(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_66(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_67(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_68(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_69(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_70(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_71(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_72(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_73(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_74(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_75(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_76(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_77(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_78(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_79(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_A(36'h000000000),
    .INIT_B(36'h000000000),
    .RAM_EXTENSION_A("NONE"),
    .RAM_EXTENSION_B("NONE"),
    .RAM_MODE("TDP"),
    .RDADDR_COLLISION_HWCONFIG("PERFORMANCE"),
    .READ_WIDTH_A(36),
    .READ_WIDTH_B(0),
    .RSTREG_PRIORITY_A("RSTREG"),
    .RSTREG_PRIORITY_B("RSTREG"),
    .SIM_COLLISION_CHECK("ALL"),
    .SIM_DEVICE("7SERIES"),
    .SRVAL_A(36'h000000000),
    .SRVAL_B(36'h000000000),
    .WRITE_MODE_A("READ_FIRST"),
    .WRITE_MODE_B("WRITE_FIRST"),
    .WRITE_WIDTH_A(36),
    .WRITE_WIDTH_B(0)) 
    mem_reg_1
       (.ADDRARDADDR({1'b1,mem_reg_0_9,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ADDRBWRADDR({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CASCADEINA(1'b1),
        .CASCADEINB(1'b0),
        .CASCADEOUTA(NLW_mem_reg_1_CASCADEOUTA_UNCONNECTED),
        .CASCADEOUTB(NLW_mem_reg_1_CASCADEOUTB_UNCONNECTED),
        .CLKARDCLK(s_axi_aclk),
        .CLKBWRCLK(1'b0),
        .DBITERR(NLW_mem_reg_1_DBITERR_UNCONNECTED),
        .DIADI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,mem_reg_1_3[51:36]}),
        .DIBDI({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .DIPADIP({1'b0,1'b0,1'b0,1'b0}),
        .DIPBDIP({1'b1,1'b1,1'b1,1'b1}),
        .DOADO({NLW_mem_reg_1_DOADO_UNCONNECTED[31:28],mem_reg_1_n_8,mem_reg_1_n_9,mem_reg_1_n_10,mem_reg_1_n_11,mem_reg_1_n_12,mem_reg_1_n_13,mem_reg_1_n_14,mem_reg_1_n_15,mem_reg_1_n_16,mem_reg_1_n_17,mem_reg_1_n_18,mem_reg_1_n_19,c1_dout,dout[50:36]}),
        .DOBDO(NLW_mem_reg_1_DOBDO_UNCONNECTED[31:0]),
        .DOPADOP(NLW_mem_reg_1_DOPADOP_UNCONNECTED[3:0]),
        .DOPBDOP(NLW_mem_reg_1_DOPBDOP_UNCONNECTED[3:0]),
        .ECCPARITY(NLW_mem_reg_1_ECCPARITY_UNCONNECTED[7:0]),
        .ENARDEN(1'b1),
        .ENBWREN(1'b0),
        .INJECTDBITERR(NLW_mem_reg_1_INJECTDBITERR_UNCONNECTED),
        .INJECTSBITERR(NLW_mem_reg_1_INJECTSBITERR_UNCONNECTED),
        .RDADDRECC(NLW_mem_reg_1_RDADDRECC_UNCONNECTED[8:0]),
        .REGCEAREGCE(1'b0),
        .REGCEB(1'b0),
        .RSTRAMARSTRAM(1'b0),
        .RSTRAMB(1'b0),
        .RSTREGARSTREG(1'b0),
        .RSTREGB(1'b0),
        .SBITERR(NLW_mem_reg_1_SBITERR_UNCONNECTED),
        .WEA({WEA,WEA,WEA,WEA}),
        .WEBWE({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}));
endmodule

(* ORIG_REF_NAME = "ckks_poly_mem64" *) 
module design_1_ckks_dec_axi_ip_0_0_ckks_poly_mem64_5
   (D,
    dout,
    S,
    \c2s_acc_reg[51] ,
    \c2s_acc_reg[3] ,
    \c2s_acc_reg[7] ,
    \c2s_acc_reg[11] ,
    \c2s_acc_reg[15] ,
    \c2s_acc_reg[19] ,
    \c2s_acc_reg[23] ,
    \c2s_acc_reg[27] ,
    \c2s_acc_reg[31] ,
    \c2s_acc_reg[35] ,
    \c2s_acc_reg[39] ,
    \c2s_acc_reg[43] ,
    \c2s_acc_reg[47] ,
    \c2s_acc_reg[3]_0 ,
    \c2s_acc_reg[7]_0 ,
    \c2s_acc_reg[11]_0 ,
    \c2s_acc_reg[15]_0 ,
    \c2s_acc_reg[19]_0 ,
    \c2s_acc_reg[23]_0 ,
    \c2s_acc_reg[27]_0 ,
    \c2s_acc_reg[31]_0 ,
    \c2s_acc_reg[35]_0 ,
    \c2s_acc_reg[39]_0 ,
    \c2s_acc_reg[43]_0 ,
    \c2s_acc_reg[47]_0 ,
    O,
    \c2s_acc_reg[51]_0 ,
    sgn_d2,
    \c2s_acc_reg[48] ,
    state,
    \c2s_acc_reg[48]_0 ,
    \c2s_acc1_inferred__0/i__carry__11 ,
    \c2s_acc1_inferred__0/i__carry__11_0 ,
    Q,
    DI,
    s_axi_aclk,
    mem_reg_0_0,
    mem_reg_1_0,
    we);
  output [3:0]D;
  output [0:0]dout;
  output [3:0]S;
  output [3:0]\c2s_acc_reg[51] ;
  output [3:0]\c2s_acc_reg[3] ;
  output [3:0]\c2s_acc_reg[7] ;
  output [3:0]\c2s_acc_reg[11] ;
  output [3:0]\c2s_acc_reg[15] ;
  output [3:0]\c2s_acc_reg[19] ;
  output [3:0]\c2s_acc_reg[23] ;
  output [3:0]\c2s_acc_reg[27] ;
  output [3:0]\c2s_acc_reg[31] ;
  output [3:0]\c2s_acc_reg[35] ;
  output [3:0]\c2s_acc_reg[39] ;
  output [3:0]\c2s_acc_reg[43] ;
  output [3:0]\c2s_acc_reg[47] ;
  output [3:0]\c2s_acc_reg[3]_0 ;
  output [3:0]\c2s_acc_reg[7]_0 ;
  output [3:0]\c2s_acc_reg[11]_0 ;
  output [3:0]\c2s_acc_reg[15]_0 ;
  output [3:0]\c2s_acc_reg[19]_0 ;
  output [3:0]\c2s_acc_reg[23]_0 ;
  output [3:0]\c2s_acc_reg[27]_0 ;
  output [3:0]\c2s_acc_reg[31]_0 ;
  output [3:0]\c2s_acc_reg[35]_0 ;
  output [3:0]\c2s_acc_reg[39]_0 ;
  output [3:0]\c2s_acc_reg[43]_0 ;
  output [3:0]\c2s_acc_reg[47]_0 ;
  input [3:0]O;
  input [3:0]\c2s_acc_reg[51]_0 ;
  input sgn_d2;
  input \c2s_acc_reg[48] ;
  input [0:0]state;
  input \c2s_acc_reg[48]_0 ;
  input \c2s_acc1_inferred__0/i__carry__11 ;
  input \c2s_acc1_inferred__0/i__carry__11_0 ;
  input [51:0]Q;
  input [0:0]DI;
  input s_axi_aclk;
  input [9:0]mem_reg_0_0;
  input [51:0]mem_reg_1_0;
  input we;

  wire [3:0]D;
  wire [0:0]DI;
  wire [3:0]O;
  wire [51:0]Q;
  wire [3:0]S;
  wire [51:1]c2_dout;
  wire \c2s_acc1_inferred__0/i__carry__11 ;
  wire \c2s_acc1_inferred__0/i__carry__11_0 ;
  wire [51:1]c2s_acc3;
  wire [3:0]\c2s_acc_reg[11] ;
  wire [3:0]\c2s_acc_reg[11]_0 ;
  wire [3:0]\c2s_acc_reg[15] ;
  wire [3:0]\c2s_acc_reg[15]_0 ;
  wire [3:0]\c2s_acc_reg[19] ;
  wire [3:0]\c2s_acc_reg[19]_0 ;
  wire [3:0]\c2s_acc_reg[23] ;
  wire [3:0]\c2s_acc_reg[23]_0 ;
  wire [3:0]\c2s_acc_reg[27] ;
  wire [3:0]\c2s_acc_reg[27]_0 ;
  wire [3:0]\c2s_acc_reg[31] ;
  wire [3:0]\c2s_acc_reg[31]_0 ;
  wire [3:0]\c2s_acc_reg[35] ;
  wire [3:0]\c2s_acc_reg[35]_0 ;
  wire [3:0]\c2s_acc_reg[39] ;
  wire [3:0]\c2s_acc_reg[39]_0 ;
  wire [3:0]\c2s_acc_reg[3] ;
  wire [3:0]\c2s_acc_reg[3]_0 ;
  wire [3:0]\c2s_acc_reg[43] ;
  wire [3:0]\c2s_acc_reg[43]_0 ;
  wire [3:0]\c2s_acc_reg[47] ;
  wire [3:0]\c2s_acc_reg[47]_0 ;
  wire \c2s_acc_reg[48] ;
  wire \c2s_acc_reg[48]_0 ;
  wire [3:0]\c2s_acc_reg[51] ;
  wire [3:0]\c2s_acc_reg[51]_0 ;
  wire [3:0]\c2s_acc_reg[7] ;
  wire [3:0]\c2s_acc_reg[7]_0 ;
  wire [0:0]dout;
  wire i__carry__0_i_5__2_n_0;
  wire i__carry__0_i_5__2_n_1;
  wire i__carry__0_i_5__2_n_2;
  wire i__carry__0_i_5__2_n_3;
  wire i__carry__10_i_5__1_n_0;
  wire i__carry__10_i_5__1_n_1;
  wire i__carry__10_i_5__1_n_2;
  wire i__carry__10_i_5__1_n_3;
  wire i__carry__11_i_5__1_n_2;
  wire i__carry__11_i_5__1_n_3;
  wire i__carry__1_i_5__1_n_0;
  wire i__carry__1_i_5__1_n_1;
  wire i__carry__1_i_5__1_n_2;
  wire i__carry__1_i_5__1_n_3;
  wire i__carry__2_i_5__2_n_0;
  wire i__carry__2_i_5__2_n_1;
  wire i__carry__2_i_5__2_n_2;
  wire i__carry__2_i_5__2_n_3;
  wire i__carry__3_i_5__2_n_0;
  wire i__carry__3_i_5__2_n_1;
  wire i__carry__3_i_5__2_n_2;
  wire i__carry__3_i_5__2_n_3;
  wire i__carry__4_i_5__2_n_0;
  wire i__carry__4_i_5__2_n_1;
  wire i__carry__4_i_5__2_n_2;
  wire i__carry__4_i_5__2_n_3;
  wire i__carry__5_i_5__1_n_0;
  wire i__carry__5_i_5__1_n_1;
  wire i__carry__5_i_5__1_n_2;
  wire i__carry__5_i_5__1_n_3;
  wire i__carry__6_i_5__1_n_0;
  wire i__carry__6_i_5__1_n_1;
  wire i__carry__6_i_5__1_n_2;
  wire i__carry__6_i_5__1_n_3;
  wire i__carry__7_i_5__1_n_0;
  wire i__carry__7_i_5__1_n_1;
  wire i__carry__7_i_5__1_n_2;
  wire i__carry__7_i_5__1_n_3;
  wire i__carry__8_i_10_n_0;
  wire i__carry__8_i_5__1_n_0;
  wire i__carry__8_i_5__1_n_1;
  wire i__carry__8_i_5__1_n_2;
  wire i__carry__8_i_5__1_n_3;
  wire i__carry__9_i_5__1_n_0;
  wire i__carry__9_i_5__1_n_1;
  wire i__carry__9_i_5__1_n_2;
  wire i__carry__9_i_5__1_n_3;
  wire i__carry_i_5__4_n_0;
  wire i__carry_i_5__4_n_1;
  wire i__carry_i_5__4_n_2;
  wire i__carry_i_5__4_n_3;
  wire [9:0]mem_reg_0_0;
  wire [51:0]mem_reg_1_0;
  wire mem_reg_1_n_10;
  wire mem_reg_1_n_11;
  wire mem_reg_1_n_12;
  wire mem_reg_1_n_13;
  wire mem_reg_1_n_14;
  wire mem_reg_1_n_15;
  wire mem_reg_1_n_16;
  wire mem_reg_1_n_17;
  wire mem_reg_1_n_18;
  wire mem_reg_1_n_19;
  wire mem_reg_1_n_8;
  wire mem_reg_1_n_9;
  wire [51:0]p_0_in;
  wire s_axi_aclk;
  wire sgn_d2;
  wire [0:0]state;
  wire we;
  wire [3:2]NLW_i__carry__11_i_5__1_CO_UNCONNECTED;
  wire [3:3]NLW_i__carry__11_i_5__1_O_UNCONNECTED;
  wire NLW_mem_reg_0_CASCADEOUTA_UNCONNECTED;
  wire NLW_mem_reg_0_CASCADEOUTB_UNCONNECTED;
  wire NLW_mem_reg_0_DBITERR_UNCONNECTED;
  wire NLW_mem_reg_0_INJECTDBITERR_UNCONNECTED;
  wire NLW_mem_reg_0_INJECTSBITERR_UNCONNECTED;
  wire NLW_mem_reg_0_SBITERR_UNCONNECTED;
  wire [31:0]NLW_mem_reg_0_DOBDO_UNCONNECTED;
  wire [3:0]NLW_mem_reg_0_DOPBDOP_UNCONNECTED;
  wire [7:0]NLW_mem_reg_0_ECCPARITY_UNCONNECTED;
  wire [8:0]NLW_mem_reg_0_RDADDRECC_UNCONNECTED;
  wire NLW_mem_reg_1_CASCADEOUTA_UNCONNECTED;
  wire NLW_mem_reg_1_CASCADEOUTB_UNCONNECTED;
  wire NLW_mem_reg_1_DBITERR_UNCONNECTED;
  wire NLW_mem_reg_1_INJECTDBITERR_UNCONNECTED;
  wire NLW_mem_reg_1_INJECTSBITERR_UNCONNECTED;
  wire NLW_mem_reg_1_SBITERR_UNCONNECTED;
  wire [31:28]NLW_mem_reg_1_DOADO_UNCONNECTED;
  wire [31:0]NLW_mem_reg_1_DOBDO_UNCONNECTED;
  wire [3:0]NLW_mem_reg_1_DOPADOP_UNCONNECTED;
  wire [3:0]NLW_mem_reg_1_DOPBDOP_UNCONNECTED;
  wire [7:0]NLW_mem_reg_1_ECCPARITY_UNCONNECTED;
  wire [8:0]NLW_mem_reg_1_RDADDRECC_UNCONNECTED;

  LUT6 #(
    .INIT(64'hCAAC000000000000)) 
    \c2s_acc[48]_i_1 
       (.I0(O[0]),
        .I1(\c2s_acc_reg[51]_0 [0]),
        .I2(sgn_d2),
        .I3(\c2s_acc_reg[48] ),
        .I4(state),
        .I5(\c2s_acc_reg[48]_0 ),
        .O(D[0]));
  LUT6 #(
    .INIT(64'hCAAC000000000000)) 
    \c2s_acc[49]_i_1 
       (.I0(O[1]),
        .I1(\c2s_acc_reg[51]_0 [1]),
        .I2(sgn_d2),
        .I3(\c2s_acc_reg[48] ),
        .I4(state),
        .I5(\c2s_acc_reg[48]_0 ),
        .O(D[1]));
  LUT6 #(
    .INIT(64'hCAAC000000000000)) 
    \c2s_acc[50]_i_1 
       (.I0(O[2]),
        .I1(\c2s_acc_reg[51]_0 [2]),
        .I2(sgn_d2),
        .I3(\c2s_acc_reg[48] ),
        .I4(state),
        .I5(\c2s_acc_reg[48]_0 ),
        .O(D[2]));
  LUT6 #(
    .INIT(64'hC00080808080C000)) 
    \c2s_acc[51]_i_2 
       (.I0(O[3]),
        .I1(state),
        .I2(\c2s_acc_reg[48]_0 ),
        .I3(\c2s_acc_reg[51]_0 [3]),
        .I4(sgn_d2),
        .I5(\c2s_acc_reg[48] ),
        .O(D[3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_1__7
       (.I0(Q[7]),
        .I1(c2_dout[7]),
        .O(\c2s_acc_reg[7] [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_1__8
       (.I0(Q[7]),
        .I1(c2s_acc3[7]),
        .O(\c2s_acc_reg[7]_0 [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_2__4
       (.I0(Q[6]),
        .I1(c2_dout[6]),
        .O(\c2s_acc_reg[7] [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_2__5
       (.I0(Q[6]),
        .I1(c2s_acc3[6]),
        .O(\c2s_acc_reg[7]_0 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_3__5
       (.I0(Q[5]),
        .I1(c2_dout[5]),
        .O(\c2s_acc_reg[7] [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_3__6
       (.I0(Q[5]),
        .I1(c2s_acc3[5]),
        .O(\c2s_acc_reg[7]_0 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_4__4
       (.I0(Q[4]),
        .I1(c2_dout[4]),
        .O(\c2s_acc_reg[7] [0]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_4__5
       (.I0(Q[4]),
        .I1(c2s_acc3[4]),
        .O(\c2s_acc_reg[7]_0 [0]));
  CARRY4 i__carry__0_i_5__2
       (.CI(i__carry_i_5__4_n_0),
        .CO({i__carry__0_i_5__2_n_0,i__carry__0_i_5__2_n_1,i__carry__0_i_5__2_n_2,i__carry__0_i_5__2_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(c2s_acc3[8:5]),
        .S(p_0_in[8:5]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__0_i_6__2
       (.I0(c2_dout[8]),
        .O(p_0_in[8]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__0_i_7__2
       (.I0(c2_dout[7]),
        .O(p_0_in[7]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__0_i_8__2
       (.I0(c2_dout[6]),
        .O(p_0_in[6]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__0_i_9__1
       (.I0(c2_dout[5]),
        .O(p_0_in[5]));
  LUT4 #(
    .INIT(16'hA9AA)) 
    i__carry__10_i_1__3
       (.I0(Q[47]),
        .I1(\c2s_acc1_inferred__0/i__carry__11 ),
        .I2(\c2s_acc1_inferred__0/i__carry__11_0 ),
        .I3(c2_dout[47]),
        .O(\c2s_acc_reg[47] [3]));
  LUT4 #(
    .INIT(16'hA9AA)) 
    i__carry__10_i_1__4
       (.I0(Q[47]),
        .I1(\c2s_acc1_inferred__0/i__carry__11 ),
        .I2(\c2s_acc1_inferred__0/i__carry__11_0 ),
        .I3(c2s_acc3[47]),
        .O(\c2s_acc_reg[47]_0 [3]));
  LUT4 #(
    .INIT(16'hA9AA)) 
    i__carry__10_i_2__3
       (.I0(Q[46]),
        .I1(\c2s_acc1_inferred__0/i__carry__11 ),
        .I2(\c2s_acc1_inferred__0/i__carry__11_0 ),
        .I3(c2_dout[46]),
        .O(\c2s_acc_reg[47] [2]));
  LUT4 #(
    .INIT(16'hA9AA)) 
    i__carry__10_i_2__4
       (.I0(Q[46]),
        .I1(\c2s_acc1_inferred__0/i__carry__11 ),
        .I2(\c2s_acc1_inferred__0/i__carry__11_0 ),
        .I3(c2s_acc3[46]),
        .O(\c2s_acc_reg[47]_0 [2]));
  LUT4 #(
    .INIT(16'hA9AA)) 
    i__carry__10_i_3__3
       (.I0(Q[45]),
        .I1(\c2s_acc1_inferred__0/i__carry__11 ),
        .I2(\c2s_acc1_inferred__0/i__carry__11_0 ),
        .I3(c2_dout[45]),
        .O(\c2s_acc_reg[47] [1]));
  LUT4 #(
    .INIT(16'hA9AA)) 
    i__carry__10_i_3__4
       (.I0(Q[45]),
        .I1(\c2s_acc1_inferred__0/i__carry__11 ),
        .I2(\c2s_acc1_inferred__0/i__carry__11_0 ),
        .I3(c2s_acc3[45]),
        .O(\c2s_acc_reg[47]_0 [1]));
  LUT4 #(
    .INIT(16'hA9AA)) 
    i__carry__10_i_4__3
       (.I0(Q[44]),
        .I1(\c2s_acc1_inferred__0/i__carry__11 ),
        .I2(\c2s_acc1_inferred__0/i__carry__11_0 ),
        .I3(c2_dout[44]),
        .O(\c2s_acc_reg[47] [0]));
  LUT4 #(
    .INIT(16'hA9AA)) 
    i__carry__10_i_4__4
       (.I0(Q[44]),
        .I1(\c2s_acc1_inferred__0/i__carry__11 ),
        .I2(\c2s_acc1_inferred__0/i__carry__11_0 ),
        .I3(c2s_acc3[44]),
        .O(\c2s_acc_reg[47]_0 [0]));
  CARRY4 i__carry__10_i_5__1
       (.CI(i__carry__9_i_5__1_n_0),
        .CO({i__carry__10_i_5__1_n_0,i__carry__10_i_5__1_n_1,i__carry__10_i_5__1_n_2,i__carry__10_i_5__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(c2s_acc3[48:45]),
        .S(p_0_in[48:45]));
  LUT3 #(
    .INIT(8'hEF)) 
    i__carry__10_i_6
       (.I0(\c2s_acc1_inferred__0/i__carry__11 ),
        .I1(\c2s_acc1_inferred__0/i__carry__11_0 ),
        .I2(c2_dout[48]),
        .O(p_0_in[48]));
  LUT3 #(
    .INIT(8'hEF)) 
    i__carry__10_i_7
       (.I0(\c2s_acc1_inferred__0/i__carry__11 ),
        .I1(\c2s_acc1_inferred__0/i__carry__11_0 ),
        .I2(c2_dout[47]),
        .O(p_0_in[47]));
  LUT3 #(
    .INIT(8'hEF)) 
    i__carry__10_i_8
       (.I0(\c2s_acc1_inferred__0/i__carry__11 ),
        .I1(\c2s_acc1_inferred__0/i__carry__11_0 ),
        .I2(c2_dout[46]),
        .O(p_0_in[46]));
  LUT3 #(
    .INIT(8'hEF)) 
    i__carry__10_i_9
       (.I0(\c2s_acc1_inferred__0/i__carry__11 ),
        .I1(\c2s_acc1_inferred__0/i__carry__11_0 ),
        .I2(c2_dout[45]),
        .O(p_0_in[45]));
  LUT4 #(
    .INIT(16'hA9AA)) 
    i__carry__11_i_1__3
       (.I0(Q[51]),
        .I1(\c2s_acc1_inferred__0/i__carry__11 ),
        .I2(\c2s_acc1_inferred__0/i__carry__11_0 ),
        .I3(c2s_acc3[51]),
        .O(S[3]));
  LUT4 #(
    .INIT(16'hA9AA)) 
    i__carry__11_i_1__4
       (.I0(Q[51]),
        .I1(\c2s_acc1_inferred__0/i__carry__11 ),
        .I2(\c2s_acc1_inferred__0/i__carry__11_0 ),
        .I3(c2_dout[51]),
        .O(\c2s_acc_reg[51] [3]));
  LUT4 #(
    .INIT(16'hA9AA)) 
    i__carry__11_i_2__3
       (.I0(Q[50]),
        .I1(\c2s_acc1_inferred__0/i__carry__11 ),
        .I2(\c2s_acc1_inferred__0/i__carry__11_0 ),
        .I3(c2_dout[50]),
        .O(\c2s_acc_reg[51] [2]));
  LUT4 #(
    .INIT(16'hA9AA)) 
    i__carry__11_i_2__4
       (.I0(Q[50]),
        .I1(\c2s_acc1_inferred__0/i__carry__11 ),
        .I2(\c2s_acc1_inferred__0/i__carry__11_0 ),
        .I3(c2s_acc3[50]),
        .O(S[2]));
  LUT4 #(
    .INIT(16'hA9AA)) 
    i__carry__11_i_3__3
       (.I0(Q[49]),
        .I1(\c2s_acc1_inferred__0/i__carry__11 ),
        .I2(\c2s_acc1_inferred__0/i__carry__11_0 ),
        .I3(c2_dout[49]),
        .O(\c2s_acc_reg[51] [1]));
  LUT4 #(
    .INIT(16'hA9AA)) 
    i__carry__11_i_3__4
       (.I0(Q[49]),
        .I1(\c2s_acc1_inferred__0/i__carry__11 ),
        .I2(\c2s_acc1_inferred__0/i__carry__11_0 ),
        .I3(c2s_acc3[49]),
        .O(S[1]));
  LUT4 #(
    .INIT(16'hA9AA)) 
    i__carry__11_i_4__3
       (.I0(Q[48]),
        .I1(\c2s_acc1_inferred__0/i__carry__11 ),
        .I2(\c2s_acc1_inferred__0/i__carry__11_0 ),
        .I3(c2_dout[48]),
        .O(\c2s_acc_reg[51] [0]));
  LUT4 #(
    .INIT(16'hA9AA)) 
    i__carry__11_i_4__4
       (.I0(Q[48]),
        .I1(\c2s_acc1_inferred__0/i__carry__11 ),
        .I2(\c2s_acc1_inferred__0/i__carry__11_0 ),
        .I3(c2s_acc3[48]),
        .O(S[0]));
  CARRY4 i__carry__11_i_5__1
       (.CI(i__carry__10_i_5__1_n_0),
        .CO({NLW_i__carry__11_i_5__1_CO_UNCONNECTED[3:2],i__carry__11_i_5__1_n_2,i__carry__11_i_5__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({NLW_i__carry__11_i_5__1_O_UNCONNECTED[3],c2s_acc3[51:49]}),
        .S({1'b0,p_0_in[51:49]}));
  LUT3 #(
    .INIT(8'hEF)) 
    i__carry__11_i_6
       (.I0(\c2s_acc1_inferred__0/i__carry__11 ),
        .I1(\c2s_acc1_inferred__0/i__carry__11_0 ),
        .I2(c2_dout[51]),
        .O(p_0_in[51]));
  LUT3 #(
    .INIT(8'hEF)) 
    i__carry__11_i_7
       (.I0(\c2s_acc1_inferred__0/i__carry__11 ),
        .I1(\c2s_acc1_inferred__0/i__carry__11_0 ),
        .I2(c2_dout[50]),
        .O(p_0_in[50]));
  LUT3 #(
    .INIT(8'hEF)) 
    i__carry__11_i_8
       (.I0(\c2s_acc1_inferred__0/i__carry__11 ),
        .I1(\c2s_acc1_inferred__0/i__carry__11_0 ),
        .I2(c2_dout[49]),
        .O(p_0_in[49]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_1__5
       (.I0(Q[11]),
        .I1(c2_dout[11]),
        .O(\c2s_acc_reg[11] [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_1__6
       (.I0(Q[11]),
        .I1(c2s_acc3[11]),
        .O(\c2s_acc_reg[11]_0 [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_2__4
       (.I0(Q[10]),
        .I1(c2_dout[10]),
        .O(\c2s_acc_reg[11] [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_2__5
       (.I0(Q[10]),
        .I1(c2s_acc3[10]),
        .O(\c2s_acc_reg[11]_0 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_3__4
       (.I0(Q[9]),
        .I1(c2_dout[9]),
        .O(\c2s_acc_reg[11] [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_3__5
       (.I0(Q[9]),
        .I1(c2s_acc3[9]),
        .O(\c2s_acc_reg[11]_0 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_4__4
       (.I0(Q[8]),
        .I1(c2_dout[8]),
        .O(\c2s_acc_reg[11] [0]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_4__5
       (.I0(Q[8]),
        .I1(c2s_acc3[8]),
        .O(\c2s_acc_reg[11]_0 [0]));
  CARRY4 i__carry__1_i_5__1
       (.CI(i__carry__0_i_5__2_n_0),
        .CO({i__carry__1_i_5__1_n_0,i__carry__1_i_5__1_n_1,i__carry__1_i_5__1_n_2,i__carry__1_i_5__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(c2s_acc3[12:9]),
        .S(p_0_in[12:9]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__1_i_6__2
       (.I0(c2_dout[12]),
        .O(p_0_in[12]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__1_i_7__2
       (.I0(c2_dout[11]),
        .O(p_0_in[11]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__1_i_8__2
       (.I0(c2_dout[10]),
        .O(p_0_in[10]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__1_i_9__1
       (.I0(c2_dout[9]),
        .O(p_0_in[9]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_1__4
       (.I0(Q[15]),
        .I1(c2_dout[15]),
        .O(\c2s_acc_reg[15] [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_1__5
       (.I0(Q[15]),
        .I1(c2s_acc3[15]),
        .O(\c2s_acc_reg[15]_0 [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_2__4
       (.I0(Q[14]),
        .I1(c2_dout[14]),
        .O(\c2s_acc_reg[15] [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_2__5
       (.I0(Q[14]),
        .I1(c2s_acc3[14]),
        .O(\c2s_acc_reg[15]_0 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_3__4
       (.I0(Q[13]),
        .I1(c2_dout[13]),
        .O(\c2s_acc_reg[15] [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_3__5
       (.I0(Q[13]),
        .I1(c2s_acc3[13]),
        .O(\c2s_acc_reg[15]_0 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_4__4
       (.I0(Q[12]),
        .I1(c2_dout[12]),
        .O(\c2s_acc_reg[15] [0]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_4__5
       (.I0(Q[12]),
        .I1(c2s_acc3[12]),
        .O(\c2s_acc_reg[15]_0 [0]));
  CARRY4 i__carry__2_i_5__2
       (.CI(i__carry__1_i_5__1_n_0),
        .CO({i__carry__2_i_5__2_n_0,i__carry__2_i_5__2_n_1,i__carry__2_i_5__2_n_2,i__carry__2_i_5__2_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(c2s_acc3[16:13]),
        .S(p_0_in[16:13]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__2_i_6__2
       (.I0(c2_dout[16]),
        .O(p_0_in[16]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__2_i_7__2
       (.I0(c2_dout[15]),
        .O(p_0_in[15]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__2_i_8__2
       (.I0(c2_dout[14]),
        .O(p_0_in[14]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__2_i_9__1
       (.I0(c2_dout[13]),
        .O(p_0_in[13]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_1__4
       (.I0(Q[19]),
        .I1(c2_dout[19]),
        .O(\c2s_acc_reg[19] [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_1__5
       (.I0(Q[19]),
        .I1(c2s_acc3[19]),
        .O(\c2s_acc_reg[19]_0 [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_2__4
       (.I0(Q[18]),
        .I1(c2_dout[18]),
        .O(\c2s_acc_reg[19] [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_2__5
       (.I0(Q[18]),
        .I1(c2s_acc3[18]),
        .O(\c2s_acc_reg[19]_0 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_3__4
       (.I0(Q[17]),
        .I1(c2_dout[17]),
        .O(\c2s_acc_reg[19] [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_3__5
       (.I0(Q[17]),
        .I1(c2s_acc3[17]),
        .O(\c2s_acc_reg[19]_0 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_4__4
       (.I0(Q[16]),
        .I1(c2_dout[16]),
        .O(\c2s_acc_reg[19] [0]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_4__5
       (.I0(Q[16]),
        .I1(c2s_acc3[16]),
        .O(\c2s_acc_reg[19]_0 [0]));
  CARRY4 i__carry__3_i_5__2
       (.CI(i__carry__2_i_5__2_n_0),
        .CO({i__carry__3_i_5__2_n_0,i__carry__3_i_5__2_n_1,i__carry__3_i_5__2_n_2,i__carry__3_i_5__2_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(c2s_acc3[20:17]),
        .S(p_0_in[20:17]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__3_i_6__2
       (.I0(c2_dout[20]),
        .O(p_0_in[20]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__3_i_7__2
       (.I0(c2_dout[19]),
        .O(p_0_in[19]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__3_i_8__2
       (.I0(c2_dout[18]),
        .O(p_0_in[18]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__3_i_9__1
       (.I0(c2_dout[17]),
        .O(p_0_in[17]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_1__4
       (.I0(Q[23]),
        .I1(c2_dout[23]),
        .O(\c2s_acc_reg[23] [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_1__5
       (.I0(Q[23]),
        .I1(c2s_acc3[23]),
        .O(\c2s_acc_reg[23]_0 [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_2__4
       (.I0(Q[22]),
        .I1(c2_dout[22]),
        .O(\c2s_acc_reg[23] [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_2__5
       (.I0(Q[22]),
        .I1(c2s_acc3[22]),
        .O(\c2s_acc_reg[23]_0 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_3__4
       (.I0(Q[21]),
        .I1(c2_dout[21]),
        .O(\c2s_acc_reg[23] [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_3__5
       (.I0(Q[21]),
        .I1(c2s_acc3[21]),
        .O(\c2s_acc_reg[23]_0 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_4__4
       (.I0(Q[20]),
        .I1(c2_dout[20]),
        .O(\c2s_acc_reg[23] [0]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_4__5
       (.I0(Q[20]),
        .I1(c2s_acc3[20]),
        .O(\c2s_acc_reg[23]_0 [0]));
  CARRY4 i__carry__4_i_5__2
       (.CI(i__carry__3_i_5__2_n_0),
        .CO({i__carry__4_i_5__2_n_0,i__carry__4_i_5__2_n_1,i__carry__4_i_5__2_n_2,i__carry__4_i_5__2_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(c2s_acc3[24:21]),
        .S(p_0_in[24:21]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__4_i_6__1
       (.I0(c2_dout[24]),
        .O(p_0_in[24]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__4_i_7__1
       (.I0(c2_dout[23]),
        .O(p_0_in[23]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__4_i_8__1
       (.I0(c2_dout[22]),
        .O(p_0_in[22]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__4_i_9__1
       (.I0(c2_dout[21]),
        .O(p_0_in[21]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__5_i_1__4
       (.I0(Q[27]),
        .I1(c2_dout[27]),
        .O(\c2s_acc_reg[27] [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__5_i_1__5
       (.I0(Q[27]),
        .I1(c2s_acc3[27]),
        .O(\c2s_acc_reg[27]_0 [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__5_i_2__3
       (.I0(Q[26]),
        .I1(c2_dout[26]),
        .O(\c2s_acc_reg[27] [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__5_i_2__4
       (.I0(Q[26]),
        .I1(c2s_acc3[26]),
        .O(\c2s_acc_reg[27]_0 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__5_i_3__3
       (.I0(Q[25]),
        .I1(c2_dout[25]),
        .O(\c2s_acc_reg[27] [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__5_i_3__4
       (.I0(Q[25]),
        .I1(c2s_acc3[25]),
        .O(\c2s_acc_reg[27]_0 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__5_i_4__3
       (.I0(Q[24]),
        .I1(c2_dout[24]),
        .O(\c2s_acc_reg[27] [0]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__5_i_4__4
       (.I0(Q[24]),
        .I1(c2s_acc3[24]),
        .O(\c2s_acc_reg[27]_0 [0]));
  CARRY4 i__carry__5_i_5__1
       (.CI(i__carry__4_i_5__2_n_0),
        .CO({i__carry__5_i_5__1_n_0,i__carry__5_i_5__1_n_1,i__carry__5_i_5__1_n_2,i__carry__5_i_5__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(c2s_acc3[28:25]),
        .S(p_0_in[28:25]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__5_i_6__1
       (.I0(c2_dout[28]),
        .O(p_0_in[28]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__5_i_7__1
       (.I0(c2_dout[27]),
        .O(p_0_in[27]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__5_i_8__1
       (.I0(c2_dout[26]),
        .O(p_0_in[26]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__5_i_9__1
       (.I0(c2_dout[25]),
        .O(p_0_in[25]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__6_i_1__3
       (.I0(Q[31]),
        .I1(c2_dout[31]),
        .O(\c2s_acc_reg[31] [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__6_i_1__4
       (.I0(Q[31]),
        .I1(c2s_acc3[31]),
        .O(\c2s_acc_reg[31]_0 [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__6_i_2__3
       (.I0(Q[30]),
        .I1(c2_dout[30]),
        .O(\c2s_acc_reg[31] [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__6_i_2__4
       (.I0(Q[30]),
        .I1(c2s_acc3[30]),
        .O(\c2s_acc_reg[31]_0 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__6_i_3__3
       (.I0(Q[29]),
        .I1(c2_dout[29]),
        .O(\c2s_acc_reg[31] [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__6_i_3__4
       (.I0(Q[29]),
        .I1(c2s_acc3[29]),
        .O(\c2s_acc_reg[31]_0 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__6_i_4__3
       (.I0(Q[28]),
        .I1(c2_dout[28]),
        .O(\c2s_acc_reg[31] [0]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__6_i_4__4
       (.I0(Q[28]),
        .I1(c2s_acc3[28]),
        .O(\c2s_acc_reg[31]_0 [0]));
  CARRY4 i__carry__6_i_5__1
       (.CI(i__carry__5_i_5__1_n_0),
        .CO({i__carry__6_i_5__1_n_0,i__carry__6_i_5__1_n_1,i__carry__6_i_5__1_n_2,i__carry__6_i_5__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(c2s_acc3[32:29]),
        .S(p_0_in[32:29]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__6_i_6__1
       (.I0(c2_dout[32]),
        .O(p_0_in[32]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__6_i_7__1
       (.I0(c2_dout[31]),
        .O(p_0_in[31]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__6_i_8__1
       (.I0(c2_dout[30]),
        .O(p_0_in[30]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__6_i_9__1
       (.I0(c2_dout[29]),
        .O(p_0_in[29]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__7_i_1__3
       (.I0(Q[35]),
        .I1(c2_dout[35]),
        .O(\c2s_acc_reg[35] [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__7_i_1__4
       (.I0(Q[35]),
        .I1(c2s_acc3[35]),
        .O(\c2s_acc_reg[35]_0 [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__7_i_2__3
       (.I0(Q[34]),
        .I1(c2_dout[34]),
        .O(\c2s_acc_reg[35] [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__7_i_2__4
       (.I0(Q[34]),
        .I1(c2s_acc3[34]),
        .O(\c2s_acc_reg[35]_0 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__7_i_3__3
       (.I0(Q[33]),
        .I1(c2_dout[33]),
        .O(\c2s_acc_reg[35] [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__7_i_3__4
       (.I0(Q[33]),
        .I1(c2s_acc3[33]),
        .O(\c2s_acc_reg[35]_0 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__7_i_4__3
       (.I0(Q[32]),
        .I1(c2_dout[32]),
        .O(\c2s_acc_reg[35] [0]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__7_i_4__4
       (.I0(Q[32]),
        .I1(c2s_acc3[32]),
        .O(\c2s_acc_reg[35]_0 [0]));
  CARRY4 i__carry__7_i_5__1
       (.CI(i__carry__6_i_5__1_n_0),
        .CO({i__carry__7_i_5__1_n_0,i__carry__7_i_5__1_n_1,i__carry__7_i_5__1_n_2,i__carry__7_i_5__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(c2s_acc3[36:33]),
        .S(p_0_in[36:33]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__7_i_6__1
       (.I0(c2_dout[36]),
        .O(p_0_in[36]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__7_i_7__1
       (.I0(c2_dout[35]),
        .O(p_0_in[35]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__7_i_8__1
       (.I0(c2_dout[34]),
        .O(p_0_in[34]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__7_i_9__1
       (.I0(c2_dout[33]),
        .O(p_0_in[33]));
  LUT3 #(
    .INIT(8'h01)) 
    i__carry__8_i_10
       (.I0(\c2s_acc1_inferred__0/i__carry__11 ),
        .I1(\c2s_acc1_inferred__0/i__carry__11_0 ),
        .I2(c2_dout[37]),
        .O(i__carry__8_i_10_n_0));
  LUT4 #(
    .INIT(16'hA9AA)) 
    i__carry__8_i_1__3
       (.I0(Q[39]),
        .I1(\c2s_acc1_inferred__0/i__carry__11 ),
        .I2(\c2s_acc1_inferred__0/i__carry__11_0 ),
        .I3(c2_dout[39]),
        .O(\c2s_acc_reg[39] [3]));
  LUT4 #(
    .INIT(16'hA9AA)) 
    i__carry__8_i_1__4
       (.I0(Q[39]),
        .I1(\c2s_acc1_inferred__0/i__carry__11 ),
        .I2(\c2s_acc1_inferred__0/i__carry__11_0 ),
        .I3(c2s_acc3[39]),
        .O(\c2s_acc_reg[39]_0 [3]));
  LUT4 #(
    .INIT(16'hA9AA)) 
    i__carry__8_i_2__3
       (.I0(Q[38]),
        .I1(\c2s_acc1_inferred__0/i__carry__11 ),
        .I2(\c2s_acc1_inferred__0/i__carry__11_0 ),
        .I3(c2_dout[38]),
        .O(\c2s_acc_reg[39] [2]));
  LUT4 #(
    .INIT(16'hA9AA)) 
    i__carry__8_i_2__4
       (.I0(Q[38]),
        .I1(\c2s_acc1_inferred__0/i__carry__11 ),
        .I2(\c2s_acc1_inferred__0/i__carry__11_0 ),
        .I3(c2s_acc3[38]),
        .O(\c2s_acc_reg[39]_0 [2]));
  LUT4 #(
    .INIT(16'hA9AA)) 
    i__carry__8_i_3__3
       (.I0(Q[37]),
        .I1(\c2s_acc1_inferred__0/i__carry__11 ),
        .I2(\c2s_acc1_inferred__0/i__carry__11_0 ),
        .I3(c2_dout[37]),
        .O(\c2s_acc_reg[39] [1]));
  LUT4 #(
    .INIT(16'hA9AA)) 
    i__carry__8_i_3__4
       (.I0(Q[37]),
        .I1(\c2s_acc1_inferred__0/i__carry__11 ),
        .I2(\c2s_acc1_inferred__0/i__carry__11_0 ),
        .I3(c2s_acc3[37]),
        .O(\c2s_acc_reg[39]_0 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__8_i_4__3
       (.I0(Q[36]),
        .I1(c2_dout[36]),
        .O(\c2s_acc_reg[39] [0]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__8_i_4__4
       (.I0(Q[36]),
        .I1(c2s_acc3[36]),
        .O(\c2s_acc_reg[39]_0 [0]));
  CARRY4 i__carry__8_i_5__1
       (.CI(i__carry__7_i_5__1_n_0),
        .CO({i__carry__8_i_5__1_n_0,i__carry__8_i_5__1_n_1,i__carry__8_i_5__1_n_2,i__carry__8_i_5__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,DI}),
        .O(c2s_acc3[40:37]),
        .S({p_0_in[40:38],i__carry__8_i_10_n_0}));
  LUT3 #(
    .INIT(8'hEF)) 
    i__carry__8_i_7
       (.I0(\c2s_acc1_inferred__0/i__carry__11 ),
        .I1(\c2s_acc1_inferred__0/i__carry__11_0 ),
        .I2(c2_dout[40]),
        .O(p_0_in[40]));
  LUT3 #(
    .INIT(8'hEF)) 
    i__carry__8_i_8
       (.I0(\c2s_acc1_inferred__0/i__carry__11 ),
        .I1(\c2s_acc1_inferred__0/i__carry__11_0 ),
        .I2(c2_dout[39]),
        .O(p_0_in[39]));
  LUT3 #(
    .INIT(8'hEF)) 
    i__carry__8_i_9
       (.I0(\c2s_acc1_inferred__0/i__carry__11 ),
        .I1(\c2s_acc1_inferred__0/i__carry__11_0 ),
        .I2(c2_dout[38]),
        .O(p_0_in[38]));
  LUT4 #(
    .INIT(16'hA9AA)) 
    i__carry__9_i_1__3
       (.I0(Q[43]),
        .I1(\c2s_acc1_inferred__0/i__carry__11 ),
        .I2(\c2s_acc1_inferred__0/i__carry__11_0 ),
        .I3(c2_dout[43]),
        .O(\c2s_acc_reg[43] [3]));
  LUT4 #(
    .INIT(16'hA9AA)) 
    i__carry__9_i_1__4
       (.I0(Q[43]),
        .I1(\c2s_acc1_inferred__0/i__carry__11 ),
        .I2(\c2s_acc1_inferred__0/i__carry__11_0 ),
        .I3(c2s_acc3[43]),
        .O(\c2s_acc_reg[43]_0 [3]));
  LUT4 #(
    .INIT(16'hA9AA)) 
    i__carry__9_i_2__3
       (.I0(Q[42]),
        .I1(\c2s_acc1_inferred__0/i__carry__11 ),
        .I2(\c2s_acc1_inferred__0/i__carry__11_0 ),
        .I3(c2_dout[42]),
        .O(\c2s_acc_reg[43] [2]));
  LUT4 #(
    .INIT(16'hA9AA)) 
    i__carry__9_i_2__4
       (.I0(Q[42]),
        .I1(\c2s_acc1_inferred__0/i__carry__11 ),
        .I2(\c2s_acc1_inferred__0/i__carry__11_0 ),
        .I3(c2s_acc3[42]),
        .O(\c2s_acc_reg[43]_0 [2]));
  LUT4 #(
    .INIT(16'hA9AA)) 
    i__carry__9_i_3__3
       (.I0(Q[41]),
        .I1(\c2s_acc1_inferred__0/i__carry__11 ),
        .I2(\c2s_acc1_inferred__0/i__carry__11_0 ),
        .I3(c2_dout[41]),
        .O(\c2s_acc_reg[43] [1]));
  LUT4 #(
    .INIT(16'hA9AA)) 
    i__carry__9_i_3__4
       (.I0(Q[41]),
        .I1(\c2s_acc1_inferred__0/i__carry__11 ),
        .I2(\c2s_acc1_inferred__0/i__carry__11_0 ),
        .I3(c2s_acc3[41]),
        .O(\c2s_acc_reg[43]_0 [1]));
  LUT4 #(
    .INIT(16'hA9AA)) 
    i__carry__9_i_4__3
       (.I0(Q[40]),
        .I1(\c2s_acc1_inferred__0/i__carry__11 ),
        .I2(\c2s_acc1_inferred__0/i__carry__11_0 ),
        .I3(c2_dout[40]),
        .O(\c2s_acc_reg[43] [0]));
  LUT4 #(
    .INIT(16'hA9AA)) 
    i__carry__9_i_4__4
       (.I0(Q[40]),
        .I1(\c2s_acc1_inferred__0/i__carry__11 ),
        .I2(\c2s_acc1_inferred__0/i__carry__11_0 ),
        .I3(c2s_acc3[40]),
        .O(\c2s_acc_reg[43]_0 [0]));
  CARRY4 i__carry__9_i_5__1
       (.CI(i__carry__8_i_5__1_n_0),
        .CO({i__carry__9_i_5__1_n_0,i__carry__9_i_5__1_n_1,i__carry__9_i_5__1_n_2,i__carry__9_i_5__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(c2s_acc3[44:41]),
        .S(p_0_in[44:41]));
  LUT3 #(
    .INIT(8'hEF)) 
    i__carry__9_i_6
       (.I0(\c2s_acc1_inferred__0/i__carry__11 ),
        .I1(\c2s_acc1_inferred__0/i__carry__11_0 ),
        .I2(c2_dout[44]),
        .O(p_0_in[44]));
  LUT3 #(
    .INIT(8'hEF)) 
    i__carry__9_i_7
       (.I0(\c2s_acc1_inferred__0/i__carry__11 ),
        .I1(\c2s_acc1_inferred__0/i__carry__11_0 ),
        .I2(c2_dout[43]),
        .O(p_0_in[43]));
  LUT3 #(
    .INIT(8'hEF)) 
    i__carry__9_i_8
       (.I0(\c2s_acc1_inferred__0/i__carry__11 ),
        .I1(\c2s_acc1_inferred__0/i__carry__11_0 ),
        .I2(c2_dout[42]),
        .O(p_0_in[42]));
  LUT3 #(
    .INIT(8'hEF)) 
    i__carry__9_i_9
       (.I0(\c2s_acc1_inferred__0/i__carry__11 ),
        .I1(\c2s_acc1_inferred__0/i__carry__11_0 ),
        .I2(c2_dout[41]),
        .O(p_0_in[41]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry_i_10__1
       (.I0(c2_dout[1]),
        .O(p_0_in[1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_1__7
       (.I0(Q[3]),
        .I1(c2_dout[3]),
        .O(\c2s_acc_reg[3] [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_1__8
       (.I0(Q[3]),
        .I1(c2s_acc3[3]),
        .O(\c2s_acc_reg[3]_0 [3]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_2__6
       (.I0(Q[2]),
        .I1(c2_dout[2]),
        .O(\c2s_acc_reg[3] [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_2__7
       (.I0(Q[2]),
        .I1(c2s_acc3[2]),
        .O(\c2s_acc_reg[3]_0 [2]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_3__6
       (.I0(Q[1]),
        .I1(c2_dout[1]),
        .O(\c2s_acc_reg[3] [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_3__7
       (.I0(Q[1]),
        .I1(c2s_acc3[1]),
        .O(\c2s_acc_reg[3]_0 [1]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_4__3
       (.I0(Q[0]),
        .I1(dout),
        .O(\c2s_acc_reg[3]_0 [0]));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_4__8
       (.I0(Q[0]),
        .I1(dout),
        .O(\c2s_acc_reg[3] [0]));
  CARRY4 i__carry_i_5__4
       (.CI(1'b0),
        .CO({i__carry_i_5__4_n_0,i__carry_i_5__4_n_1,i__carry_i_5__4_n_2,i__carry_i_5__4_n_3}),
        .CYINIT(p_0_in[0]),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(c2s_acc3[4:1]),
        .S(p_0_in[4:1]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry_i_6__4
       (.I0(dout),
        .O(p_0_in[0]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry_i_7__4
       (.I0(c2_dout[4]),
        .O(p_0_in[4]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry_i_8__2
       (.I0(c2_dout[3]),
        .O(p_0_in[3]));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry_i_9__1
       (.I0(c2_dout[2]),
        .O(p_0_in[2]));
  (* \MEM.PORTA.DATA_BIT_LAYOUT  = "p4_d32" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-6 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "65536" *) 
  (* RTL_RAM_NAME = "ckks_dec_axi_wrapper/u_dec_core/u_decryptor/u_c2_buf/mem_reg" *) 
  (* RTL_RAM_STYLE = "block" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "35" *) 
  RAMB36E1 #(
    .DOA_REG(0),
    .DOB_REG(0),
    .EN_ECC_READ("FALSE"),
    .EN_ECC_WRITE("FALSE"),
    .INITP_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_10(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_11(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_12(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_13(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_14(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_15(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_16(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_17(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_18(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_19(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_20(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_21(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_22(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_23(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_24(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_25(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_26(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_27(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_28(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_29(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_30(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_31(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_32(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_33(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_34(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_35(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_36(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_37(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_38(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_39(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_40(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_41(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_42(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_43(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_44(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_45(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_46(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_47(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_48(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_49(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_50(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_51(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_52(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_53(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_54(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_55(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_56(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_57(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_58(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_59(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_60(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_61(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_62(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_63(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_64(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_65(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_66(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_67(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_68(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_69(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_70(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_71(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_72(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_73(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_74(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_75(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_76(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_77(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_78(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_79(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_A(36'h000000000),
    .INIT_B(36'h000000000),
    .RAM_EXTENSION_A("NONE"),
    .RAM_EXTENSION_B("NONE"),
    .RAM_MODE("TDP"),
    .RDADDR_COLLISION_HWCONFIG("PERFORMANCE"),
    .READ_WIDTH_A(36),
    .READ_WIDTH_B(0),
    .RSTREG_PRIORITY_A("RSTREG"),
    .RSTREG_PRIORITY_B("RSTREG"),
    .SIM_COLLISION_CHECK("ALL"),
    .SIM_DEVICE("7SERIES"),
    .SRVAL_A(36'h000000000),
    .SRVAL_B(36'h000000000),
    .WRITE_MODE_A("READ_FIRST"),
    .WRITE_MODE_B("WRITE_FIRST"),
    .WRITE_WIDTH_A(36),
    .WRITE_WIDTH_B(0)) 
    mem_reg_0
       (.ADDRARDADDR({1'b1,mem_reg_0_0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ADDRBWRADDR({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CASCADEINA(1'b1),
        .CASCADEINB(1'b0),
        .CASCADEOUTA(NLW_mem_reg_0_CASCADEOUTA_UNCONNECTED),
        .CASCADEOUTB(NLW_mem_reg_0_CASCADEOUTB_UNCONNECTED),
        .CLKARDCLK(s_axi_aclk),
        .CLKBWRCLK(1'b0),
        .DBITERR(NLW_mem_reg_0_DBITERR_UNCONNECTED),
        .DIADI(mem_reg_1_0[31:0]),
        .DIBDI({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .DIPADIP(mem_reg_1_0[35:32]),
        .DIPBDIP({1'b1,1'b1,1'b1,1'b1}),
        .DOADO({c2_dout[31:1],dout}),
        .DOBDO(NLW_mem_reg_0_DOBDO_UNCONNECTED[31:0]),
        .DOPADOP(c2_dout[35:32]),
        .DOPBDOP(NLW_mem_reg_0_DOPBDOP_UNCONNECTED[3:0]),
        .ECCPARITY(NLW_mem_reg_0_ECCPARITY_UNCONNECTED[7:0]),
        .ENARDEN(1'b1),
        .ENBWREN(1'b0),
        .INJECTDBITERR(NLW_mem_reg_0_INJECTDBITERR_UNCONNECTED),
        .INJECTSBITERR(NLW_mem_reg_0_INJECTSBITERR_UNCONNECTED),
        .RDADDRECC(NLW_mem_reg_0_RDADDRECC_UNCONNECTED[8:0]),
        .REGCEAREGCE(1'b0),
        .REGCEB(1'b0),
        .RSTRAMARSTRAM(1'b0),
        .RSTRAMB(1'b0),
        .RSTREGARSTREG(1'b0),
        .RSTREGB(1'b0),
        .SBITERR(NLW_mem_reg_0_SBITERR_UNCONNECTED),
        .WEA({we,we,we,we}),
        .WEBWE({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}));
  (* \MEM.PORTA.DATA_BIT_LAYOUT  = "p0_d28" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-6 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "65536" *) 
  (* RTL_RAM_NAME = "ckks_dec_axi_wrapper/u_dec_core/u_decryptor/u_c2_buf/mem_reg" *) 
  (* RTL_RAM_STYLE = "block" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "1023" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "36" *) 
  (* ram_slice_end = "63" *) 
  RAMB36E1 #(
    .DOA_REG(0),
    .DOB_REG(0),
    .EN_ECC_READ("FALSE"),
    .EN_ECC_WRITE("FALSE"),
    .INITP_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_10(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_11(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_12(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_13(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_14(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_15(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_16(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_17(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_18(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_19(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_20(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_21(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_22(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_23(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_24(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_25(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_26(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_27(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_28(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_29(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_30(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_31(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_32(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_33(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_34(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_35(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_36(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_37(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_38(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_39(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_40(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_41(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_42(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_43(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_44(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_45(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_46(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_47(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_48(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_49(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_4F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_50(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_51(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_52(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_53(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_54(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_55(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_56(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_57(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_58(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_59(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_5F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_60(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_61(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_62(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_63(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_64(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_65(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_66(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_67(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_68(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_69(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_6F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_70(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_71(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_72(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_73(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_74(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_75(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_76(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_77(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_78(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_79(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_7F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_A(36'h000000000),
    .INIT_B(36'h000000000),
    .RAM_EXTENSION_A("NONE"),
    .RAM_EXTENSION_B("NONE"),
    .RAM_MODE("TDP"),
    .RDADDR_COLLISION_HWCONFIG("PERFORMANCE"),
    .READ_WIDTH_A(36),
    .READ_WIDTH_B(0),
    .RSTREG_PRIORITY_A("RSTREG"),
    .RSTREG_PRIORITY_B("RSTREG"),
    .SIM_COLLISION_CHECK("ALL"),
    .SIM_DEVICE("7SERIES"),
    .SRVAL_A(36'h000000000),
    .SRVAL_B(36'h000000000),
    .WRITE_MODE_A("READ_FIRST"),
    .WRITE_MODE_B("WRITE_FIRST"),
    .WRITE_WIDTH_A(36),
    .WRITE_WIDTH_B(0)) 
    mem_reg_1
       (.ADDRARDADDR({1'b1,mem_reg_0_0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ADDRBWRADDR({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CASCADEINA(1'b1),
        .CASCADEINB(1'b0),
        .CASCADEOUTA(NLW_mem_reg_1_CASCADEOUTA_UNCONNECTED),
        .CASCADEOUTB(NLW_mem_reg_1_CASCADEOUTB_UNCONNECTED),
        .CLKARDCLK(s_axi_aclk),
        .CLKBWRCLK(1'b0),
        .DBITERR(NLW_mem_reg_1_DBITERR_UNCONNECTED),
        .DIADI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,mem_reg_1_0[51:36]}),
        .DIBDI({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .DIPADIP({1'b0,1'b0,1'b0,1'b0}),
        .DIPBDIP({1'b1,1'b1,1'b1,1'b1}),
        .DOADO({NLW_mem_reg_1_DOADO_UNCONNECTED[31:28],mem_reg_1_n_8,mem_reg_1_n_9,mem_reg_1_n_10,mem_reg_1_n_11,mem_reg_1_n_12,mem_reg_1_n_13,mem_reg_1_n_14,mem_reg_1_n_15,mem_reg_1_n_16,mem_reg_1_n_17,mem_reg_1_n_18,mem_reg_1_n_19,c2_dout[51:36]}),
        .DOBDO(NLW_mem_reg_1_DOBDO_UNCONNECTED[31:0]),
        .DOPADOP(NLW_mem_reg_1_DOPADOP_UNCONNECTED[3:0]),
        .DOPBDOP(NLW_mem_reg_1_DOPBDOP_UNCONNECTED[3:0]),
        .ECCPARITY(NLW_mem_reg_1_ECCPARITY_UNCONNECTED[7:0]),
        .ENARDEN(1'b1),
        .ENBWREN(1'b0),
        .INJECTDBITERR(NLW_mem_reg_1_INJECTDBITERR_UNCONNECTED),
        .INJECTSBITERR(NLW_mem_reg_1_INJECTSBITERR_UNCONNECTED),
        .RDADDRECC(NLW_mem_reg_1_RDADDRECC_UNCONNECTED[8:0]),
        .REGCEAREGCE(1'b0),
        .REGCEB(1'b0),
        .RSTRAMARSTRAM(1'b0),
        .RSTRAMB(1'b0),
        .RSTREGARSTREG(1'b0),
        .RSTREGB(1'b0),
        .SBITERR(NLW_mem_reg_1_SBITERR_UNCONNECTED),
        .WEA({we,we,we,we}),
        .WEBWE({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}));
endmodule

(* ORIG_REF_NAME = "ckks_relin_unit" *) 
module design_1_ckks_dec_axi_ip_0_0_ckks_relin_unit
   (rel_valid_w,
    SR,
    \reg_control_reg[1]_rep__0 ,
    \C1_rel_out_reg[51]_0 ,
    \C2_rel_out_reg[51]_0 ,
    s_axi_aclk,
    push_pulse,
    \C2_rel_out_reg[36]_0 ,
    \C2_rel_out_reg[36]_1 ,
    D,
    \d1_din_reg[51]_0 ,
    s_axi_aresetn,
    \d3_din_reg[51]_0 );
  output rel_valid_w;
  output [0:0]SR;
  output \reg_control_reg[1]_rep__0 ;
  output [51:0]\C1_rel_out_reg[51]_0 ;
  output [51:0]\C2_rel_out_reg[51]_0 ;
  input s_axi_aclk;
  input push_pulse;
  input \C2_rel_out_reg[36]_0 ;
  input \C2_rel_out_reg[36]_1 ;
  input [51:0]D;
  input [51:0]\d1_din_reg[51]_0 ;
  input s_axi_aresetn;
  input [51:0]\d3_din_reg[51]_0 ;

  wire [36:0]C1_rel_out1_out;
  wire \C1_rel_out[37]_i_1_n_0 ;
  wire \C1_rel_out[38]_i_1_n_0 ;
  wire \C1_rel_out[39]_i_1_n_0 ;
  wire \C1_rel_out[40]_i_1_n_0 ;
  wire \C1_rel_out[41]_i_1_n_0 ;
  wire \C1_rel_out[42]_i_1_n_0 ;
  wire \C1_rel_out[43]_i_1_n_0 ;
  wire \C1_rel_out[44]_i_1_n_0 ;
  wire \C1_rel_out[45]_i_1_n_0 ;
  wire \C1_rel_out[46]_i_1_n_0 ;
  wire \C1_rel_out[47]_i_1_n_0 ;
  wire \C1_rel_out[48]_i_1_n_0 ;
  wire \C1_rel_out[49]_i_1_n_0 ;
  wire \C1_rel_out[50]_i_1_n_0 ;
  wire \C1_rel_out[51]_i_1_n_0 ;
  wire \C1_rel_out[51]_i_2_n_0 ;
  wire [51:0]\C1_rel_out_reg[51]_0 ;
  wire [36:0]C2_rel_out1_out;
  wire \C2_rel_out[37]_i_1_n_0 ;
  wire \C2_rel_out[38]_i_1_n_0 ;
  wire \C2_rel_out[39]_i_1_n_0 ;
  wire \C2_rel_out[40]_i_1_n_0 ;
  wire \C2_rel_out[41]_i_1_n_0 ;
  wire \C2_rel_out[42]_i_1_n_0 ;
  wire \C2_rel_out[43]_i_1_n_0 ;
  wire \C2_rel_out[44]_i_1_n_0 ;
  wire \C2_rel_out[45]_i_1_n_0 ;
  wire \C2_rel_out[46]_i_1_n_0 ;
  wire \C2_rel_out[47]_i_1_n_0 ;
  wire \C2_rel_out[48]_i_1_n_0 ;
  wire \C2_rel_out[49]_i_1_n_0 ;
  wire \C2_rel_out[50]_i_1_n_0 ;
  wire \C2_rel_out[51]_i_1_n_0 ;
  wire \C2_rel_out_reg[36]_0 ;
  wire \C2_rel_out_reg[36]_1 ;
  wire [51:0]\C2_rel_out_reg[51]_0 ;
  wire [51:0]D;
  wire \FSM_sequential_state[0]_i_1_n_0 ;
  wire \FSM_sequential_state[0]_i_2_n_0 ;
  wire \FSM_sequential_state[1]_i_1_n_0 ;
  wire \FSM_sequential_state[1]_i_2_n_0 ;
  wire \FSM_sequential_state[1]_i_3_n_0 ;
  wire \FSM_sequential_state[1]_i_5_n_0 ;
  wire \FSM_sequential_state[1]_i_6_n_0 ;
  wire \FSM_sequential_state[2]_i_1_n_0 ;
  wire \FSM_sequential_state[2]_i_2_n_0 ;
  wire \FSM_sequential_state[2]_i_3_n_0 ;
  wire \FSM_sequential_state[2]_i_4_n_0 ;
  wire \FSM_sequential_state[2]_i_5_n_0 ;
  wire [0:0]SR;
  wire [51:0]acc1_in;
  wire \acc1_inferred__0/i__carry__0_n_0 ;
  wire \acc1_inferred__0/i__carry__0_n_1 ;
  wire \acc1_inferred__0/i__carry__0_n_2 ;
  wire \acc1_inferred__0/i__carry__0_n_3 ;
  wire \acc1_inferred__0/i__carry__0_n_4 ;
  wire \acc1_inferred__0/i__carry__0_n_5 ;
  wire \acc1_inferred__0/i__carry__0_n_6 ;
  wire \acc1_inferred__0/i__carry__0_n_7 ;
  wire \acc1_inferred__0/i__carry__10_n_0 ;
  wire \acc1_inferred__0/i__carry__10_n_1 ;
  wire \acc1_inferred__0/i__carry__10_n_2 ;
  wire \acc1_inferred__0/i__carry__10_n_3 ;
  wire \acc1_inferred__0/i__carry__10_n_4 ;
  wire \acc1_inferred__0/i__carry__10_n_5 ;
  wire \acc1_inferred__0/i__carry__10_n_6 ;
  wire \acc1_inferred__0/i__carry__10_n_7 ;
  wire \acc1_inferred__0/i__carry__11_n_1 ;
  wire \acc1_inferred__0/i__carry__11_n_2 ;
  wire \acc1_inferred__0/i__carry__11_n_3 ;
  wire \acc1_inferred__0/i__carry__11_n_4 ;
  wire \acc1_inferred__0/i__carry__11_n_5 ;
  wire \acc1_inferred__0/i__carry__11_n_6 ;
  wire \acc1_inferred__0/i__carry__11_n_7 ;
  wire \acc1_inferred__0/i__carry__1_n_0 ;
  wire \acc1_inferred__0/i__carry__1_n_1 ;
  wire \acc1_inferred__0/i__carry__1_n_2 ;
  wire \acc1_inferred__0/i__carry__1_n_3 ;
  wire \acc1_inferred__0/i__carry__1_n_4 ;
  wire \acc1_inferred__0/i__carry__1_n_5 ;
  wire \acc1_inferred__0/i__carry__1_n_6 ;
  wire \acc1_inferred__0/i__carry__1_n_7 ;
  wire \acc1_inferred__0/i__carry__2_n_0 ;
  wire \acc1_inferred__0/i__carry__2_n_1 ;
  wire \acc1_inferred__0/i__carry__2_n_2 ;
  wire \acc1_inferred__0/i__carry__2_n_3 ;
  wire \acc1_inferred__0/i__carry__2_n_4 ;
  wire \acc1_inferred__0/i__carry__2_n_5 ;
  wire \acc1_inferred__0/i__carry__2_n_6 ;
  wire \acc1_inferred__0/i__carry__2_n_7 ;
  wire \acc1_inferred__0/i__carry__3_n_0 ;
  wire \acc1_inferred__0/i__carry__3_n_1 ;
  wire \acc1_inferred__0/i__carry__3_n_2 ;
  wire \acc1_inferred__0/i__carry__3_n_3 ;
  wire \acc1_inferred__0/i__carry__3_n_4 ;
  wire \acc1_inferred__0/i__carry__3_n_5 ;
  wire \acc1_inferred__0/i__carry__3_n_6 ;
  wire \acc1_inferred__0/i__carry__3_n_7 ;
  wire \acc1_inferred__0/i__carry__4_n_0 ;
  wire \acc1_inferred__0/i__carry__4_n_1 ;
  wire \acc1_inferred__0/i__carry__4_n_2 ;
  wire \acc1_inferred__0/i__carry__4_n_3 ;
  wire \acc1_inferred__0/i__carry__4_n_4 ;
  wire \acc1_inferred__0/i__carry__4_n_5 ;
  wire \acc1_inferred__0/i__carry__4_n_6 ;
  wire \acc1_inferred__0/i__carry__4_n_7 ;
  wire \acc1_inferred__0/i__carry__5_n_0 ;
  wire \acc1_inferred__0/i__carry__5_n_1 ;
  wire \acc1_inferred__0/i__carry__5_n_2 ;
  wire \acc1_inferred__0/i__carry__5_n_3 ;
  wire \acc1_inferred__0/i__carry__5_n_4 ;
  wire \acc1_inferred__0/i__carry__5_n_5 ;
  wire \acc1_inferred__0/i__carry__5_n_6 ;
  wire \acc1_inferred__0/i__carry__5_n_7 ;
  wire \acc1_inferred__0/i__carry__6_n_0 ;
  wire \acc1_inferred__0/i__carry__6_n_1 ;
  wire \acc1_inferred__0/i__carry__6_n_2 ;
  wire \acc1_inferred__0/i__carry__6_n_3 ;
  wire \acc1_inferred__0/i__carry__6_n_4 ;
  wire \acc1_inferred__0/i__carry__6_n_5 ;
  wire \acc1_inferred__0/i__carry__6_n_6 ;
  wire \acc1_inferred__0/i__carry__6_n_7 ;
  wire \acc1_inferred__0/i__carry__7_n_0 ;
  wire \acc1_inferred__0/i__carry__7_n_1 ;
  wire \acc1_inferred__0/i__carry__7_n_2 ;
  wire \acc1_inferred__0/i__carry__7_n_3 ;
  wire \acc1_inferred__0/i__carry__7_n_4 ;
  wire \acc1_inferred__0/i__carry__7_n_5 ;
  wire \acc1_inferred__0/i__carry__7_n_6 ;
  wire \acc1_inferred__0/i__carry__7_n_7 ;
  wire \acc1_inferred__0/i__carry__8_n_0 ;
  wire \acc1_inferred__0/i__carry__8_n_1 ;
  wire \acc1_inferred__0/i__carry__8_n_2 ;
  wire \acc1_inferred__0/i__carry__8_n_3 ;
  wire \acc1_inferred__0/i__carry__8_n_4 ;
  wire \acc1_inferred__0/i__carry__8_n_5 ;
  wire \acc1_inferred__0/i__carry__8_n_6 ;
  wire \acc1_inferred__0/i__carry__8_n_7 ;
  wire \acc1_inferred__0/i__carry__9_n_0 ;
  wire \acc1_inferred__0/i__carry__9_n_1 ;
  wire \acc1_inferred__0/i__carry__9_n_2 ;
  wire \acc1_inferred__0/i__carry__9_n_3 ;
  wire \acc1_inferred__0/i__carry__9_n_4 ;
  wire \acc1_inferred__0/i__carry__9_n_5 ;
  wire \acc1_inferred__0/i__carry__9_n_6 ;
  wire \acc1_inferred__0/i__carry__9_n_7 ;
  wire \acc1_inferred__0/i__carry_n_0 ;
  wire \acc1_inferred__0/i__carry_n_1 ;
  wire \acc1_inferred__0/i__carry_n_2 ;
  wire \acc1_inferred__0/i__carry_n_3 ;
  wire \acc1_inferred__0/i__carry_n_4 ;
  wire \acc1_inferred__0/i__carry_n_5 ;
  wire \acc1_inferred__0/i__carry_n_6 ;
  wire \acc1_inferred__0/i__carry_n_7 ;
  wire \acc1_inferred__1/i__carry__0_n_0 ;
  wire \acc1_inferred__1/i__carry__0_n_1 ;
  wire \acc1_inferred__1/i__carry__0_n_2 ;
  wire \acc1_inferred__1/i__carry__0_n_3 ;
  wire \acc1_inferred__1/i__carry__0_n_4 ;
  wire \acc1_inferred__1/i__carry__0_n_5 ;
  wire \acc1_inferred__1/i__carry__0_n_6 ;
  wire \acc1_inferred__1/i__carry__0_n_7 ;
  wire \acc1_inferred__1/i__carry__10_n_0 ;
  wire \acc1_inferred__1/i__carry__10_n_1 ;
  wire \acc1_inferred__1/i__carry__10_n_2 ;
  wire \acc1_inferred__1/i__carry__10_n_3 ;
  wire \acc1_inferred__1/i__carry__10_n_4 ;
  wire \acc1_inferred__1/i__carry__10_n_5 ;
  wire \acc1_inferred__1/i__carry__10_n_6 ;
  wire \acc1_inferred__1/i__carry__10_n_7 ;
  wire \acc1_inferred__1/i__carry__11_n_1 ;
  wire \acc1_inferred__1/i__carry__11_n_2 ;
  wire \acc1_inferred__1/i__carry__11_n_3 ;
  wire \acc1_inferred__1/i__carry__11_n_4 ;
  wire \acc1_inferred__1/i__carry__11_n_5 ;
  wire \acc1_inferred__1/i__carry__11_n_6 ;
  wire \acc1_inferred__1/i__carry__11_n_7 ;
  wire \acc1_inferred__1/i__carry__1_n_0 ;
  wire \acc1_inferred__1/i__carry__1_n_1 ;
  wire \acc1_inferred__1/i__carry__1_n_2 ;
  wire \acc1_inferred__1/i__carry__1_n_3 ;
  wire \acc1_inferred__1/i__carry__1_n_4 ;
  wire \acc1_inferred__1/i__carry__1_n_5 ;
  wire \acc1_inferred__1/i__carry__1_n_6 ;
  wire \acc1_inferred__1/i__carry__1_n_7 ;
  wire \acc1_inferred__1/i__carry__2_n_0 ;
  wire \acc1_inferred__1/i__carry__2_n_1 ;
  wire \acc1_inferred__1/i__carry__2_n_2 ;
  wire \acc1_inferred__1/i__carry__2_n_3 ;
  wire \acc1_inferred__1/i__carry__2_n_4 ;
  wire \acc1_inferred__1/i__carry__2_n_5 ;
  wire \acc1_inferred__1/i__carry__2_n_6 ;
  wire \acc1_inferred__1/i__carry__2_n_7 ;
  wire \acc1_inferred__1/i__carry__3_n_0 ;
  wire \acc1_inferred__1/i__carry__3_n_1 ;
  wire \acc1_inferred__1/i__carry__3_n_2 ;
  wire \acc1_inferred__1/i__carry__3_n_3 ;
  wire \acc1_inferred__1/i__carry__3_n_4 ;
  wire \acc1_inferred__1/i__carry__3_n_5 ;
  wire \acc1_inferred__1/i__carry__3_n_6 ;
  wire \acc1_inferred__1/i__carry__3_n_7 ;
  wire \acc1_inferred__1/i__carry__4_n_0 ;
  wire \acc1_inferred__1/i__carry__4_n_1 ;
  wire \acc1_inferred__1/i__carry__4_n_2 ;
  wire \acc1_inferred__1/i__carry__4_n_3 ;
  wire \acc1_inferred__1/i__carry__4_n_4 ;
  wire \acc1_inferred__1/i__carry__4_n_5 ;
  wire \acc1_inferred__1/i__carry__4_n_6 ;
  wire \acc1_inferred__1/i__carry__4_n_7 ;
  wire \acc1_inferred__1/i__carry__5_n_0 ;
  wire \acc1_inferred__1/i__carry__5_n_1 ;
  wire \acc1_inferred__1/i__carry__5_n_2 ;
  wire \acc1_inferred__1/i__carry__5_n_3 ;
  wire \acc1_inferred__1/i__carry__5_n_4 ;
  wire \acc1_inferred__1/i__carry__5_n_5 ;
  wire \acc1_inferred__1/i__carry__5_n_6 ;
  wire \acc1_inferred__1/i__carry__5_n_7 ;
  wire \acc1_inferred__1/i__carry__6_n_0 ;
  wire \acc1_inferred__1/i__carry__6_n_1 ;
  wire \acc1_inferred__1/i__carry__6_n_2 ;
  wire \acc1_inferred__1/i__carry__6_n_3 ;
  wire \acc1_inferred__1/i__carry__6_n_4 ;
  wire \acc1_inferred__1/i__carry__6_n_5 ;
  wire \acc1_inferred__1/i__carry__6_n_6 ;
  wire \acc1_inferred__1/i__carry__6_n_7 ;
  wire \acc1_inferred__1/i__carry__7_n_0 ;
  wire \acc1_inferred__1/i__carry__7_n_1 ;
  wire \acc1_inferred__1/i__carry__7_n_2 ;
  wire \acc1_inferred__1/i__carry__7_n_3 ;
  wire \acc1_inferred__1/i__carry__7_n_4 ;
  wire \acc1_inferred__1/i__carry__7_n_5 ;
  wire \acc1_inferred__1/i__carry__7_n_6 ;
  wire \acc1_inferred__1/i__carry__7_n_7 ;
  wire \acc1_inferred__1/i__carry__8_n_0 ;
  wire \acc1_inferred__1/i__carry__8_n_1 ;
  wire \acc1_inferred__1/i__carry__8_n_2 ;
  wire \acc1_inferred__1/i__carry__8_n_3 ;
  wire \acc1_inferred__1/i__carry__8_n_4 ;
  wire \acc1_inferred__1/i__carry__8_n_5 ;
  wire \acc1_inferred__1/i__carry__8_n_6 ;
  wire \acc1_inferred__1/i__carry__8_n_7 ;
  wire \acc1_inferred__1/i__carry__9_n_0 ;
  wire \acc1_inferred__1/i__carry__9_n_1 ;
  wire \acc1_inferred__1/i__carry__9_n_2 ;
  wire \acc1_inferred__1/i__carry__9_n_3 ;
  wire \acc1_inferred__1/i__carry__9_n_4 ;
  wire \acc1_inferred__1/i__carry__9_n_5 ;
  wire \acc1_inferred__1/i__carry__9_n_6 ;
  wire \acc1_inferred__1/i__carry__9_n_7 ;
  wire \acc1_inferred__1/i__carry_n_0 ;
  wire \acc1_inferred__1/i__carry_n_1 ;
  wire \acc1_inferred__1/i__carry_n_2 ;
  wire \acc1_inferred__1/i__carry_n_3 ;
  wire \acc1_inferred__1/i__carry_n_4 ;
  wire \acc1_inferred__1/i__carry_n_5 ;
  wire \acc1_inferred__1/i__carry_n_6 ;
  wire \acc1_inferred__2/i__carry__0_n_0 ;
  wire \acc1_inferred__2/i__carry__0_n_1 ;
  wire \acc1_inferred__2/i__carry__0_n_2 ;
  wire \acc1_inferred__2/i__carry__0_n_3 ;
  wire \acc1_inferred__2/i__carry__0_n_4 ;
  wire \acc1_inferred__2/i__carry__0_n_5 ;
  wire \acc1_inferred__2/i__carry__0_n_6 ;
  wire \acc1_inferred__2/i__carry__0_n_7 ;
  wire \acc1_inferred__2/i__carry__10_n_0 ;
  wire \acc1_inferred__2/i__carry__10_n_1 ;
  wire \acc1_inferred__2/i__carry__10_n_2 ;
  wire \acc1_inferred__2/i__carry__10_n_3 ;
  wire \acc1_inferred__2/i__carry__10_n_4 ;
  wire \acc1_inferred__2/i__carry__10_n_5 ;
  wire \acc1_inferred__2/i__carry__10_n_6 ;
  wire \acc1_inferred__2/i__carry__10_n_7 ;
  wire \acc1_inferred__2/i__carry__11_n_1 ;
  wire \acc1_inferred__2/i__carry__11_n_2 ;
  wire \acc1_inferred__2/i__carry__11_n_3 ;
  wire \acc1_inferred__2/i__carry__11_n_4 ;
  wire \acc1_inferred__2/i__carry__11_n_5 ;
  wire \acc1_inferred__2/i__carry__11_n_6 ;
  wire \acc1_inferred__2/i__carry__11_n_7 ;
  wire \acc1_inferred__2/i__carry__1_n_0 ;
  wire \acc1_inferred__2/i__carry__1_n_1 ;
  wire \acc1_inferred__2/i__carry__1_n_2 ;
  wire \acc1_inferred__2/i__carry__1_n_3 ;
  wire \acc1_inferred__2/i__carry__1_n_4 ;
  wire \acc1_inferred__2/i__carry__1_n_5 ;
  wire \acc1_inferred__2/i__carry__1_n_6 ;
  wire \acc1_inferred__2/i__carry__1_n_7 ;
  wire \acc1_inferred__2/i__carry__2_n_0 ;
  wire \acc1_inferred__2/i__carry__2_n_1 ;
  wire \acc1_inferred__2/i__carry__2_n_2 ;
  wire \acc1_inferred__2/i__carry__2_n_3 ;
  wire \acc1_inferred__2/i__carry__2_n_4 ;
  wire \acc1_inferred__2/i__carry__2_n_5 ;
  wire \acc1_inferred__2/i__carry__2_n_6 ;
  wire \acc1_inferred__2/i__carry__2_n_7 ;
  wire \acc1_inferred__2/i__carry__3_n_0 ;
  wire \acc1_inferred__2/i__carry__3_n_1 ;
  wire \acc1_inferred__2/i__carry__3_n_2 ;
  wire \acc1_inferred__2/i__carry__3_n_3 ;
  wire \acc1_inferred__2/i__carry__3_n_4 ;
  wire \acc1_inferred__2/i__carry__3_n_5 ;
  wire \acc1_inferred__2/i__carry__3_n_6 ;
  wire \acc1_inferred__2/i__carry__3_n_7 ;
  wire \acc1_inferred__2/i__carry__4_n_0 ;
  wire \acc1_inferred__2/i__carry__4_n_1 ;
  wire \acc1_inferred__2/i__carry__4_n_2 ;
  wire \acc1_inferred__2/i__carry__4_n_3 ;
  wire \acc1_inferred__2/i__carry__4_n_4 ;
  wire \acc1_inferred__2/i__carry__4_n_5 ;
  wire \acc1_inferred__2/i__carry__4_n_6 ;
  wire \acc1_inferred__2/i__carry__4_n_7 ;
  wire \acc1_inferred__2/i__carry__5_n_0 ;
  wire \acc1_inferred__2/i__carry__5_n_1 ;
  wire \acc1_inferred__2/i__carry__5_n_2 ;
  wire \acc1_inferred__2/i__carry__5_n_3 ;
  wire \acc1_inferred__2/i__carry__5_n_4 ;
  wire \acc1_inferred__2/i__carry__5_n_5 ;
  wire \acc1_inferred__2/i__carry__5_n_6 ;
  wire \acc1_inferred__2/i__carry__5_n_7 ;
  wire \acc1_inferred__2/i__carry__6_n_0 ;
  wire \acc1_inferred__2/i__carry__6_n_1 ;
  wire \acc1_inferred__2/i__carry__6_n_2 ;
  wire \acc1_inferred__2/i__carry__6_n_3 ;
  wire \acc1_inferred__2/i__carry__6_n_4 ;
  wire \acc1_inferred__2/i__carry__6_n_5 ;
  wire \acc1_inferred__2/i__carry__6_n_6 ;
  wire \acc1_inferred__2/i__carry__6_n_7 ;
  wire \acc1_inferred__2/i__carry__7_n_0 ;
  wire \acc1_inferred__2/i__carry__7_n_1 ;
  wire \acc1_inferred__2/i__carry__7_n_2 ;
  wire \acc1_inferred__2/i__carry__7_n_3 ;
  wire \acc1_inferred__2/i__carry__7_n_4 ;
  wire \acc1_inferred__2/i__carry__7_n_5 ;
  wire \acc1_inferred__2/i__carry__7_n_6 ;
  wire \acc1_inferred__2/i__carry__7_n_7 ;
  wire \acc1_inferred__2/i__carry__8_n_0 ;
  wire \acc1_inferred__2/i__carry__8_n_1 ;
  wire \acc1_inferred__2/i__carry__8_n_2 ;
  wire \acc1_inferred__2/i__carry__8_n_3 ;
  wire \acc1_inferred__2/i__carry__8_n_4 ;
  wire \acc1_inferred__2/i__carry__8_n_5 ;
  wire \acc1_inferred__2/i__carry__8_n_6 ;
  wire \acc1_inferred__2/i__carry__8_n_7 ;
  wire \acc1_inferred__2/i__carry__9_n_0 ;
  wire \acc1_inferred__2/i__carry__9_n_1 ;
  wire \acc1_inferred__2/i__carry__9_n_2 ;
  wire \acc1_inferred__2/i__carry__9_n_3 ;
  wire \acc1_inferred__2/i__carry__9_n_4 ;
  wire \acc1_inferred__2/i__carry__9_n_5 ;
  wire \acc1_inferred__2/i__carry__9_n_6 ;
  wire \acc1_inferred__2/i__carry__9_n_7 ;
  wire \acc1_inferred__2/i__carry_n_0 ;
  wire \acc1_inferred__2/i__carry_n_1 ;
  wire \acc1_inferred__2/i__carry_n_2 ;
  wire \acc1_inferred__2/i__carry_n_3 ;
  wire \acc1_inferred__2/i__carry_n_4 ;
  wire \acc1_inferred__2/i__carry_n_5 ;
  wire \acc1_inferred__2/i__carry_n_6 ;
  wire \acc1_inferred__2/i__carry_n_7 ;
  wire \acc1_inferred__3/i__carry__0_n_0 ;
  wire \acc1_inferred__3/i__carry__0_n_1 ;
  wire \acc1_inferred__3/i__carry__0_n_2 ;
  wire \acc1_inferred__3/i__carry__0_n_3 ;
  wire \acc1_inferred__3/i__carry__0_n_4 ;
  wire \acc1_inferred__3/i__carry__0_n_5 ;
  wire \acc1_inferred__3/i__carry__0_n_6 ;
  wire \acc1_inferred__3/i__carry__0_n_7 ;
  wire \acc1_inferred__3/i__carry__10_n_0 ;
  wire \acc1_inferred__3/i__carry__10_n_1 ;
  wire \acc1_inferred__3/i__carry__10_n_2 ;
  wire \acc1_inferred__3/i__carry__10_n_3 ;
  wire \acc1_inferred__3/i__carry__10_n_4 ;
  wire \acc1_inferred__3/i__carry__10_n_5 ;
  wire \acc1_inferred__3/i__carry__10_n_6 ;
  wire \acc1_inferred__3/i__carry__10_n_7 ;
  wire \acc1_inferred__3/i__carry__11_n_1 ;
  wire \acc1_inferred__3/i__carry__11_n_2 ;
  wire \acc1_inferred__3/i__carry__11_n_3 ;
  wire \acc1_inferred__3/i__carry__11_n_4 ;
  wire \acc1_inferred__3/i__carry__11_n_5 ;
  wire \acc1_inferred__3/i__carry__11_n_6 ;
  wire \acc1_inferred__3/i__carry__11_n_7 ;
  wire \acc1_inferred__3/i__carry__1_n_0 ;
  wire \acc1_inferred__3/i__carry__1_n_1 ;
  wire \acc1_inferred__3/i__carry__1_n_2 ;
  wire \acc1_inferred__3/i__carry__1_n_3 ;
  wire \acc1_inferred__3/i__carry__1_n_4 ;
  wire \acc1_inferred__3/i__carry__1_n_5 ;
  wire \acc1_inferred__3/i__carry__1_n_6 ;
  wire \acc1_inferred__3/i__carry__1_n_7 ;
  wire \acc1_inferred__3/i__carry__2_n_0 ;
  wire \acc1_inferred__3/i__carry__2_n_1 ;
  wire \acc1_inferred__3/i__carry__2_n_2 ;
  wire \acc1_inferred__3/i__carry__2_n_3 ;
  wire \acc1_inferred__3/i__carry__2_n_4 ;
  wire \acc1_inferred__3/i__carry__2_n_5 ;
  wire \acc1_inferred__3/i__carry__2_n_6 ;
  wire \acc1_inferred__3/i__carry__2_n_7 ;
  wire \acc1_inferred__3/i__carry__3_n_0 ;
  wire \acc1_inferred__3/i__carry__3_n_1 ;
  wire \acc1_inferred__3/i__carry__3_n_2 ;
  wire \acc1_inferred__3/i__carry__3_n_3 ;
  wire \acc1_inferred__3/i__carry__3_n_4 ;
  wire \acc1_inferred__3/i__carry__3_n_5 ;
  wire \acc1_inferred__3/i__carry__3_n_6 ;
  wire \acc1_inferred__3/i__carry__3_n_7 ;
  wire \acc1_inferred__3/i__carry__4_n_0 ;
  wire \acc1_inferred__3/i__carry__4_n_1 ;
  wire \acc1_inferred__3/i__carry__4_n_2 ;
  wire \acc1_inferred__3/i__carry__4_n_3 ;
  wire \acc1_inferred__3/i__carry__4_n_4 ;
  wire \acc1_inferred__3/i__carry__4_n_5 ;
  wire \acc1_inferred__3/i__carry__4_n_6 ;
  wire \acc1_inferred__3/i__carry__4_n_7 ;
  wire \acc1_inferred__3/i__carry__5_n_0 ;
  wire \acc1_inferred__3/i__carry__5_n_1 ;
  wire \acc1_inferred__3/i__carry__5_n_2 ;
  wire \acc1_inferred__3/i__carry__5_n_3 ;
  wire \acc1_inferred__3/i__carry__5_n_4 ;
  wire \acc1_inferred__3/i__carry__5_n_5 ;
  wire \acc1_inferred__3/i__carry__5_n_6 ;
  wire \acc1_inferred__3/i__carry__5_n_7 ;
  wire \acc1_inferred__3/i__carry__6_n_0 ;
  wire \acc1_inferred__3/i__carry__6_n_1 ;
  wire \acc1_inferred__3/i__carry__6_n_2 ;
  wire \acc1_inferred__3/i__carry__6_n_3 ;
  wire \acc1_inferred__3/i__carry__6_n_4 ;
  wire \acc1_inferred__3/i__carry__6_n_5 ;
  wire \acc1_inferred__3/i__carry__6_n_6 ;
  wire \acc1_inferred__3/i__carry__6_n_7 ;
  wire \acc1_inferred__3/i__carry__7_n_0 ;
  wire \acc1_inferred__3/i__carry__7_n_1 ;
  wire \acc1_inferred__3/i__carry__7_n_2 ;
  wire \acc1_inferred__3/i__carry__7_n_3 ;
  wire \acc1_inferred__3/i__carry__7_n_4 ;
  wire \acc1_inferred__3/i__carry__7_n_5 ;
  wire \acc1_inferred__3/i__carry__7_n_6 ;
  wire \acc1_inferred__3/i__carry__7_n_7 ;
  wire \acc1_inferred__3/i__carry__8_n_0 ;
  wire \acc1_inferred__3/i__carry__8_n_1 ;
  wire \acc1_inferred__3/i__carry__8_n_2 ;
  wire \acc1_inferred__3/i__carry__8_n_3 ;
  wire \acc1_inferred__3/i__carry__8_n_4 ;
  wire \acc1_inferred__3/i__carry__8_n_5 ;
  wire \acc1_inferred__3/i__carry__8_n_6 ;
  wire \acc1_inferred__3/i__carry__8_n_7 ;
  wire \acc1_inferred__3/i__carry__9_n_0 ;
  wire \acc1_inferred__3/i__carry__9_n_1 ;
  wire \acc1_inferred__3/i__carry__9_n_2 ;
  wire \acc1_inferred__3/i__carry__9_n_3 ;
  wire \acc1_inferred__3/i__carry__9_n_4 ;
  wire \acc1_inferred__3/i__carry__9_n_5 ;
  wire \acc1_inferred__3/i__carry__9_n_6 ;
  wire \acc1_inferred__3/i__carry__9_n_7 ;
  wire \acc1_inferred__3/i__carry_n_0 ;
  wire \acc1_inferred__3/i__carry_n_1 ;
  wire \acc1_inferred__3/i__carry_n_2 ;
  wire \acc1_inferred__3/i__carry_n_3 ;
  wire \acc1_inferred__3/i__carry_n_4 ;
  wire \acc1_inferred__3/i__carry_n_5 ;
  wire \acc1_inferred__3/i__carry_n_6 ;
  wire \acc[51]_i_1_n_0 ;
  wire \acc[51]_i_3_n_0 ;
  wire \acc_reg_n_0_[0] ;
  wire \acc_reg_n_0_[10] ;
  wire \acc_reg_n_0_[11] ;
  wire \acc_reg_n_0_[12] ;
  wire \acc_reg_n_0_[13] ;
  wire \acc_reg_n_0_[14] ;
  wire \acc_reg_n_0_[15] ;
  wire \acc_reg_n_0_[16] ;
  wire \acc_reg_n_0_[17] ;
  wire \acc_reg_n_0_[18] ;
  wire \acc_reg_n_0_[19] ;
  wire \acc_reg_n_0_[1] ;
  wire \acc_reg_n_0_[20] ;
  wire \acc_reg_n_0_[21] ;
  wire \acc_reg_n_0_[22] ;
  wire \acc_reg_n_0_[23] ;
  wire \acc_reg_n_0_[24] ;
  wire \acc_reg_n_0_[25] ;
  wire \acc_reg_n_0_[26] ;
  wire \acc_reg_n_0_[27] ;
  wire \acc_reg_n_0_[28] ;
  wire \acc_reg_n_0_[29] ;
  wire \acc_reg_n_0_[2] ;
  wire \acc_reg_n_0_[30] ;
  wire \acc_reg_n_0_[31] ;
  wire \acc_reg_n_0_[32] ;
  wire \acc_reg_n_0_[33] ;
  wire \acc_reg_n_0_[34] ;
  wire \acc_reg_n_0_[35] ;
  wire \acc_reg_n_0_[36] ;
  wire \acc_reg_n_0_[37] ;
  wire \acc_reg_n_0_[38] ;
  wire \acc_reg_n_0_[39] ;
  wire \acc_reg_n_0_[3] ;
  wire \acc_reg_n_0_[40] ;
  wire \acc_reg_n_0_[41] ;
  wire \acc_reg_n_0_[42] ;
  wire \acc_reg_n_0_[43] ;
  wire \acc_reg_n_0_[44] ;
  wire \acc_reg_n_0_[45] ;
  wire \acc_reg_n_0_[46] ;
  wire \acc_reg_n_0_[47] ;
  wire \acc_reg_n_0_[48] ;
  wire \acc_reg_n_0_[49] ;
  wire \acc_reg_n_0_[4] ;
  wire \acc_reg_n_0_[50] ;
  wire \acc_reg_n_0_[51] ;
  wire \acc_reg_n_0_[5] ;
  wire \acc_reg_n_0_[6] ;
  wire \acc_reg_n_0_[7] ;
  wire \acc_reg_n_0_[8] ;
  wire \acc_reg_n_0_[9] ;
  wire \buf_addr1_inferred__0/i__carry__0_n_0 ;
  wire \buf_addr1_inferred__0/i__carry__0_n_1 ;
  wire \buf_addr1_inferred__0/i__carry__0_n_2 ;
  wire \buf_addr1_inferred__0/i__carry__0_n_3 ;
  wire \buf_addr1_inferred__0/i__carry_n_0 ;
  wire \buf_addr1_inferred__0/i__carry_n_1 ;
  wire \buf_addr1_inferred__0/i__carry_n_2 ;
  wire \buf_addr1_inferred__0/i__carry_n_3 ;
  wire \buf_addr[0]_i_1_n_0 ;
  wire \buf_addr[1]_i_1_n_0 ;
  wire \buf_addr[2]_i_1_n_0 ;
  wire \buf_addr[2]_i_2_n_0 ;
  wire \buf_addr[3]_i_1_n_0 ;
  wire \buf_addr[3]_i_2_n_0 ;
  wire \buf_addr[4]_i_1_n_0 ;
  wire \buf_addr[4]_i_2_n_0 ;
  wire \buf_addr[5]_i_1_n_0 ;
  wire \buf_addr[5]_i_2_n_0 ;
  wire \buf_addr[6]_i_1_n_0 ;
  wire \buf_addr[6]_i_2_n_0 ;
  wire \buf_addr[7]_i_1_n_0 ;
  wire \buf_addr[7]_i_2_n_0 ;
  wire \buf_addr[8]_i_1_n_0 ;
  wire \buf_addr[8]_i_2_n_0 ;
  wire \buf_addr[9]_i_1_n_0 ;
  wire \buf_addr[9]_i_2_n_0 ;
  wire \buf_addr[9]_i_3_n_0 ;
  wire \buf_addr[9]_i_4_n_0 ;
  wire \buf_addr[9]_i_5_n_0 ;
  wire \buf_addr[9]_i_6_n_0 ;
  wire \buf_addr_reg_n_0_[0] ;
  wire \buf_addr_reg_n_0_[1] ;
  wire \buf_addr_reg_n_0_[2] ;
  wire \buf_addr_reg_n_0_[3] ;
  wire \buf_addr_reg_n_0_[4] ;
  wire \buf_addr_reg_n_0_[5] ;
  wire \buf_addr_reg_n_0_[6] ;
  wire \buf_addr_reg_n_0_[7] ;
  wire \buf_addr_reg_n_0_[8] ;
  wire \buf_addr_reg_n_0_[9] ;
  wire [51:37]c1_rel_w;
  wire [51:15]c1_rescaled0;
  wire c1_rescaled0_carry__0_n_0;
  wire c1_rescaled0_carry__0_n_1;
  wire c1_rescaled0_carry__0_n_2;
  wire c1_rescaled0_carry__0_n_3;
  wire c1_rescaled0_carry__1_n_0;
  wire c1_rescaled0_carry__1_n_1;
  wire c1_rescaled0_carry__1_n_2;
  wire c1_rescaled0_carry__1_n_3;
  wire c1_rescaled0_carry__2_n_0;
  wire c1_rescaled0_carry__2_n_1;
  wire c1_rescaled0_carry__2_n_2;
  wire c1_rescaled0_carry__2_n_3;
  wire c1_rescaled0_carry__3_n_0;
  wire c1_rescaled0_carry__3_n_1;
  wire c1_rescaled0_carry__3_n_2;
  wire c1_rescaled0_carry__3_n_3;
  wire c1_rescaled0_carry__4_n_0;
  wire c1_rescaled0_carry__4_n_1;
  wire c1_rescaled0_carry__4_n_2;
  wire c1_rescaled0_carry__4_n_3;
  wire c1_rescaled0_carry__5_n_0;
  wire c1_rescaled0_carry__5_n_1;
  wire c1_rescaled0_carry__5_n_2;
  wire c1_rescaled0_carry__5_n_3;
  wire c1_rescaled0_carry__6_n_0;
  wire c1_rescaled0_carry__6_n_1;
  wire c1_rescaled0_carry__6_n_2;
  wire c1_rescaled0_carry__6_n_3;
  wire c1_rescaled0_carry__7_n_0;
  wire c1_rescaled0_carry__7_n_1;
  wire c1_rescaled0_carry__7_n_2;
  wire c1_rescaled0_carry__7_n_3;
  wire c1_rescaled0_carry__8_n_2;
  wire c1_rescaled0_carry__8_n_3;
  wire c1_rescaled0_carry_i_1_n_0;
  wire c1_rescaled0_carry_n_0;
  wire c1_rescaled0_carry_n_1;
  wire c1_rescaled0_carry_n_2;
  wire c1_rescaled0_carry_n_3;
  wire c1_signed1_carry__0_n_0;
  wire c1_signed1_carry__0_n_1;
  wire c1_signed1_carry__0_n_2;
  wire c1_signed1_carry__0_n_3;
  wire c1_signed1_carry__10_n_0;
  wire c1_signed1_carry__10_n_1;
  wire c1_signed1_carry__10_n_2;
  wire c1_signed1_carry__10_n_3;
  wire c1_signed1_carry__10_n_4;
  wire c1_signed1_carry__10_n_5;
  wire c1_signed1_carry__10_n_6;
  wire c1_signed1_carry__10_n_7;
  wire c1_signed1_carry__11_n_1;
  wire c1_signed1_carry__11_n_2;
  wire c1_signed1_carry__11_n_3;
  wire c1_signed1_carry__11_n_4;
  wire c1_signed1_carry__11_n_5;
  wire c1_signed1_carry__11_n_6;
  wire c1_signed1_carry__11_n_7;
  wire c1_signed1_carry__1_n_0;
  wire c1_signed1_carry__1_n_1;
  wire c1_signed1_carry__1_n_2;
  wire c1_signed1_carry__1_n_3;
  wire c1_signed1_carry__2_n_0;
  wire c1_signed1_carry__2_n_1;
  wire c1_signed1_carry__2_n_2;
  wire c1_signed1_carry__2_n_3;
  wire c1_signed1_carry__2_n_4;
  wire c1_signed1_carry__2_n_5;
  wire c1_signed1_carry__2_n_6;
  wire c1_signed1_carry__3_n_0;
  wire c1_signed1_carry__3_n_1;
  wire c1_signed1_carry__3_n_2;
  wire c1_signed1_carry__3_n_3;
  wire c1_signed1_carry__3_n_4;
  wire c1_signed1_carry__3_n_5;
  wire c1_signed1_carry__3_n_6;
  wire c1_signed1_carry__3_n_7;
  wire c1_signed1_carry__4_n_0;
  wire c1_signed1_carry__4_n_1;
  wire c1_signed1_carry__4_n_2;
  wire c1_signed1_carry__4_n_3;
  wire c1_signed1_carry__4_n_4;
  wire c1_signed1_carry__4_n_5;
  wire c1_signed1_carry__4_n_6;
  wire c1_signed1_carry__4_n_7;
  wire c1_signed1_carry__5_n_0;
  wire c1_signed1_carry__5_n_1;
  wire c1_signed1_carry__5_n_2;
  wire c1_signed1_carry__5_n_3;
  wire c1_signed1_carry__5_n_4;
  wire c1_signed1_carry__5_n_5;
  wire c1_signed1_carry__5_n_6;
  wire c1_signed1_carry__5_n_7;
  wire c1_signed1_carry__6_n_0;
  wire c1_signed1_carry__6_n_1;
  wire c1_signed1_carry__6_n_2;
  wire c1_signed1_carry__6_n_3;
  wire c1_signed1_carry__6_n_4;
  wire c1_signed1_carry__6_n_5;
  wire c1_signed1_carry__6_n_6;
  wire c1_signed1_carry__6_n_7;
  wire c1_signed1_carry__7_n_0;
  wire c1_signed1_carry__7_n_1;
  wire c1_signed1_carry__7_n_2;
  wire c1_signed1_carry__7_n_3;
  wire c1_signed1_carry__7_n_4;
  wire c1_signed1_carry__7_n_5;
  wire c1_signed1_carry__7_n_6;
  wire c1_signed1_carry__7_n_7;
  wire c1_signed1_carry__8_n_0;
  wire c1_signed1_carry__8_n_1;
  wire c1_signed1_carry__8_n_2;
  wire c1_signed1_carry__8_n_3;
  wire c1_signed1_carry__8_n_4;
  wire c1_signed1_carry__8_n_5;
  wire c1_signed1_carry__8_n_6;
  wire c1_signed1_carry__8_n_7;
  wire c1_signed1_carry__9_n_0;
  wire c1_signed1_carry__9_n_1;
  wire c1_signed1_carry__9_n_2;
  wire c1_signed1_carry__9_n_3;
  wire c1_signed1_carry__9_n_4;
  wire c1_signed1_carry__9_n_5;
  wire c1_signed1_carry__9_n_6;
  wire c1_signed1_carry__9_n_7;
  wire c1_signed1_carry_n_0;
  wire c1_signed1_carry_n_1;
  wire c1_signed1_carry_n_2;
  wire c1_signed1_carry_n_3;
  wire [51:37]c2_rel_w;
  wire [51:15]c2_rescaled0;
  wire c2_rescaled0_carry__0_n_0;
  wire c2_rescaled0_carry__0_n_1;
  wire c2_rescaled0_carry__0_n_2;
  wire c2_rescaled0_carry__0_n_3;
  wire c2_rescaled0_carry__1_n_0;
  wire c2_rescaled0_carry__1_n_1;
  wire c2_rescaled0_carry__1_n_2;
  wire c2_rescaled0_carry__1_n_3;
  wire c2_rescaled0_carry__2_n_0;
  wire c2_rescaled0_carry__2_n_1;
  wire c2_rescaled0_carry__2_n_2;
  wire c2_rescaled0_carry__2_n_3;
  wire c2_rescaled0_carry__3_n_0;
  wire c2_rescaled0_carry__3_n_1;
  wire c2_rescaled0_carry__3_n_2;
  wire c2_rescaled0_carry__3_n_3;
  wire c2_rescaled0_carry__4_n_0;
  wire c2_rescaled0_carry__4_n_1;
  wire c2_rescaled0_carry__4_n_2;
  wire c2_rescaled0_carry__4_n_3;
  wire c2_rescaled0_carry__5_n_0;
  wire c2_rescaled0_carry__5_n_1;
  wire c2_rescaled0_carry__5_n_2;
  wire c2_rescaled0_carry__5_n_3;
  wire c2_rescaled0_carry__6_n_0;
  wire c2_rescaled0_carry__6_n_1;
  wire c2_rescaled0_carry__6_n_2;
  wire c2_rescaled0_carry__6_n_3;
  wire c2_rescaled0_carry__7_n_0;
  wire c2_rescaled0_carry__7_n_1;
  wire c2_rescaled0_carry__7_n_2;
  wire c2_rescaled0_carry__7_n_3;
  wire c2_rescaled0_carry__8_n_2;
  wire c2_rescaled0_carry__8_n_3;
  wire c2_rescaled0_carry_n_0;
  wire c2_rescaled0_carry_n_1;
  wire c2_rescaled0_carry_n_2;
  wire c2_rescaled0_carry_n_3;
  wire [51:0]\d1_din_reg[51]_0 ;
  wire \d1_din_reg_n_0_[0] ;
  wire \d1_din_reg_n_0_[10] ;
  wire \d1_din_reg_n_0_[11] ;
  wire \d1_din_reg_n_0_[12] ;
  wire \d1_din_reg_n_0_[13] ;
  wire \d1_din_reg_n_0_[14] ;
  wire \d1_din_reg_n_0_[15] ;
  wire \d1_din_reg_n_0_[16] ;
  wire \d1_din_reg_n_0_[17] ;
  wire \d1_din_reg_n_0_[18] ;
  wire \d1_din_reg_n_0_[19] ;
  wire \d1_din_reg_n_0_[1] ;
  wire \d1_din_reg_n_0_[20] ;
  wire \d1_din_reg_n_0_[21] ;
  wire \d1_din_reg_n_0_[22] ;
  wire \d1_din_reg_n_0_[23] ;
  wire \d1_din_reg_n_0_[24] ;
  wire \d1_din_reg_n_0_[25] ;
  wire \d1_din_reg_n_0_[26] ;
  wire \d1_din_reg_n_0_[27] ;
  wire \d1_din_reg_n_0_[28] ;
  wire \d1_din_reg_n_0_[29] ;
  wire \d1_din_reg_n_0_[2] ;
  wire \d1_din_reg_n_0_[30] ;
  wire \d1_din_reg_n_0_[31] ;
  wire \d1_din_reg_n_0_[32] ;
  wire \d1_din_reg_n_0_[33] ;
  wire \d1_din_reg_n_0_[34] ;
  wire \d1_din_reg_n_0_[35] ;
  wire \d1_din_reg_n_0_[36] ;
  wire \d1_din_reg_n_0_[37] ;
  wire \d1_din_reg_n_0_[38] ;
  wire \d1_din_reg_n_0_[39] ;
  wire \d1_din_reg_n_0_[3] ;
  wire \d1_din_reg_n_0_[40] ;
  wire \d1_din_reg_n_0_[41] ;
  wire \d1_din_reg_n_0_[42] ;
  wire \d1_din_reg_n_0_[43] ;
  wire \d1_din_reg_n_0_[44] ;
  wire \d1_din_reg_n_0_[45] ;
  wire \d1_din_reg_n_0_[46] ;
  wire \d1_din_reg_n_0_[47] ;
  wire \d1_din_reg_n_0_[48] ;
  wire \d1_din_reg_n_0_[49] ;
  wire \d1_din_reg_n_0_[4] ;
  wire \d1_din_reg_n_0_[50] ;
  wire \d1_din_reg_n_0_[51] ;
  wire \d1_din_reg_n_0_[5] ;
  wire \d1_din_reg_n_0_[6] ;
  wire \d1_din_reg_n_0_[7] ;
  wire \d1_din_reg_n_0_[8] ;
  wire \d1_din_reg_n_0_[9] ;
  wire [50:0]d1_dout;
  wire d1_we_i_1_n_0;
  wire d1_we_reg_n_0;
  wire [51:0]d2_din;
  wire [51:13]d2_dout;
  wire [51:0]d3_din;
  wire \d3_din[51]_i_1_n_0 ;
  wire [51:0]\d3_din_reg[51]_0 ;
  wire [0:0]d3_dout;
  wire [9:0]d3s_addr1_in;
  wire \d3s_addr[9]_i_1_n_0 ;
  wire \d3s_addr[9]_i_3_n_0 ;
  wire \d3s_addr_reg_n_0_[0] ;
  wire \d3s_addr_reg_n_0_[1] ;
  wire \d3s_addr_reg_n_0_[2] ;
  wire \d3s_addr_reg_n_0_[3] ;
  wire \d3s_addr_reg_n_0_[4] ;
  wire \d3s_addr_reg_n_0_[5] ;
  wire \d3s_addr_reg_n_0_[6] ;
  wire \d3s_addr_reg_n_0_[7] ;
  wire \d3s_addr_reg_n_0_[8] ;
  wire \d3s_addr_reg_n_0_[9] ;
  wire \d3s_din[0]_i_1_n_0 ;
  wire \d3s_din[10]_i_1_n_0 ;
  wire \d3s_din[11]_i_1_n_0 ;
  wire \d3s_din[12]_i_1_n_0 ;
  wire \d3s_din[13]_i_1_n_0 ;
  wire \d3s_din[14]_i_1_n_0 ;
  wire \d3s_din[15]_i_1_n_0 ;
  wire \d3s_din[16]_i_1_n_0 ;
  wire \d3s_din[17]_i_1_n_0 ;
  wire \d3s_din[18]_i_1_n_0 ;
  wire \d3s_din[19]_i_1_n_0 ;
  wire \d3s_din[1]_i_1_n_0 ;
  wire \d3s_din[20]_i_1_n_0 ;
  wire \d3s_din[21]_i_1_n_0 ;
  wire \d3s_din[22]_i_1_n_0 ;
  wire \d3s_din[23]_i_1_n_0 ;
  wire \d3s_din[24]_i_1_n_0 ;
  wire \d3s_din[25]_i_1_n_0 ;
  wire \d3s_din[26]_i_1_n_0 ;
  wire \d3s_din[27]_i_1_n_0 ;
  wire \d3s_din[28]_i_1_n_0 ;
  wire \d3s_din[29]_i_1_n_0 ;
  wire \d3s_din[2]_i_1_n_0 ;
  wire \d3s_din[30]_i_1_n_0 ;
  wire \d3s_din[31]_i_1_n_0 ;
  wire \d3s_din[32]_i_1_n_0 ;
  wire \d3s_din[33]_i_1_n_0 ;
  wire \d3s_din[34]_i_1_n_0 ;
  wire \d3s_din[35]_i_1_n_0 ;
  wire \d3s_din[36]_i_1_n_0 ;
  wire \d3s_din[37]_i_1_n_0 ;
  wire \d3s_din[38]_i_1_n_0 ;
  wire \d3s_din[39]_i_1_n_0 ;
  wire \d3s_din[3]_i_1_n_0 ;
  wire \d3s_din[40]_i_1_n_0 ;
  wire \d3s_din[41]_i_1_n_0 ;
  wire \d3s_din[42]_i_1_n_0 ;
  wire \d3s_din[43]_i_1_n_0 ;
  wire \d3s_din[44]_i_1_n_0 ;
  wire \d3s_din[45]_i_1_n_0 ;
  wire \d3s_din[46]_i_1_n_0 ;
  wire \d3s_din[47]_i_1_n_0 ;
  wire \d3s_din[4]_i_1_n_0 ;
  wire \d3s_din[51]_i_1_n_0 ;
  wire \d3s_din[5]_i_1_n_0 ;
  wire \d3s_din[6]_i_1_n_0 ;
  wire \d3s_din[7]_i_1_n_0 ;
  wire \d3s_din[8]_i_1_n_0 ;
  wire \d3s_din[9]_i_1_n_0 ;
  wire \d3s_din_reg_n_0_[0] ;
  wire \d3s_din_reg_n_0_[10] ;
  wire \d3s_din_reg_n_0_[11] ;
  wire \d3s_din_reg_n_0_[12] ;
  wire \d3s_din_reg_n_0_[13] ;
  wire \d3s_din_reg_n_0_[14] ;
  wire \d3s_din_reg_n_0_[15] ;
  wire \d3s_din_reg_n_0_[16] ;
  wire \d3s_din_reg_n_0_[17] ;
  wire \d3s_din_reg_n_0_[18] ;
  wire \d3s_din_reg_n_0_[19] ;
  wire \d3s_din_reg_n_0_[1] ;
  wire \d3s_din_reg_n_0_[20] ;
  wire \d3s_din_reg_n_0_[21] ;
  wire \d3s_din_reg_n_0_[22] ;
  wire \d3s_din_reg_n_0_[23] ;
  wire \d3s_din_reg_n_0_[24] ;
  wire \d3s_din_reg_n_0_[25] ;
  wire \d3s_din_reg_n_0_[26] ;
  wire \d3s_din_reg_n_0_[27] ;
  wire \d3s_din_reg_n_0_[28] ;
  wire \d3s_din_reg_n_0_[29] ;
  wire \d3s_din_reg_n_0_[2] ;
  wire \d3s_din_reg_n_0_[30] ;
  wire \d3s_din_reg_n_0_[31] ;
  wire \d3s_din_reg_n_0_[32] ;
  wire \d3s_din_reg_n_0_[33] ;
  wire \d3s_din_reg_n_0_[34] ;
  wire \d3s_din_reg_n_0_[35] ;
  wire \d3s_din_reg_n_0_[36] ;
  wire \d3s_din_reg_n_0_[37] ;
  wire \d3s_din_reg_n_0_[38] ;
  wire \d3s_din_reg_n_0_[39] ;
  wire \d3s_din_reg_n_0_[3] ;
  wire \d3s_din_reg_n_0_[40] ;
  wire \d3s_din_reg_n_0_[41] ;
  wire \d3s_din_reg_n_0_[42] ;
  wire \d3s_din_reg_n_0_[43] ;
  wire \d3s_din_reg_n_0_[44] ;
  wire \d3s_din_reg_n_0_[45] ;
  wire \d3s_din_reg_n_0_[46] ;
  wire \d3s_din_reg_n_0_[47] ;
  wire \d3s_din_reg_n_0_[48] ;
  wire \d3s_din_reg_n_0_[49] ;
  wire \d3s_din_reg_n_0_[4] ;
  wire \d3s_din_reg_n_0_[50] ;
  wire \d3s_din_reg_n_0_[51] ;
  wire \d3s_din_reg_n_0_[5] ;
  wire \d3s_din_reg_n_0_[6] ;
  wire \d3s_din_reg_n_0_[7] ;
  wire \d3s_din_reg_n_0_[8] ;
  wire \d3s_din_reg_n_0_[9] ;
  wire d3s_we_i_1_n_0;
  wire d3s_we_reg_n_0;
  wire i__carry__0_i_1__6_n_0;
  wire i__carry__0_i_1_n_0;
  wire i__carry__0_i_2__6_n_0;
  wire i__carry__0_i_2__7_n_0;
  wire i__carry__0_i_3__4_n_0;
  wire i__carry__0_i_4__6_n_0;
  wire i__carry__1_i_1_n_0;
  wire i__carry_i_1__0_n_0;
  wire i__carry_i_1__6_n_0;
  wire i__carry_i_2__8_n_0;
  wire i__carry_i_2_n_0;
  wire i__carry_i_3__8_n_0;
  wire i__carry_i_3_n_0;
  wire i__carry_i_4__0_n_0;
  wire i__carry_i_4__2_n_0;
  wire i__carry_i_5_n_0;
  wire i__carry_i_6_n_0;
  wire i__carry_i_7_n_0;
  wire i__carry_i_8__3_n_0;
  wire [9:1]in20;
  wire \load_cnt[4]_i_1__0_n_0 ;
  wire \load_cnt[9]_i_1_n_0 ;
  wire \load_cnt[9]_i_3_n_0 ;
  wire [9:0]load_cnt__0;
  wire \load_cnt_reg_n_0_[0] ;
  wire \load_cnt_reg_n_0_[1] ;
  wire \load_cnt_reg_n_0_[2] ;
  wire \load_cnt_reg_n_0_[3] ;
  wire \load_cnt_reg_n_0_[4] ;
  wire \load_cnt_reg_n_0_[5] ;
  wire \load_cnt_reg_n_0_[6] ;
  wire \load_cnt_reg_n_0_[7] ;
  wire \load_cnt_reg_n_0_[8] ;
  wire \load_cnt_reg_n_0_[9] ;
  wire \n_idx[0]_i_1_n_0 ;
  wire \n_idx[1]_i_1_n_0 ;
  wire \n_idx[2]_i_1_n_0 ;
  wire \n_idx[3]_i_1_n_0 ;
  wire \n_idx[4]_i_1_n_0 ;
  wire \n_idx[5]_i_1__0_n_0 ;
  wire \n_idx[5]_i_2_n_0 ;
  wire \n_idx[6]_i_1__0_n_0 ;
  wire \n_idx[7]_i_1__0_n_0 ;
  wire \n_idx[7]_i_2_n_0 ;
  wire \n_idx[8]_i_1_n_0 ;
  wire \n_idx[8]_i_2_n_0 ;
  wire \n_idx[8]_i_3_n_0 ;
  wire \n_idx[9]_i_1_n_0 ;
  wire \n_idx[9]_i_2_n_0 ;
  wire \n_idx[9]_i_3__0_n_0 ;
  wire \n_idx[9]_i_4_n_0 ;
  wire \n_idx_reg_n_0_[0] ;
  wire \n_idx_reg_n_0_[1] ;
  wire \n_idx_reg_n_0_[2] ;
  wire \n_idx_reg_n_0_[3] ;
  wire \n_idx_reg_n_0_[4] ;
  wire \n_idx_reg_n_0_[5] ;
  wire \n_idx_reg_n_0_[6] ;
  wire \n_idx_reg_n_0_[7] ;
  wire \n_idx_reg_n_0_[8] ;
  wire \n_idx_reg_n_0_[9] ;
  wire \neg_d10_inferred__0/i__carry__0_n_3 ;
  wire \neg_d10_inferred__0/i__carry_n_0 ;
  wire \neg_d10_inferred__0/i__carry_n_1 ;
  wire \neg_d10_inferred__0/i__carry_n_2 ;
  wire \neg_d10_inferred__0/i__carry_n_3 ;
  wire neg_d1_i_1_n_0;
  wire neg_d1_i_2_n_0;
  wire neg_d1_reg_n_0;
  wire neg_d2_i_1_n_0;
  wire neg_d2_reg_n_0;
  wire push_pulse;
  wire \reg_control_reg[1]_rep__0 ;
  wire rel_valid_w;
  wire s_axi_aclk;
  wire s_axi_aresetn;
  wire sgn_d1_i_1_n_0;
  wire sgn_d1_i_2_n_0;
  wire sgn_d1_i_3_n_0;
  wire sgn_d1_reg_n_0;
  wire sgn_d2_i_1_n_0;
  wire sgn_d2_reg_n_0;
  wire [2:0]state;
  wire [3:0]tap_req;
  wire \tap_req[3]_i_1_n_0 ;
  wire \tap_req[3]_i_3_n_0 ;
  wire \tap_req[3]_i_4_n_0 ;
  wire \tap_req_reg_n_0_[0] ;
  wire \tap_req_reg_n_0_[1] ;
  wire \tap_req_reg_n_0_[2] ;
  wire \tap_req_reg_n_0_[3] ;
  wire u_d1_mem_n_100;
  wire u_d1_mem_n_101;
  wire u_d1_mem_n_102;
  wire u_d1_mem_n_103;
  wire u_d1_mem_n_104;
  wire u_d1_mem_n_105;
  wire u_d1_mem_n_3;
  wire u_d1_mem_n_4;
  wire u_d1_mem_n_5;
  wire u_d1_mem_n_58;
  wire u_d1_mem_n_59;
  wire u_d1_mem_n_6;
  wire u_d1_mem_n_60;
  wire u_d1_mem_n_61;
  wire u_d1_mem_n_62;
  wire u_d1_mem_n_63;
  wire u_d1_mem_n_64;
  wire u_d1_mem_n_65;
  wire u_d1_mem_n_66;
  wire u_d1_mem_n_67;
  wire u_d1_mem_n_68;
  wire u_d1_mem_n_69;
  wire u_d1_mem_n_70;
  wire u_d1_mem_n_71;
  wire u_d1_mem_n_72;
  wire u_d1_mem_n_73;
  wire u_d1_mem_n_74;
  wire u_d1_mem_n_75;
  wire u_d1_mem_n_76;
  wire u_d1_mem_n_77;
  wire u_d1_mem_n_78;
  wire u_d1_mem_n_79;
  wire u_d1_mem_n_80;
  wire u_d1_mem_n_81;
  wire u_d1_mem_n_82;
  wire u_d1_mem_n_83;
  wire u_d1_mem_n_84;
  wire u_d1_mem_n_85;
  wire u_d1_mem_n_86;
  wire u_d1_mem_n_87;
  wire u_d1_mem_n_88;
  wire u_d1_mem_n_89;
  wire u_d1_mem_n_90;
  wire u_d1_mem_n_91;
  wire u_d1_mem_n_92;
  wire u_d1_mem_n_93;
  wire u_d1_mem_n_94;
  wire u_d1_mem_n_95;
  wire u_d1_mem_n_96;
  wire u_d1_mem_n_97;
  wire u_d1_mem_n_98;
  wire u_d1_mem_n_99;
  wire u_d2_mem_n_5;
  wire u_d3_mem_n_0;
  wire u_d3_mem_n_1;
  wire u_d3_mem_n_10;
  wire u_d3_mem_n_100;
  wire u_d3_mem_n_101;
  wire u_d3_mem_n_102;
  wire u_d3_mem_n_103;
  wire u_d3_mem_n_104;
  wire u_d3_mem_n_105;
  wire u_d3_mem_n_106;
  wire u_d3_mem_n_107;
  wire u_d3_mem_n_108;
  wire u_d3_mem_n_11;
  wire u_d3_mem_n_12;
  wire u_d3_mem_n_13;
  wire u_d3_mem_n_14;
  wire u_d3_mem_n_15;
  wire u_d3_mem_n_16;
  wire u_d3_mem_n_17;
  wire u_d3_mem_n_18;
  wire u_d3_mem_n_19;
  wire u_d3_mem_n_2;
  wire u_d3_mem_n_20;
  wire u_d3_mem_n_21;
  wire u_d3_mem_n_22;
  wire u_d3_mem_n_23;
  wire u_d3_mem_n_24;
  wire u_d3_mem_n_25;
  wire u_d3_mem_n_26;
  wire u_d3_mem_n_27;
  wire u_d3_mem_n_28;
  wire u_d3_mem_n_29;
  wire u_d3_mem_n_3;
  wire u_d3_mem_n_30;
  wire u_d3_mem_n_31;
  wire u_d3_mem_n_32;
  wire u_d3_mem_n_33;
  wire u_d3_mem_n_34;
  wire u_d3_mem_n_35;
  wire u_d3_mem_n_36;
  wire u_d3_mem_n_37;
  wire u_d3_mem_n_38;
  wire u_d3_mem_n_39;
  wire u_d3_mem_n_40;
  wire u_d3_mem_n_41;
  wire u_d3_mem_n_42;
  wire u_d3_mem_n_43;
  wire u_d3_mem_n_44;
  wire u_d3_mem_n_45;
  wire u_d3_mem_n_46;
  wire u_d3_mem_n_47;
  wire u_d3_mem_n_48;
  wire u_d3_mem_n_49;
  wire u_d3_mem_n_5;
  wire u_d3_mem_n_50;
  wire u_d3_mem_n_51;
  wire u_d3_mem_n_52;
  wire u_d3_mem_n_53;
  wire u_d3_mem_n_54;
  wire u_d3_mem_n_55;
  wire u_d3_mem_n_56;
  wire u_d3_mem_n_57;
  wire u_d3_mem_n_58;
  wire u_d3_mem_n_59;
  wire u_d3_mem_n_6;
  wire u_d3_mem_n_60;
  wire u_d3_mem_n_61;
  wire u_d3_mem_n_62;
  wire u_d3_mem_n_63;
  wire u_d3_mem_n_64;
  wire u_d3_mem_n_65;
  wire u_d3_mem_n_66;
  wire u_d3_mem_n_67;
  wire u_d3_mem_n_68;
  wire u_d3_mem_n_69;
  wire u_d3_mem_n_7;
  wire u_d3_mem_n_70;
  wire u_d3_mem_n_71;
  wire u_d3_mem_n_72;
  wire u_d3_mem_n_73;
  wire u_d3_mem_n_74;
  wire u_d3_mem_n_75;
  wire u_d3_mem_n_76;
  wire u_d3_mem_n_77;
  wire u_d3_mem_n_78;
  wire u_d3_mem_n_79;
  wire u_d3_mem_n_8;
  wire u_d3_mem_n_80;
  wire u_d3_mem_n_81;
  wire u_d3_mem_n_82;
  wire u_d3_mem_n_83;
  wire u_d3_mem_n_84;
  wire u_d3_mem_n_85;
  wire u_d3_mem_n_86;
  wire u_d3_mem_n_87;
  wire u_d3_mem_n_88;
  wire u_d3_mem_n_89;
  wire u_d3_mem_n_9;
  wire u_d3_mem_n_90;
  wire u_d3_mem_n_91;
  wire u_d3_mem_n_92;
  wire u_d3_mem_n_93;
  wire u_d3_mem_n_94;
  wire u_d3_mem_n_95;
  wire u_d3_mem_n_96;
  wire u_d3_mem_n_97;
  wire u_d3_mem_n_98;
  wire u_d3_mem_n_99;
  wire u_d3s_mem_n_0;
  wire u_d3s_mem_n_1;
  wire u_d3s_mem_n_100;
  wire u_d3s_mem_n_101;
  wire u_d3s_mem_n_102;
  wire u_d3s_mem_n_103;
  wire u_d3s_mem_n_104;
  wire u_d3s_mem_n_105;
  wire u_d3s_mem_n_106;
  wire u_d3s_mem_n_107;
  wire u_d3s_mem_n_108;
  wire u_d3s_mem_n_12;
  wire u_d3s_mem_n_13;
  wire u_d3s_mem_n_14;
  wire u_d3s_mem_n_15;
  wire u_d3s_mem_n_16;
  wire u_d3s_mem_n_17;
  wire u_d3s_mem_n_18;
  wire u_d3s_mem_n_19;
  wire u_d3s_mem_n_2;
  wire u_d3s_mem_n_20;
  wire u_d3s_mem_n_21;
  wire u_d3s_mem_n_22;
  wire u_d3s_mem_n_23;
  wire u_d3s_mem_n_24;
  wire u_d3s_mem_n_25;
  wire u_d3s_mem_n_26;
  wire u_d3s_mem_n_27;
  wire u_d3s_mem_n_28;
  wire u_d3s_mem_n_29;
  wire u_d3s_mem_n_3;
  wire u_d3s_mem_n_30;
  wire u_d3s_mem_n_31;
  wire u_d3s_mem_n_32;
  wire u_d3s_mem_n_33;
  wire u_d3s_mem_n_34;
  wire u_d3s_mem_n_35;
  wire u_d3s_mem_n_36;
  wire u_d3s_mem_n_37;
  wire u_d3s_mem_n_38;
  wire u_d3s_mem_n_39;
  wire u_d3s_mem_n_4;
  wire u_d3s_mem_n_40;
  wire u_d3s_mem_n_41;
  wire u_d3s_mem_n_42;
  wire u_d3s_mem_n_43;
  wire u_d3s_mem_n_44;
  wire u_d3s_mem_n_45;
  wire u_d3s_mem_n_46;
  wire u_d3s_mem_n_47;
  wire u_d3s_mem_n_48;
  wire u_d3s_mem_n_49;
  wire u_d3s_mem_n_5;
  wire u_d3s_mem_n_50;
  wire u_d3s_mem_n_51;
  wire u_d3s_mem_n_52;
  wire u_d3s_mem_n_53;
  wire u_d3s_mem_n_54;
  wire u_d3s_mem_n_55;
  wire u_d3s_mem_n_56;
  wire u_d3s_mem_n_57;
  wire u_d3s_mem_n_58;
  wire u_d3s_mem_n_59;
  wire u_d3s_mem_n_6;
  wire u_d3s_mem_n_60;
  wire u_d3s_mem_n_61;
  wire u_d3s_mem_n_62;
  wire u_d3s_mem_n_63;
  wire u_d3s_mem_n_64;
  wire u_d3s_mem_n_65;
  wire u_d3s_mem_n_66;
  wire u_d3s_mem_n_67;
  wire u_d3s_mem_n_68;
  wire u_d3s_mem_n_69;
  wire u_d3s_mem_n_7;
  wire u_d3s_mem_n_70;
  wire u_d3s_mem_n_71;
  wire u_d3s_mem_n_72;
  wire u_d3s_mem_n_73;
  wire u_d3s_mem_n_74;
  wire u_d3s_mem_n_75;
  wire u_d3s_mem_n_76;
  wire u_d3s_mem_n_77;
  wire u_d3s_mem_n_78;
  wire u_d3s_mem_n_79;
  wire u_d3s_mem_n_80;
  wire u_d3s_mem_n_81;
  wire u_d3s_mem_n_82;
  wire u_d3s_mem_n_83;
  wire u_d3s_mem_n_84;
  wire u_d3s_mem_n_85;
  wire u_d3s_mem_n_86;
  wire u_d3s_mem_n_87;
  wire u_d3s_mem_n_88;
  wire u_d3s_mem_n_89;
  wire u_d3s_mem_n_90;
  wire u_d3s_mem_n_91;
  wire u_d3s_mem_n_92;
  wire u_d3s_mem_n_93;
  wire u_d3s_mem_n_94;
  wire u_d3s_mem_n_95;
  wire u_d3s_mem_n_96;
  wire u_d3s_mem_n_97;
  wire u_d3s_mem_n_98;
  wire u_d3s_mem_n_99;
  wire [3:3]\NLW_acc1_inferred__0/i__carry__11_CO_UNCONNECTED ;
  wire [0:0]\NLW_acc1_inferred__1/i__carry_O_UNCONNECTED ;
  wire [3:3]\NLW_acc1_inferred__1/i__carry__11_CO_UNCONNECTED ;
  wire [3:3]\NLW_acc1_inferred__2/i__carry__11_CO_UNCONNECTED ;
  wire [0:0]\NLW_acc1_inferred__3/i__carry_O_UNCONNECTED ;
  wire [3:3]\NLW_acc1_inferred__3/i__carry__11_CO_UNCONNECTED ;
  wire [3:0]\NLW_buf_addr1_inferred__0/i__carry__1_CO_UNCONNECTED ;
  wire [3:1]\NLW_buf_addr1_inferred__0/i__carry__1_O_UNCONNECTED ;
  wire [1:0]NLW_c1_rescaled0_carry_O_UNCONNECTED;
  wire [3:2]NLW_c1_rescaled0_carry__8_CO_UNCONNECTED;
  wire [3:3]NLW_c1_rescaled0_carry__8_O_UNCONNECTED;
  wire [3:0]NLW_c1_signed1_carry_O_UNCONNECTED;
  wire [3:0]NLW_c1_signed1_carry__0_O_UNCONNECTED;
  wire [3:0]NLW_c1_signed1_carry__1_O_UNCONNECTED;
  wire [3:3]NLW_c1_signed1_carry__11_CO_UNCONNECTED;
  wire [0:0]NLW_c1_signed1_carry__2_O_UNCONNECTED;
  wire [1:0]NLW_c2_rescaled0_carry_O_UNCONNECTED;
  wire [3:2]NLW_c2_rescaled0_carry__8_CO_UNCONNECTED;
  wire [3:3]NLW_c2_rescaled0_carry__8_O_UNCONNECTED;
  wire [3:0]\NLW_neg_d10_inferred__0/i__carry_O_UNCONNECTED ;
  wire [3:1]\NLW_neg_d10_inferred__0/i__carry__0_CO_UNCONNECTED ;
  wire [3:0]\NLW_neg_d10_inferred__0/i__carry__0_O_UNCONNECTED ;

  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C1_rel_out[0]_i_1 
       (.I0(c1_rescaled0[15]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(\d1_din_reg[51]_0 [0]),
        .O(C1_rel_out1_out[0]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C1_rel_out[10]_i_1 
       (.I0(c1_rescaled0[25]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(\d1_din_reg[51]_0 [10]),
        .O(C1_rel_out1_out[10]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C1_rel_out[11]_i_1 
       (.I0(c1_rescaled0[26]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(\d1_din_reg[51]_0 [11]),
        .O(C1_rel_out1_out[11]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C1_rel_out[12]_i_1 
       (.I0(c1_rescaled0[27]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(\d1_din_reg[51]_0 [12]),
        .O(C1_rel_out1_out[12]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C1_rel_out[13]_i_1 
       (.I0(c1_rescaled0[28]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(\d1_din_reg[51]_0 [13]),
        .O(C1_rel_out1_out[13]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C1_rel_out[14]_i_1 
       (.I0(c1_rescaled0[29]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(\d1_din_reg[51]_0 [14]),
        .O(C1_rel_out1_out[14]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C1_rel_out[15]_i_1 
       (.I0(c1_rescaled0[30]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(\d1_din_reg[51]_0 [15]),
        .O(C1_rel_out1_out[15]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C1_rel_out[16]_i_1 
       (.I0(c1_rescaled0[31]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(\d1_din_reg[51]_0 [16]),
        .O(C1_rel_out1_out[16]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C1_rel_out[17]_i_1 
       (.I0(c1_rescaled0[32]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(\d1_din_reg[51]_0 [17]),
        .O(C1_rel_out1_out[17]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C1_rel_out[18]_i_1 
       (.I0(c1_rescaled0[33]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(\d1_din_reg[51]_0 [18]),
        .O(C1_rel_out1_out[18]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C1_rel_out[19]_i_1 
       (.I0(c1_rescaled0[34]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(\d1_din_reg[51]_0 [19]),
        .O(C1_rel_out1_out[19]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C1_rel_out[1]_i_1 
       (.I0(c1_rescaled0[16]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(\d1_din_reg[51]_0 [1]),
        .O(C1_rel_out1_out[1]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C1_rel_out[20]_i_1 
       (.I0(c1_rescaled0[35]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(\d1_din_reg[51]_0 [20]),
        .O(C1_rel_out1_out[20]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C1_rel_out[21]_i_1 
       (.I0(c1_rescaled0[36]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(\d1_din_reg[51]_0 [21]),
        .O(C1_rel_out1_out[21]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C1_rel_out[22]_i_1 
       (.I0(c1_rescaled0[37]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(\d1_din_reg[51]_0 [22]),
        .O(C1_rel_out1_out[22]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C1_rel_out[23]_i_1 
       (.I0(c1_rescaled0[38]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(\d1_din_reg[51]_0 [23]),
        .O(C1_rel_out1_out[23]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C1_rel_out[24]_i_1 
       (.I0(c1_rescaled0[39]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(\d1_din_reg[51]_0 [24]),
        .O(C1_rel_out1_out[24]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C1_rel_out[25]_i_1 
       (.I0(c1_rescaled0[40]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(\d1_din_reg[51]_0 [25]),
        .O(C1_rel_out1_out[25]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C1_rel_out[26]_i_1 
       (.I0(c1_rescaled0[41]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(\d1_din_reg[51]_0 [26]),
        .O(C1_rel_out1_out[26]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C1_rel_out[27]_i_1 
       (.I0(c1_rescaled0[42]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(\d1_din_reg[51]_0 [27]),
        .O(C1_rel_out1_out[27]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C1_rel_out[28]_i_1 
       (.I0(c1_rescaled0[43]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(\d1_din_reg[51]_0 [28]),
        .O(C1_rel_out1_out[28]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C1_rel_out[29]_i_1 
       (.I0(c1_rescaled0[44]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(\d1_din_reg[51]_0 [29]),
        .O(C1_rel_out1_out[29]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C1_rel_out[2]_i_1 
       (.I0(c1_rescaled0[17]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(\d1_din_reg[51]_0 [2]),
        .O(C1_rel_out1_out[2]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C1_rel_out[30]_i_1 
       (.I0(c1_rescaled0[45]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(\d1_din_reg[51]_0 [30]),
        .O(C1_rel_out1_out[30]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C1_rel_out[31]_i_1 
       (.I0(c1_rescaled0[46]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(\d1_din_reg[51]_0 [31]),
        .O(C1_rel_out1_out[31]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C1_rel_out[32]_i_1 
       (.I0(c1_rescaled0[47]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(\d1_din_reg[51]_0 [32]),
        .O(C1_rel_out1_out[32]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C1_rel_out[33]_i_1 
       (.I0(c1_rescaled0[48]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(\d1_din_reg[51]_0 [33]),
        .O(C1_rel_out1_out[33]));
  (* SOFT_HLUTNM = "soft_lutpair76" *) 
  LUT3 #(
    .INIT(8'h82)) 
    \C1_rel_out[37]_i_1 
       (.I0(\d1_din_reg[51]_0 [37]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C1_rel_out[37]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair76" *) 
  LUT3 #(
    .INIT(8'h82)) 
    \C1_rel_out[38]_i_1 
       (.I0(\d1_din_reg[51]_0 [38]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C1_rel_out[38]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair75" *) 
  LUT3 #(
    .INIT(8'h82)) 
    \C1_rel_out[39]_i_1 
       (.I0(\d1_din_reg[51]_0 [39]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C1_rel_out[39]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C1_rel_out[3]_i_1 
       (.I0(c1_rescaled0[18]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(\d1_din_reg[51]_0 [3]),
        .O(C1_rel_out1_out[3]));
  (* SOFT_HLUTNM = "soft_lutpair75" *) 
  LUT3 #(
    .INIT(8'h82)) 
    \C1_rel_out[40]_i_1 
       (.I0(\d1_din_reg[51]_0 [40]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C1_rel_out[40]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair74" *) 
  LUT3 #(
    .INIT(8'h82)) 
    \C1_rel_out[41]_i_1 
       (.I0(\d1_din_reg[51]_0 [41]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C1_rel_out[41]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair74" *) 
  LUT3 #(
    .INIT(8'h82)) 
    \C1_rel_out[42]_i_1 
       (.I0(\d1_din_reg[51]_0 [42]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C1_rel_out[42]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair73" *) 
  LUT3 #(
    .INIT(8'h82)) 
    \C1_rel_out[43]_i_1 
       (.I0(\d1_din_reg[51]_0 [43]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C1_rel_out[43]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair73" *) 
  LUT3 #(
    .INIT(8'h82)) 
    \C1_rel_out[44]_i_1 
       (.I0(\d1_din_reg[51]_0 [44]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C1_rel_out[44]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair72" *) 
  LUT3 #(
    .INIT(8'h82)) 
    \C1_rel_out[45]_i_1 
       (.I0(\d1_din_reg[51]_0 [45]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C1_rel_out[45]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair72" *) 
  LUT3 #(
    .INIT(8'h82)) 
    \C1_rel_out[46]_i_1 
       (.I0(\d1_din_reg[51]_0 [46]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C1_rel_out[46]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair71" *) 
  LUT3 #(
    .INIT(8'h82)) 
    \C1_rel_out[47]_i_1 
       (.I0(\d1_din_reg[51]_0 [47]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C1_rel_out[47]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair71" *) 
  LUT3 #(
    .INIT(8'h82)) 
    \C1_rel_out[48]_i_1 
       (.I0(\d1_din_reg[51]_0 [48]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C1_rel_out[48]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair70" *) 
  LUT3 #(
    .INIT(8'h82)) 
    \C1_rel_out[49]_i_1 
       (.I0(\d1_din_reg[51]_0 [49]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C1_rel_out[49]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C1_rel_out[4]_i_1 
       (.I0(c1_rescaled0[19]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(\d1_din_reg[51]_0 [4]),
        .O(C1_rel_out1_out[4]));
  (* SOFT_HLUTNM = "soft_lutpair70" *) 
  LUT3 #(
    .INIT(8'h82)) 
    \C1_rel_out[50]_i_1 
       (.I0(\d1_din_reg[51]_0 [50]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C1_rel_out[50]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF08FF00000800)) 
    \C1_rel_out[51]_i_1 
       (.I0(state[1]),
        .I1(state[2]),
        .I2(state[0]),
        .I3(\C2_rel_out_reg[36]_1 ),
        .I4(\C2_rel_out_reg[36]_0 ),
        .I5(push_pulse),
        .O(\C1_rel_out[51]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair69" *) 
  LUT3 #(
    .INIT(8'h82)) 
    \C1_rel_out[51]_i_2 
       (.I0(\d1_din_reg[51]_0 [51]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C1_rel_out[51]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C1_rel_out[5]_i_1 
       (.I0(c1_rescaled0[20]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(\d1_din_reg[51]_0 [5]),
        .O(C1_rel_out1_out[5]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C1_rel_out[6]_i_1 
       (.I0(c1_rescaled0[21]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(\d1_din_reg[51]_0 [6]),
        .O(C1_rel_out1_out[6]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C1_rel_out[7]_i_1 
       (.I0(c1_rescaled0[22]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(\d1_din_reg[51]_0 [7]),
        .O(C1_rel_out1_out[7]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C1_rel_out[8]_i_1 
       (.I0(c1_rescaled0[23]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(\d1_din_reg[51]_0 [8]),
        .O(C1_rel_out1_out[8]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C1_rel_out[9]_i_1 
       (.I0(c1_rescaled0[24]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(\d1_din_reg[51]_0 [9]),
        .O(C1_rel_out1_out[9]));
  FDRE \C1_rel_out_reg[0] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C1_rel_out1_out[0]),
        .Q(\C1_rel_out_reg[51]_0 [0]),
        .R(SR));
  FDRE \C1_rel_out_reg[10] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C1_rel_out1_out[10]),
        .Q(\C1_rel_out_reg[51]_0 [10]),
        .R(SR));
  FDRE \C1_rel_out_reg[11] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C1_rel_out1_out[11]),
        .Q(\C1_rel_out_reg[51]_0 [11]),
        .R(SR));
  FDRE \C1_rel_out_reg[12] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C1_rel_out1_out[12]),
        .Q(\C1_rel_out_reg[51]_0 [12]),
        .R(SR));
  FDRE \C1_rel_out_reg[13] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C1_rel_out1_out[13]),
        .Q(\C1_rel_out_reg[51]_0 [13]),
        .R(SR));
  FDRE \C1_rel_out_reg[14] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C1_rel_out1_out[14]),
        .Q(\C1_rel_out_reg[51]_0 [14]),
        .R(SR));
  FDRE \C1_rel_out_reg[15] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C1_rel_out1_out[15]),
        .Q(\C1_rel_out_reg[51]_0 [15]),
        .R(SR));
  FDRE \C1_rel_out_reg[16] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C1_rel_out1_out[16]),
        .Q(\C1_rel_out_reg[51]_0 [16]),
        .R(SR));
  FDRE \C1_rel_out_reg[17] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C1_rel_out1_out[17]),
        .Q(\C1_rel_out_reg[51]_0 [17]),
        .R(SR));
  FDRE \C1_rel_out_reg[18] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C1_rel_out1_out[18]),
        .Q(\C1_rel_out_reg[51]_0 [18]),
        .R(SR));
  FDRE \C1_rel_out_reg[19] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C1_rel_out1_out[19]),
        .Q(\C1_rel_out_reg[51]_0 [19]),
        .R(SR));
  FDRE \C1_rel_out_reg[1] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C1_rel_out1_out[1]),
        .Q(\C1_rel_out_reg[51]_0 [1]),
        .R(SR));
  FDRE \C1_rel_out_reg[20] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C1_rel_out1_out[20]),
        .Q(\C1_rel_out_reg[51]_0 [20]),
        .R(SR));
  FDRE \C1_rel_out_reg[21] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C1_rel_out1_out[21]),
        .Q(\C1_rel_out_reg[51]_0 [21]),
        .R(SR));
  FDRE \C1_rel_out_reg[22] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C1_rel_out1_out[22]),
        .Q(\C1_rel_out_reg[51]_0 [22]),
        .R(SR));
  FDRE \C1_rel_out_reg[23] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C1_rel_out1_out[23]),
        .Q(\C1_rel_out_reg[51]_0 [23]),
        .R(SR));
  FDRE \C1_rel_out_reg[24] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C1_rel_out1_out[24]),
        .Q(\C1_rel_out_reg[51]_0 [24]),
        .R(SR));
  FDRE \C1_rel_out_reg[25] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C1_rel_out1_out[25]),
        .Q(\C1_rel_out_reg[51]_0 [25]),
        .R(SR));
  FDRE \C1_rel_out_reg[26] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C1_rel_out1_out[26]),
        .Q(\C1_rel_out_reg[51]_0 [26]),
        .R(SR));
  FDRE \C1_rel_out_reg[27] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C1_rel_out1_out[27]),
        .Q(\C1_rel_out_reg[51]_0 [27]),
        .R(SR));
  FDRE \C1_rel_out_reg[28] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C1_rel_out1_out[28]),
        .Q(\C1_rel_out_reg[51]_0 [28]),
        .R(SR));
  FDRE \C1_rel_out_reg[29] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C1_rel_out1_out[29]),
        .Q(\C1_rel_out_reg[51]_0 [29]),
        .R(SR));
  FDRE \C1_rel_out_reg[2] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C1_rel_out1_out[2]),
        .Q(\C1_rel_out_reg[51]_0 [2]),
        .R(SR));
  FDRE \C1_rel_out_reg[30] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C1_rel_out1_out[30]),
        .Q(\C1_rel_out_reg[51]_0 [30]),
        .R(SR));
  FDRE \C1_rel_out_reg[31] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C1_rel_out1_out[31]),
        .Q(\C1_rel_out_reg[51]_0 [31]),
        .R(SR));
  FDRE \C1_rel_out_reg[32] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C1_rel_out1_out[32]),
        .Q(\C1_rel_out_reg[51]_0 [32]),
        .R(SR));
  FDRE \C1_rel_out_reg[33] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C1_rel_out1_out[33]),
        .Q(\C1_rel_out_reg[51]_0 [33]),
        .R(SR));
  FDRE \C1_rel_out_reg[34] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C1_rel_out1_out[34]),
        .Q(\C1_rel_out_reg[51]_0 [34]),
        .R(SR));
  FDRE \C1_rel_out_reg[35] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C1_rel_out1_out[35]),
        .Q(\C1_rel_out_reg[51]_0 [35]),
        .R(SR));
  FDRE \C1_rel_out_reg[36] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C1_rel_out1_out[36]),
        .Q(\C1_rel_out_reg[51]_0 [36]),
        .R(SR));
  FDRE \C1_rel_out_reg[37] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(\C1_rel_out[37]_i_1_n_0 ),
        .Q(c1_rel_w[37]),
        .R(SR));
  FDRE \C1_rel_out_reg[38] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(\C1_rel_out[38]_i_1_n_0 ),
        .Q(c1_rel_w[38]),
        .R(SR));
  FDRE \C1_rel_out_reg[39] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(\C1_rel_out[39]_i_1_n_0 ),
        .Q(c1_rel_w[39]),
        .R(SR));
  FDRE \C1_rel_out_reg[3] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C1_rel_out1_out[3]),
        .Q(\C1_rel_out_reg[51]_0 [3]),
        .R(SR));
  FDRE \C1_rel_out_reg[40] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(\C1_rel_out[40]_i_1_n_0 ),
        .Q(c1_rel_w[40]),
        .R(SR));
  FDRE \C1_rel_out_reg[41] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(\C1_rel_out[41]_i_1_n_0 ),
        .Q(c1_rel_w[41]),
        .R(SR));
  FDRE \C1_rel_out_reg[42] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(\C1_rel_out[42]_i_1_n_0 ),
        .Q(c1_rel_w[42]),
        .R(SR));
  FDRE \C1_rel_out_reg[43] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(\C1_rel_out[43]_i_1_n_0 ),
        .Q(c1_rel_w[43]),
        .R(SR));
  FDRE \C1_rel_out_reg[44] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(\C1_rel_out[44]_i_1_n_0 ),
        .Q(c1_rel_w[44]),
        .R(SR));
  FDRE \C1_rel_out_reg[45] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(\C1_rel_out[45]_i_1_n_0 ),
        .Q(c1_rel_w[45]),
        .R(SR));
  FDRE \C1_rel_out_reg[46] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(\C1_rel_out[46]_i_1_n_0 ),
        .Q(c1_rel_w[46]),
        .R(SR));
  FDRE \C1_rel_out_reg[47] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(\C1_rel_out[47]_i_1_n_0 ),
        .Q(c1_rel_w[47]),
        .R(SR));
  FDRE \C1_rel_out_reg[48] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(\C1_rel_out[48]_i_1_n_0 ),
        .Q(c1_rel_w[48]),
        .R(SR));
  FDRE \C1_rel_out_reg[49] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(\C1_rel_out[49]_i_1_n_0 ),
        .Q(c1_rel_w[49]),
        .R(SR));
  FDRE \C1_rel_out_reg[4] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C1_rel_out1_out[4]),
        .Q(\C1_rel_out_reg[51]_0 [4]),
        .R(SR));
  FDRE \C1_rel_out_reg[50] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(\C1_rel_out[50]_i_1_n_0 ),
        .Q(c1_rel_w[50]),
        .R(SR));
  FDRE \C1_rel_out_reg[51] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(\C1_rel_out[51]_i_2_n_0 ),
        .Q(c1_rel_w[51]),
        .R(SR));
  FDRE \C1_rel_out_reg[5] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C1_rel_out1_out[5]),
        .Q(\C1_rel_out_reg[51]_0 [5]),
        .R(SR));
  FDRE \C1_rel_out_reg[6] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C1_rel_out1_out[6]),
        .Q(\C1_rel_out_reg[51]_0 [6]),
        .R(SR));
  FDRE \C1_rel_out_reg[7] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C1_rel_out1_out[7]),
        .Q(\C1_rel_out_reg[51]_0 [7]),
        .R(SR));
  FDRE \C1_rel_out_reg[8] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C1_rel_out1_out[8]),
        .Q(\C1_rel_out_reg[51]_0 [8]),
        .R(SR));
  FDRE \C1_rel_out_reg[9] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C1_rel_out1_out[9]),
        .Q(\C1_rel_out_reg[51]_0 [9]),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair37" *) 
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C2_rel_out[0]_i_1 
       (.I0(c2_rescaled0[15]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(D[0]),
        .O(C2_rel_out1_out[0]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C2_rel_out[10]_i_1 
       (.I0(c2_rescaled0[25]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(D[10]),
        .O(C2_rel_out1_out[10]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C2_rel_out[11]_i_1 
       (.I0(c2_rescaled0[26]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(D[11]),
        .O(C2_rel_out1_out[11]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C2_rel_out[12]_i_1 
       (.I0(c2_rescaled0[27]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(D[12]),
        .O(C2_rel_out1_out[12]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C2_rel_out[13]_i_1 
       (.I0(c2_rescaled0[28]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(D[13]),
        .O(C2_rel_out1_out[13]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C2_rel_out[14]_i_1 
       (.I0(c2_rescaled0[29]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(D[14]),
        .O(C2_rel_out1_out[14]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C2_rel_out[15]_i_1 
       (.I0(c2_rescaled0[30]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(D[15]),
        .O(C2_rel_out1_out[15]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C2_rel_out[16]_i_1 
       (.I0(c2_rescaled0[31]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(D[16]),
        .O(C2_rel_out1_out[16]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C2_rel_out[17]_i_1 
       (.I0(c2_rescaled0[32]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(D[17]),
        .O(C2_rel_out1_out[17]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C2_rel_out[18]_i_1 
       (.I0(c2_rescaled0[33]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(D[18]),
        .O(C2_rel_out1_out[18]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C2_rel_out[19]_i_1 
       (.I0(c2_rescaled0[34]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(D[19]),
        .O(C2_rel_out1_out[19]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C2_rel_out[1]_i_1 
       (.I0(c2_rescaled0[16]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(D[1]),
        .O(C2_rel_out1_out[1]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C2_rel_out[20]_i_1 
       (.I0(c2_rescaled0[35]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(D[20]),
        .O(C2_rel_out1_out[20]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C2_rel_out[21]_i_1 
       (.I0(c2_rescaled0[36]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(D[21]),
        .O(C2_rel_out1_out[21]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C2_rel_out[22]_i_1 
       (.I0(c2_rescaled0[37]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(D[22]),
        .O(C2_rel_out1_out[22]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C2_rel_out[23]_i_1 
       (.I0(c2_rescaled0[38]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(D[23]),
        .O(C2_rel_out1_out[23]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C2_rel_out[24]_i_1 
       (.I0(c2_rescaled0[39]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(D[24]),
        .O(C2_rel_out1_out[24]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C2_rel_out[25]_i_1 
       (.I0(c2_rescaled0[40]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(D[25]),
        .O(C2_rel_out1_out[25]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C2_rel_out[26]_i_1 
       (.I0(c2_rescaled0[41]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(D[26]),
        .O(C2_rel_out1_out[26]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C2_rel_out[27]_i_1 
       (.I0(c2_rescaled0[42]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(D[27]),
        .O(C2_rel_out1_out[27]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C2_rel_out[28]_i_1 
       (.I0(c2_rescaled0[43]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(D[28]),
        .O(C2_rel_out1_out[28]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C2_rel_out[29]_i_1 
       (.I0(c2_rescaled0[44]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(D[29]),
        .O(C2_rel_out1_out[29]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C2_rel_out[2]_i_1 
       (.I0(c2_rescaled0[17]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(D[2]),
        .O(C2_rel_out1_out[2]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C2_rel_out[30]_i_1 
       (.I0(c2_rescaled0[45]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(D[30]),
        .O(C2_rel_out1_out[30]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C2_rel_out[31]_i_1 
       (.I0(c2_rescaled0[46]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(D[31]),
        .O(C2_rel_out1_out[31]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C2_rel_out[32]_i_1 
       (.I0(c2_rescaled0[47]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(D[32]),
        .O(C2_rel_out1_out[32]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C2_rel_out[33]_i_1 
       (.I0(c2_rescaled0[48]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(D[33]),
        .O(C2_rel_out1_out[33]));
  LUT3 #(
    .INIT(8'h82)) 
    \C2_rel_out[37]_i_1 
       (.I0(D[37]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C2_rel_out[37]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair83" *) 
  LUT3 #(
    .INIT(8'h82)) 
    \C2_rel_out[38]_i_1 
       (.I0(D[38]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C2_rel_out[38]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair83" *) 
  LUT3 #(
    .INIT(8'h82)) 
    \C2_rel_out[39]_i_1 
       (.I0(D[39]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C2_rel_out[39]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C2_rel_out[3]_i_1 
       (.I0(c2_rescaled0[18]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(D[3]),
        .O(C2_rel_out1_out[3]));
  (* SOFT_HLUTNM = "soft_lutpair82" *) 
  LUT3 #(
    .INIT(8'h82)) 
    \C2_rel_out[40]_i_1 
       (.I0(D[40]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C2_rel_out[40]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair82" *) 
  LUT3 #(
    .INIT(8'h82)) 
    \C2_rel_out[41]_i_1 
       (.I0(D[41]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C2_rel_out[41]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair81" *) 
  LUT3 #(
    .INIT(8'h82)) 
    \C2_rel_out[42]_i_1 
       (.I0(D[42]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C2_rel_out[42]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair81" *) 
  LUT3 #(
    .INIT(8'h82)) 
    \C2_rel_out[43]_i_1 
       (.I0(D[43]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C2_rel_out[43]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair80" *) 
  LUT3 #(
    .INIT(8'h82)) 
    \C2_rel_out[44]_i_1 
       (.I0(D[44]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C2_rel_out[44]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair80" *) 
  LUT3 #(
    .INIT(8'h82)) 
    \C2_rel_out[45]_i_1 
       (.I0(D[45]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C2_rel_out[45]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair79" *) 
  LUT3 #(
    .INIT(8'h82)) 
    \C2_rel_out[46]_i_1 
       (.I0(D[46]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C2_rel_out[46]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair79" *) 
  LUT3 #(
    .INIT(8'h82)) 
    \C2_rel_out[47]_i_1 
       (.I0(D[47]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C2_rel_out[47]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair78" *) 
  LUT3 #(
    .INIT(8'h82)) 
    \C2_rel_out[48]_i_1 
       (.I0(D[48]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C2_rel_out[48]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair78" *) 
  LUT3 #(
    .INIT(8'h82)) 
    \C2_rel_out[49]_i_1 
       (.I0(D[49]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C2_rel_out[49]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C2_rel_out[4]_i_1 
       (.I0(c2_rescaled0[19]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(D[4]),
        .O(C2_rel_out1_out[4]));
  (* SOFT_HLUTNM = "soft_lutpair77" *) 
  LUT3 #(
    .INIT(8'h82)) 
    \C2_rel_out[50]_i_1 
       (.I0(D[50]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C2_rel_out[50]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair77" *) 
  LUT3 #(
    .INIT(8'h82)) 
    \C2_rel_out[51]_i_1 
       (.I0(D[51]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C2_rel_out[51]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C2_rel_out[5]_i_1 
       (.I0(c2_rescaled0[20]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(D[5]),
        .O(C2_rel_out1_out[5]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C2_rel_out[6]_i_1 
       (.I0(c2_rescaled0[21]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(D[6]),
        .O(C2_rel_out1_out[6]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C2_rel_out[7]_i_1 
       (.I0(c2_rescaled0[22]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(D[7]),
        .O(C2_rel_out1_out[7]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C2_rel_out[8]_i_1 
       (.I0(c2_rescaled0[23]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(D[8]),
        .O(C2_rel_out1_out[8]));
  LUT5 #(
    .INIT(32'hFF2F0020)) 
    \C2_rel_out[9]_i_1 
       (.I0(c2_rescaled0[24]),
        .I1(state[0]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(D[9]),
        .O(C2_rel_out1_out[9]));
  FDRE \C2_rel_out_reg[0] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C2_rel_out1_out[0]),
        .Q(\C2_rel_out_reg[51]_0 [0]),
        .R(SR));
  FDRE \C2_rel_out_reg[10] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C2_rel_out1_out[10]),
        .Q(\C2_rel_out_reg[51]_0 [10]),
        .R(SR));
  FDRE \C2_rel_out_reg[11] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C2_rel_out1_out[11]),
        .Q(\C2_rel_out_reg[51]_0 [11]),
        .R(SR));
  FDRE \C2_rel_out_reg[12] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C2_rel_out1_out[12]),
        .Q(\C2_rel_out_reg[51]_0 [12]),
        .R(SR));
  FDRE \C2_rel_out_reg[13] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C2_rel_out1_out[13]),
        .Q(\C2_rel_out_reg[51]_0 [13]),
        .R(SR));
  FDRE \C2_rel_out_reg[14] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C2_rel_out1_out[14]),
        .Q(\C2_rel_out_reg[51]_0 [14]),
        .R(SR));
  FDRE \C2_rel_out_reg[15] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C2_rel_out1_out[15]),
        .Q(\C2_rel_out_reg[51]_0 [15]),
        .R(SR));
  FDRE \C2_rel_out_reg[16] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C2_rel_out1_out[16]),
        .Q(\C2_rel_out_reg[51]_0 [16]),
        .R(SR));
  FDRE \C2_rel_out_reg[17] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C2_rel_out1_out[17]),
        .Q(\C2_rel_out_reg[51]_0 [17]),
        .R(SR));
  FDRE \C2_rel_out_reg[18] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C2_rel_out1_out[18]),
        .Q(\C2_rel_out_reg[51]_0 [18]),
        .R(SR));
  FDRE \C2_rel_out_reg[19] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C2_rel_out1_out[19]),
        .Q(\C2_rel_out_reg[51]_0 [19]),
        .R(SR));
  FDRE \C2_rel_out_reg[1] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C2_rel_out1_out[1]),
        .Q(\C2_rel_out_reg[51]_0 [1]),
        .R(SR));
  FDRE \C2_rel_out_reg[20] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C2_rel_out1_out[20]),
        .Q(\C2_rel_out_reg[51]_0 [20]),
        .R(SR));
  FDRE \C2_rel_out_reg[21] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C2_rel_out1_out[21]),
        .Q(\C2_rel_out_reg[51]_0 [21]),
        .R(SR));
  FDRE \C2_rel_out_reg[22] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C2_rel_out1_out[22]),
        .Q(\C2_rel_out_reg[51]_0 [22]),
        .R(SR));
  FDRE \C2_rel_out_reg[23] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C2_rel_out1_out[23]),
        .Q(\C2_rel_out_reg[51]_0 [23]),
        .R(SR));
  FDRE \C2_rel_out_reg[24] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C2_rel_out1_out[24]),
        .Q(\C2_rel_out_reg[51]_0 [24]),
        .R(SR));
  FDRE \C2_rel_out_reg[25] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C2_rel_out1_out[25]),
        .Q(\C2_rel_out_reg[51]_0 [25]),
        .R(SR));
  FDRE \C2_rel_out_reg[26] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C2_rel_out1_out[26]),
        .Q(\C2_rel_out_reg[51]_0 [26]),
        .R(SR));
  FDRE \C2_rel_out_reg[27] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C2_rel_out1_out[27]),
        .Q(\C2_rel_out_reg[51]_0 [27]),
        .R(SR));
  FDRE \C2_rel_out_reg[28] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C2_rel_out1_out[28]),
        .Q(\C2_rel_out_reg[51]_0 [28]),
        .R(SR));
  FDRE \C2_rel_out_reg[29] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C2_rel_out1_out[29]),
        .Q(\C2_rel_out_reg[51]_0 [29]),
        .R(SR));
  FDRE \C2_rel_out_reg[2] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C2_rel_out1_out[2]),
        .Q(\C2_rel_out_reg[51]_0 [2]),
        .R(SR));
  FDRE \C2_rel_out_reg[30] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C2_rel_out1_out[30]),
        .Q(\C2_rel_out_reg[51]_0 [30]),
        .R(SR));
  FDRE \C2_rel_out_reg[31] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C2_rel_out1_out[31]),
        .Q(\C2_rel_out_reg[51]_0 [31]),
        .R(SR));
  FDRE \C2_rel_out_reg[32] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C2_rel_out1_out[32]),
        .Q(\C2_rel_out_reg[51]_0 [32]),
        .R(SR));
  FDRE \C2_rel_out_reg[33] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C2_rel_out1_out[33]),
        .Q(\C2_rel_out_reg[51]_0 [33]),
        .R(SR));
  FDRE \C2_rel_out_reg[34] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C2_rel_out1_out[34]),
        .Q(\C2_rel_out_reg[51]_0 [34]),
        .R(SR));
  FDRE \C2_rel_out_reg[35] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C2_rel_out1_out[35]),
        .Q(\C2_rel_out_reg[51]_0 [35]),
        .R(SR));
  FDRE \C2_rel_out_reg[36] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C2_rel_out1_out[36]),
        .Q(\C2_rel_out_reg[51]_0 [36]),
        .R(SR));
  FDRE \C2_rel_out_reg[37] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(\C2_rel_out[37]_i_1_n_0 ),
        .Q(c2_rel_w[37]),
        .R(SR));
  FDRE \C2_rel_out_reg[38] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(\C2_rel_out[38]_i_1_n_0 ),
        .Q(c2_rel_w[38]),
        .R(SR));
  FDRE \C2_rel_out_reg[39] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(\C2_rel_out[39]_i_1_n_0 ),
        .Q(c2_rel_w[39]),
        .R(SR));
  FDRE \C2_rel_out_reg[3] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C2_rel_out1_out[3]),
        .Q(\C2_rel_out_reg[51]_0 [3]),
        .R(SR));
  FDRE \C2_rel_out_reg[40] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(\C2_rel_out[40]_i_1_n_0 ),
        .Q(c2_rel_w[40]),
        .R(SR));
  FDRE \C2_rel_out_reg[41] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(\C2_rel_out[41]_i_1_n_0 ),
        .Q(c2_rel_w[41]),
        .R(SR));
  FDRE \C2_rel_out_reg[42] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(\C2_rel_out[42]_i_1_n_0 ),
        .Q(c2_rel_w[42]),
        .R(SR));
  FDRE \C2_rel_out_reg[43] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(\C2_rel_out[43]_i_1_n_0 ),
        .Q(c2_rel_w[43]),
        .R(SR));
  FDRE \C2_rel_out_reg[44] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(\C2_rel_out[44]_i_1_n_0 ),
        .Q(c2_rel_w[44]),
        .R(SR));
  FDRE \C2_rel_out_reg[45] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(\C2_rel_out[45]_i_1_n_0 ),
        .Q(c2_rel_w[45]),
        .R(SR));
  FDRE \C2_rel_out_reg[46] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(\C2_rel_out[46]_i_1_n_0 ),
        .Q(c2_rel_w[46]),
        .R(SR));
  FDRE \C2_rel_out_reg[47] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(\C2_rel_out[47]_i_1_n_0 ),
        .Q(c2_rel_w[47]),
        .R(SR));
  FDRE \C2_rel_out_reg[48] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(\C2_rel_out[48]_i_1_n_0 ),
        .Q(c2_rel_w[48]),
        .R(SR));
  FDRE \C2_rel_out_reg[49] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(\C2_rel_out[49]_i_1_n_0 ),
        .Q(c2_rel_w[49]),
        .R(SR));
  FDRE \C2_rel_out_reg[4] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C2_rel_out1_out[4]),
        .Q(\C2_rel_out_reg[51]_0 [4]),
        .R(SR));
  FDRE \C2_rel_out_reg[50] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(\C2_rel_out[50]_i_1_n_0 ),
        .Q(c2_rel_w[50]),
        .R(SR));
  FDRE \C2_rel_out_reg[51] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(\C2_rel_out[51]_i_1_n_0 ),
        .Q(c2_rel_w[51]),
        .R(SR));
  FDRE \C2_rel_out_reg[5] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C2_rel_out1_out[5]),
        .Q(\C2_rel_out_reg[51]_0 [5]),
        .R(SR));
  FDRE \C2_rel_out_reg[6] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C2_rel_out1_out[6]),
        .Q(\C2_rel_out_reg[51]_0 [6]),
        .R(SR));
  FDRE \C2_rel_out_reg[7] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C2_rel_out1_out[7]),
        .Q(\C2_rel_out_reg[51]_0 [7]),
        .R(SR));
  FDRE \C2_rel_out_reg[8] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C2_rel_out1_out[8]),
        .Q(\C2_rel_out_reg[51]_0 [8]),
        .R(SR));
  FDRE \C2_rel_out_reg[9] 
       (.C(s_axi_aclk),
        .CE(\C1_rel_out[51]_i_1_n_0 ),
        .D(C2_rel_out1_out[9]),
        .Q(\C2_rel_out_reg[51]_0 [9]),
        .R(SR));
  LUT6 #(
    .INIT(64'h00000000266E2662)) 
    \FSM_sequential_state[0]_i_1 
       (.I0(state[0]),
        .I1(\FSM_sequential_state[2]_i_2_n_0 ),
        .I2(state[1]),
        .I3(state[2]),
        .I4(\FSM_sequential_state[0]_i_2_n_0 ),
        .I5(\FSM_sequential_state[2]_i_4_n_0 ),
        .O(\FSM_sequential_state[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair38" *) 
  LUT5 #(
    .INIT(32'hDFFFFFFF)) 
    \FSM_sequential_state[0]_i_2 
       (.I0(\load_cnt_reg_n_0_[6] ),
        .I1(\load_cnt[9]_i_3_n_0 ),
        .I2(\load_cnt_reg_n_0_[7] ),
        .I3(\load_cnt_reg_n_0_[8] ),
        .I4(\load_cnt_reg_n_0_[9] ),
        .O(\FSM_sequential_state[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h2E22000000000000)) 
    \FSM_sequential_state[1]_i_1 
       (.I0(state[1]),
        .I1(\FSM_sequential_state[2]_i_2_n_0 ),
        .I2(\FSM_sequential_state[1]_i_2_n_0 ),
        .I3(\FSM_sequential_state[1]_i_3_n_0 ),
        .I4(\reg_control_reg[1]_rep__0 ),
        .I5(s_axi_aresetn),
        .O(\FSM_sequential_state[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000007FFF)) 
    \FSM_sequential_state[1]_i_2 
       (.I0(\load_cnt_reg_n_0_[9] ),
        .I1(\load_cnt_reg_n_0_[8] ),
        .I2(\load_cnt_reg_n_0_[7] ),
        .I3(\FSM_sequential_state[1]_i_5_n_0 ),
        .I4(state[1]),
        .I5(state[2]),
        .O(\FSM_sequential_state[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h00F7FFFF00FF00FF)) 
    \FSM_sequential_state[1]_i_3 
       (.I0(\n_idx_reg_n_0_[8] ),
        .I1(\n_idx_reg_n_0_[9] ),
        .I2(\FSM_sequential_state[1]_i_6_n_0 ),
        .I3(state[2]),
        .I4(state[1]),
        .I5(state[0]),
        .O(\FSM_sequential_state[1]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair37" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \FSM_sequential_state[1]_i_4 
       (.I0(\C2_rel_out_reg[36]_1 ),
        .I1(\C2_rel_out_reg[36]_0 ),
        .O(\reg_control_reg[1]_rep__0 ));
  (* SOFT_HLUTNM = "soft_lutpair84" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \FSM_sequential_state[1]_i_5 
       (.I0(\load_cnt_reg_n_0_[6] ),
        .I1(\load_cnt[9]_i_3_n_0 ),
        .O(\FSM_sequential_state[1]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hBFFFFFFF)) 
    \FSM_sequential_state[1]_i_6 
       (.I0(\n_idx[5]_i_2_n_0 ),
        .I1(\n_idx_reg_n_0_[6] ),
        .I2(\n_idx_reg_n_0_[7] ),
        .I3(\n_idx_reg_n_0_[4] ),
        .I4(\n_idx_reg_n_0_[5] ),
        .O(\FSM_sequential_state[1]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h000000006A2A2AAA)) 
    \FSM_sequential_state[2]_i_1 
       (.I0(state[2]),
        .I1(\FSM_sequential_state[2]_i_2_n_0 ),
        .I2(state[1]),
        .I3(\FSM_sequential_state[2]_i_3_n_0 ),
        .I4(state[0]),
        .I5(\FSM_sequential_state[2]_i_4_n_0 ),
        .O(\FSM_sequential_state[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair36" *) 
  LUT5 #(
    .INIT(32'h377F3770)) 
    \FSM_sequential_state[2]_i_2 
       (.I0(\FSM_sequential_state[2]_i_5_n_0 ),
        .I1(state[0]),
        .I2(state[1]),
        .I3(state[2]),
        .I4(push_pulse),
        .O(\FSM_sequential_state[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0800000000000000)) 
    \FSM_sequential_state[2]_i_3 
       (.I0(\n_idx_reg_n_0_[9] ),
        .I1(\n_idx_reg_n_0_[6] ),
        .I2(\n_idx[8]_i_3_n_0 ),
        .I3(\n_idx_reg_n_0_[5] ),
        .I4(\n_idx_reg_n_0_[7] ),
        .I5(\n_idx_reg_n_0_[8] ),
        .O(\FSM_sequential_state[2]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair47" *) 
  LUT3 #(
    .INIT(8'hDF)) 
    \FSM_sequential_state[2]_i_4 
       (.I0(s_axi_aresetn),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\FSM_sequential_state[2]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair40" *) 
  LUT4 #(
    .INIT(16'hFEFF)) 
    \FSM_sequential_state[2]_i_5 
       (.I0(\tap_req_reg_n_0_[1] ),
        .I1(\tap_req_reg_n_0_[0] ),
        .I2(\tap_req_reg_n_0_[2] ),
        .I3(\tap_req_reg_n_0_[3] ),
        .O(\FSM_sequential_state[2]_i_5_n_0 ));
  (* FSM_ENCODED_STATES = "R_PASS1_MUL:011,R_PASS2_MUL:101,R_EMIT:110,R_LOAD:001,R_PASS1_ADR:010,R_PASS2_ADR:100,R_IDLE:000" *) 
  FDRE \FSM_sequential_state_reg[0] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\FSM_sequential_state[0]_i_1_n_0 ),
        .Q(state[0]),
        .R(1'b0));
  (* FSM_ENCODED_STATES = "R_PASS1_MUL:011,R_PASS2_MUL:101,R_EMIT:110,R_LOAD:001,R_PASS1_ADR:010,R_PASS2_ADR:100,R_IDLE:000" *) 
  FDRE \FSM_sequential_state_reg[1] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\FSM_sequential_state[1]_i_1_n_0 ),
        .Q(state[1]),
        .R(1'b0));
  (* FSM_ENCODED_STATES = "R_PASS1_MUL:011,R_PASS2_MUL:101,R_EMIT:110,R_LOAD:001,R_PASS1_ADR:010,R_PASS2_ADR:100,R_IDLE:000" *) 
  FDRE \FSM_sequential_state_reg[2] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\FSM_sequential_state[2]_i_1_n_0 ),
        .Q(state[2]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc1_inferred__0/i__carry 
       (.CI(1'b0),
        .CO({\acc1_inferred__0/i__carry_n_0 ,\acc1_inferred__0/i__carry_n_1 ,\acc1_inferred__0/i__carry_n_2 ,\acc1_inferred__0/i__carry_n_3 }),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[3] ,\acc_reg_n_0_[2] ,\acc_reg_n_0_[1] ,\acc_reg_n_0_[0] }),
        .O({\acc1_inferred__0/i__carry_n_4 ,\acc1_inferred__0/i__carry_n_5 ,\acc1_inferred__0/i__carry_n_6 ,\acc1_inferred__0/i__carry_n_7 }),
        .S({u_d3s_mem_n_12,u_d3s_mem_n_13,u_d3s_mem_n_14,u_d3s_mem_n_15}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc1_inferred__0/i__carry__0 
       (.CI(\acc1_inferred__0/i__carry_n_0 ),
        .CO({\acc1_inferred__0/i__carry__0_n_0 ,\acc1_inferred__0/i__carry__0_n_1 ,\acc1_inferred__0/i__carry__0_n_2 ,\acc1_inferred__0/i__carry__0_n_3 }),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[7] ,\acc_reg_n_0_[6] ,\acc_reg_n_0_[5] ,\acc_reg_n_0_[4] }),
        .O({\acc1_inferred__0/i__carry__0_n_4 ,\acc1_inferred__0/i__carry__0_n_5 ,\acc1_inferred__0/i__carry__0_n_6 ,\acc1_inferred__0/i__carry__0_n_7 }),
        .S({u_d3s_mem_n_16,u_d3s_mem_n_17,u_d3s_mem_n_18,u_d3s_mem_n_19}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc1_inferred__0/i__carry__1 
       (.CI(\acc1_inferred__0/i__carry__0_n_0 ),
        .CO({\acc1_inferred__0/i__carry__1_n_0 ,\acc1_inferred__0/i__carry__1_n_1 ,\acc1_inferred__0/i__carry__1_n_2 ,\acc1_inferred__0/i__carry__1_n_3 }),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[11] ,\acc_reg_n_0_[10] ,\acc_reg_n_0_[9] ,\acc_reg_n_0_[8] }),
        .O({\acc1_inferred__0/i__carry__1_n_4 ,\acc1_inferred__0/i__carry__1_n_5 ,\acc1_inferred__0/i__carry__1_n_6 ,\acc1_inferred__0/i__carry__1_n_7 }),
        .S({u_d3s_mem_n_20,u_d3s_mem_n_21,u_d3s_mem_n_22,u_d3s_mem_n_23}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc1_inferred__0/i__carry__10 
       (.CI(\acc1_inferred__0/i__carry__9_n_0 ),
        .CO({\acc1_inferred__0/i__carry__10_n_0 ,\acc1_inferred__0/i__carry__10_n_1 ,\acc1_inferred__0/i__carry__10_n_2 ,\acc1_inferred__0/i__carry__10_n_3 }),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[47] ,\acc_reg_n_0_[46] ,\acc_reg_n_0_[45] ,\acc_reg_n_0_[44] }),
        .O({\acc1_inferred__0/i__carry__10_n_4 ,\acc1_inferred__0/i__carry__10_n_5 ,\acc1_inferred__0/i__carry__10_n_6 ,\acc1_inferred__0/i__carry__10_n_7 }),
        .S({u_d3s_mem_n_56,u_d3s_mem_n_57,u_d3s_mem_n_58,u_d3s_mem_n_59}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc1_inferred__0/i__carry__11 
       (.CI(\acc1_inferred__0/i__carry__10_n_0 ),
        .CO({\NLW_acc1_inferred__0/i__carry__11_CO_UNCONNECTED [3],\acc1_inferred__0/i__carry__11_n_1 ,\acc1_inferred__0/i__carry__11_n_2 ,\acc1_inferred__0/i__carry__11_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,\acc_reg_n_0_[50] ,\acc_reg_n_0_[49] ,\acc_reg_n_0_[48] }),
        .O({\acc1_inferred__0/i__carry__11_n_4 ,\acc1_inferred__0/i__carry__11_n_5 ,\acc1_inferred__0/i__carry__11_n_6 ,\acc1_inferred__0/i__carry__11_n_7 }),
        .S({u_d3s_mem_n_0,u_d3s_mem_n_1,u_d3s_mem_n_2,u_d3s_mem_n_3}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc1_inferred__0/i__carry__2 
       (.CI(\acc1_inferred__0/i__carry__1_n_0 ),
        .CO({\acc1_inferred__0/i__carry__2_n_0 ,\acc1_inferred__0/i__carry__2_n_1 ,\acc1_inferred__0/i__carry__2_n_2 ,\acc1_inferred__0/i__carry__2_n_3 }),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[15] ,\acc_reg_n_0_[14] ,\acc_reg_n_0_[13] ,\acc_reg_n_0_[12] }),
        .O({\acc1_inferred__0/i__carry__2_n_4 ,\acc1_inferred__0/i__carry__2_n_5 ,\acc1_inferred__0/i__carry__2_n_6 ,\acc1_inferred__0/i__carry__2_n_7 }),
        .S({u_d3s_mem_n_24,u_d3s_mem_n_25,u_d3s_mem_n_26,u_d3s_mem_n_27}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc1_inferred__0/i__carry__3 
       (.CI(\acc1_inferred__0/i__carry__2_n_0 ),
        .CO({\acc1_inferred__0/i__carry__3_n_0 ,\acc1_inferred__0/i__carry__3_n_1 ,\acc1_inferred__0/i__carry__3_n_2 ,\acc1_inferred__0/i__carry__3_n_3 }),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[19] ,\acc_reg_n_0_[18] ,\acc_reg_n_0_[17] ,\acc_reg_n_0_[16] }),
        .O({\acc1_inferred__0/i__carry__3_n_4 ,\acc1_inferred__0/i__carry__3_n_5 ,\acc1_inferred__0/i__carry__3_n_6 ,\acc1_inferred__0/i__carry__3_n_7 }),
        .S({u_d3s_mem_n_28,u_d3s_mem_n_29,u_d3s_mem_n_30,u_d3s_mem_n_31}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc1_inferred__0/i__carry__4 
       (.CI(\acc1_inferred__0/i__carry__3_n_0 ),
        .CO({\acc1_inferred__0/i__carry__4_n_0 ,\acc1_inferred__0/i__carry__4_n_1 ,\acc1_inferred__0/i__carry__4_n_2 ,\acc1_inferred__0/i__carry__4_n_3 }),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[23] ,\acc_reg_n_0_[22] ,\acc_reg_n_0_[21] ,\acc_reg_n_0_[20] }),
        .O({\acc1_inferred__0/i__carry__4_n_4 ,\acc1_inferred__0/i__carry__4_n_5 ,\acc1_inferred__0/i__carry__4_n_6 ,\acc1_inferred__0/i__carry__4_n_7 }),
        .S({u_d3s_mem_n_32,u_d3s_mem_n_33,u_d3s_mem_n_34,u_d3s_mem_n_35}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc1_inferred__0/i__carry__5 
       (.CI(\acc1_inferred__0/i__carry__4_n_0 ),
        .CO({\acc1_inferred__0/i__carry__5_n_0 ,\acc1_inferred__0/i__carry__5_n_1 ,\acc1_inferred__0/i__carry__5_n_2 ,\acc1_inferred__0/i__carry__5_n_3 }),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[27] ,\acc_reg_n_0_[26] ,\acc_reg_n_0_[25] ,\acc_reg_n_0_[24] }),
        .O({\acc1_inferred__0/i__carry__5_n_4 ,\acc1_inferred__0/i__carry__5_n_5 ,\acc1_inferred__0/i__carry__5_n_6 ,\acc1_inferred__0/i__carry__5_n_7 }),
        .S({u_d3s_mem_n_36,u_d3s_mem_n_37,u_d3s_mem_n_38,u_d3s_mem_n_39}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc1_inferred__0/i__carry__6 
       (.CI(\acc1_inferred__0/i__carry__5_n_0 ),
        .CO({\acc1_inferred__0/i__carry__6_n_0 ,\acc1_inferred__0/i__carry__6_n_1 ,\acc1_inferred__0/i__carry__6_n_2 ,\acc1_inferred__0/i__carry__6_n_3 }),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[31] ,\acc_reg_n_0_[30] ,\acc_reg_n_0_[29] ,\acc_reg_n_0_[28] }),
        .O({\acc1_inferred__0/i__carry__6_n_4 ,\acc1_inferred__0/i__carry__6_n_5 ,\acc1_inferred__0/i__carry__6_n_6 ,\acc1_inferred__0/i__carry__6_n_7 }),
        .S({u_d3s_mem_n_40,u_d3s_mem_n_41,u_d3s_mem_n_42,u_d3s_mem_n_43}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc1_inferred__0/i__carry__7 
       (.CI(\acc1_inferred__0/i__carry__6_n_0 ),
        .CO({\acc1_inferred__0/i__carry__7_n_0 ,\acc1_inferred__0/i__carry__7_n_1 ,\acc1_inferred__0/i__carry__7_n_2 ,\acc1_inferred__0/i__carry__7_n_3 }),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[35] ,\acc_reg_n_0_[34] ,\acc_reg_n_0_[33] ,\acc_reg_n_0_[32] }),
        .O({\acc1_inferred__0/i__carry__7_n_4 ,\acc1_inferred__0/i__carry__7_n_5 ,\acc1_inferred__0/i__carry__7_n_6 ,\acc1_inferred__0/i__carry__7_n_7 }),
        .S({u_d3s_mem_n_44,u_d3s_mem_n_45,u_d3s_mem_n_46,u_d3s_mem_n_47}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc1_inferred__0/i__carry__8 
       (.CI(\acc1_inferred__0/i__carry__7_n_0 ),
        .CO({\acc1_inferred__0/i__carry__8_n_0 ,\acc1_inferred__0/i__carry__8_n_1 ,\acc1_inferred__0/i__carry__8_n_2 ,\acc1_inferred__0/i__carry__8_n_3 }),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[39] ,\acc_reg_n_0_[38] ,\acc_reg_n_0_[37] ,\acc_reg_n_0_[36] }),
        .O({\acc1_inferred__0/i__carry__8_n_4 ,\acc1_inferred__0/i__carry__8_n_5 ,\acc1_inferred__0/i__carry__8_n_6 ,\acc1_inferred__0/i__carry__8_n_7 }),
        .S({u_d3s_mem_n_48,u_d3s_mem_n_49,u_d3s_mem_n_50,u_d3s_mem_n_51}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc1_inferred__0/i__carry__9 
       (.CI(\acc1_inferred__0/i__carry__8_n_0 ),
        .CO({\acc1_inferred__0/i__carry__9_n_0 ,\acc1_inferred__0/i__carry__9_n_1 ,\acc1_inferred__0/i__carry__9_n_2 ,\acc1_inferred__0/i__carry__9_n_3 }),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[43] ,\acc_reg_n_0_[42] ,\acc_reg_n_0_[41] ,\acc_reg_n_0_[40] }),
        .O({\acc1_inferred__0/i__carry__9_n_4 ,\acc1_inferred__0/i__carry__9_n_5 ,\acc1_inferred__0/i__carry__9_n_6 ,\acc1_inferred__0/i__carry__9_n_7 }),
        .S({u_d3s_mem_n_52,u_d3s_mem_n_53,u_d3s_mem_n_54,u_d3s_mem_n_55}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc1_inferred__1/i__carry 
       (.CI(1'b0),
        .CO({\acc1_inferred__1/i__carry_n_0 ,\acc1_inferred__1/i__carry_n_1 ,\acc1_inferred__1/i__carry_n_2 ,\acc1_inferred__1/i__carry_n_3 }),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[3] ,\acc_reg_n_0_[2] ,\acc_reg_n_0_[1] ,\acc_reg_n_0_[0] }),
        .O({\acc1_inferred__1/i__carry_n_4 ,\acc1_inferred__1/i__carry_n_5 ,\acc1_inferred__1/i__carry_n_6 ,\NLW_acc1_inferred__1/i__carry_O_UNCONNECTED [0]}),
        .S({u_d3s_mem_n_60,u_d3s_mem_n_61,u_d3s_mem_n_62,u_d3s_mem_n_63}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc1_inferred__1/i__carry__0 
       (.CI(\acc1_inferred__1/i__carry_n_0 ),
        .CO({\acc1_inferred__1/i__carry__0_n_0 ,\acc1_inferred__1/i__carry__0_n_1 ,\acc1_inferred__1/i__carry__0_n_2 ,\acc1_inferred__1/i__carry__0_n_3 }),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[7] ,\acc_reg_n_0_[6] ,\acc_reg_n_0_[5] ,\acc_reg_n_0_[4] }),
        .O({\acc1_inferred__1/i__carry__0_n_4 ,\acc1_inferred__1/i__carry__0_n_5 ,\acc1_inferred__1/i__carry__0_n_6 ,\acc1_inferred__1/i__carry__0_n_7 }),
        .S({u_d3s_mem_n_64,u_d3s_mem_n_65,u_d3s_mem_n_66,u_d3s_mem_n_67}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc1_inferred__1/i__carry__1 
       (.CI(\acc1_inferred__1/i__carry__0_n_0 ),
        .CO({\acc1_inferred__1/i__carry__1_n_0 ,\acc1_inferred__1/i__carry__1_n_1 ,\acc1_inferred__1/i__carry__1_n_2 ,\acc1_inferred__1/i__carry__1_n_3 }),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[11] ,\acc_reg_n_0_[10] ,\acc_reg_n_0_[9] ,\acc_reg_n_0_[8] }),
        .O({\acc1_inferred__1/i__carry__1_n_4 ,\acc1_inferred__1/i__carry__1_n_5 ,\acc1_inferred__1/i__carry__1_n_6 ,\acc1_inferred__1/i__carry__1_n_7 }),
        .S({u_d3s_mem_n_68,u_d3s_mem_n_69,u_d3s_mem_n_70,u_d3s_mem_n_71}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc1_inferred__1/i__carry__10 
       (.CI(\acc1_inferred__1/i__carry__9_n_0 ),
        .CO({\acc1_inferred__1/i__carry__10_n_0 ,\acc1_inferred__1/i__carry__10_n_1 ,\acc1_inferred__1/i__carry__10_n_2 ,\acc1_inferred__1/i__carry__10_n_3 }),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[47] ,\acc_reg_n_0_[46] ,\acc_reg_n_0_[45] ,\acc_reg_n_0_[44] }),
        .O({\acc1_inferred__1/i__carry__10_n_4 ,\acc1_inferred__1/i__carry__10_n_5 ,\acc1_inferred__1/i__carry__10_n_6 ,\acc1_inferred__1/i__carry__10_n_7 }),
        .S({u_d3s_mem_n_104,u_d3s_mem_n_105,u_d3s_mem_n_106,u_d3s_mem_n_107}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc1_inferred__1/i__carry__11 
       (.CI(\acc1_inferred__1/i__carry__10_n_0 ),
        .CO({\NLW_acc1_inferred__1/i__carry__11_CO_UNCONNECTED [3],\acc1_inferred__1/i__carry__11_n_1 ,\acc1_inferred__1/i__carry__11_n_2 ,\acc1_inferred__1/i__carry__11_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,\acc_reg_n_0_[50] ,\acc_reg_n_0_[49] ,\acc_reg_n_0_[48] }),
        .O({\acc1_inferred__1/i__carry__11_n_4 ,\acc1_inferred__1/i__carry__11_n_5 ,\acc1_inferred__1/i__carry__11_n_6 ,\acc1_inferred__1/i__carry__11_n_7 }),
        .S({u_d3s_mem_n_4,u_d3s_mem_n_5,u_d3s_mem_n_6,u_d3s_mem_n_7}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc1_inferred__1/i__carry__2 
       (.CI(\acc1_inferred__1/i__carry__1_n_0 ),
        .CO({\acc1_inferred__1/i__carry__2_n_0 ,\acc1_inferred__1/i__carry__2_n_1 ,\acc1_inferred__1/i__carry__2_n_2 ,\acc1_inferred__1/i__carry__2_n_3 }),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[15] ,\acc_reg_n_0_[14] ,\acc_reg_n_0_[13] ,\acc_reg_n_0_[12] }),
        .O({\acc1_inferred__1/i__carry__2_n_4 ,\acc1_inferred__1/i__carry__2_n_5 ,\acc1_inferred__1/i__carry__2_n_6 ,\acc1_inferred__1/i__carry__2_n_7 }),
        .S({u_d3s_mem_n_72,u_d3s_mem_n_73,u_d3s_mem_n_74,u_d3s_mem_n_75}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc1_inferred__1/i__carry__3 
       (.CI(\acc1_inferred__1/i__carry__2_n_0 ),
        .CO({\acc1_inferred__1/i__carry__3_n_0 ,\acc1_inferred__1/i__carry__3_n_1 ,\acc1_inferred__1/i__carry__3_n_2 ,\acc1_inferred__1/i__carry__3_n_3 }),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[19] ,\acc_reg_n_0_[18] ,\acc_reg_n_0_[17] ,\acc_reg_n_0_[16] }),
        .O({\acc1_inferred__1/i__carry__3_n_4 ,\acc1_inferred__1/i__carry__3_n_5 ,\acc1_inferred__1/i__carry__3_n_6 ,\acc1_inferred__1/i__carry__3_n_7 }),
        .S({u_d3s_mem_n_76,u_d3s_mem_n_77,u_d3s_mem_n_78,u_d3s_mem_n_79}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc1_inferred__1/i__carry__4 
       (.CI(\acc1_inferred__1/i__carry__3_n_0 ),
        .CO({\acc1_inferred__1/i__carry__4_n_0 ,\acc1_inferred__1/i__carry__4_n_1 ,\acc1_inferred__1/i__carry__4_n_2 ,\acc1_inferred__1/i__carry__4_n_3 }),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[23] ,\acc_reg_n_0_[22] ,\acc_reg_n_0_[21] ,\acc_reg_n_0_[20] }),
        .O({\acc1_inferred__1/i__carry__4_n_4 ,\acc1_inferred__1/i__carry__4_n_5 ,\acc1_inferred__1/i__carry__4_n_6 ,\acc1_inferred__1/i__carry__4_n_7 }),
        .S({u_d3s_mem_n_80,u_d3s_mem_n_81,u_d3s_mem_n_82,u_d3s_mem_n_83}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc1_inferred__1/i__carry__5 
       (.CI(\acc1_inferred__1/i__carry__4_n_0 ),
        .CO({\acc1_inferred__1/i__carry__5_n_0 ,\acc1_inferred__1/i__carry__5_n_1 ,\acc1_inferred__1/i__carry__5_n_2 ,\acc1_inferred__1/i__carry__5_n_3 }),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[27] ,\acc_reg_n_0_[26] ,\acc_reg_n_0_[25] ,\acc_reg_n_0_[24] }),
        .O({\acc1_inferred__1/i__carry__5_n_4 ,\acc1_inferred__1/i__carry__5_n_5 ,\acc1_inferred__1/i__carry__5_n_6 ,\acc1_inferred__1/i__carry__5_n_7 }),
        .S({u_d3s_mem_n_84,u_d3s_mem_n_85,u_d3s_mem_n_86,u_d3s_mem_n_87}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc1_inferred__1/i__carry__6 
       (.CI(\acc1_inferred__1/i__carry__5_n_0 ),
        .CO({\acc1_inferred__1/i__carry__6_n_0 ,\acc1_inferred__1/i__carry__6_n_1 ,\acc1_inferred__1/i__carry__6_n_2 ,\acc1_inferred__1/i__carry__6_n_3 }),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[31] ,\acc_reg_n_0_[30] ,\acc_reg_n_0_[29] ,\acc_reg_n_0_[28] }),
        .O({\acc1_inferred__1/i__carry__6_n_4 ,\acc1_inferred__1/i__carry__6_n_5 ,\acc1_inferred__1/i__carry__6_n_6 ,\acc1_inferred__1/i__carry__6_n_7 }),
        .S({u_d3s_mem_n_88,u_d3s_mem_n_89,u_d3s_mem_n_90,u_d3s_mem_n_91}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc1_inferred__1/i__carry__7 
       (.CI(\acc1_inferred__1/i__carry__6_n_0 ),
        .CO({\acc1_inferred__1/i__carry__7_n_0 ,\acc1_inferred__1/i__carry__7_n_1 ,\acc1_inferred__1/i__carry__7_n_2 ,\acc1_inferred__1/i__carry__7_n_3 }),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[35] ,\acc_reg_n_0_[34] ,\acc_reg_n_0_[33] ,\acc_reg_n_0_[32] }),
        .O({\acc1_inferred__1/i__carry__7_n_4 ,\acc1_inferred__1/i__carry__7_n_5 ,\acc1_inferred__1/i__carry__7_n_6 ,\acc1_inferred__1/i__carry__7_n_7 }),
        .S({u_d3s_mem_n_92,u_d3s_mem_n_93,u_d3s_mem_n_94,u_d3s_mem_n_95}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc1_inferred__1/i__carry__8 
       (.CI(\acc1_inferred__1/i__carry__7_n_0 ),
        .CO({\acc1_inferred__1/i__carry__8_n_0 ,\acc1_inferred__1/i__carry__8_n_1 ,\acc1_inferred__1/i__carry__8_n_2 ,\acc1_inferred__1/i__carry__8_n_3 }),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[39] ,\acc_reg_n_0_[38] ,\acc_reg_n_0_[37] ,\acc_reg_n_0_[36] }),
        .O({\acc1_inferred__1/i__carry__8_n_4 ,\acc1_inferred__1/i__carry__8_n_5 ,\acc1_inferred__1/i__carry__8_n_6 ,\acc1_inferred__1/i__carry__8_n_7 }),
        .S({u_d3s_mem_n_96,u_d3s_mem_n_97,u_d3s_mem_n_98,u_d3s_mem_n_99}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc1_inferred__1/i__carry__9 
       (.CI(\acc1_inferred__1/i__carry__8_n_0 ),
        .CO({\acc1_inferred__1/i__carry__9_n_0 ,\acc1_inferred__1/i__carry__9_n_1 ,\acc1_inferred__1/i__carry__9_n_2 ,\acc1_inferred__1/i__carry__9_n_3 }),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[43] ,\acc_reg_n_0_[42] ,\acc_reg_n_0_[41] ,\acc_reg_n_0_[40] }),
        .O({\acc1_inferred__1/i__carry__9_n_4 ,\acc1_inferred__1/i__carry__9_n_5 ,\acc1_inferred__1/i__carry__9_n_6 ,\acc1_inferred__1/i__carry__9_n_7 }),
        .S({u_d3s_mem_n_100,u_d3s_mem_n_101,u_d3s_mem_n_102,u_d3s_mem_n_103}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc1_inferred__2/i__carry 
       (.CI(1'b0),
        .CO({\acc1_inferred__2/i__carry_n_0 ,\acc1_inferred__2/i__carry_n_1 ,\acc1_inferred__2/i__carry_n_2 ,\acc1_inferred__2/i__carry_n_3 }),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[3] ,\acc_reg_n_0_[2] ,\acc_reg_n_0_[1] ,\acc_reg_n_0_[0] }),
        .O({\acc1_inferred__2/i__carry_n_4 ,\acc1_inferred__2/i__carry_n_5 ,\acc1_inferred__2/i__carry_n_6 ,\acc1_inferred__2/i__carry_n_7 }),
        .S({u_d3_mem_n_9,u_d3_mem_n_10,u_d3_mem_n_11,u_d3_mem_n_12}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc1_inferred__2/i__carry__0 
       (.CI(\acc1_inferred__2/i__carry_n_0 ),
        .CO({\acc1_inferred__2/i__carry__0_n_0 ,\acc1_inferred__2/i__carry__0_n_1 ,\acc1_inferred__2/i__carry__0_n_2 ,\acc1_inferred__2/i__carry__0_n_3 }),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[7] ,\acc_reg_n_0_[6] ,\acc_reg_n_0_[5] ,\acc_reg_n_0_[4] }),
        .O({\acc1_inferred__2/i__carry__0_n_4 ,\acc1_inferred__2/i__carry__0_n_5 ,\acc1_inferred__2/i__carry__0_n_6 ,\acc1_inferred__2/i__carry__0_n_7 }),
        .S({u_d3_mem_n_13,u_d3_mem_n_14,u_d3_mem_n_15,u_d3_mem_n_16}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc1_inferred__2/i__carry__1 
       (.CI(\acc1_inferred__2/i__carry__0_n_0 ),
        .CO({\acc1_inferred__2/i__carry__1_n_0 ,\acc1_inferred__2/i__carry__1_n_1 ,\acc1_inferred__2/i__carry__1_n_2 ,\acc1_inferred__2/i__carry__1_n_3 }),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[11] ,\acc_reg_n_0_[10] ,\acc_reg_n_0_[9] ,\acc_reg_n_0_[8] }),
        .O({\acc1_inferred__2/i__carry__1_n_4 ,\acc1_inferred__2/i__carry__1_n_5 ,\acc1_inferred__2/i__carry__1_n_6 ,\acc1_inferred__2/i__carry__1_n_7 }),
        .S({u_d3_mem_n_17,u_d3_mem_n_18,u_d3_mem_n_19,u_d3_mem_n_20}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc1_inferred__2/i__carry__10 
       (.CI(\acc1_inferred__2/i__carry__9_n_0 ),
        .CO({\acc1_inferred__2/i__carry__10_n_0 ,\acc1_inferred__2/i__carry__10_n_1 ,\acc1_inferred__2/i__carry__10_n_2 ,\acc1_inferred__2/i__carry__10_n_3 }),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[47] ,\acc_reg_n_0_[46] ,\acc_reg_n_0_[45] ,\acc_reg_n_0_[44] }),
        .O({\acc1_inferred__2/i__carry__10_n_4 ,\acc1_inferred__2/i__carry__10_n_5 ,\acc1_inferred__2/i__carry__10_n_6 ,\acc1_inferred__2/i__carry__10_n_7 }),
        .S({u_d3_mem_n_53,u_d3_mem_n_54,u_d3_mem_n_55,u_d3_mem_n_56}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc1_inferred__2/i__carry__11 
       (.CI(\acc1_inferred__2/i__carry__10_n_0 ),
        .CO({\NLW_acc1_inferred__2/i__carry__11_CO_UNCONNECTED [3],\acc1_inferred__2/i__carry__11_n_1 ,\acc1_inferred__2/i__carry__11_n_2 ,\acc1_inferred__2/i__carry__11_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,\acc_reg_n_0_[50] ,\acc_reg_n_0_[49] ,\acc_reg_n_0_[48] }),
        .O({\acc1_inferred__2/i__carry__11_n_4 ,\acc1_inferred__2/i__carry__11_n_5 ,\acc1_inferred__2/i__carry__11_n_6 ,\acc1_inferred__2/i__carry__11_n_7 }),
        .S({u_d3_mem_n_0,u_d3_mem_n_1,u_d3_mem_n_2,u_d3_mem_n_3}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc1_inferred__2/i__carry__2 
       (.CI(\acc1_inferred__2/i__carry__1_n_0 ),
        .CO({\acc1_inferred__2/i__carry__2_n_0 ,\acc1_inferred__2/i__carry__2_n_1 ,\acc1_inferred__2/i__carry__2_n_2 ,\acc1_inferred__2/i__carry__2_n_3 }),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[15] ,\acc_reg_n_0_[14] ,\acc_reg_n_0_[13] ,\acc_reg_n_0_[12] }),
        .O({\acc1_inferred__2/i__carry__2_n_4 ,\acc1_inferred__2/i__carry__2_n_5 ,\acc1_inferred__2/i__carry__2_n_6 ,\acc1_inferred__2/i__carry__2_n_7 }),
        .S({u_d3_mem_n_21,u_d3_mem_n_22,u_d3_mem_n_23,u_d3_mem_n_24}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc1_inferred__2/i__carry__3 
       (.CI(\acc1_inferred__2/i__carry__2_n_0 ),
        .CO({\acc1_inferred__2/i__carry__3_n_0 ,\acc1_inferred__2/i__carry__3_n_1 ,\acc1_inferred__2/i__carry__3_n_2 ,\acc1_inferred__2/i__carry__3_n_3 }),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[19] ,\acc_reg_n_0_[18] ,\acc_reg_n_0_[17] ,\acc_reg_n_0_[16] }),
        .O({\acc1_inferred__2/i__carry__3_n_4 ,\acc1_inferred__2/i__carry__3_n_5 ,\acc1_inferred__2/i__carry__3_n_6 ,\acc1_inferred__2/i__carry__3_n_7 }),
        .S({u_d3_mem_n_25,u_d3_mem_n_26,u_d3_mem_n_27,u_d3_mem_n_28}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc1_inferred__2/i__carry__4 
       (.CI(\acc1_inferred__2/i__carry__3_n_0 ),
        .CO({\acc1_inferred__2/i__carry__4_n_0 ,\acc1_inferred__2/i__carry__4_n_1 ,\acc1_inferred__2/i__carry__4_n_2 ,\acc1_inferred__2/i__carry__4_n_3 }),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[23] ,\acc_reg_n_0_[22] ,\acc_reg_n_0_[21] ,\acc_reg_n_0_[20] }),
        .O({\acc1_inferred__2/i__carry__4_n_4 ,\acc1_inferred__2/i__carry__4_n_5 ,\acc1_inferred__2/i__carry__4_n_6 ,\acc1_inferred__2/i__carry__4_n_7 }),
        .S({u_d3_mem_n_29,u_d3_mem_n_30,u_d3_mem_n_31,u_d3_mem_n_32}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc1_inferred__2/i__carry__5 
       (.CI(\acc1_inferred__2/i__carry__4_n_0 ),
        .CO({\acc1_inferred__2/i__carry__5_n_0 ,\acc1_inferred__2/i__carry__5_n_1 ,\acc1_inferred__2/i__carry__5_n_2 ,\acc1_inferred__2/i__carry__5_n_3 }),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[27] ,\acc_reg_n_0_[26] ,\acc_reg_n_0_[25] ,\acc_reg_n_0_[24] }),
        .O({\acc1_inferred__2/i__carry__5_n_4 ,\acc1_inferred__2/i__carry__5_n_5 ,\acc1_inferred__2/i__carry__5_n_6 ,\acc1_inferred__2/i__carry__5_n_7 }),
        .S({u_d3_mem_n_33,u_d3_mem_n_34,u_d3_mem_n_35,u_d3_mem_n_36}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc1_inferred__2/i__carry__6 
       (.CI(\acc1_inferred__2/i__carry__5_n_0 ),
        .CO({\acc1_inferred__2/i__carry__6_n_0 ,\acc1_inferred__2/i__carry__6_n_1 ,\acc1_inferred__2/i__carry__6_n_2 ,\acc1_inferred__2/i__carry__6_n_3 }),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[31] ,\acc_reg_n_0_[30] ,\acc_reg_n_0_[29] ,\acc_reg_n_0_[28] }),
        .O({\acc1_inferred__2/i__carry__6_n_4 ,\acc1_inferred__2/i__carry__6_n_5 ,\acc1_inferred__2/i__carry__6_n_6 ,\acc1_inferred__2/i__carry__6_n_7 }),
        .S({u_d3_mem_n_37,u_d3_mem_n_38,u_d3_mem_n_39,u_d3_mem_n_40}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc1_inferred__2/i__carry__7 
       (.CI(\acc1_inferred__2/i__carry__6_n_0 ),
        .CO({\acc1_inferred__2/i__carry__7_n_0 ,\acc1_inferred__2/i__carry__7_n_1 ,\acc1_inferred__2/i__carry__7_n_2 ,\acc1_inferred__2/i__carry__7_n_3 }),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[35] ,\acc_reg_n_0_[34] ,\acc_reg_n_0_[33] ,\acc_reg_n_0_[32] }),
        .O({\acc1_inferred__2/i__carry__7_n_4 ,\acc1_inferred__2/i__carry__7_n_5 ,\acc1_inferred__2/i__carry__7_n_6 ,\acc1_inferred__2/i__carry__7_n_7 }),
        .S({u_d3_mem_n_41,u_d3_mem_n_42,u_d3_mem_n_43,u_d3_mem_n_44}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc1_inferred__2/i__carry__8 
       (.CI(\acc1_inferred__2/i__carry__7_n_0 ),
        .CO({\acc1_inferred__2/i__carry__8_n_0 ,\acc1_inferred__2/i__carry__8_n_1 ,\acc1_inferred__2/i__carry__8_n_2 ,\acc1_inferred__2/i__carry__8_n_3 }),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[39] ,\acc_reg_n_0_[38] ,\acc_reg_n_0_[37] ,\acc_reg_n_0_[36] }),
        .O({\acc1_inferred__2/i__carry__8_n_4 ,\acc1_inferred__2/i__carry__8_n_5 ,\acc1_inferred__2/i__carry__8_n_6 ,\acc1_inferred__2/i__carry__8_n_7 }),
        .S({u_d3_mem_n_45,u_d3_mem_n_46,u_d3_mem_n_47,u_d3_mem_n_48}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc1_inferred__2/i__carry__9 
       (.CI(\acc1_inferred__2/i__carry__8_n_0 ),
        .CO({\acc1_inferred__2/i__carry__9_n_0 ,\acc1_inferred__2/i__carry__9_n_1 ,\acc1_inferred__2/i__carry__9_n_2 ,\acc1_inferred__2/i__carry__9_n_3 }),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[43] ,\acc_reg_n_0_[42] ,\acc_reg_n_0_[41] ,\acc_reg_n_0_[40] }),
        .O({\acc1_inferred__2/i__carry__9_n_4 ,\acc1_inferred__2/i__carry__9_n_5 ,\acc1_inferred__2/i__carry__9_n_6 ,\acc1_inferred__2/i__carry__9_n_7 }),
        .S({u_d3_mem_n_49,u_d3_mem_n_50,u_d3_mem_n_51,u_d3_mem_n_52}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc1_inferred__3/i__carry 
       (.CI(1'b0),
        .CO({\acc1_inferred__3/i__carry_n_0 ,\acc1_inferred__3/i__carry_n_1 ,\acc1_inferred__3/i__carry_n_2 ,\acc1_inferred__3/i__carry_n_3 }),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[3] ,\acc_reg_n_0_[2] ,\acc_reg_n_0_[1] ,\acc_reg_n_0_[0] }),
        .O({\acc1_inferred__3/i__carry_n_4 ,\acc1_inferred__3/i__carry_n_5 ,\acc1_inferred__3/i__carry_n_6 ,\NLW_acc1_inferred__3/i__carry_O_UNCONNECTED [0]}),
        .S({u_d3_mem_n_57,u_d3_mem_n_58,u_d3_mem_n_59,u_d3_mem_n_60}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc1_inferred__3/i__carry__0 
       (.CI(\acc1_inferred__3/i__carry_n_0 ),
        .CO({\acc1_inferred__3/i__carry__0_n_0 ,\acc1_inferred__3/i__carry__0_n_1 ,\acc1_inferred__3/i__carry__0_n_2 ,\acc1_inferred__3/i__carry__0_n_3 }),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[7] ,\acc_reg_n_0_[6] ,\acc_reg_n_0_[5] ,\acc_reg_n_0_[4] }),
        .O({\acc1_inferred__3/i__carry__0_n_4 ,\acc1_inferred__3/i__carry__0_n_5 ,\acc1_inferred__3/i__carry__0_n_6 ,\acc1_inferred__3/i__carry__0_n_7 }),
        .S({u_d3_mem_n_61,u_d3_mem_n_62,u_d3_mem_n_63,u_d3_mem_n_64}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc1_inferred__3/i__carry__1 
       (.CI(\acc1_inferred__3/i__carry__0_n_0 ),
        .CO({\acc1_inferred__3/i__carry__1_n_0 ,\acc1_inferred__3/i__carry__1_n_1 ,\acc1_inferred__3/i__carry__1_n_2 ,\acc1_inferred__3/i__carry__1_n_3 }),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[11] ,\acc_reg_n_0_[10] ,\acc_reg_n_0_[9] ,\acc_reg_n_0_[8] }),
        .O({\acc1_inferred__3/i__carry__1_n_4 ,\acc1_inferred__3/i__carry__1_n_5 ,\acc1_inferred__3/i__carry__1_n_6 ,\acc1_inferred__3/i__carry__1_n_7 }),
        .S({u_d3_mem_n_65,u_d3_mem_n_66,u_d3_mem_n_67,u_d3_mem_n_68}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc1_inferred__3/i__carry__10 
       (.CI(\acc1_inferred__3/i__carry__9_n_0 ),
        .CO({\acc1_inferred__3/i__carry__10_n_0 ,\acc1_inferred__3/i__carry__10_n_1 ,\acc1_inferred__3/i__carry__10_n_2 ,\acc1_inferred__3/i__carry__10_n_3 }),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[47] ,\acc_reg_n_0_[46] ,\acc_reg_n_0_[45] ,\acc_reg_n_0_[44] }),
        .O({\acc1_inferred__3/i__carry__10_n_4 ,\acc1_inferred__3/i__carry__10_n_5 ,\acc1_inferred__3/i__carry__10_n_6 ,\acc1_inferred__3/i__carry__10_n_7 }),
        .S({u_d3_mem_n_101,u_d3_mem_n_102,u_d3_mem_n_103,u_d3_mem_n_104}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc1_inferred__3/i__carry__11 
       (.CI(\acc1_inferred__3/i__carry__10_n_0 ),
        .CO({\NLW_acc1_inferred__3/i__carry__11_CO_UNCONNECTED [3],\acc1_inferred__3/i__carry__11_n_1 ,\acc1_inferred__3/i__carry__11_n_2 ,\acc1_inferred__3/i__carry__11_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,\acc_reg_n_0_[50] ,\acc_reg_n_0_[49] ,\acc_reg_n_0_[48] }),
        .O({\acc1_inferred__3/i__carry__11_n_4 ,\acc1_inferred__3/i__carry__11_n_5 ,\acc1_inferred__3/i__carry__11_n_6 ,\acc1_inferred__3/i__carry__11_n_7 }),
        .S({u_d3_mem_n_5,u_d3_mem_n_6,u_d3_mem_n_7,u_d3_mem_n_8}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc1_inferred__3/i__carry__2 
       (.CI(\acc1_inferred__3/i__carry__1_n_0 ),
        .CO({\acc1_inferred__3/i__carry__2_n_0 ,\acc1_inferred__3/i__carry__2_n_1 ,\acc1_inferred__3/i__carry__2_n_2 ,\acc1_inferred__3/i__carry__2_n_3 }),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[15] ,\acc_reg_n_0_[14] ,\acc_reg_n_0_[13] ,\acc_reg_n_0_[12] }),
        .O({\acc1_inferred__3/i__carry__2_n_4 ,\acc1_inferred__3/i__carry__2_n_5 ,\acc1_inferred__3/i__carry__2_n_6 ,\acc1_inferred__3/i__carry__2_n_7 }),
        .S({u_d3_mem_n_69,u_d3_mem_n_70,u_d3_mem_n_71,u_d3_mem_n_72}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc1_inferred__3/i__carry__3 
       (.CI(\acc1_inferred__3/i__carry__2_n_0 ),
        .CO({\acc1_inferred__3/i__carry__3_n_0 ,\acc1_inferred__3/i__carry__3_n_1 ,\acc1_inferred__3/i__carry__3_n_2 ,\acc1_inferred__3/i__carry__3_n_3 }),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[19] ,\acc_reg_n_0_[18] ,\acc_reg_n_0_[17] ,\acc_reg_n_0_[16] }),
        .O({\acc1_inferred__3/i__carry__3_n_4 ,\acc1_inferred__3/i__carry__3_n_5 ,\acc1_inferred__3/i__carry__3_n_6 ,\acc1_inferred__3/i__carry__3_n_7 }),
        .S({u_d3_mem_n_73,u_d3_mem_n_74,u_d3_mem_n_75,u_d3_mem_n_76}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc1_inferred__3/i__carry__4 
       (.CI(\acc1_inferred__3/i__carry__3_n_0 ),
        .CO({\acc1_inferred__3/i__carry__4_n_0 ,\acc1_inferred__3/i__carry__4_n_1 ,\acc1_inferred__3/i__carry__4_n_2 ,\acc1_inferred__3/i__carry__4_n_3 }),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[23] ,\acc_reg_n_0_[22] ,\acc_reg_n_0_[21] ,\acc_reg_n_0_[20] }),
        .O({\acc1_inferred__3/i__carry__4_n_4 ,\acc1_inferred__3/i__carry__4_n_5 ,\acc1_inferred__3/i__carry__4_n_6 ,\acc1_inferred__3/i__carry__4_n_7 }),
        .S({u_d3_mem_n_77,u_d3_mem_n_78,u_d3_mem_n_79,u_d3_mem_n_80}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc1_inferred__3/i__carry__5 
       (.CI(\acc1_inferred__3/i__carry__4_n_0 ),
        .CO({\acc1_inferred__3/i__carry__5_n_0 ,\acc1_inferred__3/i__carry__5_n_1 ,\acc1_inferred__3/i__carry__5_n_2 ,\acc1_inferred__3/i__carry__5_n_3 }),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[27] ,\acc_reg_n_0_[26] ,\acc_reg_n_0_[25] ,\acc_reg_n_0_[24] }),
        .O({\acc1_inferred__3/i__carry__5_n_4 ,\acc1_inferred__3/i__carry__5_n_5 ,\acc1_inferred__3/i__carry__5_n_6 ,\acc1_inferred__3/i__carry__5_n_7 }),
        .S({u_d3_mem_n_81,u_d3_mem_n_82,u_d3_mem_n_83,u_d3_mem_n_84}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc1_inferred__3/i__carry__6 
       (.CI(\acc1_inferred__3/i__carry__5_n_0 ),
        .CO({\acc1_inferred__3/i__carry__6_n_0 ,\acc1_inferred__3/i__carry__6_n_1 ,\acc1_inferred__3/i__carry__6_n_2 ,\acc1_inferred__3/i__carry__6_n_3 }),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[31] ,\acc_reg_n_0_[30] ,\acc_reg_n_0_[29] ,\acc_reg_n_0_[28] }),
        .O({\acc1_inferred__3/i__carry__6_n_4 ,\acc1_inferred__3/i__carry__6_n_5 ,\acc1_inferred__3/i__carry__6_n_6 ,\acc1_inferred__3/i__carry__6_n_7 }),
        .S({u_d3_mem_n_85,u_d3_mem_n_86,u_d3_mem_n_87,u_d3_mem_n_88}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc1_inferred__3/i__carry__7 
       (.CI(\acc1_inferred__3/i__carry__6_n_0 ),
        .CO({\acc1_inferred__3/i__carry__7_n_0 ,\acc1_inferred__3/i__carry__7_n_1 ,\acc1_inferred__3/i__carry__7_n_2 ,\acc1_inferred__3/i__carry__7_n_3 }),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[35] ,\acc_reg_n_0_[34] ,\acc_reg_n_0_[33] ,\acc_reg_n_0_[32] }),
        .O({\acc1_inferred__3/i__carry__7_n_4 ,\acc1_inferred__3/i__carry__7_n_5 ,\acc1_inferred__3/i__carry__7_n_6 ,\acc1_inferred__3/i__carry__7_n_7 }),
        .S({u_d3_mem_n_89,u_d3_mem_n_90,u_d3_mem_n_91,u_d3_mem_n_92}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc1_inferred__3/i__carry__8 
       (.CI(\acc1_inferred__3/i__carry__7_n_0 ),
        .CO({\acc1_inferred__3/i__carry__8_n_0 ,\acc1_inferred__3/i__carry__8_n_1 ,\acc1_inferred__3/i__carry__8_n_2 ,\acc1_inferred__3/i__carry__8_n_3 }),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[39] ,\acc_reg_n_0_[38] ,\acc_reg_n_0_[37] ,\acc_reg_n_0_[36] }),
        .O({\acc1_inferred__3/i__carry__8_n_4 ,\acc1_inferred__3/i__carry__8_n_5 ,\acc1_inferred__3/i__carry__8_n_6 ,\acc1_inferred__3/i__carry__8_n_7 }),
        .S({u_d3_mem_n_93,u_d3_mem_n_94,u_d3_mem_n_95,u_d3_mem_n_96}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \acc1_inferred__3/i__carry__9 
       (.CI(\acc1_inferred__3/i__carry__8_n_0 ),
        .CO({\acc1_inferred__3/i__carry__9_n_0 ,\acc1_inferred__3/i__carry__9_n_1 ,\acc1_inferred__3/i__carry__9_n_2 ,\acc1_inferred__3/i__carry__9_n_3 }),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[43] ,\acc_reg_n_0_[42] ,\acc_reg_n_0_[41] ,\acc_reg_n_0_[40] }),
        .O({\acc1_inferred__3/i__carry__9_n_4 ,\acc1_inferred__3/i__carry__9_n_5 ,\acc1_inferred__3/i__carry__9_n_6 ,\acc1_inferred__3/i__carry__9_n_7 }),
        .S({u_d3_mem_n_97,u_d3_mem_n_98,u_d3_mem_n_99,u_d3_mem_n_100}));
  LUT6 #(
    .INIT(64'h8A8A8A8888888A88)) 
    \acc[0]_i_1 
       (.I0(state[0]),
        .I1(\d3s_din[0]_i_1_n_0 ),
        .I2(state[1]),
        .I3(\acc1_inferred__0/i__carry_n_7 ),
        .I4(\acc[51]_i_3_n_0 ),
        .I5(u_d3s_mem_n_108),
        .O(acc1_in[0]));
  LUT6 #(
    .INIT(64'h8A8A8A8888888A88)) 
    \acc[10]_i_1 
       (.I0(state[0]),
        .I1(\d3s_din[10]_i_1_n_0 ),
        .I2(state[1]),
        .I3(\acc1_inferred__0/i__carry__1_n_5 ),
        .I4(\acc[51]_i_3_n_0 ),
        .I5(\acc1_inferred__1/i__carry__1_n_5 ),
        .O(acc1_in[10]));
  LUT6 #(
    .INIT(64'h8A8A8A8888888A88)) 
    \acc[11]_i_1 
       (.I0(state[0]),
        .I1(\d3s_din[11]_i_1_n_0 ),
        .I2(state[1]),
        .I3(\acc1_inferred__0/i__carry__1_n_4 ),
        .I4(\acc[51]_i_3_n_0 ),
        .I5(\acc1_inferred__1/i__carry__1_n_4 ),
        .O(acc1_in[11]));
  LUT6 #(
    .INIT(64'h8A8A8A8888888A88)) 
    \acc[12]_i_1 
       (.I0(state[0]),
        .I1(\d3s_din[12]_i_1_n_0 ),
        .I2(state[1]),
        .I3(\acc1_inferred__0/i__carry__2_n_7 ),
        .I4(\acc[51]_i_3_n_0 ),
        .I5(\acc1_inferred__1/i__carry__2_n_7 ),
        .O(acc1_in[12]));
  LUT6 #(
    .INIT(64'h8A8A8A8888888A88)) 
    \acc[13]_i_1 
       (.I0(state[0]),
        .I1(\d3s_din[13]_i_1_n_0 ),
        .I2(state[1]),
        .I3(\acc1_inferred__0/i__carry__2_n_6 ),
        .I4(\acc[51]_i_3_n_0 ),
        .I5(\acc1_inferred__1/i__carry__2_n_6 ),
        .O(acc1_in[13]));
  LUT6 #(
    .INIT(64'h8A8A8A8888888A88)) 
    \acc[14]_i_1 
       (.I0(state[0]),
        .I1(\d3s_din[14]_i_1_n_0 ),
        .I2(state[1]),
        .I3(\acc1_inferred__0/i__carry__2_n_5 ),
        .I4(\acc[51]_i_3_n_0 ),
        .I5(\acc1_inferred__1/i__carry__2_n_5 ),
        .O(acc1_in[14]));
  LUT6 #(
    .INIT(64'h8A8A8A8888888A88)) 
    \acc[15]_i_1 
       (.I0(state[0]),
        .I1(\d3s_din[15]_i_1_n_0 ),
        .I2(state[1]),
        .I3(\acc1_inferred__0/i__carry__2_n_4 ),
        .I4(\acc[51]_i_3_n_0 ),
        .I5(\acc1_inferred__1/i__carry__2_n_4 ),
        .O(acc1_in[15]));
  LUT6 #(
    .INIT(64'h8A8A8A8888888A88)) 
    \acc[16]_i_1 
       (.I0(state[0]),
        .I1(\d3s_din[16]_i_1_n_0 ),
        .I2(state[1]),
        .I3(\acc1_inferred__0/i__carry__3_n_7 ),
        .I4(\acc[51]_i_3_n_0 ),
        .I5(\acc1_inferred__1/i__carry__3_n_7 ),
        .O(acc1_in[16]));
  LUT6 #(
    .INIT(64'h8A8A8A8888888A88)) 
    \acc[17]_i_1 
       (.I0(state[0]),
        .I1(\d3s_din[17]_i_1_n_0 ),
        .I2(state[1]),
        .I3(\acc1_inferred__0/i__carry__3_n_6 ),
        .I4(\acc[51]_i_3_n_0 ),
        .I5(\acc1_inferred__1/i__carry__3_n_6 ),
        .O(acc1_in[17]));
  LUT6 #(
    .INIT(64'h8A8A8A8888888A88)) 
    \acc[18]_i_1 
       (.I0(state[0]),
        .I1(\d3s_din[18]_i_1_n_0 ),
        .I2(state[1]),
        .I3(\acc1_inferred__0/i__carry__3_n_5 ),
        .I4(\acc[51]_i_3_n_0 ),
        .I5(\acc1_inferred__1/i__carry__3_n_5 ),
        .O(acc1_in[18]));
  LUT6 #(
    .INIT(64'h8A8A8A8888888A88)) 
    \acc[19]_i_1 
       (.I0(state[0]),
        .I1(\d3s_din[19]_i_1_n_0 ),
        .I2(state[1]),
        .I3(\acc1_inferred__0/i__carry__3_n_4 ),
        .I4(\acc[51]_i_3_n_0 ),
        .I5(\acc1_inferred__1/i__carry__3_n_4 ),
        .O(acc1_in[19]));
  LUT6 #(
    .INIT(64'h8A8A8A8888888A88)) 
    \acc[1]_i_1 
       (.I0(state[0]),
        .I1(\d3s_din[1]_i_1_n_0 ),
        .I2(state[1]),
        .I3(\acc1_inferred__0/i__carry_n_6 ),
        .I4(\acc[51]_i_3_n_0 ),
        .I5(\acc1_inferred__1/i__carry_n_6 ),
        .O(acc1_in[1]));
  LUT6 #(
    .INIT(64'h8A8A8A8888888A88)) 
    \acc[20]_i_1 
       (.I0(state[0]),
        .I1(\d3s_din[20]_i_1_n_0 ),
        .I2(state[1]),
        .I3(\acc1_inferred__0/i__carry__4_n_7 ),
        .I4(\acc[51]_i_3_n_0 ),
        .I5(\acc1_inferred__1/i__carry__4_n_7 ),
        .O(acc1_in[20]));
  LUT6 #(
    .INIT(64'h8A8A8A8888888A88)) 
    \acc[21]_i_1 
       (.I0(state[0]),
        .I1(\d3s_din[21]_i_1_n_0 ),
        .I2(state[1]),
        .I3(\acc1_inferred__0/i__carry__4_n_6 ),
        .I4(\acc[51]_i_3_n_0 ),
        .I5(\acc1_inferred__1/i__carry__4_n_6 ),
        .O(acc1_in[21]));
  LUT6 #(
    .INIT(64'h8A8A8A8888888A88)) 
    \acc[22]_i_1 
       (.I0(state[0]),
        .I1(\d3s_din[22]_i_1_n_0 ),
        .I2(state[1]),
        .I3(\acc1_inferred__0/i__carry__4_n_5 ),
        .I4(\acc[51]_i_3_n_0 ),
        .I5(\acc1_inferred__1/i__carry__4_n_5 ),
        .O(acc1_in[22]));
  LUT6 #(
    .INIT(64'h8A8A8A8888888A88)) 
    \acc[23]_i_1 
       (.I0(state[0]),
        .I1(\d3s_din[23]_i_1_n_0 ),
        .I2(state[1]),
        .I3(\acc1_inferred__0/i__carry__4_n_4 ),
        .I4(\acc[51]_i_3_n_0 ),
        .I5(\acc1_inferred__1/i__carry__4_n_4 ),
        .O(acc1_in[23]));
  LUT6 #(
    .INIT(64'h8A8A8A8888888A88)) 
    \acc[24]_i_1 
       (.I0(state[0]),
        .I1(\d3s_din[24]_i_1_n_0 ),
        .I2(state[1]),
        .I3(\acc1_inferred__0/i__carry__5_n_7 ),
        .I4(\acc[51]_i_3_n_0 ),
        .I5(\acc1_inferred__1/i__carry__5_n_7 ),
        .O(acc1_in[24]));
  LUT6 #(
    .INIT(64'h8A8A8A8888888A88)) 
    \acc[25]_i_1 
       (.I0(state[0]),
        .I1(\d3s_din[25]_i_1_n_0 ),
        .I2(state[1]),
        .I3(\acc1_inferred__0/i__carry__5_n_6 ),
        .I4(\acc[51]_i_3_n_0 ),
        .I5(\acc1_inferred__1/i__carry__5_n_6 ),
        .O(acc1_in[25]));
  LUT6 #(
    .INIT(64'h8A8A8A8888888A88)) 
    \acc[26]_i_1 
       (.I0(state[0]),
        .I1(\d3s_din[26]_i_1_n_0 ),
        .I2(state[1]),
        .I3(\acc1_inferred__0/i__carry__5_n_5 ),
        .I4(\acc[51]_i_3_n_0 ),
        .I5(\acc1_inferred__1/i__carry__5_n_5 ),
        .O(acc1_in[26]));
  LUT6 #(
    .INIT(64'h8A8A8A8888888A88)) 
    \acc[27]_i_1 
       (.I0(state[0]),
        .I1(\d3s_din[27]_i_1_n_0 ),
        .I2(state[1]),
        .I3(\acc1_inferred__0/i__carry__5_n_4 ),
        .I4(\acc[51]_i_3_n_0 ),
        .I5(\acc1_inferred__1/i__carry__5_n_4 ),
        .O(acc1_in[27]));
  LUT6 #(
    .INIT(64'h8A8A8A8888888A88)) 
    \acc[28]_i_1 
       (.I0(state[0]),
        .I1(\d3s_din[28]_i_1_n_0 ),
        .I2(state[1]),
        .I3(\acc1_inferred__0/i__carry__6_n_7 ),
        .I4(\acc[51]_i_3_n_0 ),
        .I5(\acc1_inferred__1/i__carry__6_n_7 ),
        .O(acc1_in[28]));
  LUT6 #(
    .INIT(64'h8A8A8A8888888A88)) 
    \acc[29]_i_1 
       (.I0(state[0]),
        .I1(\d3s_din[29]_i_1_n_0 ),
        .I2(state[1]),
        .I3(\acc1_inferred__0/i__carry__6_n_6 ),
        .I4(\acc[51]_i_3_n_0 ),
        .I5(\acc1_inferred__1/i__carry__6_n_6 ),
        .O(acc1_in[29]));
  LUT6 #(
    .INIT(64'h8A8A8A8888888A88)) 
    \acc[2]_i_1 
       (.I0(state[0]),
        .I1(\d3s_din[2]_i_1_n_0 ),
        .I2(state[1]),
        .I3(\acc1_inferred__0/i__carry_n_5 ),
        .I4(\acc[51]_i_3_n_0 ),
        .I5(\acc1_inferred__1/i__carry_n_5 ),
        .O(acc1_in[2]));
  LUT6 #(
    .INIT(64'h8A8A8A8888888A88)) 
    \acc[30]_i_1 
       (.I0(state[0]),
        .I1(\d3s_din[30]_i_1_n_0 ),
        .I2(state[1]),
        .I3(\acc1_inferred__0/i__carry__6_n_5 ),
        .I4(\acc[51]_i_3_n_0 ),
        .I5(\acc1_inferred__1/i__carry__6_n_5 ),
        .O(acc1_in[30]));
  LUT6 #(
    .INIT(64'h8A8A8A8888888A88)) 
    \acc[31]_i_1 
       (.I0(state[0]),
        .I1(\d3s_din[31]_i_1_n_0 ),
        .I2(state[1]),
        .I3(\acc1_inferred__0/i__carry__6_n_4 ),
        .I4(\acc[51]_i_3_n_0 ),
        .I5(\acc1_inferred__1/i__carry__6_n_4 ),
        .O(acc1_in[31]));
  LUT6 #(
    .INIT(64'h8A8A8A8888888A88)) 
    \acc[32]_i_1 
       (.I0(state[0]),
        .I1(\d3s_din[32]_i_1_n_0 ),
        .I2(state[1]),
        .I3(\acc1_inferred__0/i__carry__7_n_7 ),
        .I4(\acc[51]_i_3_n_0 ),
        .I5(\acc1_inferred__1/i__carry__7_n_7 ),
        .O(acc1_in[32]));
  LUT6 #(
    .INIT(64'h8A8A8A8888888A88)) 
    \acc[33]_i_1 
       (.I0(state[0]),
        .I1(\d3s_din[33]_i_1_n_0 ),
        .I2(state[1]),
        .I3(\acc1_inferred__0/i__carry__7_n_6 ),
        .I4(\acc[51]_i_3_n_0 ),
        .I5(\acc1_inferred__1/i__carry__7_n_6 ),
        .O(acc1_in[33]));
  LUT6 #(
    .INIT(64'h8A8A8A8888888A88)) 
    \acc[34]_i_1 
       (.I0(state[0]),
        .I1(\d3s_din[34]_i_1_n_0 ),
        .I2(state[1]),
        .I3(\acc1_inferred__0/i__carry__7_n_5 ),
        .I4(\acc[51]_i_3_n_0 ),
        .I5(\acc1_inferred__1/i__carry__7_n_5 ),
        .O(acc1_in[34]));
  LUT6 #(
    .INIT(64'h8A8A8A8888888A88)) 
    \acc[35]_i_1 
       (.I0(state[0]),
        .I1(\d3s_din[35]_i_1_n_0 ),
        .I2(state[1]),
        .I3(\acc1_inferred__0/i__carry__7_n_4 ),
        .I4(\acc[51]_i_3_n_0 ),
        .I5(\acc1_inferred__1/i__carry__7_n_4 ),
        .O(acc1_in[35]));
  LUT6 #(
    .INIT(64'h8A8A8A8888888A88)) 
    \acc[36]_i_1 
       (.I0(state[0]),
        .I1(\d3s_din[36]_i_1_n_0 ),
        .I2(state[1]),
        .I3(\acc1_inferred__0/i__carry__8_n_7 ),
        .I4(\acc[51]_i_3_n_0 ),
        .I5(\acc1_inferred__1/i__carry__8_n_7 ),
        .O(acc1_in[36]));
  LUT6 #(
    .INIT(64'h8A8A8A8888888A88)) 
    \acc[37]_i_1 
       (.I0(state[0]),
        .I1(\d3s_din[37]_i_1_n_0 ),
        .I2(state[1]),
        .I3(\acc1_inferred__0/i__carry__8_n_6 ),
        .I4(\acc[51]_i_3_n_0 ),
        .I5(\acc1_inferred__1/i__carry__8_n_6 ),
        .O(acc1_in[37]));
  LUT6 #(
    .INIT(64'h8A8A8A8888888A88)) 
    \acc[38]_i_1 
       (.I0(state[0]),
        .I1(\d3s_din[38]_i_1_n_0 ),
        .I2(state[1]),
        .I3(\acc1_inferred__0/i__carry__8_n_5 ),
        .I4(\acc[51]_i_3_n_0 ),
        .I5(\acc1_inferred__1/i__carry__8_n_5 ),
        .O(acc1_in[38]));
  LUT6 #(
    .INIT(64'h8A8A8A8888888A88)) 
    \acc[39]_i_1 
       (.I0(state[0]),
        .I1(\d3s_din[39]_i_1_n_0 ),
        .I2(state[1]),
        .I3(\acc1_inferred__0/i__carry__8_n_4 ),
        .I4(\acc[51]_i_3_n_0 ),
        .I5(\acc1_inferred__1/i__carry__8_n_4 ),
        .O(acc1_in[39]));
  LUT6 #(
    .INIT(64'h8A8A8A8888888A88)) 
    \acc[3]_i_1 
       (.I0(state[0]),
        .I1(\d3s_din[3]_i_1_n_0 ),
        .I2(state[1]),
        .I3(\acc1_inferred__0/i__carry_n_4 ),
        .I4(\acc[51]_i_3_n_0 ),
        .I5(\acc1_inferred__1/i__carry_n_4 ),
        .O(acc1_in[3]));
  LUT6 #(
    .INIT(64'h8A8A8A8888888A88)) 
    \acc[40]_i_1 
       (.I0(state[0]),
        .I1(\d3s_din[40]_i_1_n_0 ),
        .I2(state[1]),
        .I3(\acc1_inferred__0/i__carry__9_n_7 ),
        .I4(\acc[51]_i_3_n_0 ),
        .I5(\acc1_inferred__1/i__carry__9_n_7 ),
        .O(acc1_in[40]));
  LUT6 #(
    .INIT(64'h8A8A8A8888888A88)) 
    \acc[41]_i_1 
       (.I0(state[0]),
        .I1(\d3s_din[41]_i_1_n_0 ),
        .I2(state[1]),
        .I3(\acc1_inferred__0/i__carry__9_n_6 ),
        .I4(\acc[51]_i_3_n_0 ),
        .I5(\acc1_inferred__1/i__carry__9_n_6 ),
        .O(acc1_in[41]));
  LUT6 #(
    .INIT(64'h8A8A8A8888888A88)) 
    \acc[42]_i_1 
       (.I0(state[0]),
        .I1(\d3s_din[42]_i_1_n_0 ),
        .I2(state[1]),
        .I3(\acc1_inferred__0/i__carry__9_n_5 ),
        .I4(\acc[51]_i_3_n_0 ),
        .I5(\acc1_inferred__1/i__carry__9_n_5 ),
        .O(acc1_in[42]));
  LUT6 #(
    .INIT(64'h8A8A8A8888888A88)) 
    \acc[43]_i_1 
       (.I0(state[0]),
        .I1(\d3s_din[43]_i_1_n_0 ),
        .I2(state[1]),
        .I3(\acc1_inferred__0/i__carry__9_n_4 ),
        .I4(\acc[51]_i_3_n_0 ),
        .I5(\acc1_inferred__1/i__carry__9_n_4 ),
        .O(acc1_in[43]));
  LUT6 #(
    .INIT(64'h8A8A8A8888888A88)) 
    \acc[44]_i_1 
       (.I0(state[0]),
        .I1(\d3s_din[44]_i_1_n_0 ),
        .I2(state[1]),
        .I3(\acc1_inferred__0/i__carry__10_n_7 ),
        .I4(\acc[51]_i_3_n_0 ),
        .I5(\acc1_inferred__1/i__carry__10_n_7 ),
        .O(acc1_in[44]));
  LUT6 #(
    .INIT(64'h8A8A8A8888888A88)) 
    \acc[45]_i_1 
       (.I0(state[0]),
        .I1(\d3s_din[45]_i_1_n_0 ),
        .I2(state[1]),
        .I3(\acc1_inferred__0/i__carry__10_n_6 ),
        .I4(\acc[51]_i_3_n_0 ),
        .I5(\acc1_inferred__1/i__carry__10_n_6 ),
        .O(acc1_in[45]));
  LUT6 #(
    .INIT(64'h8A8A8A8888888A88)) 
    \acc[46]_i_1 
       (.I0(state[0]),
        .I1(\d3s_din[46]_i_1_n_0 ),
        .I2(state[1]),
        .I3(\acc1_inferred__0/i__carry__10_n_5 ),
        .I4(\acc[51]_i_3_n_0 ),
        .I5(\acc1_inferred__1/i__carry__10_n_5 ),
        .O(acc1_in[46]));
  LUT6 #(
    .INIT(64'h8A8A8A8888888A88)) 
    \acc[47]_i_1 
       (.I0(state[0]),
        .I1(\d3s_din[47]_i_1_n_0 ),
        .I2(state[1]),
        .I3(\acc1_inferred__0/i__carry__10_n_4 ),
        .I4(\acc[51]_i_3_n_0 ),
        .I5(\acc1_inferred__1/i__carry__10_n_4 ),
        .O(acc1_in[47]));
  LUT6 #(
    .INIT(64'h8A8A8A8888888A88)) 
    \acc[4]_i_1 
       (.I0(state[0]),
        .I1(\d3s_din[4]_i_1_n_0 ),
        .I2(state[1]),
        .I3(\acc1_inferred__0/i__carry__0_n_7 ),
        .I4(\acc[51]_i_3_n_0 ),
        .I5(\acc1_inferred__1/i__carry__0_n_7 ),
        .O(acc1_in[4]));
  LUT6 #(
    .INIT(64'hAAAAAAAAAAA8AAAA)) 
    \acc[51]_i_1 
       (.I0(\tap_req[3]_i_3_n_0 ),
        .I1(\tap_req_reg_n_0_[2] ),
        .I2(\tap_req_reg_n_0_[0] ),
        .I3(\tap_req_reg_n_0_[1] ),
        .I4(state[0]),
        .I5(\tap_req_reg_n_0_[3] ),
        .O(\acc[51]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc[51]_i_3 
       (.I0(neg_d2_reg_n_0),
        .I1(sgn_d2_reg_n_0),
        .O(\acc[51]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h8A8A8A8888888A88)) 
    \acc[5]_i_1 
       (.I0(state[0]),
        .I1(\d3s_din[5]_i_1_n_0 ),
        .I2(state[1]),
        .I3(\acc1_inferred__0/i__carry__0_n_6 ),
        .I4(\acc[51]_i_3_n_0 ),
        .I5(\acc1_inferred__1/i__carry__0_n_6 ),
        .O(acc1_in[5]));
  LUT6 #(
    .INIT(64'h8A8A8A8888888A88)) 
    \acc[6]_i_1 
       (.I0(state[0]),
        .I1(\d3s_din[6]_i_1_n_0 ),
        .I2(state[1]),
        .I3(\acc1_inferred__0/i__carry__0_n_5 ),
        .I4(\acc[51]_i_3_n_0 ),
        .I5(\acc1_inferred__1/i__carry__0_n_5 ),
        .O(acc1_in[6]));
  LUT6 #(
    .INIT(64'h8A8A8A8888888A88)) 
    \acc[7]_i_1 
       (.I0(state[0]),
        .I1(\d3s_din[7]_i_1_n_0 ),
        .I2(state[1]),
        .I3(\acc1_inferred__0/i__carry__0_n_4 ),
        .I4(\acc[51]_i_3_n_0 ),
        .I5(\acc1_inferred__1/i__carry__0_n_4 ),
        .O(acc1_in[7]));
  LUT6 #(
    .INIT(64'h8A8A8A8888888A88)) 
    \acc[8]_i_1 
       (.I0(state[0]),
        .I1(\d3s_din[8]_i_1_n_0 ),
        .I2(state[1]),
        .I3(\acc1_inferred__0/i__carry__1_n_7 ),
        .I4(\acc[51]_i_3_n_0 ),
        .I5(\acc1_inferred__1/i__carry__1_n_7 ),
        .O(acc1_in[8]));
  LUT6 #(
    .INIT(64'h8A8A8A8888888A88)) 
    \acc[9]_i_1 
       (.I0(state[0]),
        .I1(\d3s_din[9]_i_1_n_0 ),
        .I2(state[1]),
        .I3(\acc1_inferred__0/i__carry__1_n_6 ),
        .I4(\acc[51]_i_3_n_0 ),
        .I5(\acc1_inferred__1/i__carry__1_n_6 ),
        .O(acc1_in[9]));
  FDRE \acc_reg[0] 
       (.C(s_axi_aclk),
        .CE(\acc[51]_i_1_n_0 ),
        .D(acc1_in[0]),
        .Q(\acc_reg_n_0_[0] ),
        .R(SR));
  FDRE \acc_reg[10] 
       (.C(s_axi_aclk),
        .CE(\acc[51]_i_1_n_0 ),
        .D(acc1_in[10]),
        .Q(\acc_reg_n_0_[10] ),
        .R(SR));
  FDRE \acc_reg[11] 
       (.C(s_axi_aclk),
        .CE(\acc[51]_i_1_n_0 ),
        .D(acc1_in[11]),
        .Q(\acc_reg_n_0_[11] ),
        .R(SR));
  FDRE \acc_reg[12] 
       (.C(s_axi_aclk),
        .CE(\acc[51]_i_1_n_0 ),
        .D(acc1_in[12]),
        .Q(\acc_reg_n_0_[12] ),
        .R(SR));
  FDRE \acc_reg[13] 
       (.C(s_axi_aclk),
        .CE(\acc[51]_i_1_n_0 ),
        .D(acc1_in[13]),
        .Q(\acc_reg_n_0_[13] ),
        .R(SR));
  FDRE \acc_reg[14] 
       (.C(s_axi_aclk),
        .CE(\acc[51]_i_1_n_0 ),
        .D(acc1_in[14]),
        .Q(\acc_reg_n_0_[14] ),
        .R(SR));
  FDRE \acc_reg[15] 
       (.C(s_axi_aclk),
        .CE(\acc[51]_i_1_n_0 ),
        .D(acc1_in[15]),
        .Q(\acc_reg_n_0_[15] ),
        .R(SR));
  FDRE \acc_reg[16] 
       (.C(s_axi_aclk),
        .CE(\acc[51]_i_1_n_0 ),
        .D(acc1_in[16]),
        .Q(\acc_reg_n_0_[16] ),
        .R(SR));
  FDRE \acc_reg[17] 
       (.C(s_axi_aclk),
        .CE(\acc[51]_i_1_n_0 ),
        .D(acc1_in[17]),
        .Q(\acc_reg_n_0_[17] ),
        .R(SR));
  FDRE \acc_reg[18] 
       (.C(s_axi_aclk),
        .CE(\acc[51]_i_1_n_0 ),
        .D(acc1_in[18]),
        .Q(\acc_reg_n_0_[18] ),
        .R(SR));
  FDRE \acc_reg[19] 
       (.C(s_axi_aclk),
        .CE(\acc[51]_i_1_n_0 ),
        .D(acc1_in[19]),
        .Q(\acc_reg_n_0_[19] ),
        .R(SR));
  FDRE \acc_reg[1] 
       (.C(s_axi_aclk),
        .CE(\acc[51]_i_1_n_0 ),
        .D(acc1_in[1]),
        .Q(\acc_reg_n_0_[1] ),
        .R(SR));
  FDRE \acc_reg[20] 
       (.C(s_axi_aclk),
        .CE(\acc[51]_i_1_n_0 ),
        .D(acc1_in[20]),
        .Q(\acc_reg_n_0_[20] ),
        .R(SR));
  FDRE \acc_reg[21] 
       (.C(s_axi_aclk),
        .CE(\acc[51]_i_1_n_0 ),
        .D(acc1_in[21]),
        .Q(\acc_reg_n_0_[21] ),
        .R(SR));
  FDRE \acc_reg[22] 
       (.C(s_axi_aclk),
        .CE(\acc[51]_i_1_n_0 ),
        .D(acc1_in[22]),
        .Q(\acc_reg_n_0_[22] ),
        .R(SR));
  FDRE \acc_reg[23] 
       (.C(s_axi_aclk),
        .CE(\acc[51]_i_1_n_0 ),
        .D(acc1_in[23]),
        .Q(\acc_reg_n_0_[23] ),
        .R(SR));
  FDRE \acc_reg[24] 
       (.C(s_axi_aclk),
        .CE(\acc[51]_i_1_n_0 ),
        .D(acc1_in[24]),
        .Q(\acc_reg_n_0_[24] ),
        .R(SR));
  FDRE \acc_reg[25] 
       (.C(s_axi_aclk),
        .CE(\acc[51]_i_1_n_0 ),
        .D(acc1_in[25]),
        .Q(\acc_reg_n_0_[25] ),
        .R(SR));
  FDRE \acc_reg[26] 
       (.C(s_axi_aclk),
        .CE(\acc[51]_i_1_n_0 ),
        .D(acc1_in[26]),
        .Q(\acc_reg_n_0_[26] ),
        .R(SR));
  FDRE \acc_reg[27] 
       (.C(s_axi_aclk),
        .CE(\acc[51]_i_1_n_0 ),
        .D(acc1_in[27]),
        .Q(\acc_reg_n_0_[27] ),
        .R(SR));
  FDRE \acc_reg[28] 
       (.C(s_axi_aclk),
        .CE(\acc[51]_i_1_n_0 ),
        .D(acc1_in[28]),
        .Q(\acc_reg_n_0_[28] ),
        .R(SR));
  FDRE \acc_reg[29] 
       (.C(s_axi_aclk),
        .CE(\acc[51]_i_1_n_0 ),
        .D(acc1_in[29]),
        .Q(\acc_reg_n_0_[29] ),
        .R(SR));
  FDRE \acc_reg[2] 
       (.C(s_axi_aclk),
        .CE(\acc[51]_i_1_n_0 ),
        .D(acc1_in[2]),
        .Q(\acc_reg_n_0_[2] ),
        .R(SR));
  FDRE \acc_reg[30] 
       (.C(s_axi_aclk),
        .CE(\acc[51]_i_1_n_0 ),
        .D(acc1_in[30]),
        .Q(\acc_reg_n_0_[30] ),
        .R(SR));
  FDRE \acc_reg[31] 
       (.C(s_axi_aclk),
        .CE(\acc[51]_i_1_n_0 ),
        .D(acc1_in[31]),
        .Q(\acc_reg_n_0_[31] ),
        .R(SR));
  FDRE \acc_reg[32] 
       (.C(s_axi_aclk),
        .CE(\acc[51]_i_1_n_0 ),
        .D(acc1_in[32]),
        .Q(\acc_reg_n_0_[32] ),
        .R(SR));
  FDRE \acc_reg[33] 
       (.C(s_axi_aclk),
        .CE(\acc[51]_i_1_n_0 ),
        .D(acc1_in[33]),
        .Q(\acc_reg_n_0_[33] ),
        .R(SR));
  FDRE \acc_reg[34] 
       (.C(s_axi_aclk),
        .CE(\acc[51]_i_1_n_0 ),
        .D(acc1_in[34]),
        .Q(\acc_reg_n_0_[34] ),
        .R(SR));
  FDRE \acc_reg[35] 
       (.C(s_axi_aclk),
        .CE(\acc[51]_i_1_n_0 ),
        .D(acc1_in[35]),
        .Q(\acc_reg_n_0_[35] ),
        .R(SR));
  FDRE \acc_reg[36] 
       (.C(s_axi_aclk),
        .CE(\acc[51]_i_1_n_0 ),
        .D(acc1_in[36]),
        .Q(\acc_reg_n_0_[36] ),
        .R(SR));
  FDRE \acc_reg[37] 
       (.C(s_axi_aclk),
        .CE(\acc[51]_i_1_n_0 ),
        .D(acc1_in[37]),
        .Q(\acc_reg_n_0_[37] ),
        .R(SR));
  FDRE \acc_reg[38] 
       (.C(s_axi_aclk),
        .CE(\acc[51]_i_1_n_0 ),
        .D(acc1_in[38]),
        .Q(\acc_reg_n_0_[38] ),
        .R(SR));
  FDRE \acc_reg[39] 
       (.C(s_axi_aclk),
        .CE(\acc[51]_i_1_n_0 ),
        .D(acc1_in[39]),
        .Q(\acc_reg_n_0_[39] ),
        .R(SR));
  FDRE \acc_reg[3] 
       (.C(s_axi_aclk),
        .CE(\acc[51]_i_1_n_0 ),
        .D(acc1_in[3]),
        .Q(\acc_reg_n_0_[3] ),
        .R(SR));
  FDRE \acc_reg[40] 
       (.C(s_axi_aclk),
        .CE(\acc[51]_i_1_n_0 ),
        .D(acc1_in[40]),
        .Q(\acc_reg_n_0_[40] ),
        .R(SR));
  FDRE \acc_reg[41] 
       (.C(s_axi_aclk),
        .CE(\acc[51]_i_1_n_0 ),
        .D(acc1_in[41]),
        .Q(\acc_reg_n_0_[41] ),
        .R(SR));
  FDRE \acc_reg[42] 
       (.C(s_axi_aclk),
        .CE(\acc[51]_i_1_n_0 ),
        .D(acc1_in[42]),
        .Q(\acc_reg_n_0_[42] ),
        .R(SR));
  FDRE \acc_reg[43] 
       (.C(s_axi_aclk),
        .CE(\acc[51]_i_1_n_0 ),
        .D(acc1_in[43]),
        .Q(\acc_reg_n_0_[43] ),
        .R(SR));
  FDRE \acc_reg[44] 
       (.C(s_axi_aclk),
        .CE(\acc[51]_i_1_n_0 ),
        .D(acc1_in[44]),
        .Q(\acc_reg_n_0_[44] ),
        .R(SR));
  FDRE \acc_reg[45] 
       (.C(s_axi_aclk),
        .CE(\acc[51]_i_1_n_0 ),
        .D(acc1_in[45]),
        .Q(\acc_reg_n_0_[45] ),
        .R(SR));
  FDRE \acc_reg[46] 
       (.C(s_axi_aclk),
        .CE(\acc[51]_i_1_n_0 ),
        .D(acc1_in[46]),
        .Q(\acc_reg_n_0_[46] ),
        .R(SR));
  FDRE \acc_reg[47] 
       (.C(s_axi_aclk),
        .CE(\acc[51]_i_1_n_0 ),
        .D(acc1_in[47]),
        .Q(\acc_reg_n_0_[47] ),
        .R(SR));
  FDRE \acc_reg[48] 
       (.C(s_axi_aclk),
        .CE(\acc[51]_i_1_n_0 ),
        .D(acc1_in[48]),
        .Q(\acc_reg_n_0_[48] ),
        .R(SR));
  FDRE \acc_reg[49] 
       (.C(s_axi_aclk),
        .CE(\acc[51]_i_1_n_0 ),
        .D(acc1_in[49]),
        .Q(\acc_reg_n_0_[49] ),
        .R(SR));
  FDRE \acc_reg[4] 
       (.C(s_axi_aclk),
        .CE(\acc[51]_i_1_n_0 ),
        .D(acc1_in[4]),
        .Q(\acc_reg_n_0_[4] ),
        .R(SR));
  FDRE \acc_reg[50] 
       (.C(s_axi_aclk),
        .CE(\acc[51]_i_1_n_0 ),
        .D(acc1_in[50]),
        .Q(\acc_reg_n_0_[50] ),
        .R(SR));
  FDRE \acc_reg[51] 
       (.C(s_axi_aclk),
        .CE(\acc[51]_i_1_n_0 ),
        .D(acc1_in[51]),
        .Q(\acc_reg_n_0_[51] ),
        .R(SR));
  FDRE \acc_reg[5] 
       (.C(s_axi_aclk),
        .CE(\acc[51]_i_1_n_0 ),
        .D(acc1_in[5]),
        .Q(\acc_reg_n_0_[5] ),
        .R(SR));
  FDRE \acc_reg[6] 
       (.C(s_axi_aclk),
        .CE(\acc[51]_i_1_n_0 ),
        .D(acc1_in[6]),
        .Q(\acc_reg_n_0_[6] ),
        .R(SR));
  FDRE \acc_reg[7] 
       (.C(s_axi_aclk),
        .CE(\acc[51]_i_1_n_0 ),
        .D(acc1_in[7]),
        .Q(\acc_reg_n_0_[7] ),
        .R(SR));
  FDRE \acc_reg[8] 
       (.C(s_axi_aclk),
        .CE(\acc[51]_i_1_n_0 ),
        .D(acc1_in[8]),
        .Q(\acc_reg_n_0_[8] ),
        .R(SR));
  FDRE \acc_reg[9] 
       (.C(s_axi_aclk),
        .CE(\acc[51]_i_1_n_0 ),
        .D(acc1_in[9]),
        .Q(\acc_reg_n_0_[9] ),
        .R(SR));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \buf_addr1_inferred__0/i__carry 
       (.CI(1'b0),
        .CO({\buf_addr1_inferred__0/i__carry_n_0 ,\buf_addr1_inferred__0/i__carry_n_1 ,\buf_addr1_inferred__0/i__carry_n_2 ,\buf_addr1_inferred__0/i__carry_n_3 }),
        .CYINIT(\n_idx_reg_n_0_[0] ),
        .DI({\n_idx_reg_n_0_[4] ,\n_idx_reg_n_0_[3] ,\n_idx_reg_n_0_[2] ,\n_idx_reg_n_0_[1] }),
        .O(in20[4:1]),
        .S({i__carry_i_1__6_n_0,i__carry_i_2__8_n_0,i__carry_i_3__8_n_0,i__carry_i_4__2_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \buf_addr1_inferred__0/i__carry__0 
       (.CI(\buf_addr1_inferred__0/i__carry_n_0 ),
        .CO({\buf_addr1_inferred__0/i__carry__0_n_0 ,\buf_addr1_inferred__0/i__carry__0_n_1 ,\buf_addr1_inferred__0/i__carry__0_n_2 ,\buf_addr1_inferred__0/i__carry__0_n_3 }),
        .CYINIT(1'b0),
        .DI({\n_idx_reg_n_0_[8] ,\n_idx_reg_n_0_[7] ,\n_idx_reg_n_0_[6] ,\n_idx_reg_n_0_[5] }),
        .O(in20[8:5]),
        .S({i__carry__0_i_1__6_n_0,i__carry__0_i_2__7_n_0,i__carry__0_i_3__4_n_0,i__carry__0_i_4__6_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \buf_addr1_inferred__0/i__carry__1 
       (.CI(\buf_addr1_inferred__0/i__carry__0_n_0 ),
        .CO(\NLW_buf_addr1_inferred__0/i__carry__1_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_buf_addr1_inferred__0/i__carry__1_O_UNCONNECTED [3:1],in20[9]}),
        .S({1'b0,1'b0,1'b0,i__carry__1_i_1_n_0}));
  (* SOFT_HLUTNM = "soft_lutpair50" *) 
  LUT4 #(
    .INIT(16'hD3C2)) 
    \buf_addr[0]_i_1 
       (.I0(state[1]),
        .I1(state[2]),
        .I2(\n_idx_reg_n_0_[0] ),
        .I3(\load_cnt_reg_n_0_[0] ),
        .O(\buf_addr[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CF3FAFA0C030)) 
    \buf_addr[1]_i_1 
       (.I0(in20[1]),
        .I1(\n_idx_reg_n_0_[0] ),
        .I2(\buf_addr[9]_i_5_n_0 ),
        .I3(\n_idx_reg_n_0_[1] ),
        .I4(\buf_addr[9]_i_6_n_0 ),
        .I5(\load_cnt_reg_n_0_[1] ),
        .O(\buf_addr[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CF3FAFA0C030)) 
    \buf_addr[2]_i_1 
       (.I0(in20[2]),
        .I1(\buf_addr[2]_i_2_n_0 ),
        .I2(\buf_addr[9]_i_5_n_0 ),
        .I3(\n_idx_reg_n_0_[2] ),
        .I4(\buf_addr[9]_i_6_n_0 ),
        .I5(\load_cnt_reg_n_0_[2] ),
        .O(\buf_addr[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair49" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \buf_addr[2]_i_2 
       (.I0(\n_idx_reg_n_0_[1] ),
        .I1(\n_idx_reg_n_0_[0] ),
        .O(\buf_addr[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \buf_addr[3]_i_1 
       (.I0(in20[3]),
        .I1(\buf_addr[3]_i_2_n_0 ),
        .I2(\buf_addr[9]_i_5_n_0 ),
        .I3(\n_idx_reg_n_0_[3] ),
        .I4(\buf_addr[9]_i_6_n_0 ),
        .I5(\load_cnt_reg_n_0_[3] ),
        .O(\buf_addr[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair49" *) 
  LUT4 #(
    .INIT(16'h56AA)) 
    \buf_addr[3]_i_2 
       (.I0(\n_idx_reg_n_0_[3] ),
        .I1(\n_idx_reg_n_0_[1] ),
        .I2(\n_idx_reg_n_0_[0] ),
        .I3(\n_idx_reg_n_0_[2] ),
        .O(\buf_addr[3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \buf_addr[4]_i_1 
       (.I0(in20[4]),
        .I1(\buf_addr[4]_i_2_n_0 ),
        .I2(\buf_addr[9]_i_5_n_0 ),
        .I3(\n_idx_reg_n_0_[4] ),
        .I4(\buf_addr[9]_i_6_n_0 ),
        .I5(\load_cnt_reg_n_0_[4] ),
        .O(\buf_addr[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair46" *) 
  LUT5 #(
    .INIT(32'h95959555)) 
    \buf_addr[4]_i_2 
       (.I0(\n_idx_reg_n_0_[4] ),
        .I1(\n_idx_reg_n_0_[2] ),
        .I2(\n_idx_reg_n_0_[3] ),
        .I3(\n_idx_reg_n_0_[1] ),
        .I4(\n_idx_reg_n_0_[0] ),
        .O(\buf_addr[4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \buf_addr[5]_i_1 
       (.I0(in20[5]),
        .I1(\buf_addr[5]_i_2_n_0 ),
        .I2(\buf_addr[9]_i_5_n_0 ),
        .I3(\n_idx_reg_n_0_[5] ),
        .I4(\buf_addr[9]_i_6_n_0 ),
        .I5(\load_cnt_reg_n_0_[5] ),
        .O(\buf_addr[5]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAAA9555555)) 
    \buf_addr[5]_i_2 
       (.I0(\n_idx_reg_n_0_[5] ),
        .I1(\n_idx_reg_n_0_[0] ),
        .I2(\n_idx_reg_n_0_[1] ),
        .I3(\n_idx_reg_n_0_[3] ),
        .I4(\n_idx_reg_n_0_[2] ),
        .I5(\n_idx_reg_n_0_[4] ),
        .O(\buf_addr[5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CF3FAFA0C030)) 
    \buf_addr[6]_i_1 
       (.I0(in20[6]),
        .I1(\buf_addr[6]_i_2_n_0 ),
        .I2(\buf_addr[9]_i_5_n_0 ),
        .I3(\n_idx_reg_n_0_[6] ),
        .I4(\buf_addr[9]_i_6_n_0 ),
        .I5(\load_cnt_reg_n_0_[6] ),
        .O(\buf_addr[6]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFEAAAAAA)) 
    \buf_addr[6]_i_2 
       (.I0(\n_idx_reg_n_0_[5] ),
        .I1(\n_idx_reg_n_0_[0] ),
        .I2(\n_idx_reg_n_0_[1] ),
        .I3(\n_idx_reg_n_0_[3] ),
        .I4(\n_idx_reg_n_0_[2] ),
        .I5(\n_idx_reg_n_0_[4] ),
        .O(\buf_addr[6]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CF3FAFA0C030)) 
    \buf_addr[7]_i_1 
       (.I0(in20[7]),
        .I1(\buf_addr[7]_i_2_n_0 ),
        .I2(\buf_addr[9]_i_5_n_0 ),
        .I3(\n_idx_reg_n_0_[7] ),
        .I4(\buf_addr[9]_i_6_n_0 ),
        .I5(\load_cnt_reg_n_0_[7] ),
        .O(\buf_addr[7]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFEEEEFEEE)) 
    \buf_addr[7]_i_2 
       (.I0(\n_idx_reg_n_0_[6] ),
        .I1(\n_idx_reg_n_0_[4] ),
        .I2(\n_idx_reg_n_0_[2] ),
        .I3(\n_idx_reg_n_0_[3] ),
        .I4(\buf_addr[2]_i_2_n_0 ),
        .I5(\n_idx_reg_n_0_[5] ),
        .O(\buf_addr[7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \buf_addr[8]_i_1 
       (.I0(in20[8]),
        .I1(\buf_addr[8]_i_2_n_0 ),
        .I2(\buf_addr[9]_i_5_n_0 ),
        .I3(\n_idx_reg_n_0_[8] ),
        .I4(\buf_addr[9]_i_6_n_0 ),
        .I5(\load_cnt_reg_n_0_[8] ),
        .O(\buf_addr[8]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair43" *) 
  LUT4 #(
    .INIT(16'hAAA9)) 
    \buf_addr[8]_i_2 
       (.I0(\n_idx_reg_n_0_[8] ),
        .I1(\n_idx_reg_n_0_[6] ),
        .I2(\buf_addr[6]_i_2_n_0 ),
        .I3(\n_idx_reg_n_0_[7] ),
        .O(\buf_addr[8]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0B000B003F003000)) 
    \buf_addr[9]_i_1 
       (.I0(\buf_addr[9]_i_3_n_0 ),
        .I1(state[0]),
        .I2(state[2]),
        .I3(\reg_control_reg[1]_rep__0 ),
        .I4(push_pulse),
        .I5(state[1]),
        .O(\buf_addr[9]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \buf_addr[9]_i_2 
       (.I0(in20[9]),
        .I1(\buf_addr[9]_i_4_n_0 ),
        .I2(\buf_addr[9]_i_5_n_0 ),
        .I3(\n_idx_reg_n_0_[9] ),
        .I4(\buf_addr[9]_i_6_n_0 ),
        .I5(\load_cnt_reg_n_0_[9] ),
        .O(\buf_addr[9]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h1555)) 
    \buf_addr[9]_i_3 
       (.I0(\tap_req_reg_n_0_[3] ),
        .I1(\tap_req_reg_n_0_[1] ),
        .I2(\tap_req_reg_n_0_[0] ),
        .I3(\tap_req_reg_n_0_[2] ),
        .O(\buf_addr[9]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair43" *) 
  LUT5 #(
    .INIT(32'hAAAAAAA9)) 
    \buf_addr[9]_i_4 
       (.I0(\n_idx_reg_n_0_[9] ),
        .I1(\n_idx_reg_n_0_[7] ),
        .I2(\buf_addr[6]_i_2_n_0 ),
        .I3(\n_idx_reg_n_0_[6] ),
        .I4(\n_idx_reg_n_0_[8] ),
        .O(\buf_addr[9]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair52" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \buf_addr[9]_i_5 
       (.I0(state[1]),
        .I1(state[2]),
        .O(\buf_addr[9]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair54" *) 
  LUT3 #(
    .INIT(8'hEA)) 
    \buf_addr[9]_i_6 
       (.I0(state[2]),
        .I1(state[0]),
        .I2(state[1]),
        .O(\buf_addr[9]_i_6_n_0 ));
  FDRE \buf_addr_reg[0] 
       (.C(s_axi_aclk),
        .CE(\buf_addr[9]_i_1_n_0 ),
        .D(\buf_addr[0]_i_1_n_0 ),
        .Q(\buf_addr_reg_n_0_[0] ),
        .R(SR));
  FDRE \buf_addr_reg[1] 
       (.C(s_axi_aclk),
        .CE(\buf_addr[9]_i_1_n_0 ),
        .D(\buf_addr[1]_i_1_n_0 ),
        .Q(\buf_addr_reg_n_0_[1] ),
        .R(SR));
  FDRE \buf_addr_reg[2] 
       (.C(s_axi_aclk),
        .CE(\buf_addr[9]_i_1_n_0 ),
        .D(\buf_addr[2]_i_1_n_0 ),
        .Q(\buf_addr_reg_n_0_[2] ),
        .R(SR));
  FDRE \buf_addr_reg[3] 
       (.C(s_axi_aclk),
        .CE(\buf_addr[9]_i_1_n_0 ),
        .D(\buf_addr[3]_i_1_n_0 ),
        .Q(\buf_addr_reg_n_0_[3] ),
        .R(SR));
  FDRE \buf_addr_reg[4] 
       (.C(s_axi_aclk),
        .CE(\buf_addr[9]_i_1_n_0 ),
        .D(\buf_addr[4]_i_1_n_0 ),
        .Q(\buf_addr_reg_n_0_[4] ),
        .R(SR));
  FDRE \buf_addr_reg[5] 
       (.C(s_axi_aclk),
        .CE(\buf_addr[9]_i_1_n_0 ),
        .D(\buf_addr[5]_i_1_n_0 ),
        .Q(\buf_addr_reg_n_0_[5] ),
        .R(SR));
  FDRE \buf_addr_reg[6] 
       (.C(s_axi_aclk),
        .CE(\buf_addr[9]_i_1_n_0 ),
        .D(\buf_addr[6]_i_1_n_0 ),
        .Q(\buf_addr_reg_n_0_[6] ),
        .R(SR));
  FDRE \buf_addr_reg[7] 
       (.C(s_axi_aclk),
        .CE(\buf_addr[9]_i_1_n_0 ),
        .D(\buf_addr[7]_i_1_n_0 ),
        .Q(\buf_addr_reg_n_0_[7] ),
        .R(SR));
  FDRE \buf_addr_reg[8] 
       (.C(s_axi_aclk),
        .CE(\buf_addr[9]_i_1_n_0 ),
        .D(\buf_addr[8]_i_1_n_0 ),
        .Q(\buf_addr_reg_n_0_[8] ),
        .R(SR));
  FDRE \buf_addr_reg[9] 
       (.C(s_axi_aclk),
        .CE(\buf_addr[9]_i_1_n_0 ),
        .D(\buf_addr[9]_i_2_n_0 ),
        .Q(\buf_addr_reg_n_0_[9] ),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair51" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \c1_din[37]_i_1 
       (.I0(c1_rel_w[37]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C1_rel_out_reg[51]_0 [37]));
  (* SOFT_HLUTNM = "soft_lutpair55" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \c1_din[38]_i_1 
       (.I0(c1_rel_w[38]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C1_rel_out_reg[51]_0 [38]));
  (* SOFT_HLUTNM = "soft_lutpair55" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \c1_din[39]_i_1 
       (.I0(c1_rel_w[39]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C1_rel_out_reg[51]_0 [39]));
  (* SOFT_HLUTNM = "soft_lutpair56" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \c1_din[40]_i_1 
       (.I0(c1_rel_w[40]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C1_rel_out_reg[51]_0 [40]));
  (* SOFT_HLUTNM = "soft_lutpair56" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \c1_din[41]_i_1 
       (.I0(c1_rel_w[41]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C1_rel_out_reg[51]_0 [41]));
  (* SOFT_HLUTNM = "soft_lutpair57" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \c1_din[42]_i_1 
       (.I0(c1_rel_w[42]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C1_rel_out_reg[51]_0 [42]));
  (* SOFT_HLUTNM = "soft_lutpair57" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \c1_din[43]_i_1 
       (.I0(c1_rel_w[43]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C1_rel_out_reg[51]_0 [43]));
  (* SOFT_HLUTNM = "soft_lutpair58" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \c1_din[44]_i_1 
       (.I0(c1_rel_w[44]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C1_rel_out_reg[51]_0 [44]));
  (* SOFT_HLUTNM = "soft_lutpair58" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \c1_din[45]_i_1 
       (.I0(c1_rel_w[45]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C1_rel_out_reg[51]_0 [45]));
  (* SOFT_HLUTNM = "soft_lutpair59" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \c1_din[46]_i_1 
       (.I0(c1_rel_w[46]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C1_rel_out_reg[51]_0 [46]));
  (* SOFT_HLUTNM = "soft_lutpair59" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \c1_din[47]_i_1 
       (.I0(c1_rel_w[47]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C1_rel_out_reg[51]_0 [47]));
  (* SOFT_HLUTNM = "soft_lutpair60" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \c1_din[48]_i_1 
       (.I0(c1_rel_w[48]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C1_rel_out_reg[51]_0 [48]));
  (* SOFT_HLUTNM = "soft_lutpair60" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \c1_din[49]_i_1 
       (.I0(c1_rel_w[49]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C1_rel_out_reg[51]_0 [49]));
  (* SOFT_HLUTNM = "soft_lutpair61" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \c1_din[50]_i_1 
       (.I0(c1_rel_w[50]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C1_rel_out_reg[51]_0 [50]));
  (* SOFT_HLUTNM = "soft_lutpair61" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \c1_din[51]_i_1 
       (.I0(c1_rel_w[51]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C1_rel_out_reg[51]_0 [51]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 c1_rescaled0_carry
       (.CI(1'b0),
        .CO({c1_rescaled0_carry_n_0,c1_rescaled0_carry_n_1,c1_rescaled0_carry_n_2,c1_rescaled0_carry_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,c1_signed1_carry__2_n_5,1'b0}),
        .O({c1_rescaled0[16:15],NLW_c1_rescaled0_carry_O_UNCONNECTED[1:0]}),
        .S({c1_signed1_carry__3_n_7,c1_signed1_carry__2_n_4,c1_rescaled0_carry_i_1_n_0,c1_signed1_carry__2_n_6}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 c1_rescaled0_carry__0
       (.CI(c1_rescaled0_carry_n_0),
        .CO({c1_rescaled0_carry__0_n_0,c1_rescaled0_carry__0_n_1,c1_rescaled0_carry__0_n_2,c1_rescaled0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(c1_rescaled0[20:17]),
        .S({c1_signed1_carry__4_n_7,c1_signed1_carry__3_n_4,c1_signed1_carry__3_n_5,c1_signed1_carry__3_n_6}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 c1_rescaled0_carry__1
       (.CI(c1_rescaled0_carry__0_n_0),
        .CO({c1_rescaled0_carry__1_n_0,c1_rescaled0_carry__1_n_1,c1_rescaled0_carry__1_n_2,c1_rescaled0_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(c1_rescaled0[24:21]),
        .S({c1_signed1_carry__5_n_7,c1_signed1_carry__4_n_4,c1_signed1_carry__4_n_5,c1_signed1_carry__4_n_6}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 c1_rescaled0_carry__2
       (.CI(c1_rescaled0_carry__1_n_0),
        .CO({c1_rescaled0_carry__2_n_0,c1_rescaled0_carry__2_n_1,c1_rescaled0_carry__2_n_2,c1_rescaled0_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(c1_rescaled0[28:25]),
        .S({c1_signed1_carry__6_n_7,c1_signed1_carry__5_n_4,c1_signed1_carry__5_n_5,c1_signed1_carry__5_n_6}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 c1_rescaled0_carry__3
       (.CI(c1_rescaled0_carry__2_n_0),
        .CO({c1_rescaled0_carry__3_n_0,c1_rescaled0_carry__3_n_1,c1_rescaled0_carry__3_n_2,c1_rescaled0_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(c1_rescaled0[32:29]),
        .S({c1_signed1_carry__7_n_7,c1_signed1_carry__6_n_4,c1_signed1_carry__6_n_5,c1_signed1_carry__6_n_6}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 c1_rescaled0_carry__4
       (.CI(c1_rescaled0_carry__3_n_0),
        .CO({c1_rescaled0_carry__4_n_0,c1_rescaled0_carry__4_n_1,c1_rescaled0_carry__4_n_2,c1_rescaled0_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(c1_rescaled0[36:33]),
        .S({c1_signed1_carry__8_n_7,c1_signed1_carry__7_n_4,c1_signed1_carry__7_n_5,c1_signed1_carry__7_n_6}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 c1_rescaled0_carry__5
       (.CI(c1_rescaled0_carry__4_n_0),
        .CO({c1_rescaled0_carry__5_n_0,c1_rescaled0_carry__5_n_1,c1_rescaled0_carry__5_n_2,c1_rescaled0_carry__5_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(c1_rescaled0[40:37]),
        .S({c1_signed1_carry__9_n_7,c1_signed1_carry__8_n_4,c1_signed1_carry__8_n_5,c1_signed1_carry__8_n_6}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 c1_rescaled0_carry__6
       (.CI(c1_rescaled0_carry__5_n_0),
        .CO({c1_rescaled0_carry__6_n_0,c1_rescaled0_carry__6_n_1,c1_rescaled0_carry__6_n_2,c1_rescaled0_carry__6_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(c1_rescaled0[44:41]),
        .S({c1_signed1_carry__10_n_7,c1_signed1_carry__9_n_4,c1_signed1_carry__9_n_5,c1_signed1_carry__9_n_6}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 c1_rescaled0_carry__7
       (.CI(c1_rescaled0_carry__6_n_0),
        .CO({c1_rescaled0_carry__7_n_0,c1_rescaled0_carry__7_n_1,c1_rescaled0_carry__7_n_2,c1_rescaled0_carry__7_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(c1_rescaled0[48:45]),
        .S({c1_signed1_carry__11_n_7,c1_signed1_carry__10_n_4,c1_signed1_carry__10_n_5,c1_signed1_carry__10_n_6}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 c1_rescaled0_carry__8
       (.CI(c1_rescaled0_carry__7_n_0),
        .CO({NLW_c1_rescaled0_carry__8_CO_UNCONNECTED[3:2],c1_rescaled0_carry__8_n_2,c1_rescaled0_carry__8_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({NLW_c1_rescaled0_carry__8_O_UNCONNECTED[3],c1_rescaled0[51:49]}),
        .S({1'b0,c1_signed1_carry__11_n_4,c1_signed1_carry__11_n_5,c1_signed1_carry__11_n_6}));
  LUT1 #(
    .INIT(2'h1)) 
    c1_rescaled0_carry_i_1
       (.I0(c1_signed1_carry__2_n_5),
        .O(c1_rescaled0_carry_i_1_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 c1_signed1_carry
       (.CI(1'b0),
        .CO({c1_signed1_carry_n_0,c1_signed1_carry_n_1,c1_signed1_carry_n_2,c1_signed1_carry_n_3}),
        .CYINIT(1'b0),
        .DI(d1_dout[3:0]),
        .O(NLW_c1_signed1_carry_O_UNCONNECTED[3:0]),
        .S({u_d1_mem_n_58,u_d1_mem_n_59,u_d1_mem_n_60,u_d1_mem_n_61}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 c1_signed1_carry__0
       (.CI(c1_signed1_carry_n_0),
        .CO({c1_signed1_carry__0_n_0,c1_signed1_carry__0_n_1,c1_signed1_carry__0_n_2,c1_signed1_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI(d1_dout[7:4]),
        .O(NLW_c1_signed1_carry__0_O_UNCONNECTED[3:0]),
        .S({u_d1_mem_n_62,u_d1_mem_n_63,u_d1_mem_n_64,u_d1_mem_n_65}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 c1_signed1_carry__1
       (.CI(c1_signed1_carry__0_n_0),
        .CO({c1_signed1_carry__1_n_0,c1_signed1_carry__1_n_1,c1_signed1_carry__1_n_2,c1_signed1_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI(d1_dout[11:8]),
        .O(NLW_c1_signed1_carry__1_O_UNCONNECTED[3:0]),
        .S({u_d1_mem_n_66,u_d1_mem_n_67,u_d1_mem_n_68,u_d1_mem_n_69}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 c1_signed1_carry__10
       (.CI(c1_signed1_carry__9_n_0),
        .CO({c1_signed1_carry__10_n_0,c1_signed1_carry__10_n_1,c1_signed1_carry__10_n_2,c1_signed1_carry__10_n_3}),
        .CYINIT(1'b0),
        .DI(d1_dout[47:44]),
        .O({c1_signed1_carry__10_n_4,c1_signed1_carry__10_n_5,c1_signed1_carry__10_n_6,c1_signed1_carry__10_n_7}),
        .S({u_d1_mem_n_102,u_d1_mem_n_103,u_d1_mem_n_104,u_d1_mem_n_105}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 c1_signed1_carry__11
       (.CI(c1_signed1_carry__10_n_0),
        .CO({NLW_c1_signed1_carry__11_CO_UNCONNECTED[3],c1_signed1_carry__11_n_1,c1_signed1_carry__11_n_2,c1_signed1_carry__11_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,d1_dout[50:48]}),
        .O({c1_signed1_carry__11_n_4,c1_signed1_carry__11_n_5,c1_signed1_carry__11_n_6,c1_signed1_carry__11_n_7}),
        .S({u_d1_mem_n_3,u_d1_mem_n_4,u_d1_mem_n_5,u_d1_mem_n_6}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 c1_signed1_carry__2
       (.CI(c1_signed1_carry__1_n_0),
        .CO({c1_signed1_carry__2_n_0,c1_signed1_carry__2_n_1,c1_signed1_carry__2_n_2,c1_signed1_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI(d1_dout[15:12]),
        .O({c1_signed1_carry__2_n_4,c1_signed1_carry__2_n_5,c1_signed1_carry__2_n_6,NLW_c1_signed1_carry__2_O_UNCONNECTED[0]}),
        .S({u_d1_mem_n_70,u_d1_mem_n_71,u_d1_mem_n_72,u_d1_mem_n_73}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 c1_signed1_carry__3
       (.CI(c1_signed1_carry__2_n_0),
        .CO({c1_signed1_carry__3_n_0,c1_signed1_carry__3_n_1,c1_signed1_carry__3_n_2,c1_signed1_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI(d1_dout[19:16]),
        .O({c1_signed1_carry__3_n_4,c1_signed1_carry__3_n_5,c1_signed1_carry__3_n_6,c1_signed1_carry__3_n_7}),
        .S({u_d1_mem_n_74,u_d1_mem_n_75,u_d1_mem_n_76,u_d1_mem_n_77}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 c1_signed1_carry__4
       (.CI(c1_signed1_carry__3_n_0),
        .CO({c1_signed1_carry__4_n_0,c1_signed1_carry__4_n_1,c1_signed1_carry__4_n_2,c1_signed1_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI(d1_dout[23:20]),
        .O({c1_signed1_carry__4_n_4,c1_signed1_carry__4_n_5,c1_signed1_carry__4_n_6,c1_signed1_carry__4_n_7}),
        .S({u_d1_mem_n_78,u_d1_mem_n_79,u_d1_mem_n_80,u_d1_mem_n_81}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 c1_signed1_carry__5
       (.CI(c1_signed1_carry__4_n_0),
        .CO({c1_signed1_carry__5_n_0,c1_signed1_carry__5_n_1,c1_signed1_carry__5_n_2,c1_signed1_carry__5_n_3}),
        .CYINIT(1'b0),
        .DI(d1_dout[27:24]),
        .O({c1_signed1_carry__5_n_4,c1_signed1_carry__5_n_5,c1_signed1_carry__5_n_6,c1_signed1_carry__5_n_7}),
        .S({u_d1_mem_n_82,u_d1_mem_n_83,u_d1_mem_n_84,u_d1_mem_n_85}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 c1_signed1_carry__6
       (.CI(c1_signed1_carry__5_n_0),
        .CO({c1_signed1_carry__6_n_0,c1_signed1_carry__6_n_1,c1_signed1_carry__6_n_2,c1_signed1_carry__6_n_3}),
        .CYINIT(1'b0),
        .DI(d1_dout[31:28]),
        .O({c1_signed1_carry__6_n_4,c1_signed1_carry__6_n_5,c1_signed1_carry__6_n_6,c1_signed1_carry__6_n_7}),
        .S({u_d1_mem_n_86,u_d1_mem_n_87,u_d1_mem_n_88,u_d1_mem_n_89}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 c1_signed1_carry__7
       (.CI(c1_signed1_carry__6_n_0),
        .CO({c1_signed1_carry__7_n_0,c1_signed1_carry__7_n_1,c1_signed1_carry__7_n_2,c1_signed1_carry__7_n_3}),
        .CYINIT(1'b0),
        .DI(d1_dout[35:32]),
        .O({c1_signed1_carry__7_n_4,c1_signed1_carry__7_n_5,c1_signed1_carry__7_n_6,c1_signed1_carry__7_n_7}),
        .S({u_d1_mem_n_90,u_d1_mem_n_91,u_d1_mem_n_92,u_d1_mem_n_93}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 c1_signed1_carry__8
       (.CI(c1_signed1_carry__7_n_0),
        .CO({c1_signed1_carry__8_n_0,c1_signed1_carry__8_n_1,c1_signed1_carry__8_n_2,c1_signed1_carry__8_n_3}),
        .CYINIT(1'b0),
        .DI(d1_dout[39:36]),
        .O({c1_signed1_carry__8_n_4,c1_signed1_carry__8_n_5,c1_signed1_carry__8_n_6,c1_signed1_carry__8_n_7}),
        .S({u_d1_mem_n_94,u_d1_mem_n_95,u_d1_mem_n_96,u_d1_mem_n_97}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 c1_signed1_carry__9
       (.CI(c1_signed1_carry__8_n_0),
        .CO({c1_signed1_carry__9_n_0,c1_signed1_carry__9_n_1,c1_signed1_carry__9_n_2,c1_signed1_carry__9_n_3}),
        .CYINIT(1'b0),
        .DI(d1_dout[43:40]),
        .O({c1_signed1_carry__9_n_4,c1_signed1_carry__9_n_5,c1_signed1_carry__9_n_6,c1_signed1_carry__9_n_7}),
        .S({u_d1_mem_n_98,u_d1_mem_n_99,u_d1_mem_n_100,u_d1_mem_n_101}));
  (* SOFT_HLUTNM = "soft_lutpair62" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \c2_din[37]_i_1 
       (.I0(c2_rel_w[37]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C2_rel_out_reg[51]_0 [37]));
  (* SOFT_HLUTNM = "soft_lutpair62" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \c2_din[38]_i_1 
       (.I0(c2_rel_w[38]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C2_rel_out_reg[51]_0 [38]));
  (* SOFT_HLUTNM = "soft_lutpair63" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \c2_din[39]_i_1 
       (.I0(c2_rel_w[39]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C2_rel_out_reg[51]_0 [39]));
  (* SOFT_HLUTNM = "soft_lutpair63" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \c2_din[40]_i_1 
       (.I0(c2_rel_w[40]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C2_rel_out_reg[51]_0 [40]));
  (* SOFT_HLUTNM = "soft_lutpair64" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \c2_din[41]_i_1 
       (.I0(c2_rel_w[41]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C2_rel_out_reg[51]_0 [41]));
  (* SOFT_HLUTNM = "soft_lutpair64" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \c2_din[42]_i_1 
       (.I0(c2_rel_w[42]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C2_rel_out_reg[51]_0 [42]));
  (* SOFT_HLUTNM = "soft_lutpair65" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \c2_din[43]_i_1 
       (.I0(c2_rel_w[43]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C2_rel_out_reg[51]_0 [43]));
  (* SOFT_HLUTNM = "soft_lutpair65" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \c2_din[44]_i_1 
       (.I0(c2_rel_w[44]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C2_rel_out_reg[51]_0 [44]));
  (* SOFT_HLUTNM = "soft_lutpair66" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \c2_din[45]_i_1 
       (.I0(c2_rel_w[45]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C2_rel_out_reg[51]_0 [45]));
  (* SOFT_HLUTNM = "soft_lutpair66" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \c2_din[46]_i_1 
       (.I0(c2_rel_w[46]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C2_rel_out_reg[51]_0 [46]));
  (* SOFT_HLUTNM = "soft_lutpair67" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \c2_din[47]_i_1 
       (.I0(c2_rel_w[47]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C2_rel_out_reg[51]_0 [47]));
  (* SOFT_HLUTNM = "soft_lutpair67" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \c2_din[48]_i_1 
       (.I0(c2_rel_w[48]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C2_rel_out_reg[51]_0 [48]));
  (* SOFT_HLUTNM = "soft_lutpair68" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \c2_din[49]_i_1 
       (.I0(c2_rel_w[49]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C2_rel_out_reg[51]_0 [49]));
  (* SOFT_HLUTNM = "soft_lutpair68" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \c2_din[50]_i_1 
       (.I0(c2_rel_w[50]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C2_rel_out_reg[51]_0 [50]));
  (* SOFT_HLUTNM = "soft_lutpair69" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \c2_din[51]_i_1 
       (.I0(c2_rel_w[51]),
        .I1(\C2_rel_out_reg[36]_0 ),
        .I2(\C2_rel_out_reg[36]_1 ),
        .O(\C2_rel_out_reg[51]_0 [51]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 c2_rescaled0_carry
       (.CI(1'b0),
        .CO({c2_rescaled0_carry_n_0,c2_rescaled0_carry_n_1,c2_rescaled0_carry_n_2,c2_rescaled0_carry_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,d2_dout[14],1'b0}),
        .O({c2_rescaled0[16:15],NLW_c2_rescaled0_carry_O_UNCONNECTED[1:0]}),
        .S({d2_dout[16:15],u_d2_mem_n_5,d2_dout[13]}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 c2_rescaled0_carry__0
       (.CI(c2_rescaled0_carry_n_0),
        .CO({c2_rescaled0_carry__0_n_0,c2_rescaled0_carry__0_n_1,c2_rescaled0_carry__0_n_2,c2_rescaled0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(c2_rescaled0[20:17]),
        .S(d2_dout[20:17]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 c2_rescaled0_carry__1
       (.CI(c2_rescaled0_carry__0_n_0),
        .CO({c2_rescaled0_carry__1_n_0,c2_rescaled0_carry__1_n_1,c2_rescaled0_carry__1_n_2,c2_rescaled0_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(c2_rescaled0[24:21]),
        .S(d2_dout[24:21]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 c2_rescaled0_carry__2
       (.CI(c2_rescaled0_carry__1_n_0),
        .CO({c2_rescaled0_carry__2_n_0,c2_rescaled0_carry__2_n_1,c2_rescaled0_carry__2_n_2,c2_rescaled0_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(c2_rescaled0[28:25]),
        .S(d2_dout[28:25]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 c2_rescaled0_carry__3
       (.CI(c2_rescaled0_carry__2_n_0),
        .CO({c2_rescaled0_carry__3_n_0,c2_rescaled0_carry__3_n_1,c2_rescaled0_carry__3_n_2,c2_rescaled0_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(c2_rescaled0[32:29]),
        .S(d2_dout[32:29]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 c2_rescaled0_carry__4
       (.CI(c2_rescaled0_carry__3_n_0),
        .CO({c2_rescaled0_carry__4_n_0,c2_rescaled0_carry__4_n_1,c2_rescaled0_carry__4_n_2,c2_rescaled0_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(c2_rescaled0[36:33]),
        .S(d2_dout[36:33]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 c2_rescaled0_carry__5
       (.CI(c2_rescaled0_carry__4_n_0),
        .CO({c2_rescaled0_carry__5_n_0,c2_rescaled0_carry__5_n_1,c2_rescaled0_carry__5_n_2,c2_rescaled0_carry__5_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(c2_rescaled0[40:37]),
        .S(d2_dout[40:37]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 c2_rescaled0_carry__6
       (.CI(c2_rescaled0_carry__5_n_0),
        .CO({c2_rescaled0_carry__6_n_0,c2_rescaled0_carry__6_n_1,c2_rescaled0_carry__6_n_2,c2_rescaled0_carry__6_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(c2_rescaled0[44:41]),
        .S(d2_dout[44:41]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 c2_rescaled0_carry__7
       (.CI(c2_rescaled0_carry__6_n_0),
        .CO({c2_rescaled0_carry__7_n_0,c2_rescaled0_carry__7_n_1,c2_rescaled0_carry__7_n_2,c2_rescaled0_carry__7_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(c2_rescaled0[48:45]),
        .S(d2_dout[48:45]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 c2_rescaled0_carry__8
       (.CI(c2_rescaled0_carry__7_n_0),
        .CO({NLW_c2_rescaled0_carry__8_CO_UNCONNECTED[3:2],c2_rescaled0_carry__8_n_2,c2_rescaled0_carry__8_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({NLW_c2_rescaled0_carry__8_O_UNCONNECTED[3],c2_rescaled0[51:49]}),
        .S({1'b0,d2_dout[51:49]}));
  FDRE \d1_din_reg[0] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d1_din_reg[51]_0 [0]),
        .Q(\d1_din_reg_n_0_[0] ),
        .R(SR));
  FDRE \d1_din_reg[10] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d1_din_reg[51]_0 [10]),
        .Q(\d1_din_reg_n_0_[10] ),
        .R(SR));
  FDRE \d1_din_reg[11] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d1_din_reg[51]_0 [11]),
        .Q(\d1_din_reg_n_0_[11] ),
        .R(SR));
  FDRE \d1_din_reg[12] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d1_din_reg[51]_0 [12]),
        .Q(\d1_din_reg_n_0_[12] ),
        .R(SR));
  FDRE \d1_din_reg[13] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d1_din_reg[51]_0 [13]),
        .Q(\d1_din_reg_n_0_[13] ),
        .R(SR));
  FDRE \d1_din_reg[14] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d1_din_reg[51]_0 [14]),
        .Q(\d1_din_reg_n_0_[14] ),
        .R(SR));
  FDRE \d1_din_reg[15] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d1_din_reg[51]_0 [15]),
        .Q(\d1_din_reg_n_0_[15] ),
        .R(SR));
  FDRE \d1_din_reg[16] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d1_din_reg[51]_0 [16]),
        .Q(\d1_din_reg_n_0_[16] ),
        .R(SR));
  FDRE \d1_din_reg[17] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d1_din_reg[51]_0 [17]),
        .Q(\d1_din_reg_n_0_[17] ),
        .R(SR));
  FDRE \d1_din_reg[18] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d1_din_reg[51]_0 [18]),
        .Q(\d1_din_reg_n_0_[18] ),
        .R(SR));
  FDRE \d1_din_reg[19] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d1_din_reg[51]_0 [19]),
        .Q(\d1_din_reg_n_0_[19] ),
        .R(SR));
  FDRE \d1_din_reg[1] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d1_din_reg[51]_0 [1]),
        .Q(\d1_din_reg_n_0_[1] ),
        .R(SR));
  FDRE \d1_din_reg[20] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d1_din_reg[51]_0 [20]),
        .Q(\d1_din_reg_n_0_[20] ),
        .R(SR));
  FDRE \d1_din_reg[21] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d1_din_reg[51]_0 [21]),
        .Q(\d1_din_reg_n_0_[21] ),
        .R(SR));
  FDRE \d1_din_reg[22] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d1_din_reg[51]_0 [22]),
        .Q(\d1_din_reg_n_0_[22] ),
        .R(SR));
  FDRE \d1_din_reg[23] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d1_din_reg[51]_0 [23]),
        .Q(\d1_din_reg_n_0_[23] ),
        .R(SR));
  FDRE \d1_din_reg[24] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d1_din_reg[51]_0 [24]),
        .Q(\d1_din_reg_n_0_[24] ),
        .R(SR));
  FDRE \d1_din_reg[25] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d1_din_reg[51]_0 [25]),
        .Q(\d1_din_reg_n_0_[25] ),
        .R(SR));
  FDRE \d1_din_reg[26] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d1_din_reg[51]_0 [26]),
        .Q(\d1_din_reg_n_0_[26] ),
        .R(SR));
  FDRE \d1_din_reg[27] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d1_din_reg[51]_0 [27]),
        .Q(\d1_din_reg_n_0_[27] ),
        .R(SR));
  FDRE \d1_din_reg[28] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d1_din_reg[51]_0 [28]),
        .Q(\d1_din_reg_n_0_[28] ),
        .R(SR));
  FDRE \d1_din_reg[29] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d1_din_reg[51]_0 [29]),
        .Q(\d1_din_reg_n_0_[29] ),
        .R(SR));
  FDRE \d1_din_reg[2] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d1_din_reg[51]_0 [2]),
        .Q(\d1_din_reg_n_0_[2] ),
        .R(SR));
  FDRE \d1_din_reg[30] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d1_din_reg[51]_0 [30]),
        .Q(\d1_din_reg_n_0_[30] ),
        .R(SR));
  FDRE \d1_din_reg[31] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d1_din_reg[51]_0 [31]),
        .Q(\d1_din_reg_n_0_[31] ),
        .R(SR));
  FDRE \d1_din_reg[32] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d1_din_reg[51]_0 [32]),
        .Q(\d1_din_reg_n_0_[32] ),
        .R(SR));
  FDRE \d1_din_reg[33] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d1_din_reg[51]_0 [33]),
        .Q(\d1_din_reg_n_0_[33] ),
        .R(SR));
  FDRE \d1_din_reg[34] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d1_din_reg[51]_0 [34]),
        .Q(\d1_din_reg_n_0_[34] ),
        .R(SR));
  FDRE \d1_din_reg[35] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d1_din_reg[51]_0 [35]),
        .Q(\d1_din_reg_n_0_[35] ),
        .R(SR));
  FDRE \d1_din_reg[36] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d1_din_reg[51]_0 [36]),
        .Q(\d1_din_reg_n_0_[36] ),
        .R(SR));
  FDRE \d1_din_reg[37] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d1_din_reg[51]_0 [37]),
        .Q(\d1_din_reg_n_0_[37] ),
        .R(SR));
  FDRE \d1_din_reg[38] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d1_din_reg[51]_0 [38]),
        .Q(\d1_din_reg_n_0_[38] ),
        .R(SR));
  FDRE \d1_din_reg[39] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d1_din_reg[51]_0 [39]),
        .Q(\d1_din_reg_n_0_[39] ),
        .R(SR));
  FDRE \d1_din_reg[3] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d1_din_reg[51]_0 [3]),
        .Q(\d1_din_reg_n_0_[3] ),
        .R(SR));
  FDRE \d1_din_reg[40] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d1_din_reg[51]_0 [40]),
        .Q(\d1_din_reg_n_0_[40] ),
        .R(SR));
  FDRE \d1_din_reg[41] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d1_din_reg[51]_0 [41]),
        .Q(\d1_din_reg_n_0_[41] ),
        .R(SR));
  FDRE \d1_din_reg[42] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d1_din_reg[51]_0 [42]),
        .Q(\d1_din_reg_n_0_[42] ),
        .R(SR));
  FDRE \d1_din_reg[43] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d1_din_reg[51]_0 [43]),
        .Q(\d1_din_reg_n_0_[43] ),
        .R(SR));
  FDRE \d1_din_reg[44] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d1_din_reg[51]_0 [44]),
        .Q(\d1_din_reg_n_0_[44] ),
        .R(SR));
  FDRE \d1_din_reg[45] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d1_din_reg[51]_0 [45]),
        .Q(\d1_din_reg_n_0_[45] ),
        .R(SR));
  FDRE \d1_din_reg[46] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d1_din_reg[51]_0 [46]),
        .Q(\d1_din_reg_n_0_[46] ),
        .R(SR));
  FDRE \d1_din_reg[47] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d1_din_reg[51]_0 [47]),
        .Q(\d1_din_reg_n_0_[47] ),
        .R(SR));
  FDRE \d1_din_reg[48] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d1_din_reg[51]_0 [48]),
        .Q(\d1_din_reg_n_0_[48] ),
        .R(SR));
  FDRE \d1_din_reg[49] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d1_din_reg[51]_0 [49]),
        .Q(\d1_din_reg_n_0_[49] ),
        .R(SR));
  FDRE \d1_din_reg[4] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d1_din_reg[51]_0 [4]),
        .Q(\d1_din_reg_n_0_[4] ),
        .R(SR));
  FDRE \d1_din_reg[50] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d1_din_reg[51]_0 [50]),
        .Q(\d1_din_reg_n_0_[50] ),
        .R(SR));
  FDRE \d1_din_reg[51] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d1_din_reg[51]_0 [51]),
        .Q(\d1_din_reg_n_0_[51] ),
        .R(SR));
  FDRE \d1_din_reg[5] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d1_din_reg[51]_0 [5]),
        .Q(\d1_din_reg_n_0_[5] ),
        .R(SR));
  FDRE \d1_din_reg[6] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d1_din_reg[51]_0 [6]),
        .Q(\d1_din_reg_n_0_[6] ),
        .R(SR));
  FDRE \d1_din_reg[7] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d1_din_reg[51]_0 [7]),
        .Q(\d1_din_reg_n_0_[7] ),
        .R(SR));
  FDRE \d1_din_reg[8] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d1_din_reg[51]_0 [8]),
        .Q(\d1_din_reg_n_0_[8] ),
        .R(SR));
  FDRE \d1_din_reg[9] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d1_din_reg[51]_0 [9]),
        .Q(\d1_din_reg_n_0_[9] ),
        .R(SR));
  LUT6 #(
    .INIT(64'h0000100000000000)) 
    d1_we_i_1
       (.I0(state[2]),
        .I1(state[1]),
        .I2(push_pulse),
        .I3(\C2_rel_out_reg[36]_1 ),
        .I4(\C2_rel_out_reg[36]_0 ),
        .I5(s_axi_aresetn),
        .O(d1_we_i_1_n_0));
  FDRE d1_we_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(d1_we_i_1_n_0),
        .Q(d1_we_reg_n_0),
        .R(1'b0));
  FDRE \d2_din_reg[0] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(D[0]),
        .Q(d2_din[0]),
        .R(SR));
  FDRE \d2_din_reg[10] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(D[10]),
        .Q(d2_din[10]),
        .R(SR));
  FDRE \d2_din_reg[11] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(D[11]),
        .Q(d2_din[11]),
        .R(SR));
  FDRE \d2_din_reg[12] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(D[12]),
        .Q(d2_din[12]),
        .R(SR));
  FDRE \d2_din_reg[13] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(D[13]),
        .Q(d2_din[13]),
        .R(SR));
  FDRE \d2_din_reg[14] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(D[14]),
        .Q(d2_din[14]),
        .R(SR));
  FDRE \d2_din_reg[15] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(D[15]),
        .Q(d2_din[15]),
        .R(SR));
  FDRE \d2_din_reg[16] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(D[16]),
        .Q(d2_din[16]),
        .R(SR));
  FDRE \d2_din_reg[17] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(D[17]),
        .Q(d2_din[17]),
        .R(SR));
  FDRE \d2_din_reg[18] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(D[18]),
        .Q(d2_din[18]),
        .R(SR));
  FDRE \d2_din_reg[19] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(D[19]),
        .Q(d2_din[19]),
        .R(SR));
  FDRE \d2_din_reg[1] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(D[1]),
        .Q(d2_din[1]),
        .R(SR));
  FDRE \d2_din_reg[20] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(D[20]),
        .Q(d2_din[20]),
        .R(SR));
  FDRE \d2_din_reg[21] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(D[21]),
        .Q(d2_din[21]),
        .R(SR));
  FDRE \d2_din_reg[22] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(D[22]),
        .Q(d2_din[22]),
        .R(SR));
  FDRE \d2_din_reg[23] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(D[23]),
        .Q(d2_din[23]),
        .R(SR));
  FDRE \d2_din_reg[24] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(D[24]),
        .Q(d2_din[24]),
        .R(SR));
  FDRE \d2_din_reg[25] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(D[25]),
        .Q(d2_din[25]),
        .R(SR));
  FDRE \d2_din_reg[26] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(D[26]),
        .Q(d2_din[26]),
        .R(SR));
  FDRE \d2_din_reg[27] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(D[27]),
        .Q(d2_din[27]),
        .R(SR));
  FDRE \d2_din_reg[28] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(D[28]),
        .Q(d2_din[28]),
        .R(SR));
  FDRE \d2_din_reg[29] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(D[29]),
        .Q(d2_din[29]),
        .R(SR));
  FDRE \d2_din_reg[2] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(D[2]),
        .Q(d2_din[2]),
        .R(SR));
  FDRE \d2_din_reg[30] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(D[30]),
        .Q(d2_din[30]),
        .R(SR));
  FDRE \d2_din_reg[31] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(D[31]),
        .Q(d2_din[31]),
        .R(SR));
  FDRE \d2_din_reg[32] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(D[32]),
        .Q(d2_din[32]),
        .R(SR));
  FDRE \d2_din_reg[33] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(D[33]),
        .Q(d2_din[33]),
        .R(SR));
  FDRE \d2_din_reg[34] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(D[34]),
        .Q(d2_din[34]),
        .R(SR));
  FDRE \d2_din_reg[35] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(D[35]),
        .Q(d2_din[35]),
        .R(SR));
  FDRE \d2_din_reg[36] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(D[36]),
        .Q(d2_din[36]),
        .R(SR));
  FDRE \d2_din_reg[37] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(D[37]),
        .Q(d2_din[37]),
        .R(SR));
  FDRE \d2_din_reg[38] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(D[38]),
        .Q(d2_din[38]),
        .R(SR));
  FDRE \d2_din_reg[39] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(D[39]),
        .Q(d2_din[39]),
        .R(SR));
  FDRE \d2_din_reg[3] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(D[3]),
        .Q(d2_din[3]),
        .R(SR));
  FDRE \d2_din_reg[40] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(D[40]),
        .Q(d2_din[40]),
        .R(SR));
  FDRE \d2_din_reg[41] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(D[41]),
        .Q(d2_din[41]),
        .R(SR));
  FDRE \d2_din_reg[42] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(D[42]),
        .Q(d2_din[42]),
        .R(SR));
  FDRE \d2_din_reg[43] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(D[43]),
        .Q(d2_din[43]),
        .R(SR));
  FDRE \d2_din_reg[44] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(D[44]),
        .Q(d2_din[44]),
        .R(SR));
  FDRE \d2_din_reg[45] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(D[45]),
        .Q(d2_din[45]),
        .R(SR));
  FDRE \d2_din_reg[46] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(D[46]),
        .Q(d2_din[46]),
        .R(SR));
  FDRE \d2_din_reg[47] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(D[47]),
        .Q(d2_din[47]),
        .R(SR));
  FDRE \d2_din_reg[48] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(D[48]),
        .Q(d2_din[48]),
        .R(SR));
  FDRE \d2_din_reg[49] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(D[49]),
        .Q(d2_din[49]),
        .R(SR));
  FDRE \d2_din_reg[4] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(D[4]),
        .Q(d2_din[4]),
        .R(SR));
  FDRE \d2_din_reg[50] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(D[50]),
        .Q(d2_din[50]),
        .R(SR));
  FDRE \d2_din_reg[51] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(D[51]),
        .Q(d2_din[51]),
        .R(SR));
  FDRE \d2_din_reg[5] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(D[5]),
        .Q(d2_din[5]),
        .R(SR));
  FDRE \d2_din_reg[6] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(D[6]),
        .Q(d2_din[6]),
        .R(SR));
  FDRE \d2_din_reg[7] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(D[7]),
        .Q(d2_din[7]),
        .R(SR));
  FDRE \d2_din_reg[8] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(D[8]),
        .Q(d2_din[8]),
        .R(SR));
  FDRE \d2_din_reg[9] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(D[9]),
        .Q(d2_din[9]),
        .R(SR));
  LUT5 #(
    .INIT(32'h00100000)) 
    \d3_din[51]_i_1 
       (.I0(state[2]),
        .I1(state[1]),
        .I2(push_pulse),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(\C2_rel_out_reg[36]_1 ),
        .O(\d3_din[51]_i_1_n_0 ));
  FDRE \d3_din_reg[0] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d3_din_reg[51]_0 [0]),
        .Q(d3_din[0]),
        .R(SR));
  FDRE \d3_din_reg[10] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d3_din_reg[51]_0 [10]),
        .Q(d3_din[10]),
        .R(SR));
  FDRE \d3_din_reg[11] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d3_din_reg[51]_0 [11]),
        .Q(d3_din[11]),
        .R(SR));
  FDRE \d3_din_reg[12] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d3_din_reg[51]_0 [12]),
        .Q(d3_din[12]),
        .R(SR));
  FDRE \d3_din_reg[13] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d3_din_reg[51]_0 [13]),
        .Q(d3_din[13]),
        .R(SR));
  FDRE \d3_din_reg[14] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d3_din_reg[51]_0 [14]),
        .Q(d3_din[14]),
        .R(SR));
  FDRE \d3_din_reg[15] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d3_din_reg[51]_0 [15]),
        .Q(d3_din[15]),
        .R(SR));
  FDRE \d3_din_reg[16] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d3_din_reg[51]_0 [16]),
        .Q(d3_din[16]),
        .R(SR));
  FDRE \d3_din_reg[17] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d3_din_reg[51]_0 [17]),
        .Q(d3_din[17]),
        .R(SR));
  FDRE \d3_din_reg[18] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d3_din_reg[51]_0 [18]),
        .Q(d3_din[18]),
        .R(SR));
  FDRE \d3_din_reg[19] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d3_din_reg[51]_0 [19]),
        .Q(d3_din[19]),
        .R(SR));
  FDRE \d3_din_reg[1] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d3_din_reg[51]_0 [1]),
        .Q(d3_din[1]),
        .R(SR));
  FDRE \d3_din_reg[20] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d3_din_reg[51]_0 [20]),
        .Q(d3_din[20]),
        .R(SR));
  FDRE \d3_din_reg[21] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d3_din_reg[51]_0 [21]),
        .Q(d3_din[21]),
        .R(SR));
  FDRE \d3_din_reg[22] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d3_din_reg[51]_0 [22]),
        .Q(d3_din[22]),
        .R(SR));
  FDRE \d3_din_reg[23] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d3_din_reg[51]_0 [23]),
        .Q(d3_din[23]),
        .R(SR));
  FDRE \d3_din_reg[24] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d3_din_reg[51]_0 [24]),
        .Q(d3_din[24]),
        .R(SR));
  FDRE \d3_din_reg[25] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d3_din_reg[51]_0 [25]),
        .Q(d3_din[25]),
        .R(SR));
  FDRE \d3_din_reg[26] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d3_din_reg[51]_0 [26]),
        .Q(d3_din[26]),
        .R(SR));
  FDRE \d3_din_reg[27] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d3_din_reg[51]_0 [27]),
        .Q(d3_din[27]),
        .R(SR));
  FDRE \d3_din_reg[28] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d3_din_reg[51]_0 [28]),
        .Q(d3_din[28]),
        .R(SR));
  FDRE \d3_din_reg[29] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d3_din_reg[51]_0 [29]),
        .Q(d3_din[29]),
        .R(SR));
  FDRE \d3_din_reg[2] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d3_din_reg[51]_0 [2]),
        .Q(d3_din[2]),
        .R(SR));
  FDRE \d3_din_reg[30] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d3_din_reg[51]_0 [30]),
        .Q(d3_din[30]),
        .R(SR));
  FDRE \d3_din_reg[31] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d3_din_reg[51]_0 [31]),
        .Q(d3_din[31]),
        .R(SR));
  FDRE \d3_din_reg[32] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d3_din_reg[51]_0 [32]),
        .Q(d3_din[32]),
        .R(SR));
  FDRE \d3_din_reg[33] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d3_din_reg[51]_0 [33]),
        .Q(d3_din[33]),
        .R(SR));
  FDRE \d3_din_reg[34] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d3_din_reg[51]_0 [34]),
        .Q(d3_din[34]),
        .R(SR));
  FDRE \d3_din_reg[35] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d3_din_reg[51]_0 [35]),
        .Q(d3_din[35]),
        .R(SR));
  FDRE \d3_din_reg[36] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d3_din_reg[51]_0 [36]),
        .Q(d3_din[36]),
        .R(SR));
  FDRE \d3_din_reg[37] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d3_din_reg[51]_0 [37]),
        .Q(d3_din[37]),
        .R(SR));
  FDRE \d3_din_reg[38] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d3_din_reg[51]_0 [38]),
        .Q(d3_din[38]),
        .R(SR));
  FDRE \d3_din_reg[39] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d3_din_reg[51]_0 [39]),
        .Q(d3_din[39]),
        .R(SR));
  FDRE \d3_din_reg[3] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d3_din_reg[51]_0 [3]),
        .Q(d3_din[3]),
        .R(SR));
  FDRE \d3_din_reg[40] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d3_din_reg[51]_0 [40]),
        .Q(d3_din[40]),
        .R(SR));
  FDRE \d3_din_reg[41] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d3_din_reg[51]_0 [41]),
        .Q(d3_din[41]),
        .R(SR));
  FDRE \d3_din_reg[42] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d3_din_reg[51]_0 [42]),
        .Q(d3_din[42]),
        .R(SR));
  FDRE \d3_din_reg[43] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d3_din_reg[51]_0 [43]),
        .Q(d3_din[43]),
        .R(SR));
  FDRE \d3_din_reg[44] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d3_din_reg[51]_0 [44]),
        .Q(d3_din[44]),
        .R(SR));
  FDRE \d3_din_reg[45] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d3_din_reg[51]_0 [45]),
        .Q(d3_din[45]),
        .R(SR));
  FDRE \d3_din_reg[46] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d3_din_reg[51]_0 [46]),
        .Q(d3_din[46]),
        .R(SR));
  FDRE \d3_din_reg[47] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d3_din_reg[51]_0 [47]),
        .Q(d3_din[47]),
        .R(SR));
  FDRE \d3_din_reg[48] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d3_din_reg[51]_0 [48]),
        .Q(d3_din[48]),
        .R(SR));
  FDRE \d3_din_reg[49] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d3_din_reg[51]_0 [49]),
        .Q(d3_din[49]),
        .R(SR));
  FDRE \d3_din_reg[4] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d3_din_reg[51]_0 [4]),
        .Q(d3_din[4]),
        .R(SR));
  FDRE \d3_din_reg[50] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d3_din_reg[51]_0 [50]),
        .Q(d3_din[50]),
        .R(SR));
  FDRE \d3_din_reg[51] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d3_din_reg[51]_0 [51]),
        .Q(d3_din[51]),
        .R(SR));
  FDRE \d3_din_reg[5] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d3_din_reg[51]_0 [5]),
        .Q(d3_din[5]),
        .R(SR));
  FDRE \d3_din_reg[6] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d3_din_reg[51]_0 [6]),
        .Q(d3_din[6]),
        .R(SR));
  FDRE \d3_din_reg[7] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d3_din_reg[51]_0 [7]),
        .Q(d3_din[7]),
        .R(SR));
  FDRE \d3_din_reg[8] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d3_din_reg[51]_0 [8]),
        .Q(d3_din[8]),
        .R(SR));
  FDRE \d3_din_reg[9] 
       (.C(s_axi_aclk),
        .CE(\d3_din[51]_i_1_n_0 ),
        .D(\d3_din_reg[51]_0 [9]),
        .Q(d3_din[9]),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair54" *) 
  LUT3 #(
    .INIT(8'h43)) 
    \d3s_addr[0]_i_1 
       (.I0(state[2]),
        .I1(\n_idx_reg_n_0_[0] ),
        .I2(state[1]),
        .O(d3s_addr1_in[0]));
  LUT6 #(
    .INIT(64'h7477744430003033)) 
    \d3s_addr[1]_i_1 
       (.I0(state[2]),
        .I1(state[1]),
        .I2(in20[1]),
        .I3(state[0]),
        .I4(\n_idx_reg_n_0_[0] ),
        .I5(\n_idx_reg_n_0_[1] ),
        .O(d3s_addr1_in[1]));
  LUT6 #(
    .INIT(64'h7477300074443033)) 
    \d3s_addr[2]_i_1 
       (.I0(state[2]),
        .I1(state[1]),
        .I2(in20[2]),
        .I3(state[0]),
        .I4(\n_idx_reg_n_0_[2] ),
        .I5(\buf_addr[2]_i_2_n_0 ),
        .O(d3s_addr1_in[2]));
  LUT6 #(
    .INIT(64'h2F202F2F2F202020)) 
    \d3s_addr[3]_i_1 
       (.I0(\n_idx_reg_n_0_[3] ),
        .I1(state[2]),
        .I2(state[1]),
        .I3(in20[3]),
        .I4(state[0]),
        .I5(\buf_addr[3]_i_2_n_0 ),
        .O(d3s_addr1_in[3]));
  LUT6 #(
    .INIT(64'h2F202F2F2F202020)) 
    \d3s_addr[4]_i_1 
       (.I0(\n_idx_reg_n_0_[4] ),
        .I1(state[2]),
        .I2(state[1]),
        .I3(in20[4]),
        .I4(state[0]),
        .I5(\buf_addr[4]_i_2_n_0 ),
        .O(d3s_addr1_in[4]));
  LUT6 #(
    .INIT(64'h2F202F2F2F202020)) 
    \d3s_addr[5]_i_1 
       (.I0(\n_idx_reg_n_0_[5] ),
        .I1(state[2]),
        .I2(state[1]),
        .I3(in20[5]),
        .I4(state[0]),
        .I5(\buf_addr[5]_i_2_n_0 ),
        .O(d3s_addr1_in[5]));
  LUT6 #(
    .INIT(64'h7477300074443033)) 
    \d3s_addr[6]_i_1 
       (.I0(state[2]),
        .I1(state[1]),
        .I2(in20[6]),
        .I3(state[0]),
        .I4(\n_idx_reg_n_0_[6] ),
        .I5(\buf_addr[6]_i_2_n_0 ),
        .O(d3s_addr1_in[6]));
  LUT6 #(
    .INIT(64'h7477300074443033)) 
    \d3s_addr[7]_i_1 
       (.I0(state[2]),
        .I1(state[1]),
        .I2(in20[7]),
        .I3(state[0]),
        .I4(\n_idx_reg_n_0_[7] ),
        .I5(\buf_addr[7]_i_2_n_0 ),
        .O(d3s_addr1_in[7]));
  LUT6 #(
    .INIT(64'h2F202F2F2F202020)) 
    \d3s_addr[8]_i_1 
       (.I0(\n_idx_reg_n_0_[8] ),
        .I1(state[2]),
        .I2(state[1]),
        .I3(in20[8]),
        .I4(state[0]),
        .I5(\buf_addr[8]_i_2_n_0 ),
        .O(d3s_addr1_in[8]));
  LUT6 #(
    .INIT(64'h0000040044444444)) 
    \d3s_addr[9]_i_1 
       (.I0(\C2_rel_out_reg[36]_0 ),
        .I1(\C2_rel_out_reg[36]_1 ),
        .I2(state[1]),
        .I3(state[2]),
        .I4(\d3s_addr[9]_i_3_n_0 ),
        .I5(\n_idx[9]_i_3__0_n_0 ),
        .O(\d3s_addr[9]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h2F202F2F2F202020)) 
    \d3s_addr[9]_i_2 
       (.I0(\n_idx_reg_n_0_[9] ),
        .I1(state[2]),
        .I2(state[1]),
        .I3(in20[9]),
        .I4(state[0]),
        .I5(\buf_addr[9]_i_4_n_0 ),
        .O(d3s_addr1_in[9]));
  (* SOFT_HLUTNM = "soft_lutpair40" *) 
  LUT5 #(
    .INIT(32'hAAAA8000)) 
    \d3s_addr[9]_i_3 
       (.I0(state[0]),
        .I1(\tap_req_reg_n_0_[2] ),
        .I2(\tap_req_reg_n_0_[0] ),
        .I3(\tap_req_reg_n_0_[1] ),
        .I4(\tap_req_reg_n_0_[3] ),
        .O(\d3s_addr[9]_i_3_n_0 ));
  FDRE \d3s_addr_reg[0] 
       (.C(s_axi_aclk),
        .CE(\d3s_addr[9]_i_1_n_0 ),
        .D(d3s_addr1_in[0]),
        .Q(\d3s_addr_reg_n_0_[0] ),
        .R(SR));
  FDRE \d3s_addr_reg[1] 
       (.C(s_axi_aclk),
        .CE(\d3s_addr[9]_i_1_n_0 ),
        .D(d3s_addr1_in[1]),
        .Q(\d3s_addr_reg_n_0_[1] ),
        .R(SR));
  FDRE \d3s_addr_reg[2] 
       (.C(s_axi_aclk),
        .CE(\d3s_addr[9]_i_1_n_0 ),
        .D(d3s_addr1_in[2]),
        .Q(\d3s_addr_reg_n_0_[2] ),
        .R(SR));
  FDRE \d3s_addr_reg[3] 
       (.C(s_axi_aclk),
        .CE(\d3s_addr[9]_i_1_n_0 ),
        .D(d3s_addr1_in[3]),
        .Q(\d3s_addr_reg_n_0_[3] ),
        .R(SR));
  FDRE \d3s_addr_reg[4] 
       (.C(s_axi_aclk),
        .CE(\d3s_addr[9]_i_1_n_0 ),
        .D(d3s_addr1_in[4]),
        .Q(\d3s_addr_reg_n_0_[4] ),
        .R(SR));
  FDRE \d3s_addr_reg[5] 
       (.C(s_axi_aclk),
        .CE(\d3s_addr[9]_i_1_n_0 ),
        .D(d3s_addr1_in[5]),
        .Q(\d3s_addr_reg_n_0_[5] ),
        .R(SR));
  FDRE \d3s_addr_reg[6] 
       (.C(s_axi_aclk),
        .CE(\d3s_addr[9]_i_1_n_0 ),
        .D(d3s_addr1_in[6]),
        .Q(\d3s_addr_reg_n_0_[6] ),
        .R(SR));
  FDRE \d3s_addr_reg[7] 
       (.C(s_axi_aclk),
        .CE(\d3s_addr[9]_i_1_n_0 ),
        .D(d3s_addr1_in[7]),
        .Q(\d3s_addr_reg_n_0_[7] ),
        .R(SR));
  FDRE \d3s_addr_reg[8] 
       (.C(s_axi_aclk),
        .CE(\d3s_addr[9]_i_1_n_0 ),
        .D(d3s_addr1_in[8]),
        .Q(\d3s_addr_reg_n_0_[8] ),
        .R(SR));
  FDRE \d3s_addr_reg[9] 
       (.C(s_axi_aclk),
        .CE(\d3s_addr[9]_i_1_n_0 ),
        .D(d3s_addr1_in[9]),
        .Q(\d3s_addr_reg_n_0_[9] ),
        .R(SR));
  LUT5 #(
    .INIT(32'h04545404)) 
    \d3s_din[0]_i_1 
       (.I0(state[2]),
        .I1(\acc1_inferred__2/i__carry_n_7 ),
        .I2(\acc[51]_i_3_n_0 ),
        .I3(d3_dout),
        .I4(\acc_reg_n_0_[0] ),
        .O(\d3s_din[0]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h5404)) 
    \d3s_din[10]_i_1 
       (.I0(state[2]),
        .I1(\acc1_inferred__2/i__carry__1_n_5 ),
        .I2(\acc[51]_i_3_n_0 ),
        .I3(\acc1_inferred__3/i__carry__1_n_5 ),
        .O(\d3s_din[10]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h5404)) 
    \d3s_din[11]_i_1 
       (.I0(state[2]),
        .I1(\acc1_inferred__2/i__carry__1_n_4 ),
        .I2(\acc[51]_i_3_n_0 ),
        .I3(\acc1_inferred__3/i__carry__1_n_4 ),
        .O(\d3s_din[11]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h5404)) 
    \d3s_din[12]_i_1 
       (.I0(state[2]),
        .I1(\acc1_inferred__2/i__carry__2_n_7 ),
        .I2(\acc[51]_i_3_n_0 ),
        .I3(\acc1_inferred__3/i__carry__2_n_7 ),
        .O(\d3s_din[12]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h5404)) 
    \d3s_din[13]_i_1 
       (.I0(state[2]),
        .I1(\acc1_inferred__2/i__carry__2_n_6 ),
        .I2(\acc[51]_i_3_n_0 ),
        .I3(\acc1_inferred__3/i__carry__2_n_6 ),
        .O(\d3s_din[13]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h5404)) 
    \d3s_din[14]_i_1 
       (.I0(state[2]),
        .I1(\acc1_inferred__2/i__carry__2_n_5 ),
        .I2(\acc[51]_i_3_n_0 ),
        .I3(\acc1_inferred__3/i__carry__2_n_5 ),
        .O(\d3s_din[14]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h5404)) 
    \d3s_din[15]_i_1 
       (.I0(state[2]),
        .I1(\acc1_inferred__2/i__carry__2_n_4 ),
        .I2(\acc[51]_i_3_n_0 ),
        .I3(\acc1_inferred__3/i__carry__2_n_4 ),
        .O(\d3s_din[15]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h5404)) 
    \d3s_din[16]_i_1 
       (.I0(state[2]),
        .I1(\acc1_inferred__2/i__carry__3_n_7 ),
        .I2(\acc[51]_i_3_n_0 ),
        .I3(\acc1_inferred__3/i__carry__3_n_7 ),
        .O(\d3s_din[16]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h5404)) 
    \d3s_din[17]_i_1 
       (.I0(state[2]),
        .I1(\acc1_inferred__2/i__carry__3_n_6 ),
        .I2(\acc[51]_i_3_n_0 ),
        .I3(\acc1_inferred__3/i__carry__3_n_6 ),
        .O(\d3s_din[17]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h5404)) 
    \d3s_din[18]_i_1 
       (.I0(state[2]),
        .I1(\acc1_inferred__2/i__carry__3_n_5 ),
        .I2(\acc[51]_i_3_n_0 ),
        .I3(\acc1_inferred__3/i__carry__3_n_5 ),
        .O(\d3s_din[18]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h5404)) 
    \d3s_din[19]_i_1 
       (.I0(state[2]),
        .I1(\acc1_inferred__2/i__carry__3_n_4 ),
        .I2(\acc[51]_i_3_n_0 ),
        .I3(\acc1_inferred__3/i__carry__3_n_4 ),
        .O(\d3s_din[19]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair52" *) 
  LUT4 #(
    .INIT(16'h5404)) 
    \d3s_din[1]_i_1 
       (.I0(state[2]),
        .I1(\acc1_inferred__2/i__carry_n_6 ),
        .I2(\acc[51]_i_3_n_0 ),
        .I3(\acc1_inferred__3/i__carry_n_6 ),
        .O(\d3s_din[1]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h5404)) 
    \d3s_din[20]_i_1 
       (.I0(state[2]),
        .I1(\acc1_inferred__2/i__carry__4_n_7 ),
        .I2(\acc[51]_i_3_n_0 ),
        .I3(\acc1_inferred__3/i__carry__4_n_7 ),
        .O(\d3s_din[20]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h5404)) 
    \d3s_din[21]_i_1 
       (.I0(state[2]),
        .I1(\acc1_inferred__2/i__carry__4_n_6 ),
        .I2(\acc[51]_i_3_n_0 ),
        .I3(\acc1_inferred__3/i__carry__4_n_6 ),
        .O(\d3s_din[21]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h5404)) 
    \d3s_din[22]_i_1 
       (.I0(state[2]),
        .I1(\acc1_inferred__2/i__carry__4_n_5 ),
        .I2(\acc[51]_i_3_n_0 ),
        .I3(\acc1_inferred__3/i__carry__4_n_5 ),
        .O(\d3s_din[22]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h5404)) 
    \d3s_din[23]_i_1 
       (.I0(state[2]),
        .I1(\acc1_inferred__2/i__carry__4_n_4 ),
        .I2(\acc[51]_i_3_n_0 ),
        .I3(\acc1_inferred__3/i__carry__4_n_4 ),
        .O(\d3s_din[23]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h5404)) 
    \d3s_din[24]_i_1 
       (.I0(state[2]),
        .I1(\acc1_inferred__2/i__carry__5_n_7 ),
        .I2(\acc[51]_i_3_n_0 ),
        .I3(\acc1_inferred__3/i__carry__5_n_7 ),
        .O(\d3s_din[24]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h5404)) 
    \d3s_din[25]_i_1 
       (.I0(state[2]),
        .I1(\acc1_inferred__2/i__carry__5_n_6 ),
        .I2(\acc[51]_i_3_n_0 ),
        .I3(\acc1_inferred__3/i__carry__5_n_6 ),
        .O(\d3s_din[25]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h5404)) 
    \d3s_din[26]_i_1 
       (.I0(state[2]),
        .I1(\acc1_inferred__2/i__carry__5_n_5 ),
        .I2(\acc[51]_i_3_n_0 ),
        .I3(\acc1_inferred__3/i__carry__5_n_5 ),
        .O(\d3s_din[26]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h5404)) 
    \d3s_din[27]_i_1 
       (.I0(state[2]),
        .I1(\acc1_inferred__2/i__carry__5_n_4 ),
        .I2(\acc[51]_i_3_n_0 ),
        .I3(\acc1_inferred__3/i__carry__5_n_4 ),
        .O(\d3s_din[27]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h5404)) 
    \d3s_din[28]_i_1 
       (.I0(state[2]),
        .I1(\acc1_inferred__2/i__carry__6_n_7 ),
        .I2(\acc[51]_i_3_n_0 ),
        .I3(\acc1_inferred__3/i__carry__6_n_7 ),
        .O(\d3s_din[28]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h5404)) 
    \d3s_din[29]_i_1 
       (.I0(state[2]),
        .I1(\acc1_inferred__2/i__carry__6_n_6 ),
        .I2(\acc[51]_i_3_n_0 ),
        .I3(\acc1_inferred__3/i__carry__6_n_6 ),
        .O(\d3s_din[29]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h5404)) 
    \d3s_din[2]_i_1 
       (.I0(state[2]),
        .I1(\acc1_inferred__2/i__carry_n_5 ),
        .I2(\acc[51]_i_3_n_0 ),
        .I3(\acc1_inferred__3/i__carry_n_5 ),
        .O(\d3s_din[2]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h5404)) 
    \d3s_din[30]_i_1 
       (.I0(state[2]),
        .I1(\acc1_inferred__2/i__carry__6_n_5 ),
        .I2(\acc[51]_i_3_n_0 ),
        .I3(\acc1_inferred__3/i__carry__6_n_5 ),
        .O(\d3s_din[30]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h5404)) 
    \d3s_din[31]_i_1 
       (.I0(state[2]),
        .I1(\acc1_inferred__2/i__carry__6_n_4 ),
        .I2(\acc[51]_i_3_n_0 ),
        .I3(\acc1_inferred__3/i__carry__6_n_4 ),
        .O(\d3s_din[31]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h5404)) 
    \d3s_din[32]_i_1 
       (.I0(state[2]),
        .I1(\acc1_inferred__2/i__carry__7_n_7 ),
        .I2(\acc[51]_i_3_n_0 ),
        .I3(\acc1_inferred__3/i__carry__7_n_7 ),
        .O(\d3s_din[32]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h5404)) 
    \d3s_din[33]_i_1 
       (.I0(state[2]),
        .I1(\acc1_inferred__2/i__carry__7_n_6 ),
        .I2(\acc[51]_i_3_n_0 ),
        .I3(\acc1_inferred__3/i__carry__7_n_6 ),
        .O(\d3s_din[33]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h5404)) 
    \d3s_din[34]_i_1 
       (.I0(state[2]),
        .I1(\acc1_inferred__2/i__carry__7_n_5 ),
        .I2(\acc[51]_i_3_n_0 ),
        .I3(\acc1_inferred__3/i__carry__7_n_5 ),
        .O(\d3s_din[34]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h5404)) 
    \d3s_din[35]_i_1 
       (.I0(state[2]),
        .I1(\acc1_inferred__2/i__carry__7_n_4 ),
        .I2(\acc[51]_i_3_n_0 ),
        .I3(\acc1_inferred__3/i__carry__7_n_4 ),
        .O(\d3s_din[35]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h5404)) 
    \d3s_din[36]_i_1 
       (.I0(state[2]),
        .I1(\acc1_inferred__2/i__carry__8_n_7 ),
        .I2(\acc[51]_i_3_n_0 ),
        .I3(\acc1_inferred__3/i__carry__8_n_7 ),
        .O(\d3s_din[36]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h5404)) 
    \d3s_din[37]_i_1 
       (.I0(state[2]),
        .I1(\acc1_inferred__2/i__carry__8_n_6 ),
        .I2(\acc[51]_i_3_n_0 ),
        .I3(\acc1_inferred__3/i__carry__8_n_6 ),
        .O(\d3s_din[37]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h5404)) 
    \d3s_din[38]_i_1 
       (.I0(state[2]),
        .I1(\acc1_inferred__2/i__carry__8_n_5 ),
        .I2(\acc[51]_i_3_n_0 ),
        .I3(\acc1_inferred__3/i__carry__8_n_5 ),
        .O(\d3s_din[38]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h5404)) 
    \d3s_din[39]_i_1 
       (.I0(state[2]),
        .I1(\acc1_inferred__2/i__carry__8_n_4 ),
        .I2(\acc[51]_i_3_n_0 ),
        .I3(\acc1_inferred__3/i__carry__8_n_4 ),
        .O(\d3s_din[39]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h5404)) 
    \d3s_din[3]_i_1 
       (.I0(state[2]),
        .I1(\acc1_inferred__2/i__carry_n_4 ),
        .I2(\acc[51]_i_3_n_0 ),
        .I3(\acc1_inferred__3/i__carry_n_4 ),
        .O(\d3s_din[3]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h5404)) 
    \d3s_din[40]_i_1 
       (.I0(state[2]),
        .I1(\acc1_inferred__2/i__carry__9_n_7 ),
        .I2(\acc[51]_i_3_n_0 ),
        .I3(\acc1_inferred__3/i__carry__9_n_7 ),
        .O(\d3s_din[40]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h5404)) 
    \d3s_din[41]_i_1 
       (.I0(state[2]),
        .I1(\acc1_inferred__2/i__carry__9_n_6 ),
        .I2(\acc[51]_i_3_n_0 ),
        .I3(\acc1_inferred__3/i__carry__9_n_6 ),
        .O(\d3s_din[41]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h5404)) 
    \d3s_din[42]_i_1 
       (.I0(state[2]),
        .I1(\acc1_inferred__2/i__carry__9_n_5 ),
        .I2(\acc[51]_i_3_n_0 ),
        .I3(\acc1_inferred__3/i__carry__9_n_5 ),
        .O(\d3s_din[42]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h5404)) 
    \d3s_din[43]_i_1 
       (.I0(state[2]),
        .I1(\acc1_inferred__2/i__carry__9_n_4 ),
        .I2(\acc[51]_i_3_n_0 ),
        .I3(\acc1_inferred__3/i__carry__9_n_4 ),
        .O(\d3s_din[43]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h5404)) 
    \d3s_din[44]_i_1 
       (.I0(state[2]),
        .I1(\acc1_inferred__2/i__carry__10_n_7 ),
        .I2(\acc[51]_i_3_n_0 ),
        .I3(\acc1_inferred__3/i__carry__10_n_7 ),
        .O(\d3s_din[44]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h5404)) 
    \d3s_din[45]_i_1 
       (.I0(state[2]),
        .I1(\acc1_inferred__2/i__carry__10_n_6 ),
        .I2(\acc[51]_i_3_n_0 ),
        .I3(\acc1_inferred__3/i__carry__10_n_6 ),
        .O(\d3s_din[45]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h5404)) 
    \d3s_din[46]_i_1 
       (.I0(state[2]),
        .I1(\acc1_inferred__2/i__carry__10_n_5 ),
        .I2(\acc[51]_i_3_n_0 ),
        .I3(\acc1_inferred__3/i__carry__10_n_5 ),
        .O(\d3s_din[46]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h5404)) 
    \d3s_din[47]_i_1 
       (.I0(state[2]),
        .I1(\acc1_inferred__2/i__carry__10_n_4 ),
        .I2(\acc[51]_i_3_n_0 ),
        .I3(\acc1_inferred__3/i__carry__10_n_4 ),
        .O(\d3s_din[47]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h5404)) 
    \d3s_din[4]_i_1 
       (.I0(state[2]),
        .I1(\acc1_inferred__2/i__carry__0_n_7 ),
        .I2(\acc[51]_i_3_n_0 ),
        .I3(\acc1_inferred__3/i__carry__0_n_7 ),
        .O(\d3s_din[4]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h04)) 
    \d3s_din[51]_i_1 
       (.I0(\C2_rel_out_reg[36]_0 ),
        .I1(\C2_rel_out_reg[36]_1 ),
        .I2(\n_idx[9]_i_3__0_n_0 ),
        .O(\d3s_din[51]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h5404)) 
    \d3s_din[5]_i_1 
       (.I0(state[2]),
        .I1(\acc1_inferred__2/i__carry__0_n_6 ),
        .I2(\acc[51]_i_3_n_0 ),
        .I3(\acc1_inferred__3/i__carry__0_n_6 ),
        .O(\d3s_din[5]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h5404)) 
    \d3s_din[6]_i_1 
       (.I0(state[2]),
        .I1(\acc1_inferred__2/i__carry__0_n_5 ),
        .I2(\acc[51]_i_3_n_0 ),
        .I3(\acc1_inferred__3/i__carry__0_n_5 ),
        .O(\d3s_din[6]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h5404)) 
    \d3s_din[7]_i_1 
       (.I0(state[2]),
        .I1(\acc1_inferred__2/i__carry__0_n_4 ),
        .I2(\acc[51]_i_3_n_0 ),
        .I3(\acc1_inferred__3/i__carry__0_n_4 ),
        .O(\d3s_din[7]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h5404)) 
    \d3s_din[8]_i_1 
       (.I0(state[2]),
        .I1(\acc1_inferred__2/i__carry__1_n_7 ),
        .I2(\acc[51]_i_3_n_0 ),
        .I3(\acc1_inferred__3/i__carry__1_n_7 ),
        .O(\d3s_din[8]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h5404)) 
    \d3s_din[9]_i_1 
       (.I0(state[2]),
        .I1(\acc1_inferred__2/i__carry__1_n_6 ),
        .I2(\acc[51]_i_3_n_0 ),
        .I3(\acc1_inferred__3/i__carry__1_n_6 ),
        .O(\d3s_din[9]_i_1_n_0 ));
  FDRE \d3s_din_reg[0] 
       (.C(s_axi_aclk),
        .CE(\d3s_din[51]_i_1_n_0 ),
        .D(\d3s_din[0]_i_1_n_0 ),
        .Q(\d3s_din_reg_n_0_[0] ),
        .R(SR));
  FDRE \d3s_din_reg[10] 
       (.C(s_axi_aclk),
        .CE(\d3s_din[51]_i_1_n_0 ),
        .D(\d3s_din[10]_i_1_n_0 ),
        .Q(\d3s_din_reg_n_0_[10] ),
        .R(SR));
  FDRE \d3s_din_reg[11] 
       (.C(s_axi_aclk),
        .CE(\d3s_din[51]_i_1_n_0 ),
        .D(\d3s_din[11]_i_1_n_0 ),
        .Q(\d3s_din_reg_n_0_[11] ),
        .R(SR));
  FDRE \d3s_din_reg[12] 
       (.C(s_axi_aclk),
        .CE(\d3s_din[51]_i_1_n_0 ),
        .D(\d3s_din[12]_i_1_n_0 ),
        .Q(\d3s_din_reg_n_0_[12] ),
        .R(SR));
  FDRE \d3s_din_reg[13] 
       (.C(s_axi_aclk),
        .CE(\d3s_din[51]_i_1_n_0 ),
        .D(\d3s_din[13]_i_1_n_0 ),
        .Q(\d3s_din_reg_n_0_[13] ),
        .R(SR));
  FDRE \d3s_din_reg[14] 
       (.C(s_axi_aclk),
        .CE(\d3s_din[51]_i_1_n_0 ),
        .D(\d3s_din[14]_i_1_n_0 ),
        .Q(\d3s_din_reg_n_0_[14] ),
        .R(SR));
  FDRE \d3s_din_reg[15] 
       (.C(s_axi_aclk),
        .CE(\d3s_din[51]_i_1_n_0 ),
        .D(\d3s_din[15]_i_1_n_0 ),
        .Q(\d3s_din_reg_n_0_[15] ),
        .R(SR));
  FDRE \d3s_din_reg[16] 
       (.C(s_axi_aclk),
        .CE(\d3s_din[51]_i_1_n_0 ),
        .D(\d3s_din[16]_i_1_n_0 ),
        .Q(\d3s_din_reg_n_0_[16] ),
        .R(SR));
  FDRE \d3s_din_reg[17] 
       (.C(s_axi_aclk),
        .CE(\d3s_din[51]_i_1_n_0 ),
        .D(\d3s_din[17]_i_1_n_0 ),
        .Q(\d3s_din_reg_n_0_[17] ),
        .R(SR));
  FDRE \d3s_din_reg[18] 
       (.C(s_axi_aclk),
        .CE(\d3s_din[51]_i_1_n_0 ),
        .D(\d3s_din[18]_i_1_n_0 ),
        .Q(\d3s_din_reg_n_0_[18] ),
        .R(SR));
  FDRE \d3s_din_reg[19] 
       (.C(s_axi_aclk),
        .CE(\d3s_din[51]_i_1_n_0 ),
        .D(\d3s_din[19]_i_1_n_0 ),
        .Q(\d3s_din_reg_n_0_[19] ),
        .R(SR));
  FDRE \d3s_din_reg[1] 
       (.C(s_axi_aclk),
        .CE(\d3s_din[51]_i_1_n_0 ),
        .D(\d3s_din[1]_i_1_n_0 ),
        .Q(\d3s_din_reg_n_0_[1] ),
        .R(SR));
  FDRE \d3s_din_reg[20] 
       (.C(s_axi_aclk),
        .CE(\d3s_din[51]_i_1_n_0 ),
        .D(\d3s_din[20]_i_1_n_0 ),
        .Q(\d3s_din_reg_n_0_[20] ),
        .R(SR));
  FDRE \d3s_din_reg[21] 
       (.C(s_axi_aclk),
        .CE(\d3s_din[51]_i_1_n_0 ),
        .D(\d3s_din[21]_i_1_n_0 ),
        .Q(\d3s_din_reg_n_0_[21] ),
        .R(SR));
  FDRE \d3s_din_reg[22] 
       (.C(s_axi_aclk),
        .CE(\d3s_din[51]_i_1_n_0 ),
        .D(\d3s_din[22]_i_1_n_0 ),
        .Q(\d3s_din_reg_n_0_[22] ),
        .R(SR));
  FDRE \d3s_din_reg[23] 
       (.C(s_axi_aclk),
        .CE(\d3s_din[51]_i_1_n_0 ),
        .D(\d3s_din[23]_i_1_n_0 ),
        .Q(\d3s_din_reg_n_0_[23] ),
        .R(SR));
  FDRE \d3s_din_reg[24] 
       (.C(s_axi_aclk),
        .CE(\d3s_din[51]_i_1_n_0 ),
        .D(\d3s_din[24]_i_1_n_0 ),
        .Q(\d3s_din_reg_n_0_[24] ),
        .R(SR));
  FDRE \d3s_din_reg[25] 
       (.C(s_axi_aclk),
        .CE(\d3s_din[51]_i_1_n_0 ),
        .D(\d3s_din[25]_i_1_n_0 ),
        .Q(\d3s_din_reg_n_0_[25] ),
        .R(SR));
  FDRE \d3s_din_reg[26] 
       (.C(s_axi_aclk),
        .CE(\d3s_din[51]_i_1_n_0 ),
        .D(\d3s_din[26]_i_1_n_0 ),
        .Q(\d3s_din_reg_n_0_[26] ),
        .R(SR));
  FDRE \d3s_din_reg[27] 
       (.C(s_axi_aclk),
        .CE(\d3s_din[51]_i_1_n_0 ),
        .D(\d3s_din[27]_i_1_n_0 ),
        .Q(\d3s_din_reg_n_0_[27] ),
        .R(SR));
  FDRE \d3s_din_reg[28] 
       (.C(s_axi_aclk),
        .CE(\d3s_din[51]_i_1_n_0 ),
        .D(\d3s_din[28]_i_1_n_0 ),
        .Q(\d3s_din_reg_n_0_[28] ),
        .R(SR));
  FDRE \d3s_din_reg[29] 
       (.C(s_axi_aclk),
        .CE(\d3s_din[51]_i_1_n_0 ),
        .D(\d3s_din[29]_i_1_n_0 ),
        .Q(\d3s_din_reg_n_0_[29] ),
        .R(SR));
  FDRE \d3s_din_reg[2] 
       (.C(s_axi_aclk),
        .CE(\d3s_din[51]_i_1_n_0 ),
        .D(\d3s_din[2]_i_1_n_0 ),
        .Q(\d3s_din_reg_n_0_[2] ),
        .R(SR));
  FDRE \d3s_din_reg[30] 
       (.C(s_axi_aclk),
        .CE(\d3s_din[51]_i_1_n_0 ),
        .D(\d3s_din[30]_i_1_n_0 ),
        .Q(\d3s_din_reg_n_0_[30] ),
        .R(SR));
  FDRE \d3s_din_reg[31] 
       (.C(s_axi_aclk),
        .CE(\d3s_din[51]_i_1_n_0 ),
        .D(\d3s_din[31]_i_1_n_0 ),
        .Q(\d3s_din_reg_n_0_[31] ),
        .R(SR));
  FDRE \d3s_din_reg[32] 
       (.C(s_axi_aclk),
        .CE(\d3s_din[51]_i_1_n_0 ),
        .D(\d3s_din[32]_i_1_n_0 ),
        .Q(\d3s_din_reg_n_0_[32] ),
        .R(SR));
  FDRE \d3s_din_reg[33] 
       (.C(s_axi_aclk),
        .CE(\d3s_din[51]_i_1_n_0 ),
        .D(\d3s_din[33]_i_1_n_0 ),
        .Q(\d3s_din_reg_n_0_[33] ),
        .R(SR));
  FDRE \d3s_din_reg[34] 
       (.C(s_axi_aclk),
        .CE(\d3s_din[51]_i_1_n_0 ),
        .D(\d3s_din[34]_i_1_n_0 ),
        .Q(\d3s_din_reg_n_0_[34] ),
        .R(SR));
  FDRE \d3s_din_reg[35] 
       (.C(s_axi_aclk),
        .CE(\d3s_din[51]_i_1_n_0 ),
        .D(\d3s_din[35]_i_1_n_0 ),
        .Q(\d3s_din_reg_n_0_[35] ),
        .R(SR));
  FDRE \d3s_din_reg[36] 
       (.C(s_axi_aclk),
        .CE(\d3s_din[51]_i_1_n_0 ),
        .D(\d3s_din[36]_i_1_n_0 ),
        .Q(\d3s_din_reg_n_0_[36] ),
        .R(SR));
  FDRE \d3s_din_reg[37] 
       (.C(s_axi_aclk),
        .CE(\d3s_din[51]_i_1_n_0 ),
        .D(\d3s_din[37]_i_1_n_0 ),
        .Q(\d3s_din_reg_n_0_[37] ),
        .R(SR));
  FDRE \d3s_din_reg[38] 
       (.C(s_axi_aclk),
        .CE(\d3s_din[51]_i_1_n_0 ),
        .D(\d3s_din[38]_i_1_n_0 ),
        .Q(\d3s_din_reg_n_0_[38] ),
        .R(SR));
  FDRE \d3s_din_reg[39] 
       (.C(s_axi_aclk),
        .CE(\d3s_din[51]_i_1_n_0 ),
        .D(\d3s_din[39]_i_1_n_0 ),
        .Q(\d3s_din_reg_n_0_[39] ),
        .R(SR));
  FDRE \d3s_din_reg[3] 
       (.C(s_axi_aclk),
        .CE(\d3s_din[51]_i_1_n_0 ),
        .D(\d3s_din[3]_i_1_n_0 ),
        .Q(\d3s_din_reg_n_0_[3] ),
        .R(SR));
  FDRE \d3s_din_reg[40] 
       (.C(s_axi_aclk),
        .CE(\d3s_din[51]_i_1_n_0 ),
        .D(\d3s_din[40]_i_1_n_0 ),
        .Q(\d3s_din_reg_n_0_[40] ),
        .R(SR));
  FDRE \d3s_din_reg[41] 
       (.C(s_axi_aclk),
        .CE(\d3s_din[51]_i_1_n_0 ),
        .D(\d3s_din[41]_i_1_n_0 ),
        .Q(\d3s_din_reg_n_0_[41] ),
        .R(SR));
  FDRE \d3s_din_reg[42] 
       (.C(s_axi_aclk),
        .CE(\d3s_din[51]_i_1_n_0 ),
        .D(\d3s_din[42]_i_1_n_0 ),
        .Q(\d3s_din_reg_n_0_[42] ),
        .R(SR));
  FDRE \d3s_din_reg[43] 
       (.C(s_axi_aclk),
        .CE(\d3s_din[51]_i_1_n_0 ),
        .D(\d3s_din[43]_i_1_n_0 ),
        .Q(\d3s_din_reg_n_0_[43] ),
        .R(SR));
  FDRE \d3s_din_reg[44] 
       (.C(s_axi_aclk),
        .CE(\d3s_din[51]_i_1_n_0 ),
        .D(\d3s_din[44]_i_1_n_0 ),
        .Q(\d3s_din_reg_n_0_[44] ),
        .R(SR));
  FDRE \d3s_din_reg[45] 
       (.C(s_axi_aclk),
        .CE(\d3s_din[51]_i_1_n_0 ),
        .D(\d3s_din[45]_i_1_n_0 ),
        .Q(\d3s_din_reg_n_0_[45] ),
        .R(SR));
  FDRE \d3s_din_reg[46] 
       (.C(s_axi_aclk),
        .CE(\d3s_din[51]_i_1_n_0 ),
        .D(\d3s_din[46]_i_1_n_0 ),
        .Q(\d3s_din_reg_n_0_[46] ),
        .R(SR));
  FDRE \d3s_din_reg[47] 
       (.C(s_axi_aclk),
        .CE(\d3s_din[51]_i_1_n_0 ),
        .D(\d3s_din[47]_i_1_n_0 ),
        .Q(\d3s_din_reg_n_0_[47] ),
        .R(SR));
  FDRE \d3s_din_reg[48] 
       (.C(s_axi_aclk),
        .CE(\d3s_din[51]_i_1_n_0 ),
        .D(u_d3_mem_n_108),
        .Q(\d3s_din_reg_n_0_[48] ),
        .R(SR));
  FDRE \d3s_din_reg[49] 
       (.C(s_axi_aclk),
        .CE(\d3s_din[51]_i_1_n_0 ),
        .D(u_d3_mem_n_107),
        .Q(\d3s_din_reg_n_0_[49] ),
        .R(SR));
  FDRE \d3s_din_reg[4] 
       (.C(s_axi_aclk),
        .CE(\d3s_din[51]_i_1_n_0 ),
        .D(\d3s_din[4]_i_1_n_0 ),
        .Q(\d3s_din_reg_n_0_[4] ),
        .R(SR));
  FDRE \d3s_din_reg[50] 
       (.C(s_axi_aclk),
        .CE(\d3s_din[51]_i_1_n_0 ),
        .D(u_d3_mem_n_106),
        .Q(\d3s_din_reg_n_0_[50] ),
        .R(SR));
  FDRE \d3s_din_reg[51] 
       (.C(s_axi_aclk),
        .CE(\d3s_din[51]_i_1_n_0 ),
        .D(u_d3_mem_n_105),
        .Q(\d3s_din_reg_n_0_[51] ),
        .R(SR));
  FDRE \d3s_din_reg[5] 
       (.C(s_axi_aclk),
        .CE(\d3s_din[51]_i_1_n_0 ),
        .D(\d3s_din[5]_i_1_n_0 ),
        .Q(\d3s_din_reg_n_0_[5] ),
        .R(SR));
  FDRE \d3s_din_reg[6] 
       (.C(s_axi_aclk),
        .CE(\d3s_din[51]_i_1_n_0 ),
        .D(\d3s_din[6]_i_1_n_0 ),
        .Q(\d3s_din_reg_n_0_[6] ),
        .R(SR));
  FDRE \d3s_din_reg[7] 
       (.C(s_axi_aclk),
        .CE(\d3s_din[51]_i_1_n_0 ),
        .D(\d3s_din[7]_i_1_n_0 ),
        .Q(\d3s_din_reg_n_0_[7] ),
        .R(SR));
  FDRE \d3s_din_reg[8] 
       (.C(s_axi_aclk),
        .CE(\d3s_din[51]_i_1_n_0 ),
        .D(\d3s_din[8]_i_1_n_0 ),
        .Q(\d3s_din_reg_n_0_[8] ),
        .R(SR));
  FDRE \d3s_din_reg[9] 
       (.C(s_axi_aclk),
        .CE(\d3s_din[51]_i_1_n_0 ),
        .D(\d3s_din[9]_i_1_n_0 ),
        .Q(\d3s_din_reg_n_0_[9] ),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair51" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    d3s_we_i_1
       (.I0(\n_idx[9]_i_3__0_n_0 ),
        .I1(\C2_rel_out_reg[36]_1 ),
        .I2(\C2_rel_out_reg[36]_0 ),
        .I3(s_axi_aresetn),
        .O(d3s_we_i_1_n_0));
  FDRE d3s_we_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(d3s_we_i_1_n_0),
        .Q(d3s_we_reg_n_0),
        .R(1'b0));
  LUT5 #(
    .INIT(32'h04441CD4)) 
    i__carry__0_i_1
       (.I0(\n_idx_reg_n_0_[9] ),
        .I1(\tap_req_reg_n_0_[2] ),
        .I2(\tap_req_reg_n_0_[1] ),
        .I3(\tap_req_reg_n_0_[0] ),
        .I4(\n_idx_reg_n_0_[8] ),
        .O(i__carry__0_i_1_n_0));
  LUT4 #(
    .INIT(16'h6999)) 
    i__carry__0_i_1__6
       (.I0(\n_idx_reg_n_0_[8] ),
        .I1(\tap_req_reg_n_0_[1] ),
        .I2(\tap_req_reg_n_0_[2] ),
        .I3(\tap_req_reg_n_0_[0] ),
        .O(i__carry__0_i_1__6_n_0));
  LUT5 #(
    .INIT(32'h18418241)) 
    i__carry__0_i_2__6
       (.I0(\n_idx_reg_n_0_[9] ),
        .I1(\n_idx_reg_n_0_[8] ),
        .I2(\tap_req_reg_n_0_[1] ),
        .I3(\tap_req_reg_n_0_[2] ),
        .I4(\tap_req_reg_n_0_[0] ),
        .O(i__carry__0_i_2__6_n_0));
  LUT3 #(
    .INIT(8'h69)) 
    i__carry__0_i_2__7
       (.I0(\n_idx_reg_n_0_[7] ),
        .I1(\tap_req_reg_n_0_[2] ),
        .I2(\tap_req_reg_n_0_[0] ),
        .O(i__carry__0_i_2__7_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_3__4
       (.I0(\n_idx_reg_n_0_[6] ),
        .I1(\tap_req_reg_n_0_[2] ),
        .O(i__carry__0_i_3__4_n_0));
  LUT4 #(
    .INIT(16'h5596)) 
    i__carry__0_i_4__6
       (.I0(\n_idx_reg_n_0_[5] ),
        .I1(\tap_req_reg_n_0_[1] ),
        .I2(\tap_req_reg_n_0_[0] ),
        .I3(\tap_req_reg_n_0_[2] ),
        .O(i__carry__0_i_4__6_n_0));
  LUT4 #(
    .INIT(16'h708F)) 
    i__carry__1_i_1
       (.I0(\tap_req_reg_n_0_[0] ),
        .I1(\tap_req_reg_n_0_[1] ),
        .I2(\tap_req_reg_n_0_[2] ),
        .I3(\n_idx_reg_n_0_[9] ),
        .O(i__carry__1_i_1_n_0));
  LUT4 #(
    .INIT(16'h1435)) 
    i__carry_i_1__0
       (.I0(\n_idx_reg_n_0_[7] ),
        .I1(\tap_req_reg_n_0_[2] ),
        .I2(\tap_req_reg_n_0_[0] ),
        .I3(\n_idx_reg_n_0_[6] ),
        .O(i__carry_i_1__0_n_0));
  LUT4 #(
    .INIT(16'h6A99)) 
    i__carry_i_1__6
       (.I0(\n_idx_reg_n_0_[4] ),
        .I1(\tap_req_reg_n_0_[1] ),
        .I2(\tap_req_reg_n_0_[2] ),
        .I3(\tap_req_reg_n_0_[0] ),
        .O(i__carry_i_1__6_n_0));
  LUT5 #(
    .INIT(32'h004114D5)) 
    i__carry_i_2
       (.I0(\n_idx_reg_n_0_[5] ),
        .I1(\tap_req_reg_n_0_[1] ),
        .I2(\tap_req_reg_n_0_[0] ),
        .I3(\tap_req_reg_n_0_[2] ),
        .I4(\n_idx_reg_n_0_[4] ),
        .O(i__carry_i_2_n_0));
  LUT4 #(
    .INIT(16'h9655)) 
    i__carry_i_2__8
       (.I0(\n_idx_reg_n_0_[3] ),
        .I1(\tap_req_reg_n_0_[0] ),
        .I2(\tap_req_reg_n_0_[2] ),
        .I3(\tap_req_reg_n_0_[1] ),
        .O(i__carry_i_2__8_n_0));
  LUT5 #(
    .INIT(32'h4100D700)) 
    i__carry_i_3
       (.I0(\n_idx_reg_n_0_[3] ),
        .I1(\tap_req_reg_n_0_[0] ),
        .I2(\tap_req_reg_n_0_[2] ),
        .I3(\tap_req_reg_n_0_[1] ),
        .I4(\n_idx_reg_n_0_[2] ),
        .O(i__carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry_i_3__8
       (.I0(\n_idx_reg_n_0_[2] ),
        .I1(\tap_req_reg_n_0_[1] ),
        .O(i__carry_i_3__8_n_0));
  LUT5 #(
    .INIT(32'h006A6AFF)) 
    i__carry_i_4__0
       (.I0(\tap_req_reg_n_0_[0] ),
        .I1(\tap_req_reg_n_0_[2] ),
        .I2(\tap_req_reg_n_0_[1] ),
        .I3(\n_idx_reg_n_0_[1] ),
        .I4(\n_idx_reg_n_0_[0] ),
        .O(i__carry_i_4__0_n_0));
  LUT4 #(
    .INIT(16'h6A95)) 
    i__carry_i_4__2
       (.I0(\n_idx_reg_n_0_[1] ),
        .I1(\tap_req_reg_n_0_[1] ),
        .I2(\tap_req_reg_n_0_[2] ),
        .I3(\tap_req_reg_n_0_[0] ),
        .O(i__carry_i_4__2_n_0));
  LUT4 #(
    .INIT(16'h0690)) 
    i__carry_i_5
       (.I0(\tap_req_reg_n_0_[0] ),
        .I1(\n_idx_reg_n_0_[7] ),
        .I2(\n_idx_reg_n_0_[6] ),
        .I3(\tap_req_reg_n_0_[2] ),
        .O(i__carry_i_5_n_0));
  LUT5 #(
    .INIT(32'h14844142)) 
    i__carry_i_6
       (.I0(\n_idx_reg_n_0_[5] ),
        .I1(\n_idx_reg_n_0_[4] ),
        .I2(\tap_req_reg_n_0_[1] ),
        .I3(\tap_req_reg_n_0_[2] ),
        .I4(\tap_req_reg_n_0_[0] ),
        .O(i__carry_i_6_n_0));
  LUT5 #(
    .INIT(32'h9600000F)) 
    i__carry_i_7
       (.I0(\tap_req_reg_n_0_[2] ),
        .I1(\tap_req_reg_n_0_[0] ),
        .I2(\n_idx_reg_n_0_[3] ),
        .I3(\n_idx_reg_n_0_[2] ),
        .I4(\tap_req_reg_n_0_[1] ),
        .O(i__carry_i_7_n_0));
  LUT5 #(
    .INIT(32'h6A950000)) 
    i__carry_i_8__3
       (.I0(\tap_req_reg_n_0_[0] ),
        .I1(\tap_req_reg_n_0_[2] ),
        .I2(\tap_req_reg_n_0_[1] ),
        .I3(\n_idx_reg_n_0_[1] ),
        .I4(\n_idx_reg_n_0_[0] ),
        .O(i__carry_i_8__3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    \load_cnt[0]_i_1 
       (.I0(\load_cnt_reg_n_0_[0] ),
        .O(load_cnt__0[0]));
  (* SOFT_HLUTNM = "soft_lutpair53" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \load_cnt[1]_i_1 
       (.I0(\load_cnt_reg_n_0_[1] ),
        .I1(\load_cnt_reg_n_0_[0] ),
        .O(load_cnt__0[1]));
  (* SOFT_HLUTNM = "soft_lutpair53" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \load_cnt[2]_i_1 
       (.I0(\load_cnt_reg_n_0_[2] ),
        .I1(\load_cnt_reg_n_0_[1] ),
        .I2(\load_cnt_reg_n_0_[0] ),
        .O(load_cnt__0[2]));
  (* SOFT_HLUTNM = "soft_lutpair44" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \load_cnt[3]_i_1 
       (.I0(\load_cnt_reg_n_0_[3] ),
        .I1(\load_cnt_reg_n_0_[0] ),
        .I2(\load_cnt_reg_n_0_[1] ),
        .I3(\load_cnt_reg_n_0_[2] ),
        .O(load_cnt__0[3]));
  (* SOFT_HLUTNM = "soft_lutpair44" *) 
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \load_cnt[4]_i_1__0 
       (.I0(\load_cnt_reg_n_0_[4] ),
        .I1(\load_cnt_reg_n_0_[3] ),
        .I2(\load_cnt_reg_n_0_[0] ),
        .I3(\load_cnt_reg_n_0_[1] ),
        .I4(\load_cnt_reg_n_0_[2] ),
        .O(\load_cnt[4]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'h6AAAAAAAAAAAAAAA)) 
    \load_cnt[5]_i_1 
       (.I0(\load_cnt_reg_n_0_[5] ),
        .I1(\load_cnt_reg_n_0_[3] ),
        .I2(\load_cnt_reg_n_0_[0] ),
        .I3(\load_cnt_reg_n_0_[1] ),
        .I4(\load_cnt_reg_n_0_[2] ),
        .I5(\load_cnt_reg_n_0_[4] ),
        .O(load_cnt__0[5]));
  (* SOFT_HLUTNM = "soft_lutpair84" *) 
  LUT2 #(
    .INIT(4'h9)) 
    \load_cnt[6]_i_1 
       (.I0(\load_cnt[9]_i_3_n_0 ),
        .I1(\load_cnt_reg_n_0_[6] ),
        .O(load_cnt__0[6]));
  (* SOFT_HLUTNM = "soft_lutpair48" *) 
  LUT3 #(
    .INIT(8'h9A)) 
    \load_cnt[7]_i_1 
       (.I0(\load_cnt_reg_n_0_[7] ),
        .I1(\load_cnt[9]_i_3_n_0 ),
        .I2(\load_cnt_reg_n_0_[6] ),
        .O(load_cnt__0[7]));
  (* SOFT_HLUTNM = "soft_lutpair48" *) 
  LUT4 #(
    .INIT(16'hAA6A)) 
    \load_cnt[8]_i_1 
       (.I0(\load_cnt_reg_n_0_[8] ),
        .I1(\load_cnt_reg_n_0_[7] ),
        .I2(\load_cnt_reg_n_0_[6] ),
        .I3(\load_cnt[9]_i_3_n_0 ),
        .O(load_cnt__0[8]));
  LUT5 #(
    .INIT(32'hFF1F0000)) 
    \load_cnt[9]_i_1 
       (.I0(state[2]),
        .I1(state[1]),
        .I2(\C2_rel_out_reg[36]_1 ),
        .I3(\C2_rel_out_reg[36]_0 ),
        .I4(push_pulse),
        .O(\load_cnt[9]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair38" *) 
  LUT5 #(
    .INIT(32'h9AAAAAAA)) 
    \load_cnt[9]_i_2 
       (.I0(\load_cnt_reg_n_0_[9] ),
        .I1(\load_cnt[9]_i_3_n_0 ),
        .I2(\load_cnt_reg_n_0_[6] ),
        .I3(\load_cnt_reg_n_0_[7] ),
        .I4(\load_cnt_reg_n_0_[8] ),
        .O(load_cnt__0[9]));
  LUT6 #(
    .INIT(64'h7FFFFFFFFFFFFFFF)) 
    \load_cnt[9]_i_3 
       (.I0(\load_cnt_reg_n_0_[4] ),
        .I1(\load_cnt_reg_n_0_[2] ),
        .I2(\load_cnt_reg_n_0_[1] ),
        .I3(\load_cnt_reg_n_0_[0] ),
        .I4(\load_cnt_reg_n_0_[3] ),
        .I5(\load_cnt_reg_n_0_[5] ),
        .O(\load_cnt[9]_i_3_n_0 ));
  FDRE \load_cnt_reg[0] 
       (.C(s_axi_aclk),
        .CE(\load_cnt[9]_i_1_n_0 ),
        .D(load_cnt__0[0]),
        .Q(\load_cnt_reg_n_0_[0] ),
        .R(SR));
  FDRE \load_cnt_reg[1] 
       (.C(s_axi_aclk),
        .CE(\load_cnt[9]_i_1_n_0 ),
        .D(load_cnt__0[1]),
        .Q(\load_cnt_reg_n_0_[1] ),
        .R(SR));
  FDRE \load_cnt_reg[2] 
       (.C(s_axi_aclk),
        .CE(\load_cnt[9]_i_1_n_0 ),
        .D(load_cnt__0[2]),
        .Q(\load_cnt_reg_n_0_[2] ),
        .R(SR));
  FDRE \load_cnt_reg[3] 
       (.C(s_axi_aclk),
        .CE(\load_cnt[9]_i_1_n_0 ),
        .D(load_cnt__0[3]),
        .Q(\load_cnt_reg_n_0_[3] ),
        .R(SR));
  FDRE \load_cnt_reg[4] 
       (.C(s_axi_aclk),
        .CE(\load_cnt[9]_i_1_n_0 ),
        .D(\load_cnt[4]_i_1__0_n_0 ),
        .Q(\load_cnt_reg_n_0_[4] ),
        .R(SR));
  FDRE \load_cnt_reg[5] 
       (.C(s_axi_aclk),
        .CE(\load_cnt[9]_i_1_n_0 ),
        .D(load_cnt__0[5]),
        .Q(\load_cnt_reg_n_0_[5] ),
        .R(SR));
  FDRE \load_cnt_reg[6] 
       (.C(s_axi_aclk),
        .CE(\load_cnt[9]_i_1_n_0 ),
        .D(load_cnt__0[6]),
        .Q(\load_cnt_reg_n_0_[6] ),
        .R(SR));
  FDRE \load_cnt_reg[7] 
       (.C(s_axi_aclk),
        .CE(\load_cnt[9]_i_1_n_0 ),
        .D(load_cnt__0[7]),
        .Q(\load_cnt_reg_n_0_[7] ),
        .R(SR));
  FDRE \load_cnt_reg[8] 
       (.C(s_axi_aclk),
        .CE(\load_cnt[9]_i_1_n_0 ),
        .D(load_cnt__0[8]),
        .Q(\load_cnt_reg_n_0_[8] ),
        .R(SR));
  FDRE \load_cnt_reg[9] 
       (.C(s_axi_aclk),
        .CE(\load_cnt[9]_i_1_n_0 ),
        .D(load_cnt__0[9]),
        .Q(\load_cnt_reg_n_0_[9] ),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair45" *) 
  LUT4 #(
    .INIT(16'h0070)) 
    \n_idx[0]_i_1 
       (.I0(state[2]),
        .I1(state[0]),
        .I2(state[1]),
        .I3(\n_idx_reg_n_0_[0] ),
        .O(\n_idx[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair45" *) 
  LUT5 #(
    .INIT(32'h00707000)) 
    \n_idx[1]_i_1 
       (.I0(state[2]),
        .I1(state[0]),
        .I2(state[1]),
        .I3(\n_idx_reg_n_0_[0] ),
        .I4(\n_idx_reg_n_0_[1] ),
        .O(\n_idx[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00006A006A006A00)) 
    \n_idx[2]_i_1 
       (.I0(\n_idx_reg_n_0_[2] ),
        .I1(\n_idx_reg_n_0_[0] ),
        .I2(\n_idx_reg_n_0_[1] ),
        .I3(state[1]),
        .I4(state[0]),
        .I5(state[2]),
        .O(\n_idx[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair42" *) 
  LUT5 #(
    .INIT(32'h2AAA8000)) 
    \n_idx[3]_i_1 
       (.I0(\n_idx[8]_i_2_n_0 ),
        .I1(\n_idx_reg_n_0_[2] ),
        .I2(\n_idx_reg_n_0_[1] ),
        .I3(\n_idx_reg_n_0_[0] ),
        .I4(\n_idx_reg_n_0_[3] ),
        .O(\n_idx[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h2AAAAAAA80000000)) 
    \n_idx[4]_i_1 
       (.I0(\n_idx[8]_i_2_n_0 ),
        .I1(\n_idx_reg_n_0_[2] ),
        .I2(\n_idx_reg_n_0_[3] ),
        .I3(\n_idx_reg_n_0_[1] ),
        .I4(\n_idx_reg_n_0_[0] ),
        .I5(\n_idx_reg_n_0_[4] ),
        .O(\n_idx[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h7000700000707000)) 
    \n_idx[5]_i_1__0 
       (.I0(state[0]),
        .I1(state[2]),
        .I2(state[1]),
        .I3(\n_idx_reg_n_0_[5] ),
        .I4(\n_idx_reg_n_0_[4] ),
        .I5(\n_idx[5]_i_2_n_0 ),
        .O(\n_idx[5]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair42" *) 
  LUT4 #(
    .INIT(16'h7FFF)) 
    \n_idx[5]_i_2 
       (.I0(\n_idx_reg_n_0_[0] ),
        .I1(\n_idx_reg_n_0_[1] ),
        .I2(\n_idx_reg_n_0_[3] ),
        .I3(\n_idx_reg_n_0_[2] ),
        .O(\n_idx[5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h7000700000707000)) 
    \n_idx[6]_i_1__0 
       (.I0(state[0]),
        .I1(state[2]),
        .I2(state[1]),
        .I3(\n_idx_reg_n_0_[6] ),
        .I4(\n_idx_reg_n_0_[5] ),
        .I5(\n_idx[8]_i_3_n_0 ),
        .O(\n_idx[6]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'h7000700000707000)) 
    \n_idx[7]_i_1__0 
       (.I0(state[0]),
        .I1(state[2]),
        .I2(state[1]),
        .I3(\n_idx_reg_n_0_[7] ),
        .I4(\n_idx_reg_n_0_[6] ),
        .I5(\n_idx[7]_i_2_n_0 ),
        .O(\n_idx[7]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'h7FFFFFFFFFFFFFFF)) 
    \n_idx[7]_i_2 
       (.I0(\n_idx_reg_n_0_[4] ),
        .I1(\n_idx_reg_n_0_[0] ),
        .I2(\n_idx_reg_n_0_[1] ),
        .I3(\n_idx_reg_n_0_[3] ),
        .I4(\n_idx_reg_n_0_[2] ),
        .I5(\n_idx_reg_n_0_[5] ),
        .O(\n_idx[7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hA2AAAAAA08000000)) 
    \n_idx[8]_i_1 
       (.I0(\n_idx[8]_i_2_n_0 ),
        .I1(\n_idx_reg_n_0_[6] ),
        .I2(\n_idx[8]_i_3_n_0 ),
        .I3(\n_idx_reg_n_0_[5] ),
        .I4(\n_idx_reg_n_0_[7] ),
        .I5(\n_idx_reg_n_0_[8] ),
        .O(\n_idx[8]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair41" *) 
  LUT3 #(
    .INIT(8'h2A)) 
    \n_idx[8]_i_2 
       (.I0(state[1]),
        .I1(state[0]),
        .I2(state[2]),
        .O(\n_idx[8]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair46" *) 
  LUT5 #(
    .INIT(32'h7FFFFFFF)) 
    \n_idx[8]_i_3 
       (.I0(\n_idx_reg_n_0_[2] ),
        .I1(\n_idx_reg_n_0_[3] ),
        .I2(\n_idx_reg_n_0_[1] ),
        .I3(\n_idx_reg_n_0_[0] ),
        .I4(\n_idx_reg_n_0_[4] ),
        .O(\n_idx[8]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h7500FFFF75007500)) 
    \n_idx[9]_i_1 
       (.I0(\n_idx[9]_i_3__0_n_0 ),
        .I1(state[0]),
        .I2(\tap_req[3]_i_4_n_0 ),
        .I3(\reg_control_reg[1]_rep__0 ),
        .I4(\FSM_sequential_state[0]_i_2_n_0 ),
        .I5(\d3_din[51]_i_1_n_0 ),
        .O(\n_idx[9]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair41" *) 
  LUT5 #(
    .INIT(32'h002A2A00)) 
    \n_idx[9]_i_2 
       (.I0(state[1]),
        .I1(state[0]),
        .I2(state[2]),
        .I3(\n_idx_reg_n_0_[9] ),
        .I4(\n_idx[9]_i_4_n_0 ),
        .O(\n_idx[9]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFDFFFFFFFFFFFF)) 
    \n_idx[9]_i_3__0 
       (.I0(state[0]),
        .I1(\tap_req_reg_n_0_[1] ),
        .I2(\tap_req_reg_n_0_[0] ),
        .I3(\tap_req_reg_n_0_[2] ),
        .I4(\tap_req_reg_n_0_[3] ),
        .I5(\buf_addr[9]_i_5_n_0 ),
        .O(\n_idx[9]_i_3__0_n_0 ));
  LUT6 #(
    .INIT(64'h0080000000000000)) 
    \n_idx[9]_i_4 
       (.I0(\n_idx_reg_n_0_[8] ),
        .I1(\n_idx_reg_n_0_[7] ),
        .I2(\n_idx_reg_n_0_[5] ),
        .I3(\n_idx[5]_i_2_n_0 ),
        .I4(\n_idx_reg_n_0_[4] ),
        .I5(\n_idx_reg_n_0_[6] ),
        .O(\n_idx[9]_i_4_n_0 ));
  FDRE \n_idx_reg[0] 
       (.C(s_axi_aclk),
        .CE(\n_idx[9]_i_1_n_0 ),
        .D(\n_idx[0]_i_1_n_0 ),
        .Q(\n_idx_reg_n_0_[0] ),
        .R(SR));
  FDRE \n_idx_reg[1] 
       (.C(s_axi_aclk),
        .CE(\n_idx[9]_i_1_n_0 ),
        .D(\n_idx[1]_i_1_n_0 ),
        .Q(\n_idx_reg_n_0_[1] ),
        .R(SR));
  FDRE \n_idx_reg[2] 
       (.C(s_axi_aclk),
        .CE(\n_idx[9]_i_1_n_0 ),
        .D(\n_idx[2]_i_1_n_0 ),
        .Q(\n_idx_reg_n_0_[2] ),
        .R(SR));
  FDRE \n_idx_reg[3] 
       (.C(s_axi_aclk),
        .CE(\n_idx[9]_i_1_n_0 ),
        .D(\n_idx[3]_i_1_n_0 ),
        .Q(\n_idx_reg_n_0_[3] ),
        .R(SR));
  FDRE \n_idx_reg[4] 
       (.C(s_axi_aclk),
        .CE(\n_idx[9]_i_1_n_0 ),
        .D(\n_idx[4]_i_1_n_0 ),
        .Q(\n_idx_reg_n_0_[4] ),
        .R(SR));
  FDRE \n_idx_reg[5] 
       (.C(s_axi_aclk),
        .CE(\n_idx[9]_i_1_n_0 ),
        .D(\n_idx[5]_i_1__0_n_0 ),
        .Q(\n_idx_reg_n_0_[5] ),
        .R(SR));
  FDRE \n_idx_reg[6] 
       (.C(s_axi_aclk),
        .CE(\n_idx[9]_i_1_n_0 ),
        .D(\n_idx[6]_i_1__0_n_0 ),
        .Q(\n_idx_reg_n_0_[6] ),
        .R(SR));
  FDRE \n_idx_reg[7] 
       (.C(s_axi_aclk),
        .CE(\n_idx[9]_i_1_n_0 ),
        .D(\n_idx[7]_i_1__0_n_0 ),
        .Q(\n_idx_reg_n_0_[7] ),
        .R(SR));
  FDRE \n_idx_reg[8] 
       (.C(s_axi_aclk),
        .CE(\n_idx[9]_i_1_n_0 ),
        .D(\n_idx[8]_i_1_n_0 ),
        .Q(\n_idx_reg_n_0_[8] ),
        .R(SR));
  FDRE \n_idx_reg[9] 
       (.C(s_axi_aclk),
        .CE(\n_idx[9]_i_1_n_0 ),
        .D(\n_idx[9]_i_2_n_0 ),
        .Q(\n_idx_reg_n_0_[9] ),
        .R(SR));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \neg_d10_inferred__0/i__carry 
       (.CI(1'b0),
        .CO({\neg_d10_inferred__0/i__carry_n_0 ,\neg_d10_inferred__0/i__carry_n_1 ,\neg_d10_inferred__0/i__carry_n_2 ,\neg_d10_inferred__0/i__carry_n_3 }),
        .CYINIT(1'b0),
        .DI({i__carry_i_1__0_n_0,i__carry_i_2_n_0,i__carry_i_3_n_0,i__carry_i_4__0_n_0}),
        .O(\NLW_neg_d10_inferred__0/i__carry_O_UNCONNECTED [3:0]),
        .S({i__carry_i_5_n_0,i__carry_i_6_n_0,i__carry_i_7_n_0,i__carry_i_8__3_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \neg_d10_inferred__0/i__carry__0 
       (.CI(\neg_d10_inferred__0/i__carry_n_0 ),
        .CO({\NLW_neg_d10_inferred__0/i__carry__0_CO_UNCONNECTED [3:1],\neg_d10_inferred__0/i__carry__0_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,i__carry__0_i_1_n_0}),
        .O(\NLW_neg_d10_inferred__0/i__carry__0_O_UNCONNECTED [3:0]),
        .S({1'b0,1'b0,1'b0,i__carry__0_i_2__6_n_0}));
  LUT6 #(
    .INIT(64'hFFFFEBFF00002800)) 
    neg_d1_i_1
       (.I0(neg_d1_i_2_n_0),
        .I1(state[2]),
        .I2(state[1]),
        .I3(\reg_control_reg[1]_rep__0 ),
        .I4(\d3s_addr[9]_i_3_n_0 ),
        .I5(neg_d1_reg_n_0),
        .O(neg_d1_i_1_n_0));
  LUT6 #(
    .INIT(64'h888888888888888B)) 
    neg_d1_i_2
       (.I0(\neg_d10_inferred__0/i__carry__0_n_3 ),
        .I1(state[0]),
        .I2(\n_idx_reg_n_0_[7] ),
        .I3(\buf_addr[7]_i_2_n_0 ),
        .I4(\n_idx_reg_n_0_[8] ),
        .I5(\n_idx_reg_n_0_[9] ),
        .O(neg_d1_i_2_n_0));
  FDRE neg_d1_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(neg_d1_i_1_n_0),
        .Q(neg_d1_reg_n_0),
        .R(SR));
  LUT6 #(
    .INIT(64'hEBFFFFFF28000000)) 
    neg_d2_i_1
       (.I0(neg_d1_reg_n_0),
        .I1(state[2]),
        .I2(state[1]),
        .I3(\reg_control_reg[1]_rep__0 ),
        .I4(state[0]),
        .I5(neg_d2_reg_n_0),
        .O(neg_d2_i_1_n_0));
  FDRE neg_d2_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(neg_d2_i_1_n_0),
        .Q(neg_d2_reg_n_0),
        .R(SR));
  FDRE rel_valid_out_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\C1_rel_out[51]_i_1_n_0 ),
        .Q(rel_valid_w),
        .R(SR));
  LUT1 #(
    .INIT(2'h1)) 
    s_axi_awready_i_1
       (.I0(s_axi_aresetn),
        .O(SR));
  LUT6 #(
    .INIT(64'h200AFFFF200A0000)) 
    sgn_d1_i_1
       (.I0(sgn_d1_i_2_n_0),
        .I1(\tap_req_reg_n_0_[1] ),
        .I2(\tap_req_reg_n_0_[0] ),
        .I3(\tap_req_reg_n_0_[2] ),
        .I4(sgn_d1_i_3_n_0),
        .I5(sgn_d1_reg_n_0),
        .O(sgn_d1_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair36" *) 
  LUT3 #(
    .INIT(8'h2A)) 
    sgn_d1_i_2
       (.I0(state[0]),
        .I1(state[1]),
        .I2(state[2]),
        .O(sgn_d1_i_2_n_0));
  LUT6 #(
    .INIT(64'h02222222AAAAAAAA)) 
    sgn_d1_i_3
       (.I0(\tap_req[3]_i_3_n_0 ),
        .I1(\tap_req_reg_n_0_[3] ),
        .I2(\tap_req_reg_n_0_[1] ),
        .I3(\tap_req_reg_n_0_[0] ),
        .I4(\tap_req_reg_n_0_[2] ),
        .I5(state[0]),
        .O(sgn_d1_i_3_n_0));
  FDRE sgn_d1_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(sgn_d1_i_1_n_0),
        .Q(sgn_d1_reg_n_0),
        .R(SR));
  LUT6 #(
    .INIT(64'hEBFFFFFF28000000)) 
    sgn_d2_i_1
       (.I0(sgn_d1_reg_n_0),
        .I1(state[2]),
        .I2(state[1]),
        .I3(\reg_control_reg[1]_rep__0 ),
        .I4(state[0]),
        .I5(sgn_d2_reg_n_0),
        .O(sgn_d2_i_1_n_0));
  FDRE sgn_d2_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(sgn_d2_i_1_n_0),
        .Q(sgn_d2_reg_n_0),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair39" *) 
  LUT4 #(
    .INIT(16'h0070)) 
    \tap_req[0]_i_1 
       (.I0(state[2]),
        .I1(state[1]),
        .I2(state[0]),
        .I3(\tap_req_reg_n_0_[0] ),
        .O(tap_req[0]));
  (* SOFT_HLUTNM = "soft_lutpair39" *) 
  LUT5 #(
    .INIT(32'h06660000)) 
    \tap_req[1]_i_1 
       (.I0(\tap_req_reg_n_0_[0] ),
        .I1(\tap_req_reg_n_0_[1] ),
        .I2(state[2]),
        .I3(state[1]),
        .I4(state[0]),
        .O(tap_req[1]));
  LUT6 #(
    .INIT(64'h0000288828882888)) 
    \tap_req[2]_i_1 
       (.I0(state[0]),
        .I1(\tap_req_reg_n_0_[2] ),
        .I2(\tap_req_reg_n_0_[0] ),
        .I3(\tap_req_reg_n_0_[1] ),
        .I4(state[2]),
        .I5(state[1]),
        .O(tap_req[2]));
  LUT6 #(
    .INIT(64'hFFFDFFFF00000000)) 
    \tap_req[3]_i_1 
       (.I0(state[0]),
        .I1(\tap_req_reg_n_0_[1] ),
        .I2(\tap_req_reg_n_0_[0] ),
        .I3(\tap_req_reg_n_0_[2] ),
        .I4(\tap_req_reg_n_0_[3] ),
        .I5(\tap_req[3]_i_3_n_0 ),
        .O(\tap_req[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000028888888)) 
    \tap_req[3]_i_2 
       (.I0(state[0]),
        .I1(\tap_req_reg_n_0_[3] ),
        .I2(\tap_req_reg_n_0_[1] ),
        .I3(\tap_req_reg_n_0_[0] ),
        .I4(\tap_req_reg_n_0_[2] ),
        .I5(\tap_req[3]_i_4_n_0 ),
        .O(tap_req[3]));
  (* SOFT_HLUTNM = "soft_lutpair47" *) 
  LUT4 #(
    .INIT(16'h0440)) 
    \tap_req[3]_i_3 
       (.I0(\C2_rel_out_reg[36]_0 ),
        .I1(\C2_rel_out_reg[36]_1 ),
        .I2(state[1]),
        .I3(state[2]),
        .O(\tap_req[3]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair50" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \tap_req[3]_i_4 
       (.I0(state[2]),
        .I1(state[1]),
        .O(\tap_req[3]_i_4_n_0 ));
  FDRE \tap_req_reg[0] 
       (.C(s_axi_aclk),
        .CE(\tap_req[3]_i_1_n_0 ),
        .D(tap_req[0]),
        .Q(\tap_req_reg_n_0_[0] ),
        .R(SR));
  FDRE \tap_req_reg[1] 
       (.C(s_axi_aclk),
        .CE(\tap_req[3]_i_1_n_0 ),
        .D(tap_req[1]),
        .Q(\tap_req_reg_n_0_[1] ),
        .R(SR));
  FDRE \tap_req_reg[2] 
       (.C(s_axi_aclk),
        .CE(\tap_req[3]_i_1_n_0 ),
        .D(tap_req[2]),
        .Q(\tap_req_reg_n_0_[2] ),
        .R(SR));
  FDRE \tap_req_reg[3] 
       (.C(s_axi_aclk),
        .CE(\tap_req[3]_i_1_n_0 ),
        .D(tap_req[3]),
        .Q(\tap_req_reg_n_0_[3] ),
        .R(SR));
  design_1_ckks_dec_axi_ip_0_0_ckks_poly_mem64_0 u_d1_mem
       (.\C1_rel_out_reg[36] (\C2_rel_out_reg[36]_1 ),
        .\C1_rel_out_reg[36]_0 (\C2_rel_out_reg[36]_0 ),
        .\C1_rel_out_reg[36]_1 (\d1_din_reg[51]_0 [36:34]),
        .D(C1_rel_out1_out[36:34]),
        .O(c1_rescaled0[51:49]),
        .Q({\acc_reg_n_0_[51] ,\acc_reg_n_0_[50] ,\acc_reg_n_0_[49] ,\acc_reg_n_0_[48] ,\acc_reg_n_0_[47] ,\acc_reg_n_0_[46] ,\acc_reg_n_0_[45] ,\acc_reg_n_0_[44] ,\acc_reg_n_0_[43] ,\acc_reg_n_0_[42] ,\acc_reg_n_0_[41] ,\acc_reg_n_0_[40] ,\acc_reg_n_0_[39] ,\acc_reg_n_0_[38] ,\acc_reg_n_0_[37] ,\acc_reg_n_0_[36] ,\acc_reg_n_0_[35] ,\acc_reg_n_0_[34] ,\acc_reg_n_0_[33] ,\acc_reg_n_0_[32] ,\acc_reg_n_0_[31] ,\acc_reg_n_0_[30] ,\acc_reg_n_0_[29] ,\acc_reg_n_0_[28] ,\acc_reg_n_0_[27] ,\acc_reg_n_0_[26] ,\acc_reg_n_0_[25] ,\acc_reg_n_0_[24] ,\acc_reg_n_0_[23] ,\acc_reg_n_0_[22] ,\acc_reg_n_0_[21] ,\acc_reg_n_0_[20] ,\acc_reg_n_0_[19] ,\acc_reg_n_0_[18] ,\acc_reg_n_0_[17] ,\acc_reg_n_0_[16] ,\acc_reg_n_0_[15] ,\acc_reg_n_0_[14] ,\acc_reg_n_0_[13] ,\acc_reg_n_0_[12] ,\acc_reg_n_0_[11] ,\acc_reg_n_0_[10] ,\acc_reg_n_0_[9] ,\acc_reg_n_0_[8] ,\acc_reg_n_0_[7] ,\acc_reg_n_0_[6] ,\acc_reg_n_0_[5] ,\acc_reg_n_0_[4] ,\acc_reg_n_0_[3] ,\acc_reg_n_0_[2] ,\acc_reg_n_0_[1] ,\acc_reg_n_0_[0] }),
        .S({u_d1_mem_n_3,u_d1_mem_n_4,u_d1_mem_n_5,u_d1_mem_n_6}),
        .WEA(d1_we_reg_n_0),
        .dout(d1_dout),
        .mem_reg_0_0({u_d1_mem_n_58,u_d1_mem_n_59,u_d1_mem_n_60,u_d1_mem_n_61}),
        .mem_reg_0_1({u_d1_mem_n_62,u_d1_mem_n_63,u_d1_mem_n_64,u_d1_mem_n_65}),
        .mem_reg_0_2({u_d1_mem_n_66,u_d1_mem_n_67,u_d1_mem_n_68,u_d1_mem_n_69}),
        .mem_reg_0_3({u_d1_mem_n_70,u_d1_mem_n_71,u_d1_mem_n_72,u_d1_mem_n_73}),
        .mem_reg_0_4({u_d1_mem_n_74,u_d1_mem_n_75,u_d1_mem_n_76,u_d1_mem_n_77}),
        .mem_reg_0_5({u_d1_mem_n_78,u_d1_mem_n_79,u_d1_mem_n_80,u_d1_mem_n_81}),
        .mem_reg_0_6({u_d1_mem_n_82,u_d1_mem_n_83,u_d1_mem_n_84,u_d1_mem_n_85}),
        .mem_reg_0_7({u_d1_mem_n_86,u_d1_mem_n_87,u_d1_mem_n_88,u_d1_mem_n_89}),
        .mem_reg_0_8({u_d1_mem_n_90,u_d1_mem_n_91,u_d1_mem_n_92,u_d1_mem_n_93}),
        .mem_reg_0_9({\buf_addr_reg_n_0_[9] ,\buf_addr_reg_n_0_[8] ,\buf_addr_reg_n_0_[7] ,\buf_addr_reg_n_0_[6] ,\buf_addr_reg_n_0_[5] ,\buf_addr_reg_n_0_[4] ,\buf_addr_reg_n_0_[3] ,\buf_addr_reg_n_0_[2] ,\buf_addr_reg_n_0_[1] ,\buf_addr_reg_n_0_[0] }),
        .mem_reg_1_0({u_d1_mem_n_94,u_d1_mem_n_95,u_d1_mem_n_96,u_d1_mem_n_97}),
        .mem_reg_1_1({u_d1_mem_n_98,u_d1_mem_n_99,u_d1_mem_n_100,u_d1_mem_n_101}),
        .mem_reg_1_2({u_d1_mem_n_102,u_d1_mem_n_103,u_d1_mem_n_104,u_d1_mem_n_105}),
        .mem_reg_1_3({\d1_din_reg_n_0_[51] ,\d1_din_reg_n_0_[50] ,\d1_din_reg_n_0_[49] ,\d1_din_reg_n_0_[48] ,\d1_din_reg_n_0_[47] ,\d1_din_reg_n_0_[46] ,\d1_din_reg_n_0_[45] ,\d1_din_reg_n_0_[44] ,\d1_din_reg_n_0_[43] ,\d1_din_reg_n_0_[42] ,\d1_din_reg_n_0_[41] ,\d1_din_reg_n_0_[40] ,\d1_din_reg_n_0_[39] ,\d1_din_reg_n_0_[38] ,\d1_din_reg_n_0_[37] ,\d1_din_reg_n_0_[36] ,\d1_din_reg_n_0_[35] ,\d1_din_reg_n_0_[34] ,\d1_din_reg_n_0_[33] ,\d1_din_reg_n_0_[32] ,\d1_din_reg_n_0_[31] ,\d1_din_reg_n_0_[30] ,\d1_din_reg_n_0_[29] ,\d1_din_reg_n_0_[28] ,\d1_din_reg_n_0_[27] ,\d1_din_reg_n_0_[26] ,\d1_din_reg_n_0_[25] ,\d1_din_reg_n_0_[24] ,\d1_din_reg_n_0_[23] ,\d1_din_reg_n_0_[22] ,\d1_din_reg_n_0_[21] ,\d1_din_reg_n_0_[20] ,\d1_din_reg_n_0_[19] ,\d1_din_reg_n_0_[18] ,\d1_din_reg_n_0_[17] ,\d1_din_reg_n_0_[16] ,\d1_din_reg_n_0_[15] ,\d1_din_reg_n_0_[14] ,\d1_din_reg_n_0_[13] ,\d1_din_reg_n_0_[12] ,\d1_din_reg_n_0_[11] ,\d1_din_reg_n_0_[10] ,\d1_din_reg_n_0_[9] ,\d1_din_reg_n_0_[8] ,\d1_din_reg_n_0_[7] ,\d1_din_reg_n_0_[6] ,\d1_din_reg_n_0_[5] ,\d1_din_reg_n_0_[4] ,\d1_din_reg_n_0_[3] ,\d1_din_reg_n_0_[2] ,\d1_din_reg_n_0_[1] ,\d1_din_reg_n_0_[0] }),
        .s_axi_aclk(s_axi_aclk),
        .state(state[0]));
  design_1_ckks_dec_axi_ip_0_0_ckks_poly_mem64_1 u_d2_mem
       (.\C2_rel_out_reg[36] (\C2_rel_out_reg[36]_1 ),
        .\C2_rel_out_reg[36]_0 (\C2_rel_out_reg[36]_0 ),
        .\C2_rel_out_reg[36]_1 (D[36:34]),
        .D(C2_rel_out1_out[36:34]),
        .O(c2_rescaled0[51:49]),
        .Q({\buf_addr_reg_n_0_[9] ,\buf_addr_reg_n_0_[8] ,\buf_addr_reg_n_0_[7] ,\buf_addr_reg_n_0_[6] ,\buf_addr_reg_n_0_[5] ,\buf_addr_reg_n_0_[4] ,\buf_addr_reg_n_0_[3] ,\buf_addr_reg_n_0_[2] ,\buf_addr_reg_n_0_[1] ,\buf_addr_reg_n_0_[0] }),
        .S({d2_dout[16:15],u_d2_mem_n_5,d2_dout[13]}),
        .WEA(d1_we_reg_n_0),
        .dout({d2_dout[51:17],d2_dout[14]}),
        .mem_reg_1_0(d2_din),
        .s_axi_aclk(s_axi_aclk),
        .state(state[0]));
  design_1_ckks_dec_axi_ip_0_0_ckks_poly_mem64_2 u_d3_mem
       (.D({u_d3_mem_n_105,u_d3_mem_n_106,u_d3_mem_n_107,u_d3_mem_n_108}),
        .O({\acc1_inferred__2/i__carry__11_n_4 ,\acc1_inferred__2/i__carry__11_n_5 ,\acc1_inferred__2/i__carry__11_n_6 ,\acc1_inferred__2/i__carry__11_n_7 }),
        .Q({\acc_reg_n_0_[51] ,\acc_reg_n_0_[50] ,\acc_reg_n_0_[49] ,\acc_reg_n_0_[48] ,\acc_reg_n_0_[47] ,\acc_reg_n_0_[46] ,\acc_reg_n_0_[45] ,\acc_reg_n_0_[44] ,\acc_reg_n_0_[43] ,\acc_reg_n_0_[42] ,\acc_reg_n_0_[41] ,\acc_reg_n_0_[40] ,\acc_reg_n_0_[39] ,\acc_reg_n_0_[38] ,\acc_reg_n_0_[37] ,\acc_reg_n_0_[36] ,\acc_reg_n_0_[35] ,\acc_reg_n_0_[34] ,\acc_reg_n_0_[33] ,\acc_reg_n_0_[32] ,\acc_reg_n_0_[31] ,\acc_reg_n_0_[30] ,\acc_reg_n_0_[29] ,\acc_reg_n_0_[28] ,\acc_reg_n_0_[27] ,\acc_reg_n_0_[26] ,\acc_reg_n_0_[25] ,\acc_reg_n_0_[24] ,\acc_reg_n_0_[23] ,\acc_reg_n_0_[22] ,\acc_reg_n_0_[21] ,\acc_reg_n_0_[20] ,\acc_reg_n_0_[19] ,\acc_reg_n_0_[18] ,\acc_reg_n_0_[17] ,\acc_reg_n_0_[16] ,\acc_reg_n_0_[15] ,\acc_reg_n_0_[14] ,\acc_reg_n_0_[13] ,\acc_reg_n_0_[12] ,\acc_reg_n_0_[11] ,\acc_reg_n_0_[10] ,\acc_reg_n_0_[9] ,\acc_reg_n_0_[8] ,\acc_reg_n_0_[7] ,\acc_reg_n_0_[6] ,\acc_reg_n_0_[5] ,\acc_reg_n_0_[4] ,\acc_reg_n_0_[3] ,\acc_reg_n_0_[2] ,\acc_reg_n_0_[1] ,\acc_reg_n_0_[0] }),
        .S({u_d3_mem_n_0,u_d3_mem_n_1,u_d3_mem_n_2,u_d3_mem_n_3}),
        .\acc_reg[11] ({u_d3_mem_n_17,u_d3_mem_n_18,u_d3_mem_n_19,u_d3_mem_n_20}),
        .\acc_reg[11]_0 ({u_d3_mem_n_65,u_d3_mem_n_66,u_d3_mem_n_67,u_d3_mem_n_68}),
        .\acc_reg[15] ({u_d3_mem_n_21,u_d3_mem_n_22,u_d3_mem_n_23,u_d3_mem_n_24}),
        .\acc_reg[15]_0 ({u_d3_mem_n_69,u_d3_mem_n_70,u_d3_mem_n_71,u_d3_mem_n_72}),
        .\acc_reg[19] ({u_d3_mem_n_25,u_d3_mem_n_26,u_d3_mem_n_27,u_d3_mem_n_28}),
        .\acc_reg[19]_0 ({u_d3_mem_n_73,u_d3_mem_n_74,u_d3_mem_n_75,u_d3_mem_n_76}),
        .\acc_reg[23] ({u_d3_mem_n_29,u_d3_mem_n_30,u_d3_mem_n_31,u_d3_mem_n_32}),
        .\acc_reg[23]_0 ({u_d3_mem_n_77,u_d3_mem_n_78,u_d3_mem_n_79,u_d3_mem_n_80}),
        .\acc_reg[27] ({u_d3_mem_n_33,u_d3_mem_n_34,u_d3_mem_n_35,u_d3_mem_n_36}),
        .\acc_reg[27]_0 ({u_d3_mem_n_81,u_d3_mem_n_82,u_d3_mem_n_83,u_d3_mem_n_84}),
        .\acc_reg[31] ({u_d3_mem_n_37,u_d3_mem_n_38,u_d3_mem_n_39,u_d3_mem_n_40}),
        .\acc_reg[31]_0 ({u_d3_mem_n_85,u_d3_mem_n_86,u_d3_mem_n_87,u_d3_mem_n_88}),
        .\acc_reg[35] ({u_d3_mem_n_41,u_d3_mem_n_42,u_d3_mem_n_43,u_d3_mem_n_44}),
        .\acc_reg[35]_0 ({u_d3_mem_n_89,u_d3_mem_n_90,u_d3_mem_n_91,u_d3_mem_n_92}),
        .\acc_reg[39] ({u_d3_mem_n_45,u_d3_mem_n_46,u_d3_mem_n_47,u_d3_mem_n_48}),
        .\acc_reg[39]_0 ({u_d3_mem_n_93,u_d3_mem_n_94,u_d3_mem_n_95,u_d3_mem_n_96}),
        .\acc_reg[3] ({u_d3_mem_n_9,u_d3_mem_n_10,u_d3_mem_n_11,u_d3_mem_n_12}),
        .\acc_reg[3]_0 ({u_d3_mem_n_57,u_d3_mem_n_58,u_d3_mem_n_59,u_d3_mem_n_60}),
        .\acc_reg[43] ({u_d3_mem_n_49,u_d3_mem_n_50,u_d3_mem_n_51,u_d3_mem_n_52}),
        .\acc_reg[43]_0 ({u_d3_mem_n_97,u_d3_mem_n_98,u_d3_mem_n_99,u_d3_mem_n_100}),
        .\acc_reg[47] ({u_d3_mem_n_53,u_d3_mem_n_54,u_d3_mem_n_55,u_d3_mem_n_56}),
        .\acc_reg[47]_0 ({u_d3_mem_n_101,u_d3_mem_n_102,u_d3_mem_n_103,u_d3_mem_n_104}),
        .\acc_reg[51] ({u_d3_mem_n_5,u_d3_mem_n_6,u_d3_mem_n_7,u_d3_mem_n_8}),
        .\acc_reg[7] ({u_d3_mem_n_13,u_d3_mem_n_14,u_d3_mem_n_15,u_d3_mem_n_16}),
        .\acc_reg[7]_0 ({u_d3_mem_n_61,u_d3_mem_n_62,u_d3_mem_n_63,u_d3_mem_n_64}),
        .\d3s_din_reg[48] (\acc[51]_i_3_n_0 ),
        .\d3s_din_reg[51] ({\acc1_inferred__3/i__carry__11_n_4 ,\acc1_inferred__3/i__carry__11_n_5 ,\acc1_inferred__3/i__carry__11_n_6 ,\acc1_inferred__3/i__carry__11_n_7 }),
        .dout(d3_dout),
        .mem_reg_0_0({\buf_addr_reg_n_0_[9] ,\buf_addr_reg_n_0_[8] ,\buf_addr_reg_n_0_[7] ,\buf_addr_reg_n_0_[6] ,\buf_addr_reg_n_0_[5] ,\buf_addr_reg_n_0_[4] ,\buf_addr_reg_n_0_[3] ,\buf_addr_reg_n_0_[2] ,\buf_addr_reg_n_0_[1] ,\buf_addr_reg_n_0_[0] }),
        .mem_reg_1_0(d3_din),
        .s_axi_aclk(s_axi_aclk),
        .state(state[2]),
        .we(d1_we_reg_n_0));
  design_1_ckks_dec_axi_ip_0_0_ckks_poly_mem64_3 u_d3s_mem
       (.D(acc1_in[51:48]),
        .O({\acc1_inferred__0/i__carry__11_n_4 ,\acc1_inferred__0/i__carry__11_n_5 ,\acc1_inferred__0/i__carry__11_n_6 ,\acc1_inferred__0/i__carry__11_n_7 }),
        .Q({\acc_reg_n_0_[51] ,\acc_reg_n_0_[50] ,\acc_reg_n_0_[49] ,\acc_reg_n_0_[48] ,\acc_reg_n_0_[47] ,\acc_reg_n_0_[46] ,\acc_reg_n_0_[45] ,\acc_reg_n_0_[44] ,\acc_reg_n_0_[43] ,\acc_reg_n_0_[42] ,\acc_reg_n_0_[41] ,\acc_reg_n_0_[40] ,\acc_reg_n_0_[39] ,\acc_reg_n_0_[38] ,\acc_reg_n_0_[37] ,\acc_reg_n_0_[36] ,\acc_reg_n_0_[35] ,\acc_reg_n_0_[34] ,\acc_reg_n_0_[33] ,\acc_reg_n_0_[32] ,\acc_reg_n_0_[31] ,\acc_reg_n_0_[30] ,\acc_reg_n_0_[29] ,\acc_reg_n_0_[28] ,\acc_reg_n_0_[27] ,\acc_reg_n_0_[26] ,\acc_reg_n_0_[25] ,\acc_reg_n_0_[24] ,\acc_reg_n_0_[23] ,\acc_reg_n_0_[22] ,\acc_reg_n_0_[21] ,\acc_reg_n_0_[20] ,\acc_reg_n_0_[19] ,\acc_reg_n_0_[18] ,\acc_reg_n_0_[17] ,\acc_reg_n_0_[16] ,\acc_reg_n_0_[15] ,\acc_reg_n_0_[14] ,\acc_reg_n_0_[13] ,\acc_reg_n_0_[12] ,\acc_reg_n_0_[11] ,\acc_reg_n_0_[10] ,\acc_reg_n_0_[9] ,\acc_reg_n_0_[8] ,\acc_reg_n_0_[7] ,\acc_reg_n_0_[6] ,\acc_reg_n_0_[5] ,\acc_reg_n_0_[4] ,\acc_reg_n_0_[3] ,\acc_reg_n_0_[2] ,\acc_reg_n_0_[1] ,\acc_reg_n_0_[0] }),
        .S({u_d3s_mem_n_0,u_d3s_mem_n_1,u_d3s_mem_n_2,u_d3s_mem_n_3}),
        .\acc_reg[0] (u_d3s_mem_n_108),
        .\acc_reg[11] ({u_d3s_mem_n_20,u_d3s_mem_n_21,u_d3s_mem_n_22,u_d3s_mem_n_23}),
        .\acc_reg[11]_0 ({u_d3s_mem_n_68,u_d3s_mem_n_69,u_d3s_mem_n_70,u_d3s_mem_n_71}),
        .\acc_reg[15] ({u_d3s_mem_n_24,u_d3s_mem_n_25,u_d3s_mem_n_26,u_d3s_mem_n_27}),
        .\acc_reg[15]_0 ({u_d3s_mem_n_72,u_d3s_mem_n_73,u_d3s_mem_n_74,u_d3s_mem_n_75}),
        .\acc_reg[19] ({u_d3s_mem_n_28,u_d3s_mem_n_29,u_d3s_mem_n_30,u_d3s_mem_n_31}),
        .\acc_reg[19]_0 ({u_d3s_mem_n_76,u_d3s_mem_n_77,u_d3s_mem_n_78,u_d3s_mem_n_79}),
        .\acc_reg[23] ({u_d3s_mem_n_32,u_d3s_mem_n_33,u_d3s_mem_n_34,u_d3s_mem_n_35}),
        .\acc_reg[23]_0 ({u_d3s_mem_n_80,u_d3s_mem_n_81,u_d3s_mem_n_82,u_d3s_mem_n_83}),
        .\acc_reg[27] ({u_d3s_mem_n_36,u_d3s_mem_n_37,u_d3s_mem_n_38,u_d3s_mem_n_39}),
        .\acc_reg[27]_0 ({u_d3s_mem_n_84,u_d3s_mem_n_85,u_d3s_mem_n_86,u_d3s_mem_n_87}),
        .\acc_reg[31] ({u_d3s_mem_n_40,u_d3s_mem_n_41,u_d3s_mem_n_42,u_d3s_mem_n_43}),
        .\acc_reg[31]_0 ({u_d3s_mem_n_88,u_d3s_mem_n_89,u_d3s_mem_n_90,u_d3s_mem_n_91}),
        .\acc_reg[35] ({u_d3s_mem_n_44,u_d3s_mem_n_45,u_d3s_mem_n_46,u_d3s_mem_n_47}),
        .\acc_reg[35]_0 ({u_d3s_mem_n_92,u_d3s_mem_n_93,u_d3s_mem_n_94,u_d3s_mem_n_95}),
        .\acc_reg[39] ({u_d3s_mem_n_48,u_d3s_mem_n_49,u_d3s_mem_n_50,u_d3s_mem_n_51}),
        .\acc_reg[39]_0 ({u_d3s_mem_n_96,u_d3s_mem_n_97,u_d3s_mem_n_98,u_d3s_mem_n_99}),
        .\acc_reg[3] ({u_d3s_mem_n_12,u_d3s_mem_n_13,u_d3s_mem_n_14,u_d3s_mem_n_15}),
        .\acc_reg[3]_0 ({u_d3s_mem_n_60,u_d3s_mem_n_61,u_d3s_mem_n_62,u_d3s_mem_n_63}),
        .\acc_reg[43] ({u_d3s_mem_n_52,u_d3s_mem_n_53,u_d3s_mem_n_54,u_d3s_mem_n_55}),
        .\acc_reg[43]_0 ({u_d3s_mem_n_100,u_d3s_mem_n_101,u_d3s_mem_n_102,u_d3s_mem_n_103}),
        .\acc_reg[47] ({u_d3s_mem_n_56,u_d3s_mem_n_57,u_d3s_mem_n_58,u_d3s_mem_n_59}),
        .\acc_reg[47]_0 ({u_d3s_mem_n_104,u_d3s_mem_n_105,u_d3s_mem_n_106,u_d3s_mem_n_107}),
        .\acc_reg[48] (\acc[51]_i_3_n_0 ),
        .\acc_reg[51] ({u_d3s_mem_n_4,u_d3s_mem_n_5,u_d3s_mem_n_6,u_d3s_mem_n_7}),
        .\acc_reg[51]_0 ({u_d3_mem_n_105,u_d3_mem_n_106,u_d3_mem_n_107,u_d3_mem_n_108}),
        .\acc_reg[51]_1 ({\acc1_inferred__1/i__carry__11_n_4 ,\acc1_inferred__1/i__carry__11_n_5 ,\acc1_inferred__1/i__carry__11_n_6 ,\acc1_inferred__1/i__carry__11_n_7 }),
        .\acc_reg[7] ({u_d3s_mem_n_16,u_d3s_mem_n_17,u_d3s_mem_n_18,u_d3s_mem_n_19}),
        .\acc_reg[7]_0 ({u_d3s_mem_n_64,u_d3s_mem_n_65,u_d3s_mem_n_66,u_d3s_mem_n_67}),
        .mem_reg_0_0({\d3s_addr_reg_n_0_[9] ,\d3s_addr_reg_n_0_[8] ,\d3s_addr_reg_n_0_[7] ,\d3s_addr_reg_n_0_[6] ,\d3s_addr_reg_n_0_[5] ,\d3s_addr_reg_n_0_[4] ,\d3s_addr_reg_n_0_[3] ,\d3s_addr_reg_n_0_[2] ,\d3s_addr_reg_n_0_[1] ,\d3s_addr_reg_n_0_[0] }),
        .mem_reg_1_0({\d3s_din_reg_n_0_[51] ,\d3s_din_reg_n_0_[50] ,\d3s_din_reg_n_0_[49] ,\d3s_din_reg_n_0_[48] ,\d3s_din_reg_n_0_[47] ,\d3s_din_reg_n_0_[46] ,\d3s_din_reg_n_0_[45] ,\d3s_din_reg_n_0_[44] ,\d3s_din_reg_n_0_[43] ,\d3s_din_reg_n_0_[42] ,\d3s_din_reg_n_0_[41] ,\d3s_din_reg_n_0_[40] ,\d3s_din_reg_n_0_[39] ,\d3s_din_reg_n_0_[38] ,\d3s_din_reg_n_0_[37] ,\d3s_din_reg_n_0_[36] ,\d3s_din_reg_n_0_[35] ,\d3s_din_reg_n_0_[34] ,\d3s_din_reg_n_0_[33] ,\d3s_din_reg_n_0_[32] ,\d3s_din_reg_n_0_[31] ,\d3s_din_reg_n_0_[30] ,\d3s_din_reg_n_0_[29] ,\d3s_din_reg_n_0_[28] ,\d3s_din_reg_n_0_[27] ,\d3s_din_reg_n_0_[26] ,\d3s_din_reg_n_0_[25] ,\d3s_din_reg_n_0_[24] ,\d3s_din_reg_n_0_[23] ,\d3s_din_reg_n_0_[22] ,\d3s_din_reg_n_0_[21] ,\d3s_din_reg_n_0_[20] ,\d3s_din_reg_n_0_[19] ,\d3s_din_reg_n_0_[18] ,\d3s_din_reg_n_0_[17] ,\d3s_din_reg_n_0_[16] ,\d3s_din_reg_n_0_[15] ,\d3s_din_reg_n_0_[14] ,\d3s_din_reg_n_0_[13] ,\d3s_din_reg_n_0_[12] ,\d3s_din_reg_n_0_[11] ,\d3s_din_reg_n_0_[10] ,\d3s_din_reg_n_0_[9] ,\d3s_din_reg_n_0_[8] ,\d3s_din_reg_n_0_[7] ,\d3s_din_reg_n_0_[6] ,\d3s_din_reg_n_0_[5] ,\d3s_din_reg_n_0_[4] ,\d3s_din_reg_n_0_[3] ,\d3s_din_reg_n_0_[2] ,\d3s_din_reg_n_0_[1] ,\d3s_din_reg_n_0_[0] }),
        .s_axi_aclk(s_axi_aclk),
        .state(state[1:0]),
        .we(d3s_we_reg_n_0));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
