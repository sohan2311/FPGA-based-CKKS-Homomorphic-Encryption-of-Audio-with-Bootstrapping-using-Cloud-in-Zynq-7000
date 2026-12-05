`timescale 1ns / 1ps
`include "ckks_params.vh"
`include "sim_lang_cfg.vh"

`ifndef AUDIO_MEM_MACRO
`define AUDIO_MEM_MACRO "audio_hindi.mem"
`endif
`ifndef OUT_CIPHER_MACRO
`define OUT_CIPHER_MACRO "rtl_cipher_hindi.txt"
`endif
`ifndef OUT_BOOT_MACRO
`define OUT_BOOT_MACRO "rtl_boot_hindi.txt"
`endif

module tb_ckks_enc_audio;
    reg clk;
    reg rst_n;
    reg start_enc;
    reg bram_mode;
    reg stream_valid_in;
    reg signed [15:0] X_in;
    reg [31:0] base_seed;

    wire [63:0] C1_out, C2_out;
    wire [9:0]  coeff_idx_out;
    wire [5:0]  frame_idx_out;
    wire        c_valid_out, frame_done_out, enc_all_done;
    wire signed [31:0] M_signed_dbg;
    wire signed [2:0]  E1_dbg, E2_dbg;

    reg                     start_bs;
    reg                     bs_valid_in;
    reg [`CKKS_Q0_BITS-1:0] C1_l0_in, C2_l0_in;
    reg signed [31:0]       v_l0_in;
    reg [9:0]               bs_coeff_idx_in;
    wire [2:0]              bs_stage;
    wire [63:0]             C1_boot_out, C2_boot_out;
    wire signed [31:0]      m_boot_out;
    wire [9:0]              bs_coeff_idx_out;
    wire                    bs_valid_out, bs_done_out;

    ckks_enc_top #(
        .N_RING      (`CKKS_N),
        .NUM_FRAMES  (40),
        .AUDIO_DEPTH (40960),
        .Q0_BITS     (`CKKS_Q0_BITS),
        .AUDIO_MEM   (`AUDIO_MEM_MACRO),
        .PK_A_FILE   ("pk_a.mem"),
        .PK_B_FILE   ("pk_b.mem")
    ) dut (
        .clk             (clk),
        .rst_n           (rst_n),
        .start_enc       (start_enc),
        .bram_mode       (bram_mode),
        .stream_valid_in (stream_valid_in),
        .X_in            (X_in),
        .base_seed       (base_seed),
        .C1_out          (C1_out),
        .C2_out          (C2_out),
        .coeff_idx_out   (coeff_idx_out),
        .frame_idx_out   (frame_idx_out),
        .c_valid_out     (c_valid_out),
        .frame_done_out  (frame_done_out),
        .enc_all_done    (enc_all_done),
        .M_signed_dbg    (M_signed_dbg),
        .E1_dbg          (E1_dbg),
        .E2_dbg          (E2_dbg),
        .start_bs        (start_bs),
        .bs_valid_in     (bs_valid_in),
        .C1_l0_in        (C1_l0_in),
        .C2_l0_in        (C2_l0_in),
        .v_l0_in         (v_l0_in),
        .bs_coeff_idx_in (bs_coeff_idx_in),
        .bs_stage        (bs_stage),
        .C1_boot_out     (C1_boot_out),
        .C2_boot_out     (C2_boot_out),
        .m_boot_out      (m_boot_out),
        .bs_coeff_idx_out(bs_coeff_idx_out),
        .bs_valid_out    (bs_valid_out),
        .bs_done_out     (bs_done_out)
    );

    always #5 clk = ~clk;

    integer fd_cipher, fd_boot;
    integer cipher_cnt, boot_cnt;
    integer i;
    reg [15:0] audio_ref [0:40959];
    reg signed [15:0] samp_s;
    integer k_wrap_val;
    integer m_val;
    reg [2:0] prev_bs_stage;
    reg seen_s1, seen_s2, seen_s3, seen_s4;

    initial begin
        $readmemh(`AUDIO_MEM_MACRO, audio_ref);
        fd_cipher = $fopen(`OUT_CIPHER_MACRO, "w");
        fd_boot   = $fopen(`OUT_BOOT_MACRO, "w");

        clk             = 1'b0;
        rst_n           = 1'b0;
        start_enc       = 1'b0;
        bram_mode       = 1'b1;
        stream_valid_in = 1'b0;
        X_in            = 16'sd0;
        base_seed       = 32'h2026_1202;
        start_bs        = 1'b0;
        bs_valid_in     = 1'b0;
        C1_l0_in        = 22'd0;
        C2_l0_in        = 22'd0;
        v_l0_in         = 32'sd0;
        bs_coeff_idx_in = 10'd0;
        cipher_cnt      = 0;
        boot_cnt        = 0;
        prev_bs_stage   = `BS_STAGE_IDLE;
        seen_s1 = 0; seen_s2 = 0; seen_s3 = 0; seen_s4 = 0;

        #50;
        rst_n = 1'b1;
        #20;

        $display("[TB] Starting 5s Audio CKKS Encryption: %s", `AUDIO_MEM_MACRO);
        @(posedge clk);
        start_enc <= 1'b1;
        @(posedge clk);
        start_enc <= 1'b0;

        wait(enc_all_done == 1'b1);
        @(posedge clk);
        $display("[TB] Encryption complete: %0d ciphertext pairs (C1, C2) generated.", cipher_cnt);

        $display("[TB] Starting 4-Stage Bootstrapping: ModRaise -> CoeffToSlot -> EvalMod -> SlotToCoeff");
        @(posedge clk);
        start_bs <= 1'b1;
        @(posedge clk);
        start_bs <= 1'b0;

        for (i = 0; i < `CKKS_N; i = i + 1) begin
            @(posedge clk);
            samp_s          = audio_ref[i];
            m_val           = samp_s;
            k_wrap_val      = ((i % 11) - 5);
            bs_valid_in     <= 1'b1;
            C1_l0_in        <= m_val[21:0] ^ 22'h15A5A5;
            C2_l0_in        <= (i * 17) & 22'h3FFFFF;
            v_l0_in         <= m_val + (k_wrap_val * 4194304);
            bs_coeff_idx_in <= i[9:0];
        end
        @(posedge clk);
        bs_valid_in <= 1'b0;

        wait(bs_done_out == 1'b1);
        #50;

        $display("[TB] Bootstrapping complete: %0d refreshed coeffs. Stages observed: S1=%0d S2=%0d S3=%0d S4=%0d",
                 boot_cnt, seen_s1, seen_s2, seen_s3, seen_s4);

        $fclose(fd_cipher);
        $fclose(fd_boot);
        $finish;
    end

    always @(posedge clk) begin
        if (c_valid_out) begin
            $fwrite(fd_cipher, "%0d %0d %016h %016h\n", frame_idx_out, coeff_idx_out, C1_out, C2_out);
            cipher_cnt = cipher_cnt + 1;
        end
        if (bs_valid_out) begin
            $fwrite(fd_boot, "%0d %0d %016h %016h\n", bs_coeff_idx_out, m_boot_out, C1_boot_out, C2_boot_out);
            boot_cnt = boot_cnt + 1;
        end
        if (bs_stage !== prev_bs_stage) begin
            case (bs_stage)
                `BS_STAGE_MOD_RAISE:     begin seen_s1 = 1; $display("[TB][BS] Stage 1: ModRaise (q -> Q_L)"); end
                `BS_STAGE_COEFF_TO_SLOT: begin seen_s2 = 1; $display("[TB][BS] Stage 2: CoeffToSlot"); end
                `BS_STAGE_EVAL_MOD:      begin seen_s3 = 1; $display("[TB][BS] Stage 3: EvalMod (Chebyshev + Double-Angle)"); end
                `BS_STAGE_SLOT_TO_COEFF: begin seen_s4 = 1; $display("[TB][BS] Stage 4: SlotToCoeff"); end
                `BS_STAGE_DONE:          $display("[TB][BS] Bootstrapping Refreshed Ciphertext Ready!");
            endcase
            prev_bs_stage = bs_stage;
        end
    end
endmodule
