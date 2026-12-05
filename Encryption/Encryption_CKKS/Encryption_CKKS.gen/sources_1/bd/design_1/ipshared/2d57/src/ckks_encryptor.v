`timescale 1ns / 1ps
`include "ckks_params.vh"
//////////////////////////////////////////////////////////////////////////////////
// Module Name: ckks_encryptor
// Description: Literature Survey Section 4 (Eq. 6, Eq. 7) in R_{Q_L} = Z_{Q_L}[X]/(X^N+1)
//                C1 = U * B + M + E1 (mod Q_L)
//                C2 = U * A + E2     (mod Q_L)
//              Where:
//                P = (B, A)   : Public key polynomials (N=1024 coeffs mod Q_L=2^52)
//                M            : Encoded audio frame polynomial (N=1024 coeffs)
//                U            : Sparse ternary random mask polynomial (h=8 taps +-1)
//                E1, E2       : Small random error polynomials in {-1, 0, +1}
//                C = (C1, C2) : Encrypted ciphertext pair at top level L=2
//////////////////////////////////////////////////////////////////////////////////
module ckks_encryptor #(
    parameter N_RING    = `CKKS_N,
    parameter H_WEIGHT  = `CKKS_H_WEIGHT,
    parameter QL_MOD    = `CKKS_QL_MOD,
    parameter QL_MASK   = `CKKS_QL_MASK,
    parameter PK_A_FILE = "pk_a.mem",
    parameter PK_B_FILE = "pk_b.mem"
)(
    input  wire        clk,
    input  wire        rst_n,
    input  wire        m_valid_in,
    input  wire [63:0] M_in,
    input  wire [31:0] frame_seed,
    output reg  [63:0] C1_out,
    output reg  [63:0] C2_out,
    output reg  [9:0]  coeff_idx_out,
    output reg         c_valid_out,
    output reg         frame_done,
    // Expose generated E1, E2, U debug taps for verification
    output reg  signed [2:0] E1_dbg,
    output reg  signed [2:0] E2_dbg
);
    // -------------------------------------------------------------------------
    // Public Key P = (B, A) Block RAMs
    // -------------------------------------------------------------------------
    reg  [9:0]  pk_addr;
    wire [63:0] A_dout, B_dout;

    ckks_poly_mem64 #(.DEPTH(N_RING), .ADDR_W(10), .MEM_FILE(PK_A_FILE)) u_pk_A (
        .clk(clk), .we(1'b0), .addr(pk_addr), .din(64'd0), .dout(A_dout)
    );
    ckks_poly_mem64 #(.DEPTH(N_RING), .ADDR_W(10), .MEM_FILE(PK_B_FILE)) u_pk_B (
        .clk(clk), .we(1'b0), .addr(pk_addr), .din(64'd0), .dout(B_dout)
    );

    // -------------------------------------------------------------------------
    // Encoded Plaintext Frame Buffer M(X) (1024 x 64-bit)
    // -------------------------------------------------------------------------
    reg         m_we;
    reg  [9:0]  m_addr;
    reg  [63:0] m_din;
    wire [63:0] M_dout;

    ckks_poly_mem64 #(.DEPTH(N_RING), .ADDR_W(10), .MEM_FILE("")) u_m_buf (
        .clk(clk), .we(m_we), .addr(m_addr), .din(m_din), .dout(M_dout)
    );

    // -------------------------------------------------------------------------
    // Random Mask U (sparse ternary, H_WEIGHT=8) & Error Polynomials E1, E2
    // Generated deterministically by 32-bit Galois LFSR seeded per frame
    // -------------------------------------------------------------------------
    reg [31:0] lfsr;
    wire [31:0] lfsr_next = {lfsr[30:0], lfsr[31] ^ lfsr[21] ^ lfsr[1] ^ lfsr[0]};

    reg [9:0] U_idx  [0:H_WEIGHT-1];
    reg       U_sign [0:H_WEIGHT-1]; // 0 => +1, 1 => -1

    // -------------------------------------------------------------------------
    // FSM States
    // -------------------------------------------------------------------------
    localparam S_LOAD_M   = 3'd0;
    localparam S_PREP_U   = 3'd1;
    localparam S_ADDR_TAP = 3'd2;
    localparam S_PIPE_MUL = 3'd3;
    localparam S_EMIT_C   = 3'd4;

    reg [2:0]  state;
    reg [9:0]  load_cnt;
    reg [9:0]  n_idx;
    reg [3:0]  tap_req;
    reg [3:0]  prep_cnt;
    reg        neg_wrap_d1, neg_wrap_d2;
    reg        sign_d1, sign_d2;
    reg [63:0] UB_acc, UA_acc;

    // Small errors E1, E2 in {-1, 0, +1} mod Q_L
    function [63:0] err_to_mod_ql;
        input [1:0] sel;
        begin
            case (sel)
                2'b01:   err_to_mod_ql = 64'd1;
                2'b10:   err_to_mod_ql = (QL_MOD - 64'd1) & QL_MASK;
                default: err_to_mod_ql = 64'd0;
            endcase
        end
    endfunction

    function signed [2:0] err_to_signed;
        input [1:0] sel;
        begin
            case (sel)
                2'b01:   err_to_signed = 3'sd1;
                2'b10:   err_to_signed = -3'sd1;
                default: err_to_signed = 3'sd0;
            endcase
        end
    endfunction

    wire [63:0] E1_mod = err_to_mod_ql(lfsr[1:0]);
    wire [63:0] E2_mod = err_to_mod_ql(lfsr[3:2]);

    integer i;
    always @(posedge clk) begin
        if (!rst_n) begin
            state         <= S_LOAD_M;
            load_cnt      <= 10'd0;
            n_idx         <= 10'd0;
            tap_req       <= 4'd0;
            prep_cnt      <= 4'd0;
            neg_wrap_d1   <= 1'b0;
            neg_wrap_d2   <= 1'b0;
            sign_d1       <= 1'b0;
            sign_d2       <= 1'b0;
            UB_acc        <= 64'd0;
            UA_acc        <= 64'd0;
            pk_addr       <= 10'd0;
            m_we          <= 1'b0;
            m_addr        <= 10'd0;
            m_din         <= 64'd0;
            C1_out        <= 64'd0;
            C2_out        <= 64'd0;
            coeff_idx_out <= 10'd0;
            c_valid_out   <= 1'b0;
            frame_done    <= 1'b0;
            E1_dbg        <= 3'sd0;
            E2_dbg        <= 3'sd0;
            lfsr          <= 32'hCAFE_BABE;
            for (i = 0; i < H_WEIGHT; i = i + 1) begin
                U_idx[i]  <= 10'd0;
                U_sign[i] <= 1'b0;
            end
        end else begin
            c_valid_out <= 1'b0;
            frame_done  <= 1'b0;
            m_we        <= 1'b0;

            case (state)
                S_LOAD_M: begin
                    if (m_valid_in) begin
                        m_we     <= 1'b1;
                        m_addr   <= load_cnt;
                        m_din    <= M_in & QL_MASK;
                        if (load_cnt == N_RING - 1) begin
                            load_cnt <= 10'd0;
                            prep_cnt <= 4'd0;
                            lfsr     <= (frame_seed != 32'd0) ? (lfsr ^ frame_seed) : lfsr_next;
                            state    <= S_PREP_U;
                        end else begin
                            load_cnt <= load_cnt + 10'd1;
                        end
                    end
                end

                // Generate H_WEIGHT=8 random ternary taps for U(X)
                S_PREP_U: begin
                    lfsr <= lfsr_next;
                    U_idx[prep_cnt[2:0]]  <= lfsr[9:0];
                    U_sign[prep_cnt[2:0]] <= lfsr[10];
                    if (prep_cnt == H_WEIGHT - 1) begin
                        n_idx    <= 10'd0;
                        tap_req  <= 4'd0;
                        UB_acc   <= 64'd0;
                        UA_acc   <= 64'd0;
                        state    <= S_ADDR_TAP;
                    end else begin
                        prep_cnt <= prep_cnt + 4'd1;
                    end
                end

                // Issue first BRAM read (tap 0) and M[n_idx] read
                S_ADDR_TAP: begin
                    m_addr      <= n_idx;
                    pk_addr     <= (n_idx >= U_idx[0]) ?
                                   (n_idx - U_idx[0]) :
                                   (N_RING + n_idx - U_idx[0]);
                    neg_wrap_d1 <= (n_idx < U_idx[0]);
                    sign_d1     <= U_sign[0];
                    tap_req     <= 4'd0;
                    UB_acc      <= 64'd0;
                    UA_acc      <= 64'd0;
                    state       <= S_PIPE_MUL;
                end

                // Pipelined BRAM read (2-cycle latency) + negacyclic accumulate for taps 0..7
                S_PIPE_MUL: begin
                    if (tap_req != 4'd0) begin
                        if (neg_wrap_d2 ^ sign_d2) begin
                            UB_acc <= (UB_acc + ((QL_MOD - (B_dout & QL_MASK)) & QL_MASK)) & QL_MASK;
                            UA_acc <= (UA_acc + ((QL_MOD - (A_dout & QL_MASK)) & QL_MASK)) & QL_MASK;
                        end else begin
                            UB_acc <= (UB_acc + (B_dout & QL_MASK)) & QL_MASK;
                            UA_acc <= (UA_acc + (A_dout & QL_MASK)) & QL_MASK;
                        end
                    end

                    neg_wrap_d2 <= neg_wrap_d1;
                    sign_d2     <= sign_d1;

                    if ((tap_req + 4'd1) < H_WEIGHT) begin
                        pk_addr     <= (n_idx >= U_idx[tap_req[2:0] + 3'd1]) ?
                                       (n_idx - U_idx[tap_req[2:0] + 3'd1]) :
                                       (N_RING + n_idx - U_idx[tap_req[2:0] + 3'd1]);
                        neg_wrap_d1 <= (n_idx < U_idx[tap_req[2:0] + 3'd1]);
                        sign_d1     <= U_sign[tap_req[2:0] + 3'd1];
                    end

                    if (tap_req == H_WEIGHT) begin
                        state <= S_EMIT_C;
                    end else begin
                        tap_req <= tap_req + 4'd1;
                    end
                end

                // Emit C1 = U*B + M + E1 (mod Q_L), C2 = U*A + E2 (mod Q_L)
                S_EMIT_C: begin
                    C1_out        <= (UB_acc + (M_dout & QL_MASK) + E1_mod) & QL_MASK;
                    C2_out        <= (UA_acc + E2_mod) & QL_MASK;
                    coeff_idx_out <= n_idx;
                    c_valid_out   <= 1'b1;
                    E1_dbg        <= err_to_signed(lfsr[1:0]);
                    E2_dbg        <= err_to_signed(lfsr[3:2]);
                    lfsr          <= lfsr_next;

                    if (n_idx == N_RING - 1) begin
                        frame_done <= 1'b1;
                        state      <= S_LOAD_M;
                    end else begin
                        n_idx <= n_idx + 10'd1;
                        state <= S_ADDR_TAP;
                    end
                end

                default: state <= S_LOAD_M;
            endcase
        end
    end
endmodule
