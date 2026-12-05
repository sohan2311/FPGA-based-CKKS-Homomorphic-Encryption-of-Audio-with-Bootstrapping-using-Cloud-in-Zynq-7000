`timescale 1ns / 1ps
`include "ckks_dec_params.vh"

module ckks_dec_axi_wrapper (
    input  wire        s_axi_aclk,
    input  wire        s_axi_aresetn,
    input  wire [5:0]  s_axi_awaddr,
    input  wire        s_axi_awvalid,
    output reg         s_axi_awready,
    input  wire [31:0] s_axi_wdata,
    input  wire [3:0]  s_axi_wstrb,
    input  wire        s_axi_wvalid,
    output reg         s_axi_wready,
    output reg  [1:0]  s_axi_bresp,
    output reg         s_axi_bvalid,
    input  wire        s_axi_bready,
    input  wire [5:0]  s_axi_araddr,
    input  wire        s_axi_arvalid,
    output reg         s_axi_arready,
    output reg  [31:0] s_axi_rdata,
    output reg  [1:0]  s_axi_rresp,
    output reg         s_axi_rvalid,
    input  wire        s_axi_rready
);
    reg [31:0] reg_control;
    reg [31:0] reg_c1_lo, reg_c1_hi, reg_c2_lo, reg_c2_hi, reg_d3_lo, reg_d3_hi;
    reg [9:0]  reg_rd_idx;
    reg        push_pulse;

    wire signed [31:0] m_signed_w;
    wire signed [15:0] x_dec_w;
    wire [9:0]         coeff_idx_w;
    wire               valid_w, frame_done_w;

    reg        frame_done_latched;
    reg [10:0] dec_cnt;

    wire [63:0] out_rd;
    ckks_poly_mem64 #(.DEPTH(1024), .ADDR_W(10)) u_dec_out_buf (
        .clk(s_axi_aclk),
        .we(valid_w),
        .addr(valid_w ? coeff_idx_w : reg_rd_idx),
        .din({{16{x_dec_w[15]}}, x_dec_w, m_signed_w}),
        .dout(out_rd)
    );

    always @(posedge s_axi_aclk) begin
        if (!s_axi_aresetn) begin
            s_axi_awready <= 0; s_axi_wready <= 0; s_axi_bvalid <= 0; s_axi_bresp <= 0;
            reg_control   <= 32'd0;
            reg_c1_lo <= 0; reg_c1_hi <= 0; reg_c2_lo <= 0; reg_c2_hi <= 0; reg_d3_lo <= 0; reg_d3_hi <= 0;
            reg_rd_idx <= 10'd0;
            push_pulse <= 1'b0;
        end else begin
            push_pulse    <= 1'b0;
            s_axi_awready <= ~s_axi_awready & s_axi_awvalid & s_axi_wvalid;
            s_axi_wready  <= ~s_axi_wready & s_axi_wvalid & s_axi_awvalid;
            s_axi_bvalid  <= s_axi_awready & s_axi_wready & ~s_axi_bvalid;

            if (s_axi_awready & s_axi_wready) begin
                case (s_axi_awaddr[5:2])
                    4'd0: reg_control <= s_axi_wdata;
                    4'd2: reg_c1_lo   <= s_axi_wdata;
                    4'd3: reg_c1_hi   <= s_axi_wdata;
                    4'd4: reg_c2_lo   <= s_axi_wdata;
                    4'd5: begin
                        reg_c2_hi <= s_axi_wdata;
                        if (reg_control[1:0] != 2'd2) push_pulse <= 1'b1;
                    end
                    4'd6: reg_d3_lo   <= s_axi_wdata;
                    4'd7: begin
                        reg_d3_hi <= s_axi_wdata;
                        if (reg_control[1:0] == 2'd2) push_pulse <= 1'b1;
                    end
                    4'd8: reg_rd_idx  <= s_axi_wdata[9:0];
                    default: ;
                endcase
            end
            if (s_axi_bready & s_axi_bvalid) s_axi_bvalid <= 1'b0;
        end
    end

    always @(posedge s_axi_aclk) begin
        if (!s_axi_aresetn) begin
            frame_done_latched <= 1'b0;
            dec_cnt            <= 11'd0;
        end else begin
            if (s_axi_awready && s_axi_wready && (s_axi_awaddr[5:2] == 4'd0) && s_axi_wdata[2]) begin
                frame_done_latched <= 1'b0;
                dec_cnt            <= 11'd0;
            end
            if (valid_w)      dec_cnt <= dec_cnt + 11'd1;
            if (frame_done_w) frame_done_latched <= 1'b1;
        end
    end

    always @(posedge s_axi_aclk) begin
        if (!s_axi_aresetn) begin
            s_axi_arready <= 0; s_axi_rvalid <= 0; s_axi_rresp <= 0; s_axi_rdata <= 0;
        end else begin
            s_axi_arready <= ~s_axi_arready & s_axi_arvalid;
            s_axi_rvalid  <= s_axi_arready & ~s_axi_rvalid;
            if (s_axi_arready) begin
                case (s_axi_araddr[5:2])
                    4'd0:  s_axi_rdata <= reg_control;
                    4'd1:  s_axi_rdata <= {20'd0, dec_cnt, frame_done_latched};
                    4'd8:  s_axi_rdata <= {22'd0, reg_rd_idx};
                    4'd9:  s_axi_rdata <= out_rd[31:0];
                    4'd10: s_axi_rdata <= out_rd[63:32];
                    default: s_axi_rdata <= 32'd0;
                endcase
            end
            if (s_axi_rready & s_axi_rvalid) s_axi_rvalid <= 1'b0;
        end
    end

    ckks_dec_top u_dec_core (
        .clk            (s_axi_aclk),
        .rst_n          (s_axi_aresetn),
        .op_mode        (reg_control[1:0]),
        .in_valid       (push_pulse),
        .D1_C1_in       ({reg_c1_hi, reg_c1_lo}),
        .D2_C2_in       ({reg_c2_hi, reg_c2_lo}),
        .D3_in          ({reg_d3_hi, reg_d3_lo}),
        .M_signed_out   (m_signed_w),
        .X_dec_out      (x_dec_w),
        .coeff_idx_out  (coeff_idx_w),
        .valid_out      (valid_w),
        .frame_done_out (frame_done_w)
    );
endmodule
