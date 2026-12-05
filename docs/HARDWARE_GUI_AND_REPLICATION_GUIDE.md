# Complete Step-by-Step Guide: CKKS Audio Encryption, 4-Stage Bootstrapping, Vivado GUI Flow, ZedBoard FPGA & ThingSpeak Cloud

This guide is a **complete, self-contained manual** to replicate, run, and manually verify everything through **AMD Vivado 2025.2 GUI**, **Python**, **ZedBoard (`xc7z020clg484-1`)**, and **MathWorks ThingSpeak Cloud**.

---

## 1. End-to-End Architecture & Directory Map

This project implements the client–cloud–client flow in [Encryption_Decryption_Block.jpeg](../Encryption_Decryption_Block.jpeg) and the equations/variable names in [CKKS_flow_architechture_literature_survey.pdf](../CKKS_flow_architechture_literature_survey.pdf) and [CKKS Bootstrapping.pdf](../CKKS%20Bootstrapping.pdf):

```
[10 Indian Languages MP3 (Middle File #500, 5.0s @ 8192 Hz = 40,960 samples)]
        │
        ▼ (PC / UART or JTAG AXI4-Lite)
[ZedBoard #1: Encryption_CKKS — ckks_enc_axi_ip @ 0x40000000]
   • Encoding        : M = round(D * X),  D = 2^15 = 32768
   • RLWE Encryption : C1 = U*B + M + E1 (mod Q_L), C2 = U*A + E2 (mod Q_L), Q_L = 2^52
   • Bootstrapping   : Stage 1 ModRaise -> Stage 2 CoeffToSlot -> Stage 3 EvalMod -> Stage 4 SlotToCoeff
        │
        ▼ Enc(m1) = (C1_x, C2_x),  Enc(m2) = (C1_y, C2_y)
[ThingSpeak Cloud Server: CKKS_ENC_Inputs (3606595) -> React -> MATLAB Analysis -> CKKS_Cloud_Results (3606603)]
   • FHE.Add  : C_add = (C1_x + C1_y, C2_x + C2_y) mod Q_L                       [0 levels]
   • FHE.Mult : (D1, D2, D3) -> Relin(K_eval, W) -> Rescale(/D) mod Q_1 (2^37)     [1 level]
        │
        ▼ C_add or (C1_xy, C2_xy) / (D1, D2, D3)
[ZedBoard #2: Decryption_CKKS — ckks_dec_axi_ip @ 0x40000000]
   • RELIN (Mode 2)  : Hardware Relinearization + Rescaling (/D)
   • DEC (Mode 0/1)  : M' = C1 + C2*S (mod Q_i)
   • Decode          : X' = M' / D -> Recovered 16-bit PCM Audio (.wav)
```

### Folder Layout (`D:\CKKS\FPGA-based-CKKS-Homomorphic-Encryption-of-Audio-with-Bootstrapping-using-Cloud-in-Zynq-7000\`)

| Folder / File | Purpose |
| :--- | :--- |
| [Audio](../Audio) | 10 Indian language MP3 datasets (1,000 files each) |
| [Encryption/Encryption_CKKS/Encryption_CKKS.xpr](../Encryption/Encryption_CKKS/Encryption_CKKS.xpr) | Vivado 2025.2 Encryption + 4-Stage Bootstrapping project |
| [Encryption/ip_repo/ckks_enc_axi_ip](../Encryption/ip_repo/ckks_enc_axi_ip) | Packaged AXI4-Lite Encryption IP (`user.org:user:ckks_enc_axi_ip:1.0`) |
| [Decryption/Decryption_CKKS/Decryption_CKKS.xpr](../Decryption/Decryption_CKKS/Decryption_CKKS.xpr) | Vivado 2025.2 Decryption + RELIN project |
| [Decryption/ip_repo/ckks_dec_axi_ip](../Decryption/ip_repo/ckks_dec_axi_ip) | Packaged AXI4-Lite Decryption IP (`user.org:user:ckks_dec_axi_ip:1.0`) |
| [Encryption/scripts](../Encryption/scripts) | Audio extraction, key generation, `xsim` 10-language runner, encrypted WAV exporter, Vivado Tcl, and live FPGA verifier |
| [Encryption/cloud](../Encryption/cloud) | ThingSpeak Python client, MATLAB Analysis script (`.m`), UART host, and Encryption ARM C driver |
| [Decryption/cloud/ckks_dec_arm_app.c](../Decryption/cloud/ckks_dec_arm_app.c) | Vitis bare-metal ARM C driver for Decryption + RELIN |
| [Encryption/audio_vectors](../Encryption/audio_vectors) | Extracted middle 5-second `.wav` and `.mem` audio files + `audio_manifest.json` |
| [Encryption/keys](../Encryption/keys) | Generated RLWE keys (`pk_a.mem`, `pk_b.mem`, `ckks_public_bundle.json`, `ckks_secret_key.json`) |
| [Encryption/results](../Encryption/results) | Verified decrypted `.wav` files, encrypted ciphertext `.wav`/PNGs in `encrypted_audio/`, cloud outputs, and JSON reports |

---

## 2. Step 1 — Python Scripts: What to Run, What They Feed, and What They Produce

Open PowerShell in `D:\CKKS\FPGA-based-CKKS-Homomorphic-Encryption-of-Audio-with-Bootstrapping-using-Cloud-in-Zynq-7000` and run these 4 Python scripts in order (Python 3.12 with `miniaudio`, `numpy`, `pillow`, `pyserial` is installed—no C/Python compilation step needed):

### 2.1 Extract the 10 Middle 5-Second Audio Samples
```powershell
python .\Encryption\scripts\prepare_audio_datasets.py
```
- **Input:** `Audio\<Language>\*.mp3` (`Bengali`, `Gujarati`, `Hindi`, `Kannada`, `Malayalam`, `Marathi`, `Punjabi`, `Tamil`, `Telugu`, `Urdu`). Picks sorted index `500` out of `1000` (middle file).
- **Output (`Encryption\audio_vectors\` + copied to `Encryption_CKKS.srcs\sources_1\mem\`):**
  - `audio_5s_<lang>.wav` (`8,192 Hz`, `5.000 s = 40,960` samples = `40` frames × `1024` coefficients)
  - `audio_<lang>.mem` (signed 16-bit hex for Verilog `$readmemh`)
  - `audio_manifest.json`

### 2.2 Generate CKKS Keys (`S`, `P = (B, A)`, `K_eval`)
```powershell
python .\Encryption\scripts\generate_ckks_keys.py
```
- **Output (`Encryption\keys\`):**
  - `ckks_secret_key.json`: Sparse ternary $S(X)$ ($h = 8$ non-zero $\pm 1$ taps). **Stays client-side.**
  - `pk_a.mem`, `pk_b.mem`: Public key $P = (B, A)$ with $B = (-A \cdot S + E) \pmod{Q_L}$ (copied to `Encryption_CKKS.srcs\sources_1\mem\` if regenerated).
  - `ckks_public_bundle.json`: Public parameters ($N=1024, D=2^{15}, Q_0=2^{22}, Q_L=2^{52}, W=2^{52}$) and evaluation key $K_{\text{eval}} = (B_{\text{eval}}, A_{\text{eval}})$.

> *(Note: If you re-run `prepare_audio_datasets.py` or `generate_ckks_keys.py`, copy updated `.mem` files into `Encryption\Encryption_CKKS\Encryption_CKKS.srcs\sources_1\mem\` before re-running Vivado synthesis/simulation.)*

### 2.3 Run RTL Simulation (`xsim`) Across All 10 Languages
```powershell
python .\Encryption\scripts\run_all_languages_sim.py
```
- **What it does:** Compiles `Encryption_CKKS` RTL with `xvlog`/`xelab`, swaps `sim_lang_cfg.vh` for each language, simulates all `40,960` samples + 4-stage Bootstrapping in `xsim`, decrypts with `S`, and saves:
  - `Encryption\sim_work\rtl_cipher_<lang>.txt` (40,960 `(C1, C2)` pairs)
  - `Encryption\sim_work\rtl_boot_<lang>.txt` (1,024 bootstrapped coefficients)
  - `Encryption\results\dec_rtl_<lang>.wav` (reconstructed 5s `.wav`)
  - `Encryption\results\all_10_languages_rtl_results.json`

### 2.4 Export Playable Encrypted Ciphertext Audio (`.wav`) & Waveform PNGs
```powershell
python .\Encryption\scripts\export_encrypted_audio_wavs.py
```
- **Input:** `Encryption\sim_work\rtl_cipher_<lang>.txt`, `Encryption\audio_vectors\audio_<lang>.mem`, `Encryption\results\dec_rtl_<lang>.wav`.
- **Output (`Encryption\results\encrypted_audio\`):**
  - `enc_cipher_c1_<lang>.wav` and `enc_cipher_c2_<lang>.wav` (top 16 bits of 52-bit ciphertext mapped to signed 16-bit PCM—sounds like pure uniform white noise)
  - `waveform_comparison_<lang>.png` (3-panel plot: Original vs. Encrypted Ciphertext `C1` vs. Decrypted)
  - `encrypted_audio_analysis.json` (Pearson correlation $\approx 0.00$, uniform noise RMS `18893.8`)

---

## 3. Step 2 — Replicating & Verifying Everything in Vivado 2025.2 GUI

### 3.1 Open `Encryption_CKKS` & Inspect Hierarchy
1. Launch **AMD Vivado 2025.2** → **Open Project** → `D:\CKKS\FPGA-based-CKKS-Homomorphic-Encryption-of-Audio-with-Bootstrapping-using-Cloud-in-Zynq-7000\Encryption\Encryption_CKKS\Encryption_CKKS.xpr`.
2. In **Sources → Design Sources**:
   - Top wrapper is `design_1_wrapper` containing `processing_system7_0`, `ckks_enc_axi_ip_0`, `ps7_0_axi_periph`, and `rst_ps7_0_50M_0`.
   - RTL source modules live under `Encryption_CKKS.srcs\sources_1\new\`:
     - `ckks_params.vh` (global include with `N`, `D`, `Q_0`, `Q_L`, `K_WRAP`, `CHEB_DEG_D`, `DBL_ANGLE_R`, `BS_STAGE_*`)
     - `ckks_encoder.v`, `ckks_encryptor.v`, `ckks_enc_top.v`, `ckks_axi_wrapper.v`
     - `ckks_bootstrap_top.v` → `bs_mod_raise.v`, `bs_coeff_to_slot.v`, `bs_eval_mod.v`, `bs_slot_to_coeff.v`
     - `ntt_butterfly.v`, `barrett_reduction.v`, `ckks_he_alu.v`, `ckks_audio_bram.v`, `ckks_poly_mem64.v`

### 3.2 Run & Manually Inspect Behavioral Simulation in Vivado GUI
1. Open `Encryption_CKKS.srcs\sim_1\new\sim_lang_cfg.vh` and set the language you want to inspect in GUI (e.g., `"audio_hindi.mem"`, `"audio_tamil.mem"`, etc.):
   ```verilog
   `define AUDIO_MEM_MACRO "audio_hindi.mem"
   `define OUT_CIPHER_MACRO "rtl_cipher_hindi.txt"
   `define OUT_BOOT_MACRO "rtl_boot_hindi.txt"
   ```
2. Verify `tb_ckks_enc_audio` is bold (**Top**) under **Simulation Sources → sim_1**.
3. Click **Flow Navigator → SIMULATION → Run Simulation → Run Behavioral Simulation**.
4. In the Waveform Viewer, drag these signals from **Scope → `tb_ckks_enc_audio` → `dut`** into the waveform window:
   - `X_in` (Radix → **Signed Decimal**) and `M_signed_dbg` (verify `M = X` for $D=2^{15}$)
   - `C1_out`, `C2_out`, `c_valid_out`, `frame_idx_out`, `enc_all_done`
   - `u_bootstrap/bs_stage` (Radix → **Unsigned Decimal**) — observe `1` (`ModRaise`) → `2` (`CoeffToSlot`) → `3` (`EvalMod`) → `4` (`SlotToCoeff`) → `5` (`Done`)
   - `m_boot_out`, `C1_boot_out`, `C2_boot_out`, `bs_done_out`
5. Click **Run All (`F3`)** on the simulator toolbar (takes ~5 ms of sim time).
6. Check the **Tcl Console** for:
   - `[TB] Encryption complete: 40960 ciphertext pairs (C1, C2) generated.`
   - `[TB] Bootstrapping complete: 1024 refreshed coeffs. Stages observed: S1=1 S2=1 S3=1 S4=1`
7. Click **Close Simulation** when done.

### 3.3 Edit RTL & Re-Package the AXI4-Lite IP Safely in Vivado GUI
> **Important Rule When Re-Packaging:** If you modify RTL inside `Encryption_CKKS.srcs\sources_1\new\` and want to re-package `ckks_enc_axi_ip`, **do NOT** run `Tools → Create and Package New IP` while `design_1.bd` is still inside the project (Vivado will report a `subcoreRef` parent-cycle error). Use **one** of these two clean methods:
- **Method A (Recommended — Edit in IP Packager):**
  1. Open `design_1.bd` → right-click `ckks_enc_axi_ip_0` → **Edit in IP Packager** → click **OK**.
  2. Make your RTL edits in the temporary packager window → go to **Package IP** tab → **Review and Package** → **Re-Package IP**.
  3. Back in the main project, click the yellow banner **Report IP Status** → **Upgrade Selected** → **Generate Output Products**.
- **Method B (Full Automated Rebuild via Vivado Tcl Console):**
  In Vivado's bottom **Tcl Console**, run:
  ```tcl
  source D:/CKKS/FPGA-based-CKKS-Homomorphic-Encryption-of-Audio-with-Bootstrapping-using-Cloud-in-Zynq-7000/Encryption/scripts/build_enc_ip_and_bitstream.tcl
  ```
  *(This safely removes the old `design_1.bd`, re-packages `ckks_enc_axi_ip`, rebuilds `design_1.bd`, runs Synthesis + Implementation + Bitstream, and exports `design_1_wrapper.xsa`.)*

### 3.4 Verify Block Design (`design_1.bd`) & Switch BRAM Audio Language in GUI
1. Click **Flow Navigator → IP INTEGRATOR → Open Block Design**.
2. *(Optional)* Double-click `ckks_enc_axi_ip_0` to change default `AUDIO_MEM` (e.g., `"audio_tamil.mem"`).
3. Double-click `processing_system7_0` → **Clock Configuration → PL Fabric Clocks** → confirm `FCLK_CLK0` = **`50.000 MHz`**.
4. Click the **Address Editor** tab → confirm `ckks_enc_axi_ip_0 / s_axi / reg0` is Offset **`0x4000_0000`**, Range **`64K`**.
5. Press **`F6`** (**Validate Design**) → confirm **"Validation successful"** → press **`Ctrl+S`**.
6. In **Sources**, right-click `design_1.bd` → **Create HDL Wrapper** → **Let Vivado manage wrapper and auto-update** → verify `design_1_wrapper` is bold (**Top**).

### 3.5 Run Synthesis, Implementation, Bitstream & Export Hardware in Vivado GUI
1. **Flow Navigator → SYNTHESIS → Run Synthesis** → wait for **Synthesis Complete**.
2. **Flow Navigator → IMPLEMENTATION → Run Implementation** → wait for **`write_bitstream` / `route_design` Complete** → select **Open Implemented Design**:
   - Open **Timing** tab at bottom → check **Intra-Clock Paths → `clk_fpga_0`**:
     - Encryption expected: **WNS ≈ `+3.463 ns`**, **TNS = `0.000 ns`**, **0 failing endpoints**.
   - Open **Utilization** tab (or **Report Utilization**):
     - Encryption expected: `2,148 LUTs (4.04%)`, `2,056 FFs (1.93%)`, `45.5 BRAM tiles (32.50%)`, `26 DSP48E1 (11.82%)`.
3. **Flow Navigator → PROGRAM AND DEBUG → Generate Bitstream** → creates `Encryption_CKKS.runs\impl_1\design_1_wrapper.bit`.
4. **File → Export → Export Hardware...** → **Next** → select **Include bitstream** → **Next** → save `design_1_wrapper.xsa` in `Encryption_CKKS\` → **Finish**.

### 3.6 Replicate the Same GUI Flow for `Decryption_CKKS`
1. Open `D:\CKKS\FPGA-based-CKKS-Homomorphic-Encryption-of-Audio-with-Bootstrapping-using-Cloud-in-Zynq-7000\Decryption\Decryption_CKKS\Decryption_CKKS.xpr`.
2. **Simulation in GUI:** Copy `Encryption\sim_work\rtl_cipher_hindi.txt` into `Decryption_CKKS.sim\sim_1\behav\xsim\` (first run **Run Behavioral Simulation** once so the folder exists, or run `tb_ckks_dec_audio` in GUI after copying `rtl_cipher_hindi.txt` there), add `M_signed_out`, `X_dec_out`, `valid_out`, `frame_done_out` to waveform, and press `F3`.
3. **Block Design & Build:** Open `design_1.bd`, verify `ckks_dec_axi_ip_0` @ `0x4000_0000` and `FCLK_CLK0 = 50 MHz`, then run **Run Synthesis** → **Run Implementation** (expected **WNS ≈ `+9.151 ns`**, `1,514 LUTs`, `1,459 FFs`, `12 BRAM tiles`) → **Generate Bitstream** → **File → Export → Export Hardware (Include bitstream)**.
   *(Or run in Tcl Console: `source D:/CKKS/FPGA-based-CKKS-Homomorphic-Encryption-of-Audio-with-Bootstrapping-using-Cloud-in-Zynq-7000/Decryption/scripts/build_dec_ip_and_bitstream.tcl`.)*

---

## 4. Step 3 — Live Verification on ZedBoard (`xc7z020clg484-1`)

### 4.1 Hardware Setup
1. Set ZedBoard boot jumpers (`MIO[6:2]`) to **JTAG Mode** (`00000` / all tied to `GND`).
2. Connect USB cable to **`J17` (PROG/JTAG)** and turn power **ON**. *(Blue `DONE` LED turns ON once programmed.)*

### 4.2 Run Live Hardware Verification (2 Languages or All 10 Languages)
From PowerShell in `D:\CKKS\FPGA-based-CKKS-Homomorphic-Encryption-of-Audio-with-Bootstrapping-using-Cloud-in-Zynq-7000`:
- **Fast 2-language + Live ThingSpeak test (~2 min):**
  ```powershell
  python .\Encryption\scripts\verify_live_fpga_and_cloud.py --langs hindi,tamil --write-key <THINGSPEAK_INPUT_WRITE_API_KEY> --channel-id 3606595 --read-key <THINGSPEAK_INPUT_READ_API_KEY>
  ```
- **All 10 Indian languages on real ZedBoard silicon (~4 min):**
  ```powershell
  python .\Encryption\scripts\verify_live_fpga_and_cloud.py --langs all --write-key <THINGSPEAK_INPUT_WRITE_API_KEY> --channel-id 3606595 --read-key <THINGSPEAK_INPUT_READ_API_KEY>
  ```

### 4.3 Optional Vitis + UART (`J14`) Flow
1. Build platforms & apps in **Vitis Unified IDE 2025.2** from `Encryption_CKKS\design_1_wrapper.xsa` ([ckks_enc_arm_app.c](../Encryption/cloud/ckks_enc_arm_app.c)) and `Decryption_CKKS\design_1_wrapper.xsa` ([ckks_dec_arm_app.c](../Decryption/cloud/ckks_dec_arm_app.c)).
2. Connect `J14` USB-UART, check its COM port in Device Manager, and run [ckks_audio_fpga_host.py](../Encryption/cloud/ckks_audio_fpga_host.py).

---

## 5. Step 4 — ThingSpeak Cloud Setup & Manual Verification

### 5.1 Active ThingSpeak Channels & API Keys
| Role | Channel Name | Channel ID | Fields | Keys |
| :--- | :--- | :---: | :--- | :--- |
| **Input (ENC FPGA → Cloud)** | `CKKS_ENC_Inputs` | `3606595` | `1:C1_x`, `2:C2_x`, `3:C1_y`, `4:C2_y`, `5:C1_add_ref`, `6:C2_add_ref`, `7:C1_xy_ref`, `8:C2_xy_ref` | Write: `<THINGSPEAK_INPUT_WRITE_API_KEY>` / Read: `<THINGSPEAK_INPUT_READ_API_KEY>` |
| **Output (Cloud → DEC FPGA)** | `CKKS_Cloud_Results` | `3606603` | `1:C1_add`, `2:C2_add`, `3:D1`, `4:D2`, `5:D3` | Write: `<THINGSPEAK_RESULT_WRITE_API_KEY>` / Read: `<THINGSPEAK_RESULT_READ_API_KEY>` |

### 5.2 MATLAB Analysis (`CKKS_Homomorphic_Add_Mult`)
1. Open **Apps → MATLAB Analysis → `CKKS_Homomorphic_Add_Mult` → Edit** (source in [thingspeak_ckks_cloud_ops.m](../Encryption/cloud/thingspeak_ckks_cloud_ops.m)).
2. Ensure `fprintf` uses **`%lu`** (not `%llu`) so MATLAB prints all `uint64` values cleanly:
   ```matlab
   fprintf('Input  : C1_x=%lu, C2_x=%lu, C1_y=%lu, C2_y=%lu\n', C1_x, C2_x, C1_y, C2_y);
   fprintf('FHE.Add: C1_add=%lu, C2_add=%lu\n', C1_add, C2_add);
   fprintf('FHE.Mul: D1=%lu, D2=%lu, D3=%lu\n', D1, D2, D3);
   ```
3. Click **Save and Run** and verify the `Output` pane matches **Channel 2 (`CKKS_Cloud_Results`) → Private View**.

### 5.3 React Auto-Trigger (`CKKS_Auto_Cloud_Compute`)
1. Open **Apps → React → New** *(always refresh `F5` if you just created `CKKS_Homomorphic_Add_Mult` so it appears in the dropdown)*.
2. Set:
   - **Condition Type:** `Numeric`
   - **Test Frequency:** `On Data Insertion`
   - **Condition:** `CKKS_ENC_Inputs (3606595)` → `1 (C1_x)` → `is greater than or equal to` → `0`
   - **Action:** `MATLAB Analysis` → `CKKS_Homomorphic_Add_Mult`
   - **Options:** **`Run action each time condition is met`**
3. Click **Save React**.

---

## 6. Step 5 — Manual Verification Checklist & Expected Results

| Verification Step | How to Verify | Expected Result |
| :--- | :--- | :--- |
| **1. Audio Extraction** | Listen to `Encryption\audio_vectors\audio_5s_<lang>.wav` | Clear 5-second speech (`40,960` samples @ `8,192 Hz`, middle file #500) |
| **2. Encrypted Audio Listening** | Listen to `Encryption\results\encrypted_audio\enc_cipher_c1_<lang>.wav` & open `waveform_comparison_<lang>.png` | Pure uniform white noise (`RMS = 18893.8`, `corr(Orig, C1) ≈ 0.000`, `EncSNR < 0 dB`) |
| **3. 10-Lang RTL Simulation** | Check `Encryption\results\all_10_languages_rtl_results.json` | All 10 languages: `40960 pts`, `Enc MaxErr = 13`, `SNR 48.22–71.42 dB`, `Boot(4-stg=OK)`, `Boot MaxErr = 32–39` |
| **4. Decrypted Audio Listening** | Listen to `Encryption\results\dec_rtl_<lang>.wav` | Clean recovered 5-second speech |
| **5. Vivado GUI Timing/Area** | Implemented Design → Timing & Utilization | Enc: `WNS = +3.463 ns`, `2148 LUT`, `45.5 BRAM`, `26 DSP`; Dec: `WNS = +9.151 ns`, `1514 LUT`, `12 BRAM` |
| **6. Live ZedBoard Silicon** | Check terminal output & `Encryption\results\live_fpga_hardware_results.json` | `BRAM=0xA00009C3`, `bs_stages_seen=0xF`, all 10 langs `MaxErr <= 12`, `FHE.Mul HW-vs-SW Diff = 0` |
| **7. ThingSpeak Cloud Plots** | Open Channel 1 (`3606595`) & Channel 2 (`3606603`) → Private View | Channel 2 `C1_add` / `C2_add` match Channel 1 `Fields 5 & 6` identically |
| **8. Full 40-Frame Cloud Math** | `python .\Encryption\cloud\thingspeak_ckks_cloud.py --lang-x hindi --lang-y tamil` & play `cloud_add_dec_hindi_tamil.wav` | `FHE.Add MaxErr=26, SNR=65.88 dB`; `FHE.Mul MaxErr=164, SNR=67.55 dB` |

---

## 7. Quick Clean-Room Re-Run Checklist (From Scratch)

```powershell
# 1. Extract 10 middle 5s audio samples
python .\Encryption\scripts\prepare_audio_datasets.py

# 2. Generate RLWE keys
python .\Encryption\scripts\generate_ckks_keys.py

# 3. Copy .mem files to Vivado mem folder (already done, repeat only if step 1 or 2 changed)
Copy-Item .\Encryption\keys\pk_*.mem .\Encryption\Encryption_CKKS\Encryption_CKKS.srcs\sources_1\mem\
Copy-Item .\Encryption\audio_vectors\audio_*.mem .\Encryption\Encryption_CKKS\Encryption_CKKS.srcs\sources_1\mem\

# 4. Run 10-language RTL simulation + verify SNR & 4-stage Bootstrapping
python .\Encryption\scripts\run_all_languages_sim.py

# 5. Export playable encrypted ciphertext .wav files & 3-panel waveform PNGs
python .\Encryption\scripts\export_encrypted_audio_wavs.py

# 6. (In Vivado GUI) Open Encryption_CKKS.xpr & Decryption_CKKS.xpr to inspect/simulate/synth/impl/bitstream/export XSA

# 7. Run live ZedBoard + ThingSpeak end-to-end verification
python .\Encryption\scripts\verify_live_fpga_and_cloud.py --langs all --write-key <THINGSPEAK_INPUT_WRITE_API_KEY> --channel-id 3606595 --read-key <THINGSPEAK_INPUT_READ_API_KEY>
```

### Register Map Quick Reference (`0x4000_0000`)

- **Encryption IP (`ckks_enc_axi_ip`):** `0x00 CONTROL` (`[0]=start_enc, [1]=bram_mode, [2]=start_bs, [3]=clear`), `0x04 AUDIO_X`, `0x08 STATUS` (`[0]=all_done, [1]=frame_done, [4:2]=bs_stage, [5]=bs_done, [11:6]=frame_idx, [15:12]=bs_stages_seen, [31:16]=enc_cnt`), `0x0C..0x18 C1/C2`, `0x1C SEED`, `0x20 RD_IDX`, `0x24..0x2C BS_IN`, `0x30..0x40 BS_OUT`.
- **Decryption IP (`ckks_dec_axi_ip`):** `0x00 CONTROL` (`[1:0]=op_mode 0:QL/1:Q1/2:RELIN, [2]=clear`), `0x04 STATUS` (`[0]=frame_done, [11:1]=dec_cnt`), `0x08..0x1C C1_D1/C2_D2/D3`, `0x20 RD_IDX`, `0x24 M_OUT`, `0x28 X_OUT`.
