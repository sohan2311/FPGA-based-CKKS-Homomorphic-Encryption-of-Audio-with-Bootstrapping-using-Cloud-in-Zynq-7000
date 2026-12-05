`timescale 1ns / 1ps
`include "ckks_dec_params.vh"
//////////////////////////////////////////////////////////////////////////////////
// Module Name: ckks_decryptor
// Description: Literature Survey Section 5, Eq. (9):
//                M' = C1 + C2 * S (mod X^N + 1, Q_i)
//              Supports Q_L = 2^52 (level_q1=0) and Q_1 = 2^37 (level_q1=1).
//////////////////////////////////////////////////////////////////////////////////
module ckks_decryptor #(
    parameter N_RING   = `CKKS_N,
    parameter H_WEIGHT = `CKKS_H_WEIGHT,
    parameter QL_MOD   = `CKKS_QL_MOD,
    parameter QL_MASK  = `CKKS_QL_MASK,
    parameter Q1_MOD   = `CKKS_Q1_MOD,
    parameter Q1_MASK  = `CKKS_Q1_MASK
)(
    input  wire        clk,
    input  wire        rst_n,
    input  wire        level_q1,      // 0: mod Q_L (2^52), 1: mod Q_1 (2^37)
    input  wire        c_valid_in,
    input  wire [63:0] C1_in,
    input  wire [63:0] C2_in,
    output reg  [63:0] M_prime_out,
    output reg  [9:0]  coeff_idx_out,
    output reg         m_valid_out,
    output reg         frame_done
);
    function [9:0] get_s_idx;
        input [2:0] t;
        begin
            case (t)
                3'd0: get_s_idx = 10'd13;
                3'd1: get_s_idx = 10'd97;
                3'd2: get_s_idx = 10'd211;
                3'd3: get_s_idx = 10'd349;
                3'd4: get_s_idx = 10'd503;
                3'd5: get_s_idx = 10'd641;
                3'd6: get_s_idx = 10'd787;
                3'd7: get_s_idx = 10'd919;
            endcase
        end
    endfunction

    function get_s_sign;
        input [2:0] t;
        begin
            case (t)
                3'd0: get_s_sign = 1'b0;
                3'd1: get_s_sign = 1'b1;
                3'd2: get_s_sign = 1'b0;
                3'd3: get_s_sign = 1'b1;
                3'd4: get_s_sign = 1'b0;
                3'd5: get_s_sign = 1'b0;
                3'd6: get_s_sign = 1'b1;
                3'd7: get_s_sign = 1'b0;
            endcase
        end
    endfunction

    reg         c_we;
    reg  [9:0]  c1_addr, c2_addr;
    reg  [63:0] c1_din, c2_din;
    wire [63:0] c1_dout, c2_dout;

    ckks_poly_mem64 #(.DEPTH(N_RING), .ADDR_W(10)) u_c1_buf (.clk(clk), .we(c_we), .addr(c1_addr), .din(c1_din), .dout(c1_dout));
    ckks_poly_mem64 #(.DEPTH(N_RING), .ADDR_W(10)) u_c2_buf (.clk(clk), .we(c_we), .addr(c2_addr), .din(c2_din), .dout(c2_dout));

    localparam D_LOAD      = 2'd0;
    localparam D_ADDR_TAP  = 2'd1;
    localparam D_PIPE_MUL  = 2'd2;
    localparam D_EMIT      = 2'd3;

    reg [1:0]  state;
    reg [9:0]  load_cnt, n_idx;
    reg [3:0]  tap_req;
    reg        neg_d1, neg_d2, sgn_d1, sgn_d2;
    reg [63:0] c2s_acc;

    wire [63:0] q_mod  = level_q1 ? Q1_MOD  : QL_MOD;
    wire [63:0] q_mask = level_q1 ? Q1_MASK : QL_MASK;

    always @(posedge clk) begin
        if (!rst_n) begin
            state         <= D_LOAD;
            load_cnt      <= 10'd0;
            n_idx         <= 10'd0;
            tap_req       <= 4'd0;
            neg_d1        <= 1'b0; neg_d2 <= 1'b0;
            sgn_d1        <= 1'b0; sgn_d2 <= 1'b0;
            c2s_acc       <= 64'd0;
            c_we          <= 1'b0;
            c1_addr       <= 10'd0; c2_addr <= 10'd0;
            c1_din        <= 64'd0; c2_din <= 64'd0;
            M_prime_out   <= 64'd0;
            coeff_idx_out <= 10'd0;
            m_valid_out   <= 1'b0;
            frame_done    <= 1'b0;
        end else begin
            m_valid_out <= 1'b0;
            frame_done  <= 1'b0;
            c_we        <= 1'b0;

            case (state)
                D_LOAD: begin
                    if (c_valid_in) begin
                        c_we    <= 1'b1;
                        c1_addr <= load_cnt;
                        c2_addr <= load_cnt;
                        c1_din  <= C1_in & q_mask;
                        c2_din  <= C2_in & q_mask;
                        if (load_cnt == N_RING - 1) begin
                            load_cnt <= 10'd0;
                            n_idx    <= 10'd0;
                            state    <= D_ADDR_TAP;
                        end else begin
                            load_cnt <= load_cnt + 10'd1;
                        end
                    end
                end

                D_ADDR_TAP: begin
                    c1_addr <= n_idx;
                    c2_addr <= (n_idx >= get_s_idx(3'd0)) ? (n_idx - get_s_idx(3'd0)) : (N_RING + n_idx - get_s_idx(3'd0));
                    neg_d1  <= (n_idx < get_s_idx(3'd0));
                    sgn_d1  <= get_s_sign(3'd0);
                    tap_req <= 4'd0;
                    c2s_acc <= 64'd0;
                    state   <= D_PIPE_MUL;
                end

                D_PIPE_MUL: begin
                    if (tap_req != 4'd0) begin
                        if (neg_d2 ^ sgn_d2)
                            c2s_acc <= (c2s_acc + ((q_mod - (c2_dout & q_mask)) & q_mask)) & q_mask;
                        else
                            c2s_acc <= (c2s_acc + (c2_dout & q_mask)) & q_mask;
                    end
                    neg_d2 <= neg_d1;
                    sgn_d2 <= sgn_d1;

                    if ((tap_req + 4'd1) < H_WEIGHT) begin
                        c2_addr <= (n_idx >= get_s_idx(tap_req[2:0] + 3'd1)) ?
                                   (n_idx - get_s_idx(tap_req[2:0] + 3'd1)) :
                                   (N_RING + n_idx - get_s_idx(tap_req[2:0] + 3'd1));
                        neg_d1  <= (n_idx < get_s_idx(tap_req[2:0] + 3'd1));
                        sgn_d1  <= get_s_sign(tap_req[2:0] + 3'd1);
                    end

                    if (tap_req == H_WEIGHT) begin
                        state <= D_EMIT;
                    end else begin
                        tap_req <= tap_req + 4'd1;
                    end
                end

                D_EMIT: begin
                    M_prime_out   <= (c1_dout + c2s_acc) & q_mask;
                    coeff_idx_out <= n_idx;
                    m_valid_out   <= 1'b1;
                    if (n_idx == N_RING - 1) begin
                        frame_done <= 1'b1;
                        n_idx      <= 10'd0;
                        state      <= D_LOAD;
                    end else begin
                        n_idx <= n_idx + 10'd1;
                        state <= D_ADDR_TAP;
                    end
                end

                default: state <= D_LOAD;
            endcase
        end
    end
endmodule
