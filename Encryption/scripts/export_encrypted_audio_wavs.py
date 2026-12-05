import json
import os
import wave
import numpy as np
from PIL import Image, ImageDraw

SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))
ENC_ROOT = os.path.dirname(SCRIPT_DIR)
SIM_WORK = os.path.join(ENC_ROOT, "sim_work")
AUDIO_DIR = os.path.join(ENC_ROOT, "audio_vectors")
RESULTS_DIR = os.path.join(ENC_ROOT, "results")
ENC_WAV_DIR = os.path.join(RESULTS_DIR, "encrypted_audio")

N = 1024
NUM_FRAMES = 40
TOTAL_SAMPLES = N * NUM_FRAMES
SAMPLE_RATE = 8192
QL_BITS = 52

def save_wav(path: str, samples_i16: np.ndarray):
    with wave.open(path, "wb") as wf:
        wf.setnchannels(1)
        wf.setsampwidth(2)
        wf.setframerate(SAMPLE_RATE)
        wf.writeframes(samples_i16.astype("<i2").tobytes())

def draw_waveform_panel(orig_i16, enc_i16, dec_i16, out_png, lang):
    W, H = 1200, 540
    img = Image.new("RGB", (W, H), (18, 20, 26))
    draw = ImageDraw.Draw(img)

    panels = [
        ("1. Original Plaintext 5s Audio (Intelligible Speech)", orig_i16, (76, 195, 255), 30),
        ("2. Encrypted CKKS Ciphertext C1 Audio (Uniform Pseudo-Random Noise)", enc_i16, (255, 110, 90), 200),
        ("3. Decrypted Recovered 5s Audio (Matches Original)", dec_i16, (100, 230, 140), 370),
    ]

    for title, sig, color, y0 in panels:
        ph = 130
        mid_y = y0 + ph // 2 + 15
        draw.rectangle([30, y0 + 20, W - 30, y0 + ph + 10], outline=(60, 65, 80), fill=(26, 29, 38))
        draw.text((35, y0 + 2), f"{lang} - {title}", fill=(230, 235, 245))
        draw.line([(30, mid_y), (W - 30, mid_y)], fill=(55, 60, 75), width=1)

        plot_w = W - 60
        step = max(1, len(sig) // plot_w)
        amp_scale = (ph * 0.44) / 32768.0
        for x in range(plot_w):
            chunk = sig[x * step:(x + 1) * step]
            if len(chunk) == 0:
                continue
            ymin = int(mid_y - np.max(chunk) * amp_scale)
            ymax = int(mid_y - np.min(chunk) * amp_scale)
            draw.line([(30 + x, ymin), (30 + x, ymax)], fill=color, width=1)

    img.save(out_png)

def main():
    os.makedirs(ENC_WAV_DIR, exist_ok=True)
    with open(os.path.join(AUDIO_DIR, "audio_manifest.json"), encoding="utf-8") as f:
        manifest = json.load(f)

    summary = []
    print("=" * 96)
    print("  Generating Playable Encrypted Ciphertext Audio (.wav) & Leakage Analysis (All 10 Languages)")
    print("=" * 96)

    for entry in manifest["languages"]:
        lang = entry["language"]
        lang_l = lang.lower()

        with open(os.path.join(AUDIO_DIR, entry["mem_file"]), encoding="ascii") as mf:
            u16 = [int(x.strip(), 16) for x in mf if x.strip()]
        orig_i16 = np.array([x - 65536 if x >= 32768 else x for x in u16], dtype=np.int16)

        c1_arr = np.zeros(TOTAL_SAMPLES, dtype=np.uint64)
        c2_arr = np.zeros(TOTAL_SAMPLES, dtype=np.uint64)
        with open(os.path.join(SIM_WORK, f"rtl_cipher_{lang_l}.txt"), encoding="ascii") as cf:
            for line in cf:
                fr, idx, h1, h2 = line.split()
                pos = int(fr) * N + int(idx)
                c1_arr[pos] = int(h1, 16)
                c2_arr[pos] = int(h2, 16)

        c1_i16 = ((c1_arr >> np.uint64(QL_BITS - 16)).astype(np.int32) - 32768).astype(np.int16)
        c2_i16 = ((c2_arr >> np.uint64(QL_BITS - 16)).astype(np.int32) - 32768).astype(np.int16)

        c1_wav = os.path.join(ENC_WAV_DIR, f"enc_cipher_c1_{lang_l}.wav")
        c2_wav = os.path.join(ENC_WAV_DIR, f"enc_cipher_c2_{lang_l}.wav")
        save_wav(c1_wav, c1_i16)
        save_wav(c2_wav, c2_i16)

        corr_c1 = float(np.corrcoef(orig_i16.astype(np.float64), c1_i16.astype(np.float64))[0, 1])
        corr_c2 = float(np.corrcoef(orig_i16.astype(np.float64), c2_i16.astype(np.float64))[0, 1])
        enc_rms = float(np.sqrt(np.mean(c1_i16.astype(np.float64) ** 2)))
        sig_pow = float(np.mean(orig_i16.astype(np.float64) ** 2))
        noise_pow = float(np.mean((c1_i16.astype(np.float64) - orig_i16.astype(np.float64)) ** 2))
        enc_snr = 10.0 * np.log10(sig_pow / noise_pow)

        dec_wav_path = os.path.join(RESULTS_DIR, f"dec_rtl_{lang_l}.wav")
        with wave.open(dec_wav_path, "rb") as wf:
            dec_i16 = np.frombuffer(wf.readframes(TOTAL_SAMPLES), dtype="<i2")

        png_path = os.path.join(ENC_WAV_DIR, f"waveform_comparison_{lang_l}.png")
        draw_waveform_panel(orig_i16, c1_i16, dec_i16, png_path, lang)

        summary.append({
            "language": lang,
            "c1_wav": f"enc_cipher_c1_{lang_l}.wav",
            "c2_wav": f"enc_cipher_c2_{lang_l}.wav",
            "waveform_png": f"waveform_comparison_{lang_l}.png",
            "corr_orig_vs_c1": round(corr_c1, 6),
            "corr_orig_vs_c2": round(corr_c2, 6),
            "c1_rms_pcm": round(enc_rms, 1),
            "enc_snr_db": round(enc_snr, 2),
        })
        print(
            f"  {lang:10s} | corr(Orig,C1)={corr_c1:+.5f} | corr(Orig,C2)={corr_c2:+.5f} | "
            f"C1_RMS={enc_rms:7.1f} | EncSNR={enc_snr:6.2f} dB | saved {os.path.basename(c1_wav)}"
        )

    with open(os.path.join(ENC_WAV_DIR, "encrypted_audio_analysis.json"), "w", encoding="utf-8") as jf:
        json.dump(summary, jf, indent=2)
    print("=" * 96)
    print(f"  Saved all encrypted WAVs & waveform PNGs to: {ENC_WAV_DIR}")
    print("=" * 96)

if __name__ == "__main__":
    main()
