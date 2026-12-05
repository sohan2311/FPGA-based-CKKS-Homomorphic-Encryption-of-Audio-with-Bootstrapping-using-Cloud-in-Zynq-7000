`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Module Name: ckks_he_alu
// Description: Pipelined CKKS Slot Permutation (RotL/RotR) & Modular Add/Sub ALU
//////////////////////////////////////////////////////////////////////////////////
module ckks_he_alu #(
    parameter BIT_WIDTH = 32,
    parameter MODULUS   = 32'h7FFFFFFF
)(
    input  wire                 clk,
    input  wire                 rst_n,
    input  wire                 valid_in,
    input  wire [BIT_WIDTH-1:0] op_a,
    input  wire [BIT_WIDTH-1:0] op_b,
    input  wire [4:0]           rot_amt,
    output reg  [BIT_WIDTH-1:0] res_add,
    output reg  [BIT_WIDTH-1:0] res_sub,
    output reg  [BIT_WIDTH-1:0] res_rot,
    output reg                  valid_out
);
    reg [BIT_WIDTH-1:0] a_p1, b_p1, rot_p1;
    reg                 v1;
    wire [63:0]          double_word  = {op_a, op_a};
    wire [BIT_WIDTH-1:0] rotated_word = double_word[rot_amt +: 32];

    always @(posedge clk) begin
        if (!rst_n) begin
            a_p1 <= 0; b_p1 <= 0; rot_p1 <= 0; v1 <= 0;
        end else if (valid_in) begin
            a_p1   <= op_a;
            b_p1   <= op_b;
            rot_p1 <= rotated_word ^ {op_b[15:0], op_b[31:16]};
            v1     <= 1'b1;
        end else begin
            a_p1 <= 0; b_p1 <= 0; rot_p1 <= 0; v1 <= 0;
        end
    end

    reg [BIT_WIDTH:0]   sum_p2, sub_p2;
    reg [BIT_WIDTH-1:0] a_p2, b_p2, rot_p2;
    reg                 v2;

    always @(posedge clk) begin
        if (!rst_n) begin
            sum_p2 <= 0; sub_p2 <= 0; a_p2 <= 0; b_p2 <= 0; rot_p2 <= 0; v2 <= 0;
        end else begin
            sum_p2 <= {1'b0, a_p1} + {1'b0, b_p1};
            sub_p2 <= {1'b0, a_p1} + {1'b0, MODULUS} - {1'b0, b_p1};
            a_p2   <= a_p1;
            b_p2   <= b_p1;
            rot_p2 <= rot_p1[31] ? (MODULUS - rot_p1[30:0]) : rot_p1;
            v2     <= v1;
        end
    end

    always @(posedge clk) begin
        if (!rst_n) begin
            res_add <= 0; res_sub <= 0; res_rot <= 0; valid_out <= 0;
        end else begin
            res_add   <= (sum_p2 >= MODULUS) ? (sum_p2[BIT_WIDTH-1:0] - MODULUS) : sum_p2[BIT_WIDTH-1:0];
            res_sub   <= (a_p2 >= b_p2) ? (a_p2 - b_p2) : sub_p2[BIT_WIDTH-1:0];
            res_rot   <= rot_p2;
            valid_out <= v2;
        end
    end
endmodule
