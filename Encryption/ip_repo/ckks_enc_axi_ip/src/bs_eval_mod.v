`timescale 1ns / 1ps
`include "ckks_params.vh"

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

    localparam signed [33:0] FP_ONE        = 34'sd1073741824;
    localparam signed [31:0] INV_KQ_Q44    = 32'sd699051;
    localparam signed [31:0] Q_OVER_2PI_Q8 = 32'sd170891319;

    function signed [33:0] get_c_sin;
        input [2:0] deg;
        begin
            case (deg)
                3'd1:    get_c_sin =  34'sd1057843907;
                3'd3:    get_c_sin = -34'sd67023348;
                3'd5:    get_c_sin =  34'sd1197525;
                3'd7:    get_c_sin = -34'sd10087;
                default: get_c_sin =  34'sd0;
            endcase
        end
    endfunction

    function signed [33:0] get_c_cos;
        input [2:0] deg;
        begin
            case (deg)
                3'd0:    get_c_cos =  34'sd732275420;
                3'd2:    get_c_cos = -34'sd331300754;
                3'd4:    get_c_cos =  34'sd10046353;
                3'd6:    get_c_cos = -34'sd118549;
                default: get_c_cos =  34'sd0;
            endcase
        end
    endfunction

    localparam EM_IDLE   = 3'd0;
    localparam EM_NORM   = 3'd1;
    localparam EM_CHEB   = 3'd2;
    localparam EM_DOUBLE = 3'd3;
    localparam EM_SCALE1 = 3'd4;
    localparam EM_SCALE2 = 3'd5;

    reg [2:0]          state;
    reg [2:0]          deg_idx;
    reg [2:0]          dbl_idx;
    reg [9:0]          slot_idx_r;
    reg signed [31:0]  v_r;
    reg signed [33:0]  x_q;
    reg signed [33:0]  T_prev, T_curr;
    reg signed [33:0]  sv_acc, cv_acc;
    reg signed [63:0]  scale_prod_r;

    wire signed [67:0] norm_prod = $signed(v_r) * $signed(INV_KQ_Q44);
    wire signed [67:0] cheb_xT   = $signed(x_q) * $signed(T_curr);
    wire signed [67:0] cheb_sinp = $signed(get_c_sin(deg_idx)) * $signed(T_curr);
    wire signed [67:0] cheb_cosp = $signed(get_c_cos(deg_idx)) * $signed(T_curr);
    wire signed [67:0] dbl_sinp  = $signed(sv_acc) * $signed(cv_acc);
    wire signed [67:0] dbl_cosp  = $signed(cv_acc) * $signed(cv_acc);

    wire signed [33:0] T_next = $signed(cheb_xT >>> 29) - T_prev;
    wire signed [33:0] sv_dbl = $signed(dbl_sinp >>> 29);
    wire signed [33:0] cv_dbl = $signed(dbl_cosp >>> 29) - FP_ONE;
    wire signed [63:0] m_scaled = (scale_prod_r + (64'sd1 <<< 37)) >>> 38;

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
            x_q          <= 34'sd0;
            T_prev       <= 34'sd0;
            T_curr       <= 34'sd0;
            sv_acc       <= 34'sd0;
            cv_acc       <= 34'sd0;
            scale_prod_r <= 64'sd0;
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

                EM_NORM: begin
                    x_q     <= norm_prod >>> 14;
                    T_prev  <= FP_ONE;
                    T_curr  <= norm_prod >>> 14;
                    sv_acc  <= get_c_sin(3'd0);
                    cv_acc  <= get_c_cos(3'd0);
                    deg_idx <= 3'd1;
                    state   <= EM_CHEB;
                end

                EM_CHEB: begin
                    sv_acc <= sv_acc + $signed(cheb_sinp >>> 30);
                    cv_acc <= cv_acc + $signed(cheb_cosp >>> 30);
                    T_prev <= T_curr;
                    T_curr <= T_next;

                    if (deg_idx == CHEB_D) begin
                        dbl_idx <= 3'd0;
                        state   <= EM_DOUBLE;
                    end else begin
                        deg_idx <= deg_idx + 3'd1;
                    end
                end

                EM_DOUBLE: begin
                    sv_acc <= sv_dbl;
                    cv_acc <= cv_dbl;
                    if (dbl_idx == DBL_ANGLE_R - 1) begin
                        state <= EM_SCALE1;
                    end else begin
                        dbl_idx <= dbl_idx + 3'd1;
                    end
                end

                EM_SCALE1: begin
                    scale_prod_r <= $signed(sv_acc) * $signed(Q_OVER_2PI_Q8);
                    state        <= EM_SCALE2;
                end

                EM_SCALE2: begin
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
