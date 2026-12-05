`timescale 1ns / 1ps
`include "ckks_dec_params.vh"
//////////////////////////////////////////////////////////////////////////////////
// Module Name: ckks_decoder
// Description: Literature Survey Section 5, Eq. (10): X' = M' / D
//              Centers M' in [-Q_i/2, Q_i/2) and decodes signed 16-bit audio PCM
//              (saturating to [-32768, 32767]). Also outputs raw signed M'_signed.
//////////////////////////////////////////////////////////////////////////////////
module ckks_decoder (
    input  wire               clk,
    input  wire               rst_n,
    input  wire               level_q1,      // 0: Q_L = 2^52, 1: Q_1 = 2^37
    input  wire               valid_in,
    input  wire [63:0]        M_prime_in,
    input  wire [9:0]         coeff_idx_in,
    output reg  signed [31:0] M_signed_out,
    output reg  signed [15:0] X_dec_out,
    output reg  [9:0]         coeff_idx_out,
    output reg                valid_out
);
    wire is_neg = level_q1 ? M_prime_in[36] : M_prime_in[51];
    wire signed [63:0] m_centered = level_q1 ?
        (is_neg ? {27'h7FFFFFF, M_prime_in[36:0]} : {27'd0, M_prime_in[36:0]}) :
        (is_neg ? {12'hFFF,     M_prime_in[51:0]} : {12'd0, M_prime_in[51:0]});

    always @(posedge clk) begin
        if (!rst_n) begin
            M_signed_out  <= 32'sd0;
            X_dec_out     <= 16'sd0;
            coeff_idx_out <= 10'd0;
            valid_out     <= 1'b0;
        end else if (valid_in) begin
            M_signed_out  <= m_centered[31:0];
            if (m_centered > 64'sd32767)
                X_dec_out <= 16'sd32767;
            else if (m_centered < -64'sd32768)
                X_dec_out <= -16'sd32768;
            else
                X_dec_out <= m_centered[15:0];
            coeff_idx_out <= coeff_idx_in;
            valid_out     <= 1'b1;
        end else begin
            valid_out     <= 1'b0;
        end
    end
endmodule
