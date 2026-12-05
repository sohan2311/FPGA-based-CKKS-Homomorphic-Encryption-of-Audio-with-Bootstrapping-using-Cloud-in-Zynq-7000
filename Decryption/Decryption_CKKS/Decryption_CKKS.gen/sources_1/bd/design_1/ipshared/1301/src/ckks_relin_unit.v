`timescale 1ns / 1ps
`include "ckks_dec_params.vh"
//////////////////////////////////////////////////////////////////////////////////
// Module Name: ckks_relin_unit
// Description: Relinearization & Rescaling Unit (RELIN block inside DEC FPGA,
//              matching Encryption_Decryption_Block.jpeg Fig. 14(b) & Eq. 15-17).
//              Modes:
//                2'd0: Bypass (C1, C2) at Q_L = 2^52 (Fresh Enc / Cloud FHE.Add)
//                2'd1: Bypass (C1, C2) at Q_1 = 2^37 (Cloud Relin+Rescaled FHE.Mult)
//                2'd2: Hardware RELIN + Rescale on raw (D1, D2, D3) mod Q_L:
//                      Computes D3_s2 = D3 * S^2 mod (X^N+1, Q_L) via two sparse-S
//                      negacyclic passes, forms (D1 + D3_s2, D2), and rescales by
//                      D = 2^15 down to Q_1 = 2^37.
//////////////////////////////////////////////////////////////////////////////////
module ckks_relin_unit #(
    parameter N_RING   = `CKKS_N,
    parameter H_WEIGHT = `CKKS_H_WEIGHT,
    parameter QL_MOD   = `CKKS_QL_MOD,
    parameter QL_MASK  = `CKKS_QL_MASK,
    parameter Q1_MASK  = `CKKS_Q1_MASK
)(
    input  wire        clk,
    input  wire        rst_n,
    input  wire [1:0]  op_mode,       // 0: QL bypass, 1: Q1 bypass, 2: RELIN(D1,D2,D3)
    input  wire        in_valid,
    input  wire [63:0] D1_C1_in,
    input  wire [63:0] D2_C2_in,
    input  wire [63:0] D3_in,
    output reg  [63:0] C1_rel_out,
    output reg  [63:0] C2_rel_out,
    output reg  [9:0]  coeff_idx_out,
    output reg         rel_valid_out,
    output reg         rel_frame_done
);
    // Sparse secret key S(X) taps matching generate_ckks_keys.py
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

    function get_s_sign; // 0 => +1, 1 => -1
        input [2:0] t;
        begin
            case (t)
                3'd0: get_s_sign = 1'b0; // +1
                3'd1: get_s_sign = 1'b1; // -1
                3'd2: get_s_sign = 1'b0; // +1
                3'd3: get_s_sign = 1'b1; // -1
                3'd4: get_s_sign = 1'b0; // +1
                3'd5: get_s_sign = 1'b0; // +1
                3'd6: get_s_sign = 1'b1; // -1
                3'd7: get_s_sign = 1'b0; // +1
            endcase
        end
    endfunction

    // Buffers for RELIN mode 2
    reg         d1_we, d2_we, d3_we, d3s_we;
    reg  [9:0]  buf_addr, d3s_addr;
    reg  [63:0] d1_din, d2_din, d3_din, d3s_din;
    wire [63:0] d1_dout, d2_dout, d3_dout, d3s_dout;

    ckks_poly_mem64 #(.DEPTH(N_RING), .ADDR_W(10)) u_d1_mem (.clk(clk), .we(d1_we), .addr(buf_addr), .din(d1_din), .dout(d1_dout));
    ckks_poly_mem64 #(.DEPTH(N_RING), .ADDR_W(10)) u_d2_mem (.clk(clk), .we(d2_we), .addr(buf_addr), .din(d2_din), .dout(d2_dout));
    ckks_poly_mem64 #(.DEPTH(N_RING), .ADDR_W(10)) u_d3_mem (.clk(clk), .we(d3_we), .addr(buf_addr), .din(d3_din), .dout(d3_dout));
    ckks_poly_mem64 #(.DEPTH(N_RING), .ADDR_W(10)) u_d3s_mem (.clk(clk), .we(d3s_we), .addr(d3s_addr), .din(d3s_din), .dout(d3s_dout));

    localparam R_IDLE      = 3'd0;
    localparam R_LOAD      = 3'd1;
    localparam R_PASS1_ADR = 3'd2;
    localparam R_PASS1_MUL = 3'd3;
    localparam R_PASS2_ADR = 3'd4;
    localparam R_PASS2_MUL = 3'd5;
    localparam R_EMIT      = 3'd6;

    reg [2:0]  state;
    reg [9:0]  load_cnt, n_idx;
    reg [3:0]  tap_req;
    reg        neg_d1, neg_d2, sgn_d1, sgn_d2;
    reg [63:0] acc;

    // Rescale helper: center 52-bit value in [-Q_L/2, Q_L/2) and rounded divide by D = 2^15
    wire [63:0] c1_raw_sum = (d1_dout + acc) & QL_MASK;
    wire signed [63:0] c1_signed = c1_raw_sum[51] ? ({12'hFFF, c1_raw_sum[51:0]}) : ({12'd0, c1_raw_sum[51:0]});
    wire signed [63:0] c2_signed = d2_dout[51]    ? ({12'hFFF, d2_dout[51:0]})    : ({12'd0, d2_dout[51:0]});
    wire signed [63:0] c1_rescaled = (c1_signed + 64'sd16384) >>> `CKKS_SCALE_BITS;
    wire signed [63:0] c2_rescaled = (c2_signed + 64'sd16384) >>> `CKKS_SCALE_BITS;

    always @(posedge clk) begin
        if (!rst_n) begin
            state          <= R_IDLE;
            load_cnt       <= 10'd0;
            n_idx          <= 10'd0;
            tap_req        <= 4'd0;
            neg_d1         <= 1'b0; neg_d2 <= 1'b0;
            sgn_d1         <= 1'b0; sgn_d2 <= 1'b0;
            acc            <= 64'd0;
            d1_we          <= 1'b0; d2_we <= 1'b0; d3_we <= 1'b0; d3s_we <= 1'b0;
            buf_addr       <= 10'd0; d3s_addr <= 10'd0;
            d1_din         <= 64'd0; d2_din <= 64'd0; d3_din <= 64'd0; d3s_din <= 64'd0;
            C1_rel_out     <= 64'd0;
            C2_rel_out     <= 64'd0;
            coeff_idx_out  <= 10'd0;
            rel_valid_out  <= 1'b0;
            rel_frame_done <= 1'b0;
        end else begin
            rel_valid_out  <= 1'b0;
            rel_frame_done <= 1'b0;
            d1_we          <= 1'b0;
            d2_we          <= 1'b0;
            d3_we          <= 1'b0;
            d3s_we         <= 1'b0;

            if (op_mode != 2'd2) begin
                // Modes 0 & 1: Streaming bypass directly into DEC
                state <= R_IDLE;
                if (in_valid) begin
                    C1_rel_out    <= (op_mode == 2'd1) ? (D1_C1_in & Q1_MASK) : (D1_C1_in & QL_MASK);
                    C2_rel_out    <= (op_mode == 2'd1) ? (D2_C2_in & Q1_MASK) : (D2_C2_in & QL_MASK);
                    coeff_idx_out <= load_cnt;
                    rel_valid_out <= 1'b1;
                    if (load_cnt == N_RING - 1) begin
                        load_cnt       <= 10'd0;
                        rel_frame_done <= 1'b1;
                    end else begin
                        load_cnt <= load_cnt + 10'd1;
                    end
                end
            end else begin
                // Mode 2: Hardware RELIN + Rescale for (D1, D2, D3)
                case (state)
                    R_IDLE, R_LOAD: begin
                        if (in_valid) begin
                            d1_we    <= 1'b1; d2_we <= 1'b1; d3_we <= 1'b1;
                            buf_addr <= load_cnt;
                            d1_din   <= D1_C1_in & QL_MASK;
                            d2_din   <= D2_C2_in & QL_MASK;
                            d3_din   <= D3_in & QL_MASK;
                            if (load_cnt == N_RING - 1) begin
                                load_cnt <= 10'd0;
                                n_idx    <= 10'd0;
                                state    <= R_PASS1_ADR;
                            end else begin
                                load_cnt <= load_cnt + 10'd1;
                                state    <= R_LOAD;
                            end
                        end
                    end

                    // Pass 1: D3_S = D3 * S (mod X^N + 1, Q_L)
                    R_PASS1_ADR: begin
                        buf_addr <= (n_idx >= get_s_idx(3'd0)) ? (n_idx - get_s_idx(3'd0)) : (N_RING + n_idx - get_s_idx(3'd0));
                        neg_d1   <= (n_idx < get_s_idx(3'd0));
                        sgn_d1   <= get_s_sign(3'd0);
                        tap_req  <= 4'd0;
                        acc      <= 64'd0;
                        state    <= R_PASS1_MUL;
                    end

                    R_PASS1_MUL: begin
                        if (tap_req != 4'd0) begin
                            if (neg_d2 ^ sgn_d2)
                                acc <= (acc + ((QL_MOD - (d3_dout & QL_MASK)) & QL_MASK)) & QL_MASK;
                            else
                                acc <= (acc + (d3_dout & QL_MASK)) & QL_MASK;
                        end
                        neg_d2 <= neg_d1;
                        sgn_d2 <= sgn_d1;

                        if ((tap_req + 4'd1) < H_WEIGHT) begin
                            buf_addr <= (n_idx >= get_s_idx(tap_req[2:0] + 3'd1)) ?
                                        (n_idx - get_s_idx(tap_req[2:0] + 3'd1)) :
                                        (N_RING + n_idx - get_s_idx(tap_req[2:0] + 3'd1));
                            neg_d1   <= (n_idx < get_s_idx(tap_req[2:0] + 3'd1));
                            sgn_d1   <= get_s_sign(tap_req[2:0] + 3'd1);
                        end

                        if (tap_req == H_WEIGHT) begin
                            // Store D3_S[n_idx]
                            d3s_we   <= 1'b1;
                            d3s_addr <= n_idx;
                            d3s_din  <= (neg_d2 ^ sgn_d2) ?
                                        ((acc + ((QL_MOD - (d3_dout & QL_MASK)) & QL_MASK)) & QL_MASK) :
                                        ((acc + (d3_dout & QL_MASK)) & QL_MASK);
                            if (n_idx == N_RING - 1) begin
                                n_idx <= 10'd0;
                                state <= R_PASS2_ADR;
                            end else begin
                                n_idx <= n_idx + 10'd1;
                                state <= R_PASS1_ADR;
                            end
                        end else begin
                            tap_req <= tap_req + 4'd1;
                        end
                    end

                    // Pass 2: D3_S2 = D3_S * S (mod X^N + 1, Q_L)
                    R_PASS2_ADR: begin
                        buf_addr <= n_idx; // preload D1[n_idx], D2[n_idx]
                        d3s_addr <= (n_idx >= get_s_idx(3'd0)) ? (n_idx - get_s_idx(3'd0)) : (N_RING + n_idx - get_s_idx(3'd0));
                        neg_d1   <= (n_idx < get_s_idx(3'd0));
                        sgn_d1   <= get_s_sign(3'd0);
                        tap_req  <= 4'd0;
                        acc      <= 64'd0;
                        state    <= R_PASS2_MUL;
                    end

                    R_PASS2_MUL: begin
                        if (tap_req != 4'd0) begin
                            if (neg_d2 ^ sgn_d2)
                                acc <= (acc + ((QL_MOD - (d3s_dout & QL_MASK)) & QL_MASK)) & QL_MASK;
                            else
                                acc <= (acc + (d3s_dout & QL_MASK)) & QL_MASK;
                        end
                        neg_d2 <= neg_d1;
                        sgn_d2 <= sgn_d1;

                        if ((tap_req + 4'd1) < H_WEIGHT) begin
                            d3s_addr <= (n_idx >= get_s_idx(tap_req[2:0] + 3'd1)) ?
                                        (n_idx - get_s_idx(tap_req[2:0] + 3'd1)) :
                                        (N_RING + n_idx - get_s_idx(tap_req[2:0] + 3'd1));
                            neg_d1   <= (n_idx < get_s_idx(tap_req[2:0] + 3'd1));
                            sgn_d1   <= get_s_sign(tap_req[2:0] + 3'd1);
                        end

                        if (tap_req == H_WEIGHT) begin
                            state <= R_EMIT;
                        end else begin
                            tap_req <= tap_req + 4'd1;
                        end
                    end

                    // Emit Rescaled (C1_xy, C2_xy) mod Q_1
                    R_EMIT: begin
                        C1_rel_out    <= c1_rescaled & Q1_MASK;
                        C2_rel_out    <= c2_rescaled & Q1_MASK;
                        coeff_idx_out <= n_idx;
                        rel_valid_out <= 1'b1;
                        if (n_idx == N_RING - 1) begin
                            rel_frame_done <= 1'b1;
                            n_idx          <= 10'd0;
                            state          <= R_IDLE;
                        end else begin
                            n_idx <= n_idx + 10'd1;
                            state <= R_PASS2_ADR;
                        end
                    end

                    default: state <= R_IDLE;
                endcase
            end
        end
    end
endmodule
