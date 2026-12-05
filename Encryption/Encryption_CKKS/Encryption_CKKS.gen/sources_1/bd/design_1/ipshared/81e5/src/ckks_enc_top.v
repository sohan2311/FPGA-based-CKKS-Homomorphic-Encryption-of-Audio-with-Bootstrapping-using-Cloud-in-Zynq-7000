`timescale 1ns / 1ps
`include "ckks_params.vh"
//////////////////////////////////////////////////////////////////////////////////
// Module Name: ckks_enc_top
// Description: Top-level CKKS Audio Encryption + 4-Stage Bootstrapping Engine
//              Follows Literature Survey (CKKS_flow_architechture_literature_survey.pdf
//              & CKKS Bootstrapping.pdf) for 5-second audio @ 8192 Hz (40x1024).
//////////////////////////////////////////////////////////////////////////////////
module ckks_enc_top #(
    parameter N_RING        = `CKKS_N,
    parameter NUM_FRAMES    = 40,                  // 40 * 1024 = 40,960 samples (5.0 s @ 8192 Hz)
    parameter AUDIO_DEPTH   = 40960,
    parameter Q0_BITS       = `CKKS_Q0_BITS,
    parameter AUDIO_MEM     = "audio_hindi.mem",
    parameter PK_A_FILE     = "pk_a.mem",
    parameter PK_B_FILE     = "pk_b.mem"
)(
    input  wire                   clk,
    input  wire                   rst_n,
    input  wire                   start_enc,
    input  wire                   bram_mode,       // 1: read ckks_audio_bram, 0: use stream X_in
    input  wire                   stream_valid_in,
    input  wire signed [15:0]     X_in,
    input  wire [31:0]            base_seed,

    // Encryption outputs C = (C1, C2) mod Q_L
    output wire [63:0]            C1_out,
    output wire [63:0]            C2_out,
    output wire [9:0]             coeff_idx_out,
    output wire [5:0]             frame_idx_out,
    output wire                   c_valid_out,
    output wire                   frame_done_out,
    output reg                    enc_all_done,

    // Debug outputs for verification
    output wire signed [31:0]     M_signed_dbg,
    output wire signed [2:0]      E1_dbg,
    output wire signed [2:0]      E2_dbg,

    // 4-Stage Bootstrapping Interface
    input  wire                   start_bs,
    input  wire                   bs_valid_in,
    input  wire [Q0_BITS-1:0]     C1_l0_in,
    input  wire [Q0_BITS-1:0]     C2_l0_in,
    input  wire signed [31:0]     v_l0_in,
    input  wire [9:0]             bs_coeff_idx_in,
    output wire [2:0]             bs_stage,
    output wire [63:0]            C1_boot_out,
    output wire [63:0]            C2_boot_out,
    output wire signed [31:0]     m_boot_out,
    output wire [9:0]             bs_coeff_idx_out,
    output wire                   bs_valid_out,
    output wire                   bs_done_out
);
    // -------------------------------------------------------------------------
    // Audio BRAM (5-second 8192 Hz PCM audio) & Frame Stream Controller
    // -------------------------------------------------------------------------
    localparam TOP_IDLE      = 2'd0;
    localparam TOP_STREAM_M  = 2'd1;
    localparam TOP_WAIT_ENC  = 2'd2;
    localparam TOP_DONE      = 2'd3;

    reg [1:0]  top_state;
    reg [5:0]  frame_cnt;
    reg [9:0]  sample_cnt;
    reg        bram_en;
    reg        bram_valid_d1;
    reg [9:0]  sample_cnt_d1;
    wire [15:0] bram_addr = ({10'd0, frame_cnt} << 10) + {6'd0, sample_cnt};
    wire signed [15:0] bram_X_out;

    ckks_audio_bram #(
        .DEPTH      (AUDIO_DEPTH),
        .ADDR_WIDTH (16),
        .MEM_FILE   (AUDIO_MEM)
    ) u_audio_bram (
        .clk   (clk),
        .en    (bram_en),
        .addr  (bram_addr),
        .X_out (bram_X_out)
    );

    assign frame_idx_out = frame_cnt;

    always @(posedge clk) begin
        if (!rst_n) begin
            top_state     <= TOP_IDLE;
            frame_cnt     <= 6'd0;
            sample_cnt    <= 10'd0;
            bram_en       <= 1'b0;
            bram_valid_d1 <= 1'b0;
            sample_cnt_d1 <= 10'd0;
            enc_all_done  <= 1'b0;
        end else begin
            bram_en       <= 1'b0;
            bram_valid_d1 <= bram_en;
            sample_cnt_d1 <= sample_cnt;

            case (top_state)
                TOP_IDLE: begin
                    enc_all_done <= 1'b0;
                    if (start_enc && bram_mode) begin
                        frame_cnt  <= 6'd0;
                        sample_cnt <= 10'd0;
                        bram_en    <= 1'b1;
                        top_state  <= TOP_STREAM_M;
                    end else if (!bram_mode && frame_done_out) begin
                        frame_cnt <= frame_cnt + 6'd1;
                    end
                end

                TOP_STREAM_M: begin
                    if (sample_cnt == N_RING - 1) begin
                        sample_cnt <= 10'd0;
                        top_state  <= TOP_WAIT_ENC;
                    end else begin
                        sample_cnt <= sample_cnt + 10'd1;
                        bram_en    <= 1'b1;
                    end
                end

                TOP_WAIT_ENC: begin
                    if (frame_done_out) begin
                        if (frame_cnt == NUM_FRAMES - 1) begin
                            enc_all_done <= 1'b1;
                            top_state    <= TOP_DONE;
                        end else begin
                            frame_cnt  <= frame_cnt + 6'd1;
                            sample_cnt <= 10'd0;
                            bram_en    <= 1'b1;
                            top_state  <= TOP_STREAM_M;
                        end
                    end
                end

                TOP_DONE: begin
                    if (!start_enc) begin
                        top_state <= TOP_IDLE;
                    end
                end

                default: top_state <= TOP_IDLE;
            endcase
        end
    end

    // -------------------------------------------------------------------------
    // Encoder: M = round(D * X)  (Eq. 2)
    // -------------------------------------------------------------------------
    wire               enc_in_valid = bram_mode ? bram_valid_d1 : stream_valid_in;
    wire signed [15:0] enc_in_X     = bram_mode ? bram_X_out    : X_in;
    wire [9:0]         enc_in_idx   = bram_mode ? sample_cnt_d1 : 10'd0;

    wire [63:0]        M_mod_QL_w;
    wire [9:0]         m_idx_w;
    wire               m_valid_w;

    ckks_encoder u_encoder (
        .clk           (clk),
        .rst_n         (rst_n),
        .valid_in      (enc_in_valid),
        .X_in          (enc_in_X),
        .coeff_idx_in  (enc_in_idx),
        .M_out         (M_mod_QL_w),
        .M_signed_out  (M_signed_dbg),
        .coeff_idx_out (m_idx_w),
        .valid_out     (m_valid_w)
    );

    // -------------------------------------------------------------------------
    // Encryptor: C1 = U*B + M + E1 (mod Q_L), C2 = U*A + E2 (mod Q_L) (Eq. 6, 7)
    // -------------------------------------------------------------------------
    wire [31:0] frame_seed_w = base_seed ^ {26'd0, frame_cnt};

    ckks_encryptor #(
        .N_RING    (N_RING),
        .PK_A_FILE (PK_A_FILE),
        .PK_B_FILE (PK_B_FILE)
    ) u_encryptor (
        .clk           (clk),
        .rst_n         (rst_n),
        .m_valid_in    (m_valid_w),
        .M_in          (M_mod_QL_w),
        .frame_seed    (frame_seed_w),
        .C1_out        (C1_out),
        .C2_out        (C2_out),
        .coeff_idx_out (coeff_idx_out),
        .c_valid_out   (c_valid_out),
        .frame_done    (frame_done_out),
        .E1_dbg        (E1_dbg),
        .E2_dbg        (E2_dbg)
    );

    // -------------------------------------------------------------------------
    // 4-Stage Bootstrapping Pipeline:
    //   ModRaise -> CoeffToSlot -> EvalMod -> SlotToCoeff
    // -------------------------------------------------------------------------
    ckks_bootstrap_top #(
        .N_RING    (N_RING),
        .Q0_BITS   (Q0_BITS),
        .PK_A_FILE (PK_A_FILE),
        .PK_B_FILE (PK_B_FILE)
    ) u_bootstrap (
        .clk           (clk),
        .rst_n         (rst_n),
        .start_bs      (start_bs),
        .valid_in      (bs_valid_in),
        .C1_l0_in      (C1_l0_in),
        .C2_l0_in      (C2_l0_in),
        .v_l0_in       (v_l0_in),
        .coeff_idx_in  (bs_coeff_idx_in),
        .bs_stage      (bs_stage),
        .C1_raised_dbg (),
        .C2_raised_dbg (),
        .c_lo_dbg      (),
        .c_hi_dbg      (),
        .m_eval_dbg    (),
        .C1_boot_out   (C1_boot_out),
        .C2_boot_out   (C2_boot_out),
        .m_boot_out    (m_boot_out),
        .coeff_idx_out (bs_coeff_idx_out),
        .valid_out     (bs_valid_out),
        .bs_done       (bs_done_out)
    );
endmodule
