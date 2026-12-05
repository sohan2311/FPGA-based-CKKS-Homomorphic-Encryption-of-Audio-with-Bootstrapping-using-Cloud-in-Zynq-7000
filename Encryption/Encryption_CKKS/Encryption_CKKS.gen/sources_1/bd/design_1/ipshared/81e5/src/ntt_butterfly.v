`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Module Name: ntt_butterfly
// Description: 8-Stage Pipelined Cooley-Tukey NTT Butterfly Unit with Barrett Reduction
//////////////////////////////////////////////////////////////////////////////////
module ntt_butterfly #(
    parameter BIT_WIDTH = 32,
    parameter MODULUS   = 32'h7FFFFFFF
)(
    input  wire                 clk,
    input  wire                 rst_n,
    input  wire                 valid_in,
    input  wire [BIT_WIDTH-1:0] a_in,
    input  wire [BIT_WIDTH-1:0] b_in,
    input  wire [BIT_WIDTH-1:0] twiddle_in,
    output reg  [BIT_WIDTH-1:0] u_out,
    output reg  [BIT_WIDTH-1:0] v_out,
    output reg                  valid_out
);
    reg [BIT_WIDTH-1:0] a_in_r, b_in_r, tw_in_r;
    reg                 val_in_r;

    always @(posedge clk) begin
        if (!rst_n) begin
            a_in_r   <= {BIT_WIDTH{1'b0}};
            b_in_r   <= {BIT_WIDTH{1'b0}};
            tw_in_r  <= {BIT_WIDTH{1'b0}};
            val_in_r <= 1'b0;
        end else if (valid_in) begin
            a_in_r   <= a_in;
            b_in_r   <= b_in;
            tw_in_r  <= twiddle_in;
            val_in_r <= 1'b1;
        end else begin
            a_in_r   <= {BIT_WIDTH{1'b0}};
            b_in_r   <= {BIT_WIDTH{1'b0}};
            tw_in_r  <= {BIT_WIDTH{1'b0}};
            val_in_r <= 1'b0;
        end
    end

    reg [63:0]          wb_prod;
    reg [BIT_WIDTH-1:0] a_pipe_1;
    reg                 val_1;

    always @(posedge clk) begin
        if (!rst_n) begin
            wb_prod  <= 64'd0;
            a_pipe_1 <= {BIT_WIDTH{1'b0}};
            val_1    <= 1'b0;
        end else begin
            wb_prod  <= 64'd1 * b_in_r * tw_in_r;
            a_pipe_1 <= a_in_r;
            val_1    <= val_in_r;
        end
    end

    wire [BIT_WIDTH-1:0] wb_mod;
    barrett_reduction #(
        .BIT_WIDTH(BIT_WIDTH),
        .MODULUS(MODULUS)
    ) breduce (
        .clk(clk),
        .rst_n(rst_n),
        .a_in(wb_prod),
        .q_out(wb_mod)
    );

    reg [BIT_WIDTH-1:0] a_pipe_2, a_pipe_3, a_pipe_4, a_pipe_5;
    reg val_2, val_3, val_4, val_5;

    always @(posedge clk) begin
        if (!rst_n) begin
            a_pipe_2 <= 0; a_pipe_3 <= 0; a_pipe_4 <= 0; a_pipe_5 <= 0;
            val_2    <= 0; val_3    <= 0; val_4    <= 0; val_5    <= 0;
        end else begin
            a_pipe_2 <= a_pipe_1;
            a_pipe_3 <= a_pipe_2;
            a_pipe_4 <= a_pipe_3;
            a_pipe_5 <= a_pipe_4;
            val_2    <= val_1;
            val_3    <= val_2;
            val_4    <= val_3;
            val_5    <= val_4;
        end
    end

    reg [BIT_WIDTH:0] sum_raw, diff_raw;
    reg               val_6;

    always @(posedge clk) begin
        if (!rst_n) begin
            sum_raw  <= 0;
            diff_raw <= 0;
            val_6    <= 0;
        end else begin
            sum_raw  <= {1'b0, a_pipe_5} + {1'b0, wb_mod};
            diff_raw <= {1'b0, a_pipe_5} - {1'b0, wb_mod};
            val_6    <= val_5;
        end
    end

    always @(posedge clk) begin
        if (!rst_n) begin
            u_out     <= 0;
            v_out     <= 0;
            valid_out <= 0;
        end else begin
            u_out <= (sum_raw >= {1'b0, MODULUS}) ?
                     (sum_raw[BIT_WIDTH-1:0] - MODULUS) : sum_raw[BIT_WIDTH-1:0];
            v_out <= diff_raw[BIT_WIDTH] ?
                     (diff_raw[BIT_WIDTH-1:0] + MODULUS) : diff_raw[BIT_WIDTH-1:0];
            valid_out <= val_6;
        end
    end
endmodule
