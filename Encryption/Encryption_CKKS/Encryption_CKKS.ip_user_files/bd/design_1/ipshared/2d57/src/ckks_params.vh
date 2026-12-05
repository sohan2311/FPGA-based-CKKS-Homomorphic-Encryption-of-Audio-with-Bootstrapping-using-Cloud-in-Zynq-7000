// =============================================================================
// File: ckks_params.vh
// Project: CKKS Audio Encryption + 4-Stage Bootstrapping (Encryption_CKKS)
// Description: Exact CKKS Parameters & Constants matching Literature Survey:
//              - CKKS_flow_architechture_literature_survey.pdf (Tables 1, 3, 4)
//              - CKKS Bootstrapping.pdf (Chebyshev EvalMod & Linear Transforms)
// =============================================================================
`ifndef CKKS_PARAMS_VH
`define CKKS_PARAMS_VH

// Ring & Encoding Parameters (Literature Survey Table 1 & Section 2)
`define CKKS_N            1024                  // Ring dimension N
`define CKKS_LOG2_N       10                    // log2(N)
`define CKKS_S_SLOTS      512                   // s = N/2 slots
`define CKKS_SCALE_BITS   15                    // D = 2^15 = 32768
`define CKKS_D_SCALE      64'd32768             // Scaling factor D

// Modulus Chain Q_i = Q_0 * D^i  (Eq. 1)
`define CKKS_L_LEVELS     2                     // Top computational level L = 2
`define CKKS_Q0_BITS      22                    // Level-0 modulus bit width
`define CKKS_Q0_MOD       64'd4194304           // q = Q_0 = 2^22
`define CKKS_QL_BITS      52                    // Top-level modulus bit width
`define CKKS_QL_MOD       64'h0010000000000000  // Q = Q_L = Q_0 * D^2 = 2^52
`define CKKS_QL_MASK      64'h000FFFFFFFFFFFFF  // (2^52 - 1) for exact mod Q_L

// Key & Noise Bounds (Literature Survey Section 3, 4, 8.1)
`define CKKS_H_WEIGHT     8                     // Hamming weight h of S and U
`define CKKS_K_WRAP       5                     // K = ceil((h + 1)/2) = 5

// Bootstrapping EvalMod Parameters (Table 3 & CKKS Bootstrapping.pdf)
`define CKKS_CHEB_DEG_D   7                     // Chebyshev polynomial degree d = 7
`define CKKS_DBL_ANGLE_R  5                     // Double-angle steps r = 5

// NTT / HE-ALU Prime Modulus (31-bit Mersenne, matching CKKS_Image_2)
`define CKKS_NTT_MOD      32'h7FFFFFFF          // 2^31 - 1

// Bootstrapping Stage Enumeration (Section 8.2, Eq. 20)
`define BS_STAGE_IDLE          3'd0
`define BS_STAGE_MOD_RAISE     3'd1
`define BS_STAGE_COEFF_TO_SLOT 3'd2
`define BS_STAGE_EVAL_MOD      3'd3
`define BS_STAGE_SLOT_TO_COEFF 3'd4
`define BS_STAGE_DONE          3'd5

`endif
