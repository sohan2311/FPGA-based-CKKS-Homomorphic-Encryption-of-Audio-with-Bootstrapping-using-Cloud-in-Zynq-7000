`ifndef CKKS_PARAMS_VH
`define CKKS_PARAMS_VH

`define CKKS_N            1024
`define CKKS_LOG2_N       10
`define CKKS_S_SLOTS      512
`define CKKS_SCALE_BITS   15
`define CKKS_D_SCALE      64'd32768

`define CKKS_L_LEVELS     2
`define CKKS_Q0_BITS      22
`define CKKS_Q0_MOD       64'd4194304
`define CKKS_QL_BITS      52
`define CKKS_QL_MOD       64'h0010000000000000
`define CKKS_QL_MASK      64'h000FFFFFFFFFFFFF

`define CKKS_H_WEIGHT     8
`define CKKS_K_WRAP       5

`define CKKS_CHEB_DEG_D   7
`define CKKS_DBL_ANGLE_R  5

`define CKKS_NTT_MOD      32'h7FFFFFFF

`define BS_STAGE_IDLE          3'd0
`define BS_STAGE_MOD_RAISE     3'd1
`define BS_STAGE_COEFF_TO_SLOT 3'd2
`define BS_STAGE_EVAL_MOD      3'd3
`define BS_STAGE_SLOT_TO_COEFF 3'd4
`define BS_STAGE_DONE          3'd5

`endif
