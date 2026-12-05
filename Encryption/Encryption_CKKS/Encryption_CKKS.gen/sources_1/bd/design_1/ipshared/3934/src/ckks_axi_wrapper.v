`timescale 1ns / 1ps
`include "ckks_params.vh"
//////////////////////////////////////////////////////////////////////////////////
// Module Name: ckks_axi_wrapper
// Description: AXI4-Lite Slave IP Wrapper for Zynq-7000 PS (Cortex-A9) <-> PL
//              CKKS Audio Encryption & 4-Stage Bootstrapping Accelerator.
//              Includes 1024-entry dual-port output BRAMs for lossless frame
//              readback of (C1, C2) and bootstrapped (C1_boot, C2_boot, m_boot).
//
//              Register Map (7-bit byte addr [6:2]):
//                0x00 (5'd0):  REG_CONTROL   [0]=start_enc, [1]=bram_mode, [2]=start_bs, [3]=clear_flags
//                0x04 (5'd1):  REG_AUDIO_X   [15:0]=signed PCM X_in (write pulses stream_valid_in)
//                0x08 (5'd2):  REG_STATUS    [0]=enc_all_done, [1]=frame_done, [4:2]=bs_stage,
//                                            [5]=bs_done, [11:6]=frame_idx, [15:12]=bs_stages_seen,
//                                            [26:16]=enc_cnt
//                0x0C (5'd3):  REG_C1_LO     C1_out_mem[rd_idx][31:0]
//                0x10 (5'd4):  REG_C1_HI     C1_out_mem[rd_idx][63:32]
//                0x14 (5'd5):  REG_C2_LO     C2_out_mem[rd_idx][31:0]
//                0x18 (5'd6):  REG_C2_HI     C2_out_mem[rd_idx][63:32]
//                0x1C (5'd7):  REG_SEED      base_seed[31:0]
//                0x20 (5'd8):  REG_RD_IDX    [9:0] read index for output BRAMs
//                0x24 (5'd9):  REG_BS_IN_C1  [21:0] C1_l0_in
//                0x28 (5'd10): REG_BS_IN_C2  [21:0] C2_l0_in
//                0x2C (5'd11): REG_BS_IN_V   [31:0] v_l0_in (write pulses bs_valid_in)
//                0x30 (5'd12): REG_BS_C1_LO  C1_boot_mem[rd_idx][31:0]
//                0x34 (5'd13): REG_BS_C1_HI  C1_boot_mem[rd_idx][63:32]
//                0x38 (5'd14): REG_BS_C2_LO  C2_boot_mem[rd_idx][31:0]
//                0x3C (5'd15): REG_BS_C2_HI  C2_boot_mem[rd_idx][63:32]
//                0x40 (5'd16): REG_BS_M_OUT  m_boot_mem[rd_idx][31:0]
//////////////////////////////////////////////////////////////////////////////////
module ckks_axi_wrapper #(
    parameter AUDIO_MEM = "audio_hindi.mem",
    parameter PK_A_FILE = "pk_a.mem",
    parameter PK_B_FILE = "pk_b.mem"
)(
    input  wire        s_axi_aclk,
    input  wire        s_axi_aresetn,
    input  wire [6:0]  s_axi_awaddr,
    input  wire        s_axi_awvalid,
    output reg         s_axi_awready,
    input  wire [31:0] s_axi_wdata,
    input  wire [3:0]  s_axi_wstrb,
    input  wire        s_axi_wvalid,
    output reg         s_axi_wready,
    output reg  [1:0]  s_axi_bresp,
    output reg         s_axi_bvalid,
    input  wire        s_axi_bready,
    input  wire [6:0]  s_axi_araddr,
    input  wire        s_axi_arvalid,
    output reg         s_axi_arready,
    output reg  [31:0] s_axi_rdata,
    output reg  [1:0]  s_axi_rresp,
    output reg         s_axi_rvalid,
    input  wire        s_axi_rready
);
    reg [31:0] reg_control, reg_audio_x, reg_seed;
    reg [9:0]  reg_rd_idx;
    reg [21:0] reg_bs_c1_in, reg_bs_c2_in;
    reg signed [31:0] reg_bs_v_in;
    reg [9:0]  bs_wr_idx;
    reg        stream_pulse, bs_push_pulse;
    reg        start_enc_pulse, start_bs_pulse;

    wire [63:0] c1_w, c2_w;
    wire [9:0]  coeff_idx_w;
    wire [5:0]  frame_idx_w;
    wire        c_valid_w, frame_done_w, enc_all_done_w;
    wire [2:0]  bs_stage_w;
    wire [63:0] c1_boot_w, c2_boot_w;
    wire signed [31:0] m_boot_w;
    wire [9:0]  bs_coeff_idx_w;
    wire        bs_valid_w, bs_done_w;

    reg        frame_done_latched, bs_done_latched, enc_all_done_latched;
    reg [3:0]  bs_stages_seen;
    reg [15:0] enc_cnt;

    // 1024-entry Output Ciphertext BRAMs (written by PL core, read by AXI)
    wire [63:0] c1_mem_rd, c2_mem_rd;
    wire [63:0] c1_boot_rd, c2_boot_rd, m_boot_rd;

    ckks_poly_mem64 #(.DEPTH(1024), .ADDR_W(10), .MEM_FILE("")) u_c1_out_buf (
        .clk(s_axi_aclk), .we(c_valid_w), .addr(c_valid_w ? coeff_idx_w : reg_rd_idx),
        .din(c1_w), .dout(c1_mem_rd)
    );
    ckks_poly_mem64 #(.DEPTH(1024), .ADDR_W(10), .MEM_FILE("")) u_c2_out_buf (
        .clk(s_axi_aclk), .we(c_valid_w), .addr(c_valid_w ? coeff_idx_w : reg_rd_idx),
        .din(c2_w), .dout(c2_mem_rd)
    );
    ckks_poly_mem64 #(.DEPTH(1024), .ADDR_W(10), .MEM_FILE("")) u_bs_c1_buf (
        .clk(s_axi_aclk), .we(bs_valid_w), .addr(bs_valid_w ? bs_coeff_idx_w : reg_rd_idx),
        .din(c1_boot_w), .dout(c1_boot_rd)
    );
    ckks_poly_mem64 #(.DEPTH(1024), .ADDR_W(10), .MEM_FILE("")) u_bs_c2_buf (
        .clk(s_axi_aclk), .we(bs_valid_w), .addr(bs_valid_w ? bs_coeff_idx_w : reg_rd_idx),
        .din(c2_boot_w), .dout(c2_boot_rd)
    );
    ckks_poly_mem64 #(.DEPTH(1024), .ADDR_W(10), .MEM_FILE("")) u_bs_m_buf (
        .clk(s_axi_aclk), .we(bs_valid_w), .addr(bs_valid_w ? bs_coeff_idx_w : reg_rd_idx),
        .din({32'd0, m_boot_w}), .dout(m_boot_rd)
    );

    // AXI4-Lite Write Logic
    always @(posedge s_axi_aclk) begin
        if (!s_axi_aresetn) begin
            s_axi_awready <= 0; s_axi_wready <= 0; s_axi_bvalid <= 0; s_axi_bresp <= 0;
            reg_control     <= 32'h0000_0002; // default bram_mode=1
            reg_audio_x     <= 32'd0;
            reg_seed        <= 32'h2026_1202;
            reg_rd_idx      <= 10'd0;
            reg_bs_c1_in    <= 22'd0;
            reg_bs_c2_in    <= 22'd0;
            reg_bs_v_in     <= 32'sd0;
            bs_wr_idx       <= 10'd0;
            stream_pulse    <= 1'b0;
            bs_push_pulse   <= 1'b0;
            start_enc_pulse <= 1'b0;
            start_bs_pulse  <= 1'b0;
        end else begin
            stream_pulse    <= 1'b0;
            bs_push_pulse   <= 1'b0;
            start_enc_pulse <= 1'b0;
            start_bs_pulse  <= 1'b0;

            s_axi_awready <= ~s_axi_awready & s_axi_awvalid & s_axi_wvalid;
            s_axi_wready  <= ~s_axi_wready & s_axi_wvalid & s_axi_awvalid;
            s_axi_bvalid  <= s_axi_awready & s_axi_wready & ~s_axi_bvalid;

            if (s_axi_awready & s_axi_wready) begin
                case (s_axi_awaddr[6:2])
                    5'd0: begin
                        reg_control <= s_axi_wdata;
                        if (s_axi_wdata[0]) start_enc_pulse <= 1'b1;
                        if (s_axi_wdata[2]) begin
                            start_bs_pulse <= 1'b1;
                            bs_wr_idx      <= 10'd0;
                        end
                    end
                    5'd1: begin
                        reg_audio_x  <= s_axi_wdata;
                        stream_pulse <= 1'b1;
                    end
                    5'd7:  reg_seed     <= s_axi_wdata;
                    5'd8:  reg_rd_idx   <= s_axi_wdata[9:0];
                    5'd9:  reg_bs_c1_in <= s_axi_wdata[21:0];
                    5'd10: reg_bs_c2_in <= s_axi_wdata[21:0];
                    5'd11: begin
                        reg_bs_v_in   <= s_axi_wdata;
                        bs_push_pulse <= 1'b1;
                        bs_wr_idx     <= bs_wr_idx + 10'd1;
                    end
                    default: ;
                endcase
            end
            if (s_axi_bready & s_axi_bvalid) s_axi_bvalid <= 1'b0;
        end
    end

    // Status Flag & Bootstrapping Stage Tracker
    always @(posedge s_axi_aclk) begin
        if (!s_axi_aresetn) begin
            frame_done_latched   <= 1'b0;
            bs_done_latched      <= 1'b0;
            enc_all_done_latched <= 1'b0;
            bs_stages_seen       <= 4'd0;
            enc_cnt              <= 11'd0;
        end else begin
            if (start_enc_pulse || (s_axi_awready && s_axi_wready && (s_axi_awaddr[6:2] == 5'd0) && s_axi_wdata[3])) begin
                frame_done_latched   <= 1'b0;
                enc_all_done_latched <= 1'b0;
                enc_cnt              <= 16'd0;
            end
            if (start_bs_pulse || (s_axi_awready && s_axi_wready && (s_axi_awaddr[6:2] == 5'd0) && s_axi_wdata[3])) begin
                bs_done_latched <= 1'b0;
                bs_stages_seen  <= 4'd0;
            end

            if (c_valid_w)       enc_cnt <= enc_cnt + 16'd1;
            if (frame_done_w)    frame_done_latched <= 1'b1;
            if (enc_all_done_w)  enc_all_done_latched <= 1'b1;
            if (bs_done_w)       bs_done_latched <= 1'b1;

            case (bs_stage_w)
                `BS_STAGE_MOD_RAISE:     bs_stages_seen[0] <= 1'b1;
                `BS_STAGE_COEFF_TO_SLOT: bs_stages_seen[1] <= 1'b1;
                `BS_STAGE_EVAL_MOD:      bs_stages_seen[2] <= 1'b1;
                `BS_STAGE_SLOT_TO_COEFF: bs_stages_seen[3] <= 1'b1;
                default: ;
            endcase
        end
    end

    // AXI4-Lite Read Logic (1-cycle BRAM read alignment: reg_rd_idx is written before reading data regs)
    always @(posedge s_axi_aclk) begin
        if (!s_axi_aresetn) begin
            s_axi_arready <= 0; s_axi_rvalid <= 0; s_axi_rresp <= 0; s_axi_rdata <= 0;
        end else begin
            s_axi_arready <= ~s_axi_arready & s_axi_arvalid;
            s_axi_rvalid  <= s_axi_arready & ~s_axi_rvalid;
            if (s_axi_arready) begin
                case (s_axi_araddr[6:2])
                    5'd0:  s_axi_rdata <= reg_control;
                    5'd1:  s_axi_rdata <= reg_audio_x;
                    5'd2:  s_axi_rdata <= {enc_cnt, bs_stages_seen, frame_idx_w, bs_done_latched, bs_stage_w, frame_done_latched, enc_all_done_latched};
                    5'd3:  s_axi_rdata <= c1_mem_rd[31:0];
                    5'd4:  s_axi_rdata <= c1_mem_rd[63:32];
                    5'd5:  s_axi_rdata <= c2_mem_rd[31:0];
                    5'd6:  s_axi_rdata <= c2_mem_rd[63:32];
                    5'd7:  s_axi_rdata <= reg_seed;
                    5'd8:  s_axi_rdata <= {22'd0, reg_rd_idx};
                    5'd9:  s_axi_rdata <= {10'd0, reg_bs_c1_in};
                    5'd10: s_axi_rdata <= {10'd0, reg_bs_c2_in};
                    5'd11: s_axi_rdata <= reg_bs_v_in;
                    5'd12: s_axi_rdata <= c1_boot_rd[31:0];
                    5'd13: s_axi_rdata <= c1_boot_rd[63:32];
                    5'd14: s_axi_rdata <= c2_boot_rd[31:0];
                    5'd15: s_axi_rdata <= c2_boot_rd[63:32];
                    5'd16: s_axi_rdata <= m_boot_rd[31:0];
                    default: s_axi_rdata <= 32'd0;
                endcase
            end
            if (s_axi_rready & s_axi_rvalid) s_axi_rvalid <= 1'b0;
        end
    end

    wire [9:0] bs_idx_curr = bs_wr_idx - 10'd1;

    ckks_enc_top #(
        .AUDIO_MEM (AUDIO_MEM),
        .PK_A_FILE (PK_A_FILE),
        .PK_B_FILE (PK_B_FILE)
    ) u_ckks_enc_core (
        .clk              (s_axi_aclk),
        .rst_n            (s_axi_aresetn),
        .start_enc        (reg_control[0]),
        .bram_mode        (reg_control[1]),
        .stream_valid_in  (stream_pulse),
        .X_in             (reg_audio_x[15:0]),
        .base_seed        (reg_seed),
        .C1_out           (c1_w),
        .C2_out           (c2_w),
        .coeff_idx_out    (coeff_idx_w),
        .frame_idx_out    (frame_idx_w),
        .c_valid_out      (c_valid_w),
        .frame_done_out   (frame_done_w),
        .enc_all_done     (enc_all_done_w),
        .M_signed_dbg     (),
        .E1_dbg           (),
        .E2_dbg           (),
        .start_bs         (start_bs_pulse),
        .bs_valid_in      (bs_push_pulse),
        .C1_l0_in         (reg_bs_c1_in),
        .C2_l0_in         (reg_bs_c2_in),
        .v_l0_in          (reg_bs_v_in),
        .bs_coeff_idx_in  (bs_idx_curr),
        .bs_stage         (bs_stage_w),
        .C1_boot_out      (c1_boot_w),
        .C2_boot_out      (c2_boot_w),
        .m_boot_out       (m_boot_w),
        .bs_coeff_idx_out (bs_coeff_idx_w),
        .bs_valid_out     (bs_valid_w),
        .bs_done_out      (bs_done_w)
    );
endmodule
