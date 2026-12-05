`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Module Name: barrett_reduction
// Description: 4-Stage Pipelined Barrett Modular Reduction for NTT/ALU (Q = 2^31 - 1)
//////////////////////////////////////////////////////////////////////////////////
module barrett_reduction #(
    parameter BIT_WIDTH = 32,
    parameter MODULUS   = 32'h7FFFFFFF,
    parameter M_FACTOR  = 33'h100000002
)(
    input  wire                 clk,
    input  wire                 rst_n,
    input  wire [63:0]          a_in,
    output reg  [BIT_WIDTH-1:0] q_out
);
    reg [63:0] stage1_prod;
    reg [63:0] a_d1;

    always @(posedge clk) begin
        if (!rst_n) begin
            stage1_prod <= 64'd0;
            a_d1        <= 64'd0;
        end else begin
            stage1_prod <= (a_in >> 31) * M_FACTOR;
            a_d1        <= a_in;
        end
    end

    reg [63:0] stage2_qm;
    reg [63:0] a_d2;

    always @(posedge clk) begin
        if (!rst_n) begin
            stage2_qm <= 64'd0;
            a_d2      <= 64'd0;
        end else begin
            stage2_qm <= {1'b0, stage1_prod[63:32], 31'b0} - {32'b0, stage1_prod[63:32]};
            a_d2      <= a_d1;
        end
    end

    reg [32:0] stage3_rem;

    always @(posedge clk) begin
        if (!rst_n) begin
            stage3_rem <= 33'd0;
        end else begin
            stage3_rem <= a_d2[32:0] - stage2_qm[32:0];
        end
    end

    always @(posedge clk) begin
        if (!rst_n) begin
            q_out <= {BIT_WIDTH{1'b0}};
        end else begin
            if (stage3_rem >= MODULUS)
                q_out <= stage3_rem[BIT_WIDTH-1:0] - MODULUS;
            else
                q_out <= stage3_rem[BIT_WIDTH-1:0];
        end
    end
endmodule
