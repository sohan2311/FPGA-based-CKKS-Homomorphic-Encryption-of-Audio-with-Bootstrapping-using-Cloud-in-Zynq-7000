# FPGA-based Hardware-Accelerated CKKS Homomorphic Encryption of Audio Signal with Bootstrapping using Cloud in Zynq-7000

[![Literature Survey](https://img.shields.io/badge/Survey-CKKS_Literature_Survey.pdf-blueviolet.svg)](./docs/CKKS_flow_architechture_literature_survey.pdf)
[![Handwritten Notes](https://img.shields.io/badge/Notes-CKKS_Bootstrapping.pdf-9cf.svg)](./docs/CKKS_Bootstrapping.pdf)
[![EDA Tool](https://img.shields.io/badge/EDA-AMD%20Vivado%202025.2-blue.svg)](https://www.xilinx.com/products/design-tools/vivado.html)
[![Target Device](https://img.shields.io/badge/FPGA-Zynq--7000%20xc7z020clg484--1-green.svg)](https://digilent.com/reference/programmable-logic/zedboard/start)
[![Clock](https://img.shields.io/badge/PL%20Clock-50%20MHz%20(0%20Violations)-orange.svg)](./reports/encryption/impl_timing_summary_routed.rpt)
[![DRC Signoff](https://img.shields.io/badge/DRC%20Errors-0%20Errors-success.svg)](./reports/decryption/impl_drc_routed.rpt)
[![Audio Verified](https://img.shields.io/badge/Silicon%20Verified-10%20Indian%20Languages%20(40%2C960%20pts)-brightgreen.svg)](./Encryption/results/live_fpga_hardware_results.json)
[![FHE Mult Accuracy](https://img.shields.io/badge/FHE.Mult%20Decrypt-HW--vs--SW%20Diff%20%3D%200-brightgreen.svg)](./Encryption/results/live_fpga_hardware_results.json)

A complete, end-to-end **hardware–cloud–hardware Cheon–Kim–Kim–Song (CKKS) Approximate Homomorphic Encryption SoC** for 5-second speech audio across **10 Indian languages**, designed, simulated, synthesized, implemented, and silicon-verified on the **Digilent ZedBoard (`xc7z020clg484-1`)** using **AMD Vivado 2025.2**, **AXI4-Lite custom IP cores**, **4-stage hardware Bootstrapping**, **ThingSpeak Cloud MATLAB Analysis (`FHE.Add` & `FHE.Mult`)**, and **Hardware Relinearization (`RELIN`) + Rescaling**.

Every Verilog/Header (`*.v`, `*.vh`), Python (`*.py`), C (`*.c`), MATLAB (`*.m`), Tcl (`*.tcl`), and Constraint (`*.xdc`) source file is packaged cleanly alongside openable Vivado 2025.2 projects ([`Encryption_CKKS.xpr`](./Encryption/Encryption_CKKS/Encryption_CKKS.xpr) and [`Decryption_CKKS.xpr`](./Decryption/Decryption_CKKS/Decryption_CKKS.xpr)), full behavioral simulation worksets, bitstreams, hardware handoff files (`.xsa`), synthesis/implementation reports, 10-language audio waveforms, literature survey PDF, and handwritten bootstrapping notes.

---

## Table of Contents

1. [Project Highlights & Key Specifications](#1-project-highlights--key-specifications)
2. [Client–Cloud–Client System & SoC Block Architecture](#2-clientcloudclient-system--soc-block-architecture)
3. [Complete Hardware RTL Architecture (Gates, MUXes, LFSR, NTT, Bootstrapping & RELIN)](#3-complete-hardware-rtl-architecture-gates-muxes-lfsr-ntt-bootstrapping--relin)
   - [3.1 Encryption & 4-Stage Bootstrapping (`Encryption_CKKS`)](#31-encryption--4-stage-bootstrapping-encryption_ckks)
   - [3.2 Arithmetic Kernels & Decryption + Relinearization (`Decryption_CKKS`)](#32-arithmetic-kernels--decryption--relinearization-decryption_ckks)
   - [3.3 Mathematical Formulation & AXI4-Lite Register Map (`0x4000_0000`)](#33-mathematical-formulation--axi4-lite-register-map-0x4000_0000)
4. [Vivado Synthesis & Implementation Results (Data Blocks & Reports)](#4-vivado-synthesis--implementation-results-data-blocks--reports)
   - [4.1 Master Sign-Off Data Blocks (`Encryption_CKKS` & `Decryption_CKKS`)](#41-master-sign-off-data-blocks-encryption_ckks--decryption_ckks)
   - [4.2 Side-by-Side Resource, Timing & Power Comparison](#42-side-by-side-resource-timing--power-comparison)
   - [4.3 Thermal Margin & Raw Implementation Reports](#43-thermal-margin--raw-implementation-reports)
5. [10-Language Indian Audio RTL Simulation & Plaintext-vs-Ciphertext Analysis](#5-10-language-indian-audio-rtl-simulation--plaintext-vs-ciphertext-analysis)
6. [Cloud Homomorphic Operations (`FHE.Add` / `FHE.Mult`) & Live ZedBoard Silicon Verification](#6-cloud-homomorphic-operations-fheadd--fhemult--live-zedboard-silicon-verification)
7. [Documentation, Literature Survey & Handwritten Research Notes](#7-documentation-literature-survey--handwritten-research-notes)
8. [Repository File Hierarchy](#8-repository-file-hierarchy)
9. [Vivado GUI Simulation, Rebuild & Silicon Replication Guide](#9-vivado-gui-simulation-rebuild--silicon-replication-guide)
10. [Acknowledgements](#10-acknowledgements)
11. [Author Information](#11-author-information)

---

## 1. Project Highlights & Key Specifications

| Parameter / Subsystem | Specification / Verified Value |
| :--- | :--- |
| **Target SoC & Board** | AMD/Xilinx Zynq-7000 AP SoC (`xc7z020clg484-1`) — Digilent ZedBoard |
| **Design & Simulation Suite** | AMD Vivado Design Suite **2025.2** (Behavioral `xsim`, Block Design IP Integrator, Out-of-Context IP Packager) |
| **Polynomial Ring & Slots** | $R = \mathbb{Z}[X]/(X^N + 1)$, Ring Dimension $N = 1024$, Slots $s = N/2 = 512$ |
| **Scaling Factor ($D$) & Modulus Chain** | $D = 2^{15} = 32768$, $Q_0 = 2^{22}$, $Q_1 = Q_0 \cdot D = 2^{37}$, $Q_L = Q_0 \cdot D^2 = 2^{52}$, $W = 2^{52}$ |
| **Secret / Ephemeral Key Weight** | Sparse ternary $S(X), U(X) \in \{0, \pm 1\}^N$ with Hamming weight $h = 8$, wrap bound $K_{\text{wrap}} = \lceil (h+1)/2 \rceil = 5$ |
| **Bootstrapping Pipeline Stages** | 4 hardware stages: `bs_mod_raise` $\to$ `bs_coeff_to_slot` $\to$ `bs_eval_mod` (Chebyshev $d=7$, Double-Angle $r=5$) $\to$ `bs_slot_to_coeff` |
| **Audio Dataset Coverage** | 10 Indian Languages (`Bengali`, `Gujarati`, `Hindi`, `Kannada`, `Malayalam`, `Marathi`, `Punjabi`, `Tamil`, `Telugu`, `Urdu`), 5.0 s @ 8,192 Hz (`40,960` samples = `40 × 1024` frames each) |
| **AXI4-Lite Base Address & Clock** | `0x4000_0000` (64 KB range) on `M_AXI_GP0`, `clk_fpga_0 = 50.000 MHz` (`20.000 ns` period) |
| **Encryption Timing Closure** | **WNS = `+3.463 ns`**, **TNS = `0.000 ns`** (`0 / 7,380` failing endpoints), **WHS = `+0.037 ns`** |
| **Decryption Timing Closure** | **WNS = `+9.151 ns`**, **TNS = `0.000 ns`** (`0 / 4,556` failing endpoints), **WHS = `+0.034 ns`** |
| **Power & Thermal Headroom** | Enc: **`1.775 W`** (`T_J = 45.5 °C`, Margin `39.5 °C`); Dec: **`1.729 W`** (`T_J = 44.9 °C`, Margin `40.1 °C`) |
| **Sign-Off Status** | **0 Synthesis/Impl Errors**, **0 DRC Errors**, Bitstreams & `.xsa` Generated |
| **Live Silicon + Cloud Verification** | 10-language Enc (`MaxErr ≤ 12`), 4-Stage Boot (`bs_stages_seen = 0xF`), Cloud `FHE.Add` (`68.27 dB`), Cloud `FHE.Mul` (`HW-vs-SW Diff = 0`) |

---

## 2. Client–Cloud–Client System & SoC Block Architecture

The overall platform mirrors the **client–cloud–client homomorphic computation paradigm** where raw audio plaintexts and the sparse secret key $S(X)$ never leave trusted client hardware, while the public evaluation cloud performs encrypted arithmetic directly over 52-bit ciphertexts.

### Figure 1: End-to-End FPGA–Cloud Interaction for Addition, Multiplication & 4-Stage Bootstrapping

![Client Cloud Client Block Architecture](./images/architecture/ckks_cloud_interaction_block_diagram.png)

### Figure 2: Zynq-7000 PS7 – AXI4-Lite Slave Wrapper & System Architecture

![System and AXI4-Lite SoC Architecture](./images/architecture/ckks_system_and_soc_block_diagram.png)

1. **Client Host PC (`Python 3.12`)**: Extracts the centered 5.0-second speech clip (index `500/1000`, resampled to `8,192 Hz`, `40,960` signed 16-bit PCM samples) across 10 languages ([`prepare_audio_datasets.py`](./Encryption/scripts/prepare_audio_datasets.py)) and deterministically synthesizes $S(X), P=(B, A), K_{\text{eval}}$ ([`generate_ckks_keys.py`](./Encryption/scripts/generate_ckks_keys.py)).
2. **ZedBoard #1 — `Encryption_CKKS` (`ckks_enc_axi_ip`)**: Accepts either internal standalone BRAM audio (`audio_<lang>.mem`, 40 frames) or AXI4-Lite sample streams, executes fixed-point encoding, sparse RLWE encryption mod $Q_L = 2^{52}$, and explicit 4-stage hardware bootstrapping.
3. **MathWorks ThingSpeak Cloud Server**: Receives `Enc(X1) = (C1_x, C2_x)` and `Enc(X2) = (C1_y, C2_y)` on Channel **`CKKS_ENC_Inputs`** (`3606595`), triggers a **React** event **On Data Insertion** to invoke **MATLAB Analysis** [`thingspeak_ckks_cloud_ops.m`](./Encryption/cloud/thingspeak_ckks_cloud_ops.m), and publishes `C_add` and degree-2 raw product `(D1, D2, D3)` to Channel **`CKKS_Cloud_Results`** (`3606603`).
4. **ZedBoard #2 — `Decryption_CKKS` (`ckks_dec_axi_ip`)**: Selects via `op_mode[1:0]` whether to bypass `FHE.Add` ciphertexts (`Q_L` / `Q_1`) or run 2-pass hardware relinearization + signed rescaling (`/ D`) before decrypting $M' = C_1 + C_2 \cdot S \pmod{Q_i}$ and reconstructing 16-bit PCM speech.

---

## 3. Complete Hardware RTL Architecture (Gates, MUXes, LFSR, NTT, Bootstrapping & RELIN)

Every hardware module is documented cleanly down to logic gates (`XOR`, `AND`, `NOT`), `2:1`/`3:1`/`16:1` multiplexers, clock-driven flip-flop pipelines, comparators, modular adders/subtractors, DSP multipliers, and dual-port 64-bit BRAM arrays.

### 3.1 Encryption & 4-Stage Bootstrapping (`Encryption_CKKS`)

![Gate and MUX Level Architecture of Encryption and 4-Stage Bootstrapping](./images/architecture/ckks_encryption_and_bootstrap_architecture.png)

* **Audio Source Selection & Fixed-Point Encoder ([`ckks_enc_top.v`](./Encryption/Encryption_CKKS/Encryption_CKKS.srcs/sources_1/new/ckks_enc_top.v), [`ckks_encoder.v`](./Encryption/Encryption_CKKS/Encryption_CKKS.srcs/sources_1/new/ckks_encoder.v), [`ckks_audio_bram.v`](./Encryption/Encryption_CKKS/Encryption_CKKS.srcs/sources_1/new/ckks_audio_bram.v))**: A `bram_mode` `2:1 MUX` arbitrates between the `40,960 × 16-bit` audio BRAM and the live AXI stream `X_in[15:0]`. `ckks_encoder` sign-extends the 16-bit PCM sample to 64 bits and left-shifts by `15` (`D = 2^{15}`), masking to 52 bits (`u_m_buf`).
* **32-Bit LFSR PRNG & Ternary Error Sampler ([`ckks_encryptor.v`](./Encryption/Encryption_CKKS/Encryption_CKKS.srcs/sources_1/new/ckks_encryptor.v))**: A 32-bit Galois/Fibonacci feedback shift register with cascaded `XOR` gates (`lfsr[31] ^ lfsr[21] ^ lfsr[1] ^ lfsr[0]`) and a seed `2:1 MUX` generates `h = 8` ephemeral sparse taps `(U_idx[0..7], U_sign[0..7])` plus ternary Gaussian-approximation errors $E_1, E_2 \in \{0, +1, Q_L-1\}$.
* **Negacyclic Address & Sign Datapath ([`ckks_encryptor.v`](./Encryption/Encryption_CKKS/Encryption_CKKS.srcs/sources_1/new/ckks_encryptor.v), [`ckks_poly_mem64.v`](./Encryption/Encryption_CKKS/Encryption_CKKS.srcs/sources_1/new/ckks_poly_mem64.v))**: For coefficient index `n_idx` and tap `U_idx[k]`, comparator `n_idx < U_idx` drives a `2:1 MUX` between `n_idx - U_idx` and wrapped `N + n_idx - U_idx`. Wrapped negacyclic sign reversal feeds an **`XOR` gate** (`neg_wrap_d2 ^ sign_d2`) whose output `eff_neg` controls dual `2:1` negate MUXes (`+dout` vs `Q_L - dout`) into 52-bit masked accumulators `UB_acc` and `UA_acc`.
* **4-Stage Hardware Bootstrapping Pipeline ([`ckks_bootstrap_top.v`](./Encryption/Encryption_CKKS/Encryption_CKKS.srcs/sources_1/new/ckks_bootstrap_top.v))**:
  1. **Stage 1 (`bs_mod_raise.v`)**: Raises compressed Level-0 22-bit ciphertexts (`C1_l0`, `C2_l0`, `v_l0`) cleanly to $Q_L = 2^{52}$.
  2. **Stage 2 (`bs_coeff_to_slot.v`)**: Evaluates `ntt_butterfly` and `ckks_he_alu`, sorting lower vs. upper halves (`idx < 512`) via a Slot DEMUX/MUX while an 8-stage pipeline preserves exact phase alignment into a `1024 × 32-bit` elastic BRAM FIFO (`do_pop = (cnt > 0) & em_ready & !em_valid & !rd_pending`).
  3. **Stage 3 (`bs_eval_mod.v`)**: Evaluates the modular reduction sine approximation via degree-7 Chebyshev recurrence ($T_{k+1} = 2xT_k - T_{k-1}$) using Q4.30 fixed-point multipliers and arithmetic right-shifts (`>>> 29`, `>>> 30`), followed by `r = 5` double-angle squaring steps (`sv_dbl = 2·sv·cv`, `cv_dbl = 2·cv^2 - 1`) and `Q/(2π)` scaling (`>>> 38`).
  4. **Stage 4 (`bs_slot_to_coeff.v`)**: Executes inverse butterfly indexing (`idx ^ 10'h3FF`), fetches `(pk_A, pk_B)`, aligns 8 pipeline stages, applies sign-wrap MUXing (`m_pipe[7][31]`), and emits refreshed `(C1_boot_out, C2_boot_out, m_boot_out)` with `bs_stages_seen = 4'hF`.

---

### 3.2 Arithmetic Kernels & Decryption + Relinearization (`Decryption_CKKS`)

![Arithmetic Cores and Decryption Hardware Architecture](./images/architecture/ckks_arithmetic_and_decryption_architecture.png)

* **4-Stage Pipelined Barrett Reduction ([`barrett_reduction.v`](./Encryption/Encryption_CKKS/Encryption_CKKS.srcs/sources_1/new/barrett_reduction.v))**: Computes exact $a \pmod{2^{31}-1}$ from 64-bit intermediate products via shift-multiply (`(a_in >> 31) * M_FACTOR`), shift-subtract `(p << 31) - p`, delay-matched subtraction, and final comparator `rem >= MOD` controlling a `2:1 MUX`.
* **7-Stage Cooley–Tukey NTT Butterfly ([`ntt_butterfly.v`](./Encryption/Encryption_CKKS/Encryption_CKKS.srcs/sources_1/new/ntt_butterfly.v))**: Registers `(a, b, ω)`, computes `b * ω`, runs the 4-stage Barrett reducer in parallel with a 5-cycle `a_pipe[1..5]` shift chain, computes `(u_raw = a + wb, v_raw = a - wb)`, and conditionally normalizes via dual comparators and `2:1 MUXes`.
* **3-Stage Homomorphic ALU ([`ckks_he_alu.v`](./Encryption/Encryption_CKKS/Encryption_CKKS.srcs/sources_1/new/ckks_he_alu.v))**: Combines 64-bit barrel rotation, `XOR` mixing (`rot ^ swap16(op_b)`), and single-cycle conditional add/sub modular comparators (`res_add`, `res_sub`, `res_rot`).
* **Hardware Relinearization, Sparse Decryptor & Decoder ([`ckks_dec_top.v`](./Decryption/Decryption_CKKS/Decryption_CKKS.srcs/sources_1/new/ckks_dec_top.v), [`ckks_relin_unit.v`](./Decryption/Decryption_CKKS/Decryption_CKKS.srcs/sources_1/new/ckks_relin_unit.v), [`ckks_decryptor.v`](./Decryption/Decryption_CKKS/Decryption_CKKS.srcs/sources_1/new/ckks_decryptor.v), [`ckks_decoder.v`](./Decryption/Decryption_CKKS/Decryption_CKKS.srcs/sources_1/new/ckks_decoder.v))**:
  - `ckks_relin_unit` uses a `3:1 op_mode` MUX (`00: Q_L Add Bypass`, `01: Q_1 Bypass`, `10: 2-Pass RELIN`) and 4 coefficient BRAMs (`d1`, `d2`, `d3`, `d3s`) to compute $D_3 \cdot S^2(X)$ and perform centered nearest-integer rescaling `(c_signed + 16384) >>> 15` down to $Q_1 = 2^{37}$.
  - `ckks_decryptor` multiplexes modulus $(Q_1, Q_L)$ via `level_q1`, computes sparse inner product $M' = (C_1 + C_2 \cdot S) \bmod Q_i$ using the same `XOR`-controlled negacyclic sign unit, and `ckks_decoder` maps $M'$ into $(-Q_i/2, Q_i/2]$ before rounding `/ D` back to 16-bit signed PCM audio `X_dec_out`.

---

### 3.3 Mathematical Formulation & AXI4-Lite Register Map (`0x4000_0000`)

| Operation | Governing Equation |
| :--- | :--- |
| **Fixed-Point Encoding** | $M(X) = \lfloor D \cdot X \rceil \pmod{Q_L}, \quad D = 2^{15}, \; Q_L = Q_0 D^2 = 2^{52}$ |
| **Key Generation** | $P = (B, A), \quad B \equiv -A \cdot S + E \pmod{Q_L}, \quad B_{\text{eval}} \equiv -A_{\text{eval}} \cdot S + E_{\text{eval}} + W \cdot S^2 \pmod{W Q_L}$ |
| **RLWE Encryption** | $C_1 = (U \cdot B + M + E_1) \bmod Q_L, \quad C_2 = (U \cdot A + E_2) \bmod Q_L$ |
| **Cloud `FHE.Add`** | $C_{\text{add}} = \big((C_{1,x} + C_{1,y}) \bmod Q_L,\; (C_{2,x} + C_{2,y}) \bmod Q_L\big)$ |
| **Cloud `FHE.Mult` + Relin** | $(D_1, D_2, D_3) = (C_{1,x}C_{1,y},\; C_{1,x}C_{2,y}+C_{2,x}C_{1,y},\; C_{2,x}C_{2,y}); \quad (C_1^{(1)}, C_2^{(1)}) = \big\lfloor \tfrac{\text{Relin}(D)}{D} \big\rceil \bmod Q_1$ |
| **Decryption & Decode** | $M' = (C_1 + C_2 \cdot S) \bmod Q_i, \quad M_{\text{signed}} \in (-Q_i/2, Q_i/2], \quad X' = \lfloor M_{\text{signed}} / D \rceil$ |
| **EvalMod Approximation** | $\text{EvalMod}(v) \approx \frac{q}{2\pi}\sin\!\left(\frac{2\pi v}{q}\right)$ via Chebyshev ($d=7$) & Double-Angle ($r=5$) |

#### AXI4-Lite Register Maps (`Base = 0x4000_0000`)

| Offset | `ckks_enc_axi_ip` (Encryption) | `ckks_dec_axi_ip` (Decryption) |
| :--- | :--- | :--- |
| `0x00` | `CONTROL`: `[0]=start_enc`, `[1]=bram_mode`, `[2]=start_bs`, `[3]=clear` | `CONTROL`: `[1:0]=op_mode` (`0`: $Q_L$, `1`: $Q_1$, `2`: `RELIN`), `[2]=clear` |
| `0x04` | `AUDIO_X_IN`: 16-bit signed PCM sample stream | `STATUS`: `[0]=frame_done`, `[11:1]=dec_cnt` |
| `0x08` | `STATUS`: `[0]=all_done`, `[1]=frame_done`, `[4:2]=bs_stage`, `[5]=bs_done`, `[11:6]=frame_idx`, `[15:12]=bs_stages_seen` (`0xF`), `[31:16]=enc_cnt` | `D1_C1_LO` / `HI` (`0x08` / `0x0C`) |
| `0x0C..0x18` | `C1_LO`, `C1_HI`, `C2_LO`, `C2_HI` (52-bit ciphertext readback) | `D2_C2_LO` / `HI` (`0x10` / `0x14`) |
| `0x1C` / `0x20` | `BASE_SEED` / `RD_IDX[9:0]` | `D3_LO` (`0x18`) / `D3_HI` (`0x1C`) / `RD_IDX[9:0]` (`0x20`) |
| `0x24..0x40` | `BS_C1_L0`, `BS_C2_L0`, `BS_V_L0`, `BS_BOOT_C1/C2`, `BS_M_OUT` | `M_SIGNED_OUT` (`0x24`), `X_DEC_OUT` (`0x28`) |

---

## 4. Vivado Synthesis & Implementation Results (Data Blocks & Reports)

### 4.1 Master Sign-Off Data Blocks (`Encryption_CKKS` & `Decryption_CKKS`)

```text
+======================================================================================+
|                 ENCRYPTION_CKKS (Zynq-7000 xc7z020clg484-1) SIGN-OFF                 |
+======================================================================================+
| Stage / Metric           | Verified Result                  | Source Report          |
+--------------------------+----------------------------------+------------------------+
| Standalone IP Synth      | 908 LUT (1.71%), 776 FF (0.73%)  | synth_ckks_axi_wrapper |
| (ckks_axi_wrapper)       | 37.5 BRAM (26.79%), WNS +11.471ns|  _utilization/_timing  |
+--------------------------+----------------------------------+------------------------+
| Post-Impl Utilization    | 2,148 Slice LUTs (4.04%)         | impl_utilization_      |
| (design_1_wrapper SoC)   |   - LUT as Logic : 1,994 (3.75%) |   placed.rpt           |
|                          |   - LUT as SRL   :   154 (0.89%) |                        |
|                          | 2,056 Flip-Flops (1.93%)         |                        |
|                          |  45.5 Block RAMs (32.50%)        | [43 RAMB36 + 5 RAMB18] |
|                          |    26 DSP48E1    (11.82%)        |                        |
|                          |   252 CARRY4 / 36 MUXF7 / 1 PS7  |                        |
+--------------------------+----------------------------------+------------------------+
| Post-Route Timing        | Clock : clk_fpga_0 (50.000 MHz)  | impl_timing_summary_   |
| (Period = 20.000 ns)     | WNS   : +3.463 ns | TNS: 0.000ns |   routed.rpt           |
|                          | WHS   : +0.037 ns | THS: 0.000ns | [0 / 7,380 Failing]    |
|                          | WPWS  : +9.020 ns | TPWS:0.000ns | [0 / 2,350 Failing]    |
+--------------------------+----------------------------------+------------------------+
| Power & Thermal Analysis | Total On-Chip Power : 1.775 W    | impl_power_routed.rpt  |
| (Ambient = 25.0 C)       | Dynamic : 1.628 W (PS7: 1.571 W) | [PL Fabric: ~0.057 W]  |
|                          | Static  : 0.147 W | Budget:3.0 W | Margin: 1.225 W (MET)  |
|                          | Junction Temp (T_J) : 45.5 C     | Eff T_JA : 11.5 C/W    |
|                          | Thermal Margin      : 39.5 C     | Max Ambient : 64.5 C   |
+--------------------------+----------------------------------+------------------------+
| DRC & Bitstream Sign-Off | DRC Errors : 0                   | impl_drc_routed.rpt    |
|                          | Bitstream  : .bit & .xsa Built   | [write_bitstream OK!]  |
+======================================================================================+
```

```text
+======================================================================================+
|                 DECRYPTION_CKKS (Zynq-7000 xc7z020clg484-1) SIGN-OFF                 |
+======================================================================================+
| Stage / Metric           | Verified Result                  | Source Report          |
+--------------------------+----------------------------------+------------------------+
| Out-of-Context IP Synth  | 1,149 LUT (2.16%), 1000 FF(0.94%)| synth_ckks_dec_axi_ip_ |
| (ckks_dec_axi_ip_0_0)    | 12.0 BRAM (8.57%), 0 DSP (0.00%) |   utilization.rpt      |
+--------------------------+----------------------------------+------------------------+
| Post-Impl Utilization    | 1,514 Slice LUTs (2.85%)         | impl_utilization_      |
| (design_1_wrapper SoC)   |   - LUT as Logic : 1,454 (2.73%) |   placed.rpt           |
|                          |   - LUT as SRL   :    60 (0.34%) |                        |
|                          | 1,459 Flip-Flops (1.37%)         |                        |
|                          |  12.0 Block RAMs (8.57%)         | [10 RAMB36 + 4 RAMB18] |
|                          |     0 DSP48E1    (0.00%)         |                        |
|                          |   199 CARRY4 / 622 Slices / 1PS7 |                        |
+--------------------------+----------------------------------+------------------------+
| Post-Route Timing        | Clock : clk_fpga_0 (50.000 MHz)  | impl_timing_summary_   |
| (Period = 20.000 ns)     | WNS   : +9.151 ns | TNS: 0.000ns |   routed.rpt           |
|                          | WHS   : +0.034 ns | THS: 0.000ns | [0 / 4,556 Failing]    |
|                          | WPWS  : +9.020 ns | TPWS:0.000ns | [0 / 1,538 Failing]    |
+--------------------------+----------------------------------+------------------------+
| Power & Thermal Analysis | Total On-Chip Power : 1.729 W    | impl_power_routed.rpt  |
| (Ambient = 25.0 C)       | Dynamic : 1.586 W (PS7: 1.571 W) | [PL Fabric: ~0.012 W]  |
|                          | Static  : 0.142 W | Budget:3.0 W | Margin: 1.271 W (MET)  |
|                          | Junction Temp (T_J) : 44.9 C     | Eff T_JA : 11.5 C/W    |
|                          | Thermal Margin      : 40.1 C     | Max Ambient : 65.1 C   |
+--------------------------+----------------------------------+------------------------+
| DRC & Bitstream Sign-Off | DRC Errors : 0                   | impl_drc_routed.rpt    |
|                          | Bitstream  : .bit & .xsa Built   | [write_bitstream OK!]  |
+======================================================================================+
```

### 4.2 Side-by-Side Resource, Timing & Power Comparison

| Metric | `Encryption_CKKS` (`design_1_wrapper`) | `Decryption_CKKS` (`design_1_wrapper`) | Available on `xc7z020` |
| :--- | :---: | :---: | :---: |
| **Slice LUTs** | `2,148` (`4.04%`) | `1,514` (`2.85%`) | `53,200` |
| **Slice Registers (FFs)** | `2,056` (`1.93%`) | `1,459` (`1.37%`) | `106,400` |
| **Block RAM Tiles (`36Kb` equiv.)** | `45.5` (`32.50%`) | `12.0` (`8.57%`) | `140` |
| **DSP48E1 Slices** | `26` (`11.82%`) | `0` (`0.00%`) | `220` |
| **Setup Slack `WNS` (`50 MHz`)** | **`+3.463 ns`** | **`+9.151 ns`** | Target `20.000 ns` |
| **Hold Slack `WHS`** | **`+0.037 ns`** | **`+0.034 ns`** | $\ge 0.000\text{ ns}$ |
| **Failing Timing Endpoints** | **`0 / 7,380`** | **`0 / 4,556`** | `0` |
| **Total On-Chip Power** | `1.775 W` (`1.571 W` PS7 + `0.057 W` PL + `0.147 W` Stat.) | `1.729 W` (`1.571 W` PS7 + `0.012 W` PL + `0.142 W` Stat.) | Budget `3.000 W` |
| **Junction Temp / Thermal Margin** | `45.5 °C` / `39.5 °C (3.3 W)` headroom | `44.9 °C` / `40.1 °C` headroom | $T_{J,\max} = 85.0\,^\circ\text{C}$ |
| **DRC Sign-Off** | **`0`** DRC Errors (`write_bitstream` Complete) | **`0`** DRC Checks (`write_bitstream` Complete) | Clean Sign-Off |

### 4.3 Thermal Margin & Raw Implementation Reports

* **Thermal Headroom Summary**: Both designs operate well below the `85.0 °C` commercial junction limit at `25.0 °C` ambient (`11.5 °C/W` effective $\theta_{JA}$): **`Encryption_CKKS`** maintains **`39.5 °C`** thermal margin ($T_J = 45.5\,^\circ\text{C}$, `1.775 W` total vs. `3.000 W` budget / `1.225 W` power margin), and **`Decryption_CKKS`** maintains **`40.1 °C`** thermal margin ($T_J = 44.9\,^\circ\text{C}$, `1.729 W` total / `1.271 W` power margin).
* **Clock & Timing Sign-Off**: `clk_fpga_0 = 50.000 MHz` (`20.000 ns` period) closes with zero failing endpoints across both SoCs (`Encryption`: `0 / 7,380`, `WNS = +3.463 ns`; `Decryption`: `0 / 4,556`, `WNS = +9.151 ns`).

**Direct Raw Reports:**
* **Encryption Reports**: [`impl_utilization_placed.rpt`](./reports/encryption/impl_utilization_placed.rpt) | [`impl_timing_summary_routed.rpt`](./reports/encryption/impl_timing_summary_routed.rpt) | [`impl_power_routed.rpt`](./reports/encryption/impl_power_routed.rpt) | [`impl_drc_routed.rpt`](./reports/encryption/impl_drc_routed.rpt) | [`synth_ckks_axi_wrapper_utilization.txt`](./reports/encryption/synth_ckks_axi_wrapper_utilization.txt)
* **Decryption Reports**: [`impl_utilization_placed.rpt`](./reports/decryption/impl_utilization_placed.rpt) | [`impl_timing_summary_routed.rpt`](./reports/decryption/impl_timing_summary_routed.rpt) | [`impl_power_routed.rpt`](./reports/decryption/impl_power_routed.rpt) | [`impl_drc_routed.rpt`](./reports/decryption/impl_drc_routed.rpt) | [`synth_ckks_dec_axi_ip_utilization.rpt`](./reports/decryption/synth_ckks_dec_axi_ip_utilization.rpt)

---

## 5. 10-Language Indian Audio RTL Simulation & Plaintext-vs-Ciphertext Analysis

Full 5-second (`40,960`-sample) behavioral `xsim` simulation and ciphertext audio leakage analysis ([`all_10_languages_rtl_results.json`](./Encryption/results/all_10_languages_rtl_results.json), [`encrypted_audio_analysis.json`](./Encryption/results/encrypted_audio/encrypted_audio_analysis.json)):

| Language | Source MP3 (`#500`) | Samples | RTL Enc `MaxErr` | RTL Decoded `SNR` | Pearson `r` (Dec) | 4-Stg Boot `MaxErr` | Cipher `C1 RMS` | Cipher `corr(Orig, C1)` | Encrypted Audio | Decoded Audio |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **Bengali** | `22791.mp3` | `40,960` | `13` | `56.70 dB` | `0.999999` | `32` (`OK`) | `18893.8` | `-0.002644` | [`c1_bengali.wav`](./Encryption/results/encrypted_audio/enc_cipher_c1_bengali.wav) | [`dec_bengali.wav`](./Encryption/results/dec_rtl_bengali.wav) |
| **Gujarati** | `23915.mp3` | `40,960` | `13` | `61.52 dB` | `1.000000` | `32` (`OK`) | `18893.8` | `-0.009321` | [`c1_gujarati.wav`](./Encryption/results/encrypted_audio/enc_cipher_c1_gujarati.wav) | [`dec_gujarati.wav`](./Encryption/results/dec_rtl_gujarati.wav) |
| **Hindi** | `21724.mp3` | `40,960` | `13` | `61.94 dB` | `1.000000` | `35` (`OK`) | `18893.8` | `-0.003149` | [`c1_hindi.wav`](./Encryption/results/encrypted_audio/enc_cipher_c1_hindi.wav) | [`dec_hindi.wav`](./Encryption/results/dec_rtl_hindi.wav) |
| **Kannada** | `21472.mp3` | `40,960` | `13` | `51.61 dB` | `0.999997` | `32` (`OK`) | `18893.8` | `+0.005226` | [`c1_kannada.wav`](./Encryption/results/encrypted_audio/enc_cipher_c1_kannada.wav) | [`dec_kannada.wav`](./Encryption/results/dec_rtl_kannada.wav) |
| **Malayalam** | `21867.mp3` | `40,960` | `13` | `60.30 dB` | `1.000000` | `32` (`OK`) | `18893.8` | `-0.004390` | [`c1_malayalam.wav`](./Encryption/results/encrypted_audio/enc_cipher_c1_malayalam.wav) | [`dec_malayalam.wav`](./Encryption/results/dec_rtl_malayalam.wav) |
| **Marathi** | `21724.mp3` | `40,960` | `13` | `48.22 dB` | `0.999992` | `32` (`OK`) | `18893.8` | `+0.001627` | [`c1_marathi.wav`](./Encryption/results/encrypted_audio/enc_cipher_c1_marathi.wav) | [`dec_marathi.wav`](./Encryption/results/dec_rtl_marathi.wav) |
| **Punjabi** | `22218.mp3` | `40,960` | `13` | `58.80 dB` | `0.999999` | `32` (`OK`) | `18893.8` | `+0.005302` | [`c1_punjabi.wav`](./Encryption/results/encrypted_audio/enc_cipher_c1_punjabi.wav) | [`dec_punjabi.wav`](./Encryption/results/dec_rtl_punjabi.wav) |
| **Tamil** | `22523.mp3` | `40,960` | `13` | `71.42 dB` | `1.000000` | `39` (`OK`) | `18893.8` | `-0.002748` | [`c1_tamil.wav`](./Encryption/results/encrypted_audio/enc_cipher_c1_tamil.wav) | [`dec_tamil.wav`](./Encryption/results/dec_rtl_tamil.wav) |
| **Telugu** | `21473.mp3` | `40,960` | `13` | `57.97 dB` | `0.999999` | `32` (`OK`) | `18893.8` | `+0.003513` | [`c1_telugu.wav`](./Encryption/results/encrypted_audio/enc_cipher_c1_telugu.wav) | [`dec_telugu.wav`](./Encryption/results/dec_rtl_telugu.wav) |
| **Urdu** | `25034.mp3` | `40,960` | `13` | `55.45 dB` | `0.999999` | `33` (`OK`) | `18893.8` | `+0.005346` | [`c1_urdu.wav`](./Encryption/results/encrypted_audio/enc_cipher_c1_urdu.wav) | [`dec_urdu.wav`](./Encryption/results/dec_rtl_urdu.wav) |

### Plaintext vs. Encrypted Ciphertext vs. Decrypted Speech Waveforms

![10-Language RTL vs Live FPGA Benchmark](./images/benchmarks/ten_languages_benchmark.png)

| Bengali | Gujarati |
| :---: | :---: |
| ![Bengali Waveform](./images/waveforms/waveform_comparison_bengali.png) | ![Gujarati Waveform](./images/waveforms/waveform_comparison_gujarati.png) |
| **Hindi** | **Kannada** |
| ![Hindi Waveform](./images/waveforms/waveform_comparison_hindi.png) | ![Kannada Waveform](./images/waveforms/waveform_comparison_kannada.png) |
| **Malayalam** | **Marathi** |
| ![Malayalam Waveform](./images/waveforms/waveform_comparison_malayalam.png) | ![Marathi Waveform](./images/waveforms/waveform_comparison_marathi.png) |
| **Punjabi** | **Tamil** |
| ![Punjabi Waveform](./images/waveforms/waveform_comparison_punjabi.png) | ![Tamil Waveform](./images/waveforms/waveform_comparison_tamil.png) |
| **Telugu** | **Urdu** |
| ![Telugu Waveform](./images/waveforms/waveform_comparison_telugu.png) | ![Urdu Waveform](./images/waveforms/waveform_comparison_urdu.png) |

---

## 6. Cloud Homomorphic Operations (`FHE.Add` / `FHE.Mult`) & Live ZedBoard Silicon Verification

### Full 40-Frame Cloud Homomorphic Verification (All 5 Language Pairs)

| Language Pair `(X1, X2)` | `FHE.Add MaxErr` | `FHE.Add SNR` | `FHE.Mult MaxErr` | `FHE.Mult SNR` | Decrypted `FHE.Add` Audio | Report JSON |
| :--- | :---: | :---: | :---: | :---: | :---: | :--- |
| **Bengali + / × Gujarati** | `26` | `56.81 dB` | `72` | `66.12 dB` | [`cloud_add_bengali_gujarati.wav`](./Encryption/results/cloud_add_dec_bengali_gujarati.wav) | [`cloud_ops_bengali_gujarati.json`](./Encryption/results/cloud_ops_bengali_gujarati.json) |
| **Hindi + / × Tamil** | `26` | `65.88 dB` | `164` | `67.55 dB` | [`cloud_add_hindi_tamil.wav`](./Encryption/results/cloud_add_dec_hindi_tamil.wav) | [`cloud_ops_hindi_tamil.json`](./Encryption/results/cloud_ops_hindi_tamil.json) |
| **Kannada + / × Malayalam** | `26` | `54.83 dB` | `52` | `60.71 dB` | [`cloud_add_kannada_malayalam.wav`](./Encryption/results/cloud_add_dec_kannada_malayalam.wav) | [`cloud_ops_kannada_malayalam.json`](./Encryption/results/cloud_ops_kannada_malayalam.json) |
| **Marathi + / × Punjabi** | `26` | `53.15 dB` | `41` | `44.65 dB` | [`cloud_add_marathi_punjabi.wav`](./Encryption/results/cloud_add_dec_marathi_punjabi.wav) | [`cloud_ops_marathi_punjabi.json`](./Encryption/results/cloud_ops_marathi_punjabi.json) |
| **Telugu + / × Urdu** | `26` | `53.90 dB` | `52` | `61.10 dB` | [`cloud_add_telugu_urdu.wav`](./Encryption/results/cloud_add_dec_telugu_urdu.wav) | [`cloud_ops_telugu_urdu.json`](./Encryption/results/cloud_ops_telugu_urdu.json) |

### Live ZedBoard `xc7z020` Silicon + ThingSpeak Cloud Execution

* **BRAM 5-Second Hindi Mode (`Encryption_CKKS`)**: `STATUS = 0xA00009C3`, `enc_all_done = 1`, `frame_idx = 39`, `enc_cnt = 40,960`.
* **Live 4-Stage Bootstrapping (`Bengali` Frame 0)**: `STATUS = 0x0000FC74`, `bs_done = 1`, `bs_stages_seen = 0xF` (all 4 stages observed), `MaxErr = 32`.
* **10-Language Streamed Silicon Encryption (`MaxErr ≤ 12`)**: Bengali (`11`, `56.83 dB`), Gujarati (`11`, `40.39 dB`), Hindi (`9`, `63.88 dB`), Kannada (`11`, `7.19 dB` Frame-0 silence window / `51.61 dB` full 5 s), Malayalam (`10`, `40.52 dB`), Marathi (`10`, `51.76 dB`), Punjabi (`12`, `51.19 dB`), Tamil (`12`, `70.68 dB`), Telugu (`9`, `54.85 dB`), Urdu (`10`, `60.20 dB`) — saved in [`live_fpga_hardware_results.json`](./Encryption/results/live_fpga_hardware_results.json).
* **End-to-End Hardware $\to$ ThingSpeak Cloud $\to$ Hardware Decrypt**:
  - `Cloud FHE.Add + FPGA Decrypt (Hindi + Tamil)`: **`MaxErr = 14`**, **`SNR = 68.27 dB`**.
  - `Cloud FHE.Mul + FPGA Decrypt (Hindi × Tamil)`: **`HW-vs-SW Diff = 0`** *(bit-exact hardware relinearization & decryption on ZedBoard silicon)*.

#### Interactive Pipeline Control Dashboard

![Pipeline Dashboard](./images/gui/ckks_end_to_end_pipeline.png)

#### Encrypter & FPGA Build GUI

![Encrypter GUI](./images/gui/ckks_encryptor_gui.png)

#### Decrypter & Signal Separation GUI

![Decrypter GUI](./images/gui/ckks_decryptor_gui.png)

#### ThingSpeak Input Telemetry (`CKKS_ENC_Inputs`)

![ThingSpeak Inputs](./images/cloud/thingspeak_cloud_inputs_chart.png)

#### ThingSpeak MATLAB Cloud Analysis (`FHE.Add` & `FHE.Mult` Verification)

![ThingSpeak MATLAB Cloud Analysis](./images/cloud/thingspeak_matlab_cloud_analysis.png)

#### ThingSpeak Output Telemetry (`CKKS_Cloud_Results`)

![ThingSpeak Results](./images/cloud/thingspeak_cloud_results_chart.png)

---

## 7. Documentation, Literature Survey & Handwritten Research Notes

* **Literature Survey & Mathematical Specification**: [`CKKS_flow_architechture_literature_survey.pdf`](./docs/CKKS_flow_architechture_literature_survey.pdf) — Complete CKKS encoding, RLWE encryption/decryption equations (Eq. 1–14), Relinearization key-switching, Rescaling, and Parameter Tables.
* **Handwritten & Annotated Research Notes**: [`CKKS_Bootstrapping.pdf`](./docs/CKKS_Bootstrapping.pdf) — Handwritten and annotated derivation notes covering `ModRaise`, `CoeffToSlot`, Chebyshev Polynomial `EvalMod`, Double-Angle Cosine Recurrence, and `SlotToCoeff`.
* **Step-by-Step Vivado GUI & Board Replication Manual**: [`HARDWARE_GUI_AND_REPLICATION_GUIDE.md`](./docs/HARDWARE_GUI_AND_REPLICATION_GUIDE.md).

---

## 8. Repository File Hierarchy

```text
FPGA-based-CKKS-Homomorphic-Encryption-of-Audio-with-Bootstrapping-using-Cloud-in-Zynq-7000/
├── README.md                                        # Master Technical Documentation & Benchmarks
├── .gitignore                                       # Vivado/Python Clean Ignore Rules
├── docs/
│   ├── CKKS_flow_architechture_literature_survey.pdf # Literature Survey & Equation Specification
│   ├── CKKS_Bootstrapping.pdf                       # Handwritten / Annotated Bootstrapping Notes
│   └── HARDWARE_GUI_AND_REPLICATION_GUIDE.md        # Vivado 2025.2 GUI & Hardware Verification Manual
├── images/
│   ├── architecture/                                # Research-Paper B/W/Gray Dia Architecture PNGs (4x)
│   ├── benchmarks/                                  # 10-Language RTL vs Silicon Chart
│   ├── gui/                                         # Pipeline, Encrypter & Decrypter GUI Captures (3x)
│   ├── cloud/                                       # ThingSpeak Cloud Telemetry & MATLAB Analysis (3x)
│   └── waveforms/                                   # 10-Language Plaintext vs Ciphertext vs Decoded PNGs (10x)
├── reports/
│   ├── encryption/                                  # Vivado Utilization, Timing, Power & DRC Reports (Enc)
│   └── decryption/                                  # Vivado Utilization, Timing, Power & DRC Reports (Dec)
├── Encryption/
│   ├── Encryption_CKKS/                             # Openable Vivado 2025.2 Encryption Project
│   │   ├── Encryption_CKKS.xpr                      # Vivado Project File (Open Directly in GUI)
│   │   ├── design_1_wrapper.bit / .xsa              # Ready-to-Program Bitstream & Hardware XSA
│   │   ├── Encryption_CKKS.srcs/                    # Comment-Free RTL, Block Design, XDC, MEM & tb_ckks_enc_audio
│   │   ├── Encryption_CKKS.sim/sim_1/behav/xsim/    # Behavioral Simulation Files, Waveform DB & .mem
│   │   ├── Encryption_CKKS.gen/ & .runs/            # Generated IP & Signed-Off Synth/Impl Runs
│   ├── ip_repo/ckks_enc_axi_ip/                     # Packaged AXI4-Lite Encryption IP Core
│   ├── audio_vectors/                               # 10 Middle 5s .wav, .mem & audio_manifest.json
│   ├── keys/                                        # Deterministic RLWE Keys (pk_a/b.mem, JSON bundles)
│   ├── cloud/                                       # ThingSpeak Python Client, MATLAB FHE Ops, UART & ARM C
│   ├── scripts/                                     # Audio, Keygen, 10-Lang xsim, Export, Build Tcl & FPGA Verifier
│   └── results/                                     # Verified JSONs, Decoded .wav & Encrypted Ciphertext .wav
└── Decryption/
    ├── Decryption_CKKS/                             # Openable Vivado 2025.2 Decryption Project
    │   ├── Decryption_CKKS.xpr                      # Vivado Project File (Open Directly in GUI)
    │   ├── design_1_wrapper.bit / .xsa              # Ready-to-Program Bitstream & Hardware XSA
    │   ├── Decryption_CKKS.srcs/                    # Comment-Free RTL, Block Design, XDC & tb_ckks_dec_audio
    │   ├── Decryption_CKKS.sim/sim_1/behav/xsim/    # Ready-to-Simulate Files + rtl_cipher_hindi.txt
    │   ├── Decryption_CKKS.gen/ & .runs/            # Generated IP & Signed-Off Synth/Impl Runs
    ├── ip_repo/ckks_dec_axi_ip/                     # Packaged AXI4-Lite Decryption + RELIN IP Core
    ├── scripts/                                     # Decryption Automated Rebuild Tcl & Reports
    └── cloud/ckks_dec_arm_app.c                     # Bare-Metal ARM Cortex-A9 Decryption C Driver
```

---

## 9. Vivado 2025.2 GUI, Simulation & Hardware Replication Guide

### A. Open & Simulate Directly in Vivado 2025.2 GUI
1. **Clone the Repository**:
   ```bash
   git clone https://github.com/sohan2311/FPGA-based-CKKS-Homomorphic-Encryption-of-Audio-with-Bootstrapping-using-Cloud-in-Zynq-7000.git
   cd FPGA-based-CKKS-Homomorphic-Encryption-of-Audio-with-Bootstrapping-using-Cloud-in-Zynq-7000
   ```
   > **Windows Path-Length Note for Vivado 2025.2:** Because the repository slug is 91 characters long, IP Integrator files inside `Decryption_CKKS.gen` can reach `270` characters under nested directories. On Windows, either clone into a shorter local path (`git clone ... D:\CKKS\ckks_fhe`) or map a virtual drive letter before opening Vivado (`subst V: .` in the repository root, then open `V:\Encryption\...` or `V:\Decryption\...`).
2. **Encryption + 4-Stage Bootstrapping Project**:
   * Open `./Encryption/Encryption_CKKS/Encryption_CKKS.xpr` in **Vivado 2025.2**.
   * Set target language macro inside `sim_lang_cfg.vh` (default `"audio_hindi.mem"`).
   * Click **Flow Navigator $\to$ SIMULATION $\to$ Run Behavioral Simulation** (`tb_ckks_enc_audio`), then press **`F3`** (**Run All**) to observe all `40,960` ciphertexts and all 4 Bootstrapping stages (`bs_stage = 1..5`).
   * Click **Open Block Design** (`design_1.bd`) or **Open Implemented Design** to inspect timing (`WNS = +3.463 ns`) and utilization.
3. **Decryption + Hardware Relinearization Project**:
   * Open `./Decryption/Decryption_CKKS/Decryption_CKKS.xpr` in **Vivado 2025.2**.
   * Run **Behavioral Simulation** (`tb_ckks_dec_audio` uses the pre-staged `rtl_cipher_hindi.txt` inside `Decryption_CKKS.sim/sim_1/behav/xsim/`).

### B. Run Python Audio, `xsim`, Encrypted Audio Export & Cloud Verification
```powershell
python .\Encryption\scripts\generate_ckks_keys.py
python .\Encryption\scripts\run_all_languages_sim.py
python .\Encryption\scripts\export_encrypted_audio_wavs.py
python .\Encryption\cloud\thingspeak_ckks_cloud.py --lang-x hindi --lang-y tamil
```

### C. Live ZedBoard (`xc7z020`) + ThingSpeak Hardware-in-the-Loop
1. Set ZedBoard jumpers `MIO[6:2]` to `00000` (JTAG mode) and connect USB to **`J17`**.
2. Execute with your ThingSpeak Channel ID and API Keys:
```powershell
python .\Encryption\scripts\verify_live_fpga_and_cloud.py --langs all --channel-id <YOUR_CHANNEL_ID> --write-key <YOUR_WRITE_API_KEY> --read-key <YOUR_READ_API_KEY>
```

---

## 10. Acknowledgements

I express my deepest gratitude and sincere appreciation to:
* **Dr. Mohamed Asan Basiri M**, Assistant Professor (Grade-I), Department of Electronics & Communication Engineering, IIITDM Kurnool, for his inspiring guidance, scholarly advice, technical critique, and continuous encouragement throughout the architecture design, RTL implementation, and hardware-cloud verification of this CKKS accelerator project.
* The **VLSI & Embedded Systems Laboratories**, Department of Electronics and Communication Engineering, IIITDM Kurnool, for providing Digilent ZedBoard (`xc7z020`) hardware platforms and high-performance EDA compute infrastructure.
* **AMD (Xilinx)** and **MathWorks** for the Vivado Design Suite, Vitis Unified IDE, and ThingSpeak Cloud MATLAB Analysis platform.
* Faculty members, research scholars, and peers in the VLSI & Microelectronics Division at the Department of ECE, IIITDM Kurnool, for their insightful discussions and support.

---

## 11. Author Information

| Author & Academic Details | Affiliation & Contact |
| :--- | :--- |
| **Author**: Sohan Maity | **Institution**: IIITDM Kurnool, Andhra Pradesh |
| **Roll Number**: 523EC0001 | **Faculty Advisor**: Dr. Mohamed Asan Basiri M |
| **Specialization**: VLSI & Microelectronics | **GitHub Profile**: [@sohan2311](https://github.com/sohan2311) |
| **Department**: Electronics & Communication Engg. | **Primary Contact**: [523ec0001@iiitk.ac.in](mailto:523ec0001@iiitk.ac.in) |
| **Target Platform**: Digilent ZedBoard (`xc7z020clg484-1`) | **Alternate Email**: [sohan.maity2311@gmail.com](mailto:sohan.maity2311@gmail.com) |
