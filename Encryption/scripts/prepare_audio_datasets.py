import json
import os
import wave
import miniaudio
import numpy as np

SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))
ENC_ROOT = os.path.dirname(SCRIPT_DIR)
AUDIO_ROOT = os.path.abspath(os.path.join(ENC_ROOT, "..", "Audio"))
OUT_DIR = os.path.join(ENC_ROOT, "audio_vectors")

SAMPLE_RATE = 8192
DURATION_SEC = 5
N_RING = 1024
NUM_FRAMES = (SAMPLE_RATE * DURATION_SEC) // N_RING
TOTAL_SAMPLES = NUM_FRAMES * N_RING

def save_wav(path: str, samples_i16: np.ndarray, sample_rate: int = SAMPLE_RATE) -> None:
    with wave.open(path, "wb") as wf:
        wf.setnchannels(1)
        wf.setsampwidth(2)
        wf.setframerate(sample_rate)
        wf.writeframes(samples_i16.astype("<i2").tobytes())

def extract_middle_audio():
    os.makedirs(OUT_DIR, exist_ok=True)
    languages = sorted(
        d for d in os.listdir(AUDIO_ROOT)
        if os.path.isdir(os.path.join(AUDIO_ROOT, d))
    )

    manifest = {
        "sample_rate_hz": SAMPLE_RATE,
        "duration_sec": DURATION_SEC,
        "ring_dimension_N": N_RING,
        "num_frames": NUM_FRAMES,
        "total_samples": TOTAL_SAMPLES,
        "languages": []
    }

    print("=" * 85)
    print(f"  Extracting Middle 5-Second Audio Samples ({SAMPLE_RATE} Hz, {TOTAL_SAMPLES} samples = {NUM_FRAMES}x{N_RING})")
    print("=" * 85)

    for lang in languages:
        lang_dir = os.path.join(AUDIO_ROOT, lang)
        files = sorted(
            f for f in os.listdir(lang_dir)
            if os.path.isfile(os.path.join(lang_dir, f))
        )
        mid_idx = len(files) // 2
        mid_file = files[mid_idx]
        src_path = os.path.join(lang_dir, mid_file)

        orig_info = miniaudio.mp3_get_file_info(src_path)
        decoded = miniaudio.decode_file(
            src_path,
            output_format=miniaudio.SampleFormat.SIGNED16,
            nchannels=1,
            sample_rate=SAMPLE_RATE,
        )
        pcm = np.array(decoded.samples, dtype=np.int16)
        orig_len = len(pcm)

        if len(pcm) >= TOTAL_SAMPLES:
            pcm_5s = pcm[:TOTAL_SAMPLES]
        else:
            pcm_5s = np.pad(pcm, (0, TOTAL_SAMPLES - len(pcm)), mode="constant")

        wav_name = f"audio_5s_{lang.lower()}.wav"
        wav_path = os.path.join(OUT_DIR, wav_name)
        save_wav(wav_path, pcm_5s, SAMPLE_RATE)

        mem_name = f"audio_{lang.lower()}.mem"
        mem_path = os.path.join(OUT_DIR, mem_name)
        u16_vals = pcm_5s.astype(np.uint16)
        with open(mem_path, "w", encoding="ascii") as mf:
            for v in u16_vals:
                mf.write(f"{int(v):04X}\n")

        rms = float(np.sqrt(np.mean(pcm_5s.astype(np.float64) ** 2)))
        peak = int(np.max(np.abs(pcm_5s.astype(np.int32))))

        entry = {
            "language": lang,
            "total_files": len(files),
            "middle_index": mid_idx,
            "source_file": mid_file,
            "source_sample_rate": orig_info.sample_rate,
            "source_channels": orig_info.nchannels,
            "decoded_samples_at_8192hz": orig_len,
            "orig_duration_sec": round(orig_len / SAMPLE_RATE, 3),
            "padded_samples": TOTAL_SAMPLES,
            "min_pcm": int(pcm_5s.min()),
            "max_pcm": int(pcm_5s.max()),
            "peak_abs": peak,
            "rms_pcm": round(rms, 2),
            "wav_file": wav_name,
            "mem_file": mem_name,
        }
        manifest["languages"].append(entry)

        print(
            f"  {lang:10s} | idx={mid_idx:3d}/{len(files)} | {mid_file:10s} | "
            f"orig={orig_len/SAMPLE_RATE:.3f}s -> 5.000s | rms={rms:7.1f} | {mem_name}"
        )

    manifest_path = os.path.join(OUT_DIR, "audio_manifest.json")
    with open(manifest_path, "w", encoding="utf-8") as jf:
        json.dump(manifest, jf, indent=2)

    print("=" * 85)
    print(f"  Saved {len(languages)} WAV + MEM files and manifest to: {OUT_DIR}")
    print("=" * 85)

if __name__ == "__main__":
    extract_middle_audio()
