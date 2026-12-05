`timescale 1ns / 1ps
`include "ckks_params.vh"
//////////////////////////////////////////////////////////////////////////////////
// Module Name: ckks_encoder
// Description: Literature Survey Eq. (2): M = round(D * X)
//              Encodes signed 16-bit audio sample X_in (representing X in [-1, 1)
//              scaled by 2^15) into ring integer polynomial coefficient M mod Q_L.
//              With D = 2^15 (`CKKS_D_SCALE`), M = X_in mapped into [0, Q_L).
//////////////////////////////////////////////////////////////////////////////////
module ckks_encoder #(
    parameter BIT_WIDTH = 64,
    parameter QL_MOD    = `CKKS_QL_MOD,
    parameter QL_MASK   = `CKKS_QL_MASK
)(
    input  wire                   clk,
    input  wire                   rst_n,
    input  wire                   valid_in,
    input  wire signed [15:0]     X_in,
    input  wire [9:0]             coeff_idx_in,
    output reg  [BIT_WIDTH-1:0]   M_out,
    output reg  signed [31:0]     M_signed_out,
    output reg  [9:0]             coeff_idx_out,
    output reg                    valid_out
);
    wire signed [63:0] m_ext = {{48{X_in[15]}}, X_in};

    always @(posedge clk) begin
        if (!rst_n) begin
            M_out         <= {BIT_WIDTH{1'b0}};
            M_signed_out  <= 32'sd0;
            coeff_idx_out <= 10'd0;
            valid_out     <= 1'b0;
        end else if (valid_in) begin
            // Negative integers map to Q_L + M (exact two's complement mod 2^52)
            M_out         <= X_in[15] ? ((QL_MOD + m_ext) & QL_MASK) : (m_ext & QL_MASK);
            M_signed_out  <= {{16{X_in[15]}}, X_in};
            coeff_idx_out <= coeff_idx_in;
            valid_out     <= 1'b1;
        end else begin
            valid_out     <= 1'b0;
        end
    end
endmodule
