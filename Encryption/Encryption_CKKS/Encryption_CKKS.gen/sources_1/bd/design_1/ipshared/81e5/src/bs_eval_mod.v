`timescale 1ns / 1ps
`include "ckks_params.vh"
//////////////////////////////////////////////////////////////////////////////////
// Module Name: bs_eval_mod
// Description: Bootstrapping Stage 3: EvalMod (Literature Survey Section 8.5 &
//              CKKS Bootstrapping.pdf Chebyshev Interpolant + Double-Angle Sine)
//              Computes slot-by-slot approximate modular reduction:
//                v = m + q*k  --->  m_eval ≈ (q / 2pi) * sin(2pi * v / q)
//              Using:
//                1. Normalization x = v / ((K+1)*q) in [-1, 1] (Q2.30)
//                2. Degree d=7 Chebyshev recurrence: sum_{i=0}^7 b_i * T_i(x)
//                3. r=5 Double-Angle steps: sin(2a)=2sin(a)cos(a), cos(2a)=2cos^2(a)-1
//                4. Rescale by (q / 2pi) to recover clean m_eval
//////////////////////////////////////////////////////////////////////////////////
module bs_eval_mod #(
    parameter CHEB_D      = `CKKS_CHEB_DEG_D,
    parameter DBL_ANGLE_R = `CKKS_DBL_ANGLE_R
)(
    input  wire               clk,
    input  wire               rst_n,
    input  wire               valid_in,
    input  wire signed [31:0] v_slot_in,
    input  wire [9:0]         slot_idx_in,
    output reg                ready_in,
    output reg  signed [31:0] m_eval_out,
    output reg  [9:0]         slot_idx_out,
    output reg                valid_out
);
    // Q2.30 Fixed-Point Constants (1.0 = 2^30 = 1073741824)
    localparam signed [63:0] FP_ONE         = 64'sd1073741824;
    localparam signed [63:0] INV_KQ_Q44     = 64'sd699051;      // round(2^44 / ((K+1)*q))
    localparam signed [63:0] Q_OVER_2PI_Q8  = 64'sd170891319;   // round((q / 2pi) * 2^8)

    // Precomputed Chebyshev Bessel/interpolant coefficients b_i (Q2.30)
    // c_sin (odd terms): b1=1057843907, b3=-67023348, b5=1197525, b7=-10087
    // c_cos (even terms): b0=732275420, b2=-331300754, b4=10046353, b6=-118549
    function signed [63:0] get_c_sin;
        input [2:0] deg;
        begin
            case (deg)
                3'd1:    get_c_sin =  64'sd1057843907;
                3'd3:    get_c_sin = -64'sd67023348;
                3'd5:    get_c_sin =  64'sd1197525;
                3'd7:    get_c_sin = -64'sd10087;
                default: get_c_sin =  64'sd0;
            endcase
        end
    endfunction

    function signed [63:0] get_c_cos;
        input [2:0] deg;
        begin
            case (deg)
                3'd0:    get_c_cos =  64'sd732275420;
                3'd2:    get_c_cos = -64'sd331300754;
                3'd4:    get_c_cos =  64'sd10046353;
                3'd6:    get_c_cos = -64'sd118549;
                default: get_c_cos =  64'sd0;
            endcase
        end
    endfunction

    localparam EM_IDLE   = 3'd0;
    localparam EM_NORM   = 3'd1;
    localparam EM_CHEB   = 3'd2;
    localparam EM_DOUBLE = 3'd3;
    localparam EM_SCALE  = 3'd4;

    reg [2:0]          state;
    reg [2:0]          deg_idx;
    reg [2:0]          dbl_idx;
    reg [9:0]          slot_idx_r;
    reg signed [31:0]  v_r;
    reg signed [63:0]  x_q;
    reg signed [63:0]  T_prev, T_curr;
    reg signed [63:0]  sv_acc, cv_acc;

    wire signed [63:0] two_x_T  = (64'sd2 * x_q * T_curr) >>> 30;
    wire signed [63:0] T_next   = two_x_T - T_prev;
    wire signed [63:0] sv_dbl   = (64'sd2 * sv_acc * cv_acc) >>> 30;
    wire signed [63:0] cv_dbl   = ((64'sd2 * cv_acc * cv_acc) >>> 30) - FP_ONE;
    wire signed [63:0] m_scaled = (sv_acc * Q_OVER_2PI_Q8 + (64'sd1 <<< 37)) >>> 38;

    always @(posedge clk) begin
        if (!rst_n) begin
            state        <= EM_IDLE;
            ready_in     <= 1'b1;
            m_eval_out   <= 32'sd0;
            slot_idx_out <= 10'd0;
            valid_out    <= 1'b0;
            deg_idx      <= 3'd0;
            dbl_idx      <= 3'd0;
            slot_idx_r   <= 10'd0;
            v_r          <= 32'sd0;
            x_q          <= 64'sd0;
            T_prev       <= 64'sd0;
            T_curr       <= 64'sd0;
            sv_acc       <= 64'sd0;
            cv_acc       <= 64'sd0;
        end else begin
            valid_out <= 1'b0;

            case (state)
                EM_IDLE: begin
                    ready_in <= 1'b1;
                    if (valid_in) begin
                        v_r        <= v_slot_in;
                        slot_idx_r <= slot_idx_in;
                        ready_in   <= 1'b0;
                        state      <= EM_NORM;
                    end
                end

                // Normalize x = v / ((K+1)*q) in Q2.30 (signed!)
                EM_NORM: begin
                    x_q     <= ($signed(v_r) * INV_KQ_Q44) >>> 14;
                    T_prev  <= FP_ONE;
                    deg_idx <= 3'd1;
                    state   <= EM_CHEB;
                end

                // Recursive Chebyshev T_i(x) evaluation for degrees 1..7
                EM_CHEB: begin
                    if (deg_idx == 3'd1) begin
                        T_curr <= x_q;
                        sv_acc <= get_c_sin(3'd0) + ((get_c_sin(3'd1) * x_q) >>> 30);
                        cv_acc <= get_c_cos(3'd0) + ((get_c_cos(3'd1) * x_q) >>> 30);
                        deg_idx <= 3'd2;
                    end else begin
                        T_prev <= T_curr;
                        T_curr <= T_next;
                        sv_acc <= sv_acc + ((get_c_sin(deg_idx) * T_next) >>> 30);
                        cv_acc <= cv_acc + ((get_c_cos(deg_idx) * T_next) >>> 30);
                        if (deg_idx == CHEB_D) begin
                            dbl_idx <= 3'd0;
                            state   <= EM_DOUBLE;
                        end else begin
                            deg_idx <= deg_idx + 3'd1;
                        end
                    end
                end

                // r = 5 double-angle steps
                EM_DOUBLE: begin
                    sv_acc <= sv_dbl;
                    cv_acc <= cv_dbl;
                    if (dbl_idx == DBL_ANGLE_R - 1) begin
                        state <= EM_SCALE;
                    end else begin
                        dbl_idx <= dbl_idx + 3'd1;
                    end
                end

                // Multiply by (q / 2pi) to recover m_eval ≈ m
                EM_SCALE: begin
                    m_eval_out   <= m_scaled[31:0];
                    slot_idx_out <= slot_idx_r;
                    valid_out    <= 1'b1;
                    ready_in     <= 1'b1;
                    state        <= EM_IDLE;
                end

                default: state <= EM_IDLE;
            endcase
        end
    end
endmodule
