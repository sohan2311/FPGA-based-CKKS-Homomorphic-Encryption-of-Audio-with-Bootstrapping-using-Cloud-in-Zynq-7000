`timescale 1ns / 1ps
`include "ckks_params.vh"
//////////////////////////////////////////////////////////////////////////////////
// Module Name: bs_mod_raise
// Description: Bootstrapping Stage 1: ModRaise (Literature Survey Section 8.3, Eq. 21)
//                (C1, C2) mod q  --->  (C1, C2) mod Q
//              Centers coefficients of level-0 ciphertext (C1_l0, C2_l0) in [-q/2, q/2)
//              and lifts them to big modulus Q = Q_L = 2^52 without wrap-around.
//              Also lifts raised decryption polynomial v = m + q*k.
//////////////////////////////////////////////////////////////////////////////////
module bs_mod_raise #(
    parameter Q0_BITS = `CKKS_Q0_BITS,
    parameter QL_MASK = `CKKS_QL_MASK
)(
    input  wire                   clk,
    input  wire                   rst_n,
    input  wire                   valid_in,
    input  wire [Q0_BITS-1:0]     C1_l0_in,
    input  wire [Q0_BITS-1:0]     C2_l0_in,
    input  wire signed [31:0]     v_l0_in,
    output reg  [63:0]            C1_raised_out,
    output reg  [63:0]            C2_raised_out,
    output reg  signed [31:0]     v_raised_out,
    output reg                    valid_out
);
    always @(posedge clk) begin
        if (!rst_n) begin
            C1_raised_out <= 64'd0;
            C2_raised_out <= 64'd0;
            v_raised_out  <= 32'sd0;
            valid_out     <= 1'b0;
        end else if (valid_in) begin
            // Center [-q/2, q/2) where q = 2^22 and lift to Q_L = 2^52
            C1_raised_out <= {{12{1'b0}}, {30{C1_l0_in[Q0_BITS-1]}}, C1_l0_in} & QL_MASK;
            C2_raised_out <= {{12{1'b0}}, {30{C2_l0_in[Q0_BITS-1]}}, C2_l0_in} & QL_MASK;
            v_raised_out  <= v_l0_in;
            valid_out     <= 1'b1;
        end else begin
            valid_out     <= 1'b0;
        end
    end
endmodule
