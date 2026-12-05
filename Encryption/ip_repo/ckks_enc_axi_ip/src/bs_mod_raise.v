`timescale 1ns / 1ps
`include "ckks_params.vh"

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

            C1_raised_out <= {{12{1'b0}}, {30{C1_l0_in[Q0_BITS-1]}}, C1_l0_in} & QL_MASK;
            C2_raised_out <= {{12{1'b0}}, {30{C2_l0_in[Q0_BITS-1]}}, C2_l0_in} & QL_MASK;
            v_raised_out  <= v_l0_in;
            valid_out     <= 1'b1;
        end else begin
            valid_out     <= 1'b0;
        end
    end
endmodule
