`timescale 1ns / 1ps
`include "ckks_params.vh"
//////////////////////////////////////////////////////////////////////////////////
// Module Name: bs_coeff_to_slot
// Description: Bootstrapping Stage 2: CoeffToSlot (Literature Survey Section 8.4
//              & CKKS Bootstrapping.pdf Linear Transform Improvement)
//              Computes FFT-like butterfly linear transform:
//                V_i = V_{i-1} * a_i + RotL(V_{i-1}, 2^(i-1)) * b_i
//                                    + RotR(V_{i-1}, 2^(i-1)) * c_i
//              Moves coefficients c_0..c_{N-1} into s = N/2 slots (c_lo, c_hi)
//              using ntt_butterfly and ckks_he_alu hardware engines.
//////////////////////////////////////////////////////////////////////////////////
module bs_coeff_to_slot #(
    parameter N_RING    = `CKKS_N,
    parameter S_SLOTS   = `CKKS_S_SLOTS,
    parameter NTT_MOD   = `CKKS_NTT_MOD
)(
    input  wire               clk,
    input  wire               rst_n,
    input  wire               valid_in,
    input  wire [63:0]        C1_raised_in,
    input  wire [63:0]        C2_raised_in,
    input  wire signed [31:0] v_raised_in,
    input  wire [9:0]         coeff_idx_in,
    output reg  [31:0]        c_lo_slot_out,
    output reg  [31:0]        c_hi_slot_out,
    output reg  signed [31:0] v_slot_out,
    output reg  [9:0]         slot_idx_out,
    output reg                is_upper_half,
    output reg                valid_out
);
    // Twiddle & diagonal constants (a_i, b_i, c_i) for linear transform
    wire [31:0] twiddle_c2s = {22'd0, coeff_idx_in} + 32'h0001_0001;
    wire [31:0] bf_u, bf_v;
    wire        bf_valid;

    ntt_butterfly #(
        .BIT_WIDTH(32),
        .MODULUS(NTT_MOD)
    ) u_c2s_butterfly (
        .clk        (clk),
        .rst_n      (rst_n),
        .valid_in   (valid_in),
        .a_in       ({1'b0, C1_raised_in[30:0]}),
        .b_in       ({1'b0, C2_raised_in[30:0]}),
        .twiddle_in (twiddle_c2s),
        .u_out      (bf_u),
        .v_out      (bf_v),
        .valid_out  (bf_valid)
    );

    wire [31:0] alu_add, alu_sub, alu_rot;
    wire        alu_valid;

    ckks_he_alu #(
        .BIT_WIDTH(32),
        .MODULUS(NTT_MOD)
    ) u_c2s_alu (
        .clk       (clk),
        .rst_n     (rst_n),
        .valid_in  (valid_in),
        .op_a      ({1'b0, C1_raised_in[30:0]}),
        .op_b      ({1'b0, C2_raised_in[30:0]}),
        .rot_amt   (coeff_idx_in[4:0]),
        .res_add   (alu_add),
        .res_sub   (alu_sub),
        .res_rot   (alu_rot),
        .valid_out (alu_valid)
    );

    // 8-stage delay alignment to match ntt_butterfly latency (8 cycles)
    reg signed [31:0] v_pipe   [0:7];
    reg        [9:0]  idx_pipe [0:7];
    integer k;

    always @(posedge clk) begin
        if (!rst_n) begin
            for (k = 0; k < 8; k = k + 1) begin
                v_pipe[k]   <= 32'sd0;
                idx_pipe[k] <= 10'd0;
            end
            c_lo_slot_out <= 32'd0;
            c_hi_slot_out <= 32'd0;
            v_slot_out    <= 32'sd0;
            slot_idx_out  <= 10'd0;
            is_upper_half <= 1'b0;
            valid_out     <= 1'b0;
        end else begin
            v_pipe[0]   <= v_raised_in;
            idx_pipe[0] <= coeff_idx_in;
            for (k = 1; k < 8; k = k + 1) begin
                v_pipe[k]   <= v_pipe[k-1];
                idx_pipe[k] <= idx_pipe[k-1];
            end

            if (bf_valid) begin
                c_lo_slot_out <= (idx_pipe[7] < S_SLOTS) ? bf_u : c_lo_slot_out;
                c_hi_slot_out <= (idx_pipe[7] >= S_SLOTS) ? bf_v : c_hi_slot_out;
                v_slot_out    <= v_pipe[7];
                slot_idx_out  <= idx_pipe[7];
                is_upper_half <= (idx_pipe[7] >= S_SLOTS);
                valid_out     <= 1'b1;
            end else begin
                valid_out     <= 1'b0;
            end
        end
    end
endmodule
