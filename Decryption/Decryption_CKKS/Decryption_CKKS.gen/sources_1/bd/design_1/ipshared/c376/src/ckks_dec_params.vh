// =============================================================================
// File: ckks_dec_params.vh
// Project: CKKS Audio Decryption + Relinearization (Decryption_CKKS)
// Description: Exact CKKS Parameters matching Literature Survey & Encryption_CKKS
// =============================================================================
`ifndef CKKS_DEC_PARAMS_VH
`define CKKS_DEC_PARAMS_VH

`define CKKS_N          1024
`define CKKS_SCALE_BITS 15
`define CKKS_D_SCALE    64'd32768
`define CKKS_Q0_MOD     64'd4194304             // 2^22
`define CKKS_Q1_MOD     64'h0000002000000000    // 2^37
`define CKKS_Q1_MASK    64'h0000001FFFFFFFFF    // 2^37 - 1
`define CKKS_QL_MOD     64'h0010000000000000    // 2^52
`define CKKS_QL_MASK    64'h000FFFFFFFFFFFFF    // 2^52 - 1
`define CKKS_H_WEIGHT   8

`endif
