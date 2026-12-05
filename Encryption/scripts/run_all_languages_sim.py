import json
import os
import subprocess
import time
import wave
import numpy as np

SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))
ENC_ROOT = os.path.dirname(SCRIPT_DIR)
SRC_DIR = os.path.join(ENC_ROOT, "Encryption_CKKS", "Encryption_CKKS.srcs", "sources_1", "new")
MEM_DIR = os.path.join(ENC_ROOT, "Encryption_CKKS", "Encryption_CKKS.srcs", "sources_1", "mem")
TB_FILE = os.path.join(ENC_ROOT, "Encryption_CKKS", "Encryption_CKKS.srcs", "sim_1", "new", "tb_ckks_enc_audio.v")
SIM_WORK = os.path.join(ENC_ROOT, "sim_work")
RESULTS_DIR = os.path.join(ENC_ROOT, "results")

XVLOG = r"C:\AMDDesignTools\2025.2\Vivado\bin\xvlog.bat"
XELAB = r"C:\AMDDesignTools\2025.2\Vivado\bin\xelab.bat"
XSIM  = r"C:\AMDDesignTools\2025.2\Vivado\bin\xsim.bat"

N = 1024
NUM_FRAMES = 40
TOTAL_SAMPLES = N * NUM_FRAMES
QL = 1 << 52
D = 1 << 15
SAMPLE_RATE = 8192

def sparse_mul(poly: np.ndarray, taps: list, mod: int) -> np.ndarray:
    res = [0] * N
    for idx, sgn in taps:
        for i in range(N):
            if i >= idx:
                res[i] = (res[i] + sgn * int(poly[i - idx])) % mod
            else:
                res[i] = (res[i] - sgn * int(poly[N + i - idx])) % mod
    return np.array(res, dtype=np.int64)

def save_wav(path: str, samples_i16: np.ndarray):
    with wave.open(path, "wb") as wf:
        wf.setnchannels(1)
        wf.setsampwidth(2)
        wf.setframerate(SAMPLE_RATE)
        wf.writeframes(samples_i16.astype("<i2").tobytes())

def main():
    os.makedirs(SIM_WORK, exist_ok=True)
    os.makedirs(RESULTS_DIR, exist_ok=True)

    with open(os.path.join(ENC_ROOT, "keys", "ckks_secret_key.json"), encoding="utf-8") as f:
        S_taps = json.load(f)["S_taps"]

    with open(os.path.join(ENC_ROOT, "audio_vectors", "audio_manifest.json"), encoding="utf-8") as f:
        manifest = json.load(f)

    rtl_srcs = sorted(
        os.path.join(SRC_DIR, fn)
        for fn in os.listdir(SRC_DIR)
        if fn.endswith(".v")
    )

    subprocess.run([XVLOG, "-i", SRC_DIR, *rtl_srcs], cwd=SIM_WORK, check=True, stdout=subprocess.DEVNULL, stderr=subprocess.STDOUT)

    all_results = []
    print("=" * 100)
    print("  CKKS RTL Simulation & Verification Across All 10 Indian Languages (5s Middle Audio)")
    print("=" * 100)

    for entry in manifest["languages"]:
        lang = entry["language"]
        lang_l = lang.lower()
        mem_name = entry["mem_file"]
        out_cipher = f"rtl_cipher_{lang_l}.txt"
        out_boot = f"rtl_boot_{lang_l}.txt"
        snap_name = f"snap_{lang_l}"

        t0 = time.time()
        with open(os.path.join(SIM_WORK, "sim_lang_cfg.vh"), "w", encoding="ascii") as cfg:
            cfg.write(f'`define AUDIO_MEM_MACRO "{mem_name}"\n')
            cfg.write(f'`define OUT_CIPHER_MACRO "{out_cipher}"\n')
            cfg.write(f'`define OUT_BOOT_MACRO "{out_boot}"\n')

        subprocess.run([XVLOG, "-i", SIM_WORK, "-i", SRC_DIR, TB_FILE], cwd=SIM_WORK, check=True, stdout=subprocess.DEVNULL, stderr=subprocess.STDOUT)
        subprocess.run([XELAB, "tb_ckks_enc_audio", "-s", snap_name], cwd=SIM_WORK, check=True, stdout=subprocess.DEVNULL, stderr=subprocess.STDOUT)
        sim_proc = subprocess.run([XSIM, snap_name, "-runall"], cwd=SIM_WORK, check=True, capture_output=True, text=True)
        elapsed = time.time() - t0

        stages_ok = all(
            tag in sim_proc.stdout
            for tag in [
                "Stage 1: ModRaise",
                "Stage 2: CoeffToSlot",
                "Stage 3: EvalMod",
                "Stage 4: SlotToCoeff",
                "Stages observed: S1=1 S2=1 S3=1 S4=1",
            ]
        )

        with open(os.path.join(MEM_DIR, mem_name), encoding="ascii") as mf:
            orig_u16 = [int(x.strip(), 16) for x in mf if x.strip()]
        orig_i16 = np.array([x - 65536 if x >= 32768 else x for x in orig_u16], dtype=np.int64)

        c1_all = np.zeros(TOTAL_SAMPLES, dtype=np.int64)
        c2_all = np.zeros(TOTAL_SAMPLES, dtype=np.int64)
        c_cnt = 0
        with open(os.path.join(SIM_WORK, out_cipher), encoding="ascii") as cf:
            for line in cf:
                fr, idx, h1, h2 = line.split()
                pos = int(fr) * N + int(idx)
                c1_all[pos] = int(h1, 16)
                c2_all[pos] = int(h2, 16)
                c_cnt += 1

        dec_i16 = np.zeros(TOTAL_SAMPLES, dtype=np.int64)
        for fr in range(NUM_FRAMES):
            c1 = c1_all[fr * N:(fr + 1) * N]
            c2 = c2_all[fr * N:(fr + 1) * N]
            c2s = sparse_mul(c2, S_taps, QL)
            m_rec = (c1 + c2s) % QL
            m_rec = np.where(m_rec >= QL // 2, m_rec - QL, m_rec)
            dec_i16[fr * N:(fr + 1) * N] = m_rec

        err = dec_i16 - orig_i16
        mse = float(np.mean(err.astype(np.float64) ** 2))
        sig_pow = float(np.mean(orig_i16.astype(np.float64) ** 2))
        snr_db = 10.0 * np.log10(sig_pow / mse) if mse > 0 else 99.9
        corr = float(np.corrcoef(orig_i16.astype(np.float64), dec_i16.astype(np.float64))[0, 1])

        save_wav(os.path.join(RESULTS_DIR, f"dec_rtl_{lang_l}.wav"), np.clip(dec_i16, -32768, 32767))

        c1b = np.zeros(N, dtype=np.int64)
        c2b = np.zeros(N, dtype=np.int64)
        mb_ref = np.zeros(N, dtype=np.int64)
        with open(os.path.join(SIM_WORK, out_boot), encoding="ascii") as bf:
            for line in bf:
                idx_s, mb_s, h1, h2 = line.split()
                idx = int(idx_s)
                c1b[idx] = int(h1, 16)
                c2b[idx] = int(h2, 16)
                mb_ref[idx] = int(mb_s)

        c2bs = sparse_mul(c2b, S_taps, QL)
        m_boot_dec = (c1b + c2bs) % QL
        m_boot_dec = np.where(m_boot_dec >= QL // 2, m_boot_dec - QL, m_boot_dec)
        boot_max_err = int(np.max(np.abs(m_boot_dec - orig_i16[:N])))
        boot_mse = float(np.mean((m_boot_dec - orig_i16[:N]).astype(np.float64) ** 2))

        row = {
            "language": lang,
            "source_file": entry["source_file"],
            "middle_index": entry["middle_index"],
            "samples_encrypted": c_cnt,
            "enc_max_abs_err": int(np.max(np.abs(err))),
            "enc_mse": round(mse, 4),
            "enc_snr_db": round(snr_db, 2),
            "enc_corr": round(corr, 8),
            "boot_stages_all_4_ok": stages_ok,
            "boot_max_abs_err": boot_max_err,
            "boot_mse": round(boot_mse, 4),
            "sim_wall_sec": round(elapsed, 2),
        }
        all_results.append(row)
        print(
            f"  {lang:10s} ({entry['source_file']}) | Enc: {c_cnt} pts, MaxErr={row['enc_max_abs_err']:2d}, "
            f"SNR={row['enc_snr_db']:5.2f} dB, r={row['enc_corr']:.6f} | "
            f"Boot(4-stg={'OK' if stages_ok else 'FAIL'}): MaxErr={boot_max_err:2d} | {elapsed:.1f}s"
        )

    out_json = os.path.join(RESULTS_DIR, "all_10_languages_rtl_results.json")
    with open(out_json, "w", encoding="utf-8") as jf:
        json.dump(all_results, jf, indent=2)
    print("=" * 100)
    print(f"  Saved complete 10-language RTL verification report to: {out_json}")
    print("=" * 100)

if __name__ == "__main__":
    main()
