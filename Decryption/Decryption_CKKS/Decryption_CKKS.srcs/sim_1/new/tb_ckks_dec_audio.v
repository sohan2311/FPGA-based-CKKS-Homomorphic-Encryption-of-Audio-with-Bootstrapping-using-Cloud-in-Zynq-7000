`timescale 1ns / 1ps
`include "ckks_dec_params.vh"

module tb_ckks_dec_audio;
    reg clk;
    reg rst_n;
    reg [1:0] op_mode;
    reg in_valid;
    reg [63:0] D1_C1_in, D2_C2_in, D3_in;

    wire signed [31:0] M_signed_out;
    wire signed [15:0] X_dec_out;
    wire [9:0] coeff_idx_out;
    wire valid_out, frame_done_out;

    ckks_dec_top dut (
        .clk            (clk),
        .rst_n          (rst_n),
        .op_mode        (op_mode),
        .in_valid       (in_valid),
        .D1_C1_in       (D1_C1_in),
        .D2_C2_in       (D2_C2_in),
        .D3_in          (D3_in),
        .M_signed_out   (M_signed_out),
        .X_dec_out      (X_dec_out),
        .coeff_idx_out  (coeff_idx_out),
        .valid_out      (valid_out),
        .frame_done_out (frame_done_out)
    );

    always #5 clk = ~clk;

    integer fd_in, fd_out, rc, fr, idx, dec_cnt;
    reg [63:0] c1_v, c2_v;

    initial begin
        fd_in  = $fopen("rtl_cipher_hindi.txt", "r");
        fd_out = $fopen("rtl_dec_hindi_frame0.txt", "w");
        clk = 0; rst_n = 0; op_mode = 2'd0; in_valid = 0;
        D1_C1_in = 0; D2_C2_in = 0; D3_in = 0; dec_cnt = 0;

        #50; rst_n = 1; #20;

        while (!$feof(fd_in) && dec_cnt < 1024) begin
            rc = $fscanf(fd_in, "%d %d %h %h\n", fr, idx, c1_v, c2_v);
            if (rc == 4 && fr == 0) begin
                @(posedge clk);
                in_valid <= 1'b1;
                D1_C1_in <= c1_v;
                D2_C2_in <= c2_v;
                dec_cnt = dec_cnt + 1;
            end
        end
        @(posedge clk);
        in_valid <= 1'b0;

        wait(frame_done_out == 1'b1);
        #50;
        $display("[DEC TB] Decryption frame 0 complete!");
        $fclose(fd_in);
        $fclose(fd_out);
        $finish;
    end

    always @(posedge clk) begin
        if (valid_out) begin
            $fwrite(fd_out, "%0d %0d %0d\n", coeff_idx_out, M_signed_out, X_dec_out);
        end
    end
endmodule
