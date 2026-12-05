`timescale 1ns / 1ps
`include "ckks_params.vh"
//////////////////////////////////////////////////////////////////////////////////
// Module Name: ckks_bootstrap_top
// Description: Explicit 4-Stage CKKS Bootstrapping Pipeline (Literature Survey §8)
//                Stage 1: ModRaise    (`BS_STAGE_MOD_RAISE)
//                Stage 2: CoeffToSlot (`BS_STAGE_COEFF_TO_SLOT)
//                Stage 3: EvalMod     (`BS_STAGE_EVAL_MOD)
//                Stage 4: SlotToCoeff (`BS_STAGE_SLOT_TO_COEFF)
//              Refreshes a level-0 ciphertext (C1_l0, C2_l0) mod q=Q_0 back to
//              level L=2 modulus Q_L = 2^52 while stripping wrap-around q*k.
//////////////////////////////////////////////////////////////////////////////////
module ckks_bootstrap_top #(
    parameter N_RING    = `CKKS_N,
    parameter Q0_BITS   = `CKKS_Q0_BITS,
    parameter QL_MASK   = `CKKS_QL_MASK,
    parameter PK_A_FILE = "pk_a.mem",
    parameter PK_B_FILE = "pk_b.mem"
)(
    input  wire                   clk,
    input  wire                   rst_n,
    input  wire                   start_bs,
    input  wire                   valid_in,
    input  wire [Q0_BITS-1:0]     C1_l0_in,
    input  wire [Q0_BITS-1:0]     C2_l0_in,
    input  wire signed [31:0]     v_l0_in,
    input  wire [9:0]             coeff_idx_in,
    output reg  [2:0]             bs_stage,
    output wire [63:0]            C1_raised_dbg,
    output wire [63:0]            C2_raised_dbg,
    output wire [31:0]            c_lo_dbg,
    output wire [31:0]            c_hi_dbg,
    output wire signed [31:0]     m_eval_dbg,
    output wire [63:0]            C1_boot_out,
    output wire [63:0]            C2_boot_out,
    output wire signed [31:0]     m_boot_out,
    output wire [9:0]             coeff_idx_out,
    output wire                   valid_out,
    output reg                    bs_done
);
    // -------------------------------------------------------------------------
    // Stage 1: ModRaise (q -> Q_L)
    // -------------------------------------------------------------------------
    wire [63:0]        c1_raised_w, c2_raised_w;
    wire signed [31:0] v_raised_w;
    wire               mr_valid_w;

    bs_mod_raise u_stage1_mod_raise (
        .clk           (clk),
        .rst_n         (rst_n),
        .valid_in      (valid_in),
        .C1_l0_in      (C1_l0_in),
        .C2_l0_in      (C2_l0_in),
        .v_l0_in       (v_l0_in),
        .C1_raised_out (c1_raised_w),
        .C2_raised_out (c2_raised_w),
        .v_raised_out  (v_raised_w),
        .valid_out     (mr_valid_w)
    );
    assign C1_raised_dbg = c1_raised_w;
    assign C2_raised_dbg = c2_raised_w;

    reg [9:0] idx_d1;
    always @(posedge clk) begin
        if (!rst_n) idx_d1 <= 10'd0;
        else        idx_d1 <= coeff_idx_in;
    end

    // -------------------------------------------------------------------------
    // Stage 2: CoeffToSlot (Coefficients -> Slots c_lo, c_hi)
    // -------------------------------------------------------------------------
    wire [31:0]        c_lo_w, c_hi_w;
    wire signed [31:0] v_slot_w;
    wire [9:0]         c2s_idx_w;
    wire               is_upper_w;
    wire               c2s_valid_w;

    bs_coeff_to_slot u_stage2_coeff_to_slot (
        .clk           (clk),
        .rst_n         (rst_n),
        .valid_in      (mr_valid_w),
        .C1_raised_in  (c1_raised_w),
        .C2_raised_in  (c2_raised_w),
        .v_raised_in   (v_raised_w),
        .coeff_idx_in  (idx_d1),
        .c_lo_slot_out (c_lo_w),
        .c_hi_slot_out (c_hi_w),
        .v_slot_out    (v_slot_w),
        .slot_idx_out  (c2s_idx_w),
        .is_upper_half (is_upper_w),
        .valid_out     (c2s_valid_w)
    );
    assign c_lo_dbg = c_lo_w;
    assign c_hi_dbg = c_hi_w;

    // -------------------------------------------------------------------------
    // Stage 3: EvalMod (Chebyshev sin(2pi*v/q) * q/2pi -> strip q*k)
    // -------------------------------------------------------------------------
    (* ram_style = "block" *) reg signed [31:0] v_fifo [0:N_RING-1];
    reg [9:0]  wr_ptr, rd_ptr;
    reg [10:0] fifo_cnt;
    reg        rd_pending;

    wire               em_ready_w;
    reg                em_valid_in;
    reg  signed [31:0] em_v_in;
    reg  [9:0]         em_idx_in;
    wire signed [31:0] m_eval_w;
    wire [9:0]         em_idx_out_w;
    wire               em_valid_out_w;

    bs_eval_mod u_stage3_eval_mod (
        .clk          (clk),
        .rst_n        (rst_n),
        .valid_in     (em_valid_in),
        .v_slot_in    (em_v_in),
        .slot_idx_in  (em_idx_in),
        .ready_in     (em_ready_w),
        .m_eval_out   (m_eval_w),
        .slot_idx_out (em_idx_out_w),
        .valid_out    (em_valid_out_w)
    );
    assign m_eval_dbg = m_eval_w;

    wire do_pop = (fifo_cnt > 0) && em_ready_w && !em_valid_in && !rd_pending;

    always @(posedge clk) begin
        if (!rst_n) begin
            wr_ptr      <= 10'd0;
            rd_ptr      <= 10'd0;
            fifo_cnt    <= 11'd0;
            rd_pending  <= 1'b0;
            em_valid_in <= 1'b0;
            em_v_in     <= 32'sd0;
            em_idx_in   <= 10'd0;
        end else begin
            em_valid_in <= 1'b0;
            rd_pending  <= 1'b0;

            if (c2s_valid_w) begin
                v_fifo[wr_ptr] <= v_slot_w;
                wr_ptr         <= wr_ptr + 10'd1;
            end

            if (do_pop) begin
                em_v_in     <= v_fifo[rd_ptr];
                em_idx_in   <= rd_ptr;
                rd_ptr      <= rd_ptr + 10'd1;
                rd_pending  <= 1'b1;
            end

            if (rd_pending) begin
                em_valid_in <= 1'b1;
            end

            case ({c2s_valid_w, do_pop})
                2'b10:   fifo_cnt <= fifo_cnt + 11'd1;
                2'b01:   fifo_cnt <= fifo_cnt - 11'd1;
                default: fifo_cnt <= fifo_cnt;
            endcase
        end
    end

    // -------------------------------------------------------------------------
    // Stage 4: SlotToCoeff (Slots -> Coefficients, refreshed C1', C2' mod Q_L)
    // -------------------------------------------------------------------------
    bs_slot_to_coeff #(
        .N_RING    (N_RING),
        .PK_A_FILE (PK_A_FILE),
        .PK_B_FILE (PK_B_FILE)
    ) u_stage4_slot_to_coeff (
        .clk           (clk),
        .rst_n         (rst_n),
        .valid_in      (em_valid_out_w),
        .m_eval_in     (m_eval_w),
        .slot_idx_in   (em_idx_out_w),
        .C1_boot_out   (C1_boot_out),
        .C2_boot_out   (C2_boot_out),
        .m_boot_out    (m_boot_out),
        .s2c_ntt_u_dbg (),
        .coeff_idx_out (coeff_idx_out),
        .valid_out     (valid_out)
    );

    // -------------------------------------------------------------------------
    // Explicit 4-Stage Status Tracker (`bs_stage`)
    // -------------------------------------------------------------------------
    reg [10:0] out_cnt;
    always @(posedge clk) begin
        if (!rst_n) begin
            bs_stage <= `BS_STAGE_IDLE;
            bs_done  <= 1'b0;
            out_cnt  <= 11'd0;
        end else begin
            bs_done <= 1'b0;

            if (start_bs) begin
                bs_stage <= `BS_STAGE_MOD_RAISE;
                out_cnt  <= 11'd0;
            end else if (mr_valid_w) begin
                bs_stage <= `BS_STAGE_MOD_RAISE;
            end else if (c2s_valid_w) begin
                bs_stage <= `BS_STAGE_COEFF_TO_SLOT;
            end else if (em_valid_in || !em_ready_w) begin
                bs_stage <= `BS_STAGE_EVAL_MOD;
            end else if (em_valid_out_w) begin
                bs_stage <= `BS_STAGE_SLOT_TO_COEFF;
            end

            if (valid_out) begin
                bs_stage <= `BS_STAGE_SLOT_TO_COEFF;
                if (out_cnt == N_RING - 1) begin
                    bs_stage <= `BS_STAGE_DONE;
                    bs_done  <= 1'b1;
                    out_cnt  <= 11'd0;
                end else begin
                    out_cnt <= out_cnt + 11'd1;
                end
            end
        end
    end
endmodule
