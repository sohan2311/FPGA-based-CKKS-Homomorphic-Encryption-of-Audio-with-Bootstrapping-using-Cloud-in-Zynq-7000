`timescale 1ns / 1ps
`include "ckks_dec_params.vh"
//////////////////////////////////////////////////////////////////////////////////
// Module Name: ckks_dec_top
// Description: Complete CKKS Decryption + Relinearization + Decoding Pipeline
//              (RELIN -> DEC -> DECODE) matching Encryption_Decryption_Block.jpeg
//////////////////////////////////////////////////////////////////////////////////
module ckks_dec_top (
    input  wire               clk,
    input  wire               rst_n,
    input  wire [1:0]         op_mode,       // 0: QL bypass, 1: Q1 bypass, 2: RELIN(D1,D2,D3)
    input  wire               in_valid,
    input  wire [63:0]        D1_C1_in,
    input  wire [63:0]        D2_C2_in,
    input  wire [63:0]        D3_in,
    output wire signed [31:0] M_signed_out,
    output wire signed [15:0] X_dec_out,
    output wire [9:0]         coeff_idx_out,
    output wire               valid_out,
    output wire               frame_done_out
);
    wire [63:0] c1_rel_w, c2_rel_w;
    wire [9:0]  rel_idx_w;
    wire        rel_valid_w, rel_done_w;

    ckks_relin_unit u_relin (
        .clk            (clk),
        .rst_n          (rst_n),
        .op_mode        (op_mode),
        .in_valid       (in_valid),
        .D1_C1_in       (D1_C1_in),
        .D2_C2_in       (D2_C2_in),
        .D3_in          (D3_in),
        .C1_rel_out     (c1_rel_w),
        .C2_rel_out     (c2_rel_w),
        .coeff_idx_out  (rel_idx_w),
        .rel_valid_out  (rel_valid_w),
        .rel_frame_done (rel_done_w)
    );

    wire        level_q1_w = (op_mode != 2'd0);
    wire [63:0] m_prime_w;
    wire [9:0]  dec_idx_w;
    wire        dec_valid_w;

    ckks_decryptor u_decryptor (
        .clk           (clk),
        .rst_n         (rst_n),
        .level_q1      (level_q1_w),
        .c_valid_in    (rel_valid_w),
        .C1_in         (c1_rel_w),
        .C2_in         (c2_rel_w),
        .M_prime_out   (m_prime_w),
        .coeff_idx_out (dec_idx_w),
        .m_valid_out   (dec_valid_w),
        .frame_done    (frame_done_out)
    );

    ckks_decoder u_decoder (
        .clk           (clk),
        .rst_n         (rst_n),
        .level_q1      (level_q1_w),
        .valid_in      (dec_valid_w),
        .M_prime_in    (m_prime_w),
        .coeff_idx_in  (dec_idx_w),
        .M_signed_out  (M_signed_out),
        .X_dec_out     (X_dec_out),
        .coeff_idx_out (coeff_idx_out),
        .valid_out     (valid_out)
    );
endmodule
