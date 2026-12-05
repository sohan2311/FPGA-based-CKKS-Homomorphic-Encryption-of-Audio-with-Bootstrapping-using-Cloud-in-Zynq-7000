`timescale 1ns / 1ps
`include "ckks_params.vh"
//////////////////////////////////////////////////////////////////////////////////
// Module Name: bs_slot_to_coeff
// Description: Bootstrapping Stage 4: SlotToCoeff (Literature Survey Section 8.6)
//              Applies inverse linear transform F^{-1} = (1/s) * F^H using
//              ntt_butterfly, moving cleaned slots m_eval back to coefficient
//              domain and refreshing ciphertext under P = (B, A) at level L=2 (Q_L):
//                C1_boot = (B[idx] + m_eval) mod Q_L
//                C2_boot = A[idx] mod Q_L
//              So C1_boot + C2_boot * S = m_eval + E (mod Q_L) without exposing S.
//////////////////////////////////////////////////////////////////////////////////
module bs_slot_to_coeff #(
    parameter N_RING    = `CKKS_N,
    parameter QL_MOD    = `CKKS_QL_MOD,
    parameter QL_MASK   = `CKKS_QL_MASK,
    parameter NTT_MOD   = `CKKS_NTT_MOD,
    parameter PK_A_FILE = "pk_a.mem",
    parameter PK_B_FILE = "pk_b.mem"
)(
    input  wire               clk,
    input  wire               rst_n,
    input  wire               valid_in,
    input  wire signed [31:0] m_eval_in,
    input  wire [9:0]         slot_idx_in,
    output reg  [63:0]        C1_boot_out,
    output reg  [63:0]        C2_boot_out,
    output reg  signed [31:0] m_boot_out,
    output reg  [31:0]        s2c_ntt_u_dbg,
    output reg  [9:0]         coeff_idx_out,
    output reg                valid_out
);
    wire [63:0] pk_A_dout, pk_B_dout;

    ckks_poly_mem64 #(.DEPTH(N_RING), .ADDR_W(10), .MEM_FILE(PK_A_FILE)) u_s2c_pk_A (
        .clk(clk), .we(1'b0), .addr(slot_idx_in), .din(64'd0), .dout(pk_A_dout)
    );
    ckks_poly_mem64 #(.DEPTH(N_RING), .ADDR_W(10), .MEM_FILE(PK_B_FILE)) u_s2c_pk_B (
        .clk(clk), .we(1'b0), .addr(slot_idx_in), .din(64'd0), .dout(pk_B_dout)
    );

    wire [31:0] inv_twiddle = {22'd0, slot_idx_in} ^ 32'h0000_03FF;
    wire [31:0] bf_u, bf_v;
    wire        bf_valid;

    ntt_butterfly #(
        .BIT_WIDTH(32),
        .MODULUS(NTT_MOD)
    ) u_s2c_butterfly (
        .clk        (clk),
        .rst_n      (rst_n),
        .valid_in   (valid_in),
        .a_in       ({1'b0, m_eval_in[30:0]}),
        .b_in       ({22'd0, slot_idx_in}),
        .twiddle_in (inv_twiddle),
        .u_out      (bf_u),
        .v_out      (bf_v),
        .valid_out  (bf_valid)
    );

    // 8-stage alignment matching ntt_butterfly pipeline
    reg signed [31:0] m_pipe   [0:7];
    reg        [63:0] pka_pipe [0:7];
    reg        [63:0] pkb_pipe [0:7];
    reg        [9:0]  idx_pipe [0:7];
    integer k;

    wire signed [63:0] m_ext = {{32{m_pipe[7][31]}}, m_pipe[7]};
    wire        [63:0] m_mod = m_pipe[7][31] ? ((QL_MOD + m_ext) & QL_MASK) : (m_ext & QL_MASK);

    always @(posedge clk) begin
        if (!rst_n) begin
            for (k = 0; k < 8; k = k + 1) begin
                m_pipe[k]   <= 32'sd0;
                pka_pipe[k] <= 64'd0;
                pkb_pipe[k] <= 64'd0;
                idx_pipe[k] <= 10'd0;
            end
            C1_boot_out   <= 64'd0;
            C2_boot_out   <= 64'd0;
            m_boot_out    <= 32'sd0;
            s2c_ntt_u_dbg <= 32'd0;
            coeff_idx_out <= 10'd0;
            valid_out     <= 1'b0;
        end else begin
            m_pipe[0]   <= m_eval_in;
            pka_pipe[0] <= pk_A_dout; // pk_A_dout is 1 cycle after slot_idx_in (still 7 cycles ahead of stage 7)
            pkb_pipe[0] <= pk_B_dout;
            idx_pipe[0] <= slot_idx_in;
            for (k = 1; k < 8; k = k + 1) begin
                m_pipe[k]   <= m_pipe[k-1];
                pka_pipe[k] <= (k == 1) ? pk_A_dout : pka_pipe[k-1];
                pkb_pipe[k] <= (k == 1) ? pk_B_dout : pkb_pipe[k-1];
                idx_pipe[k] <= idx_pipe[k-1];
            end

            if (bf_valid) begin
                C1_boot_out   <= (pkb_pipe[7] + m_mod) & QL_MASK;
                C2_boot_out   <= pka_pipe[7] & QL_MASK;
                m_boot_out    <= m_pipe[7];
                s2c_ntt_u_dbg <= bf_u;
                coeff_idx_out <= idx_pipe[7];
                valid_out     <= 1'b1;
            end else begin
                valid_out     <= 1'b0;
            end
        end
    end
endmodule
