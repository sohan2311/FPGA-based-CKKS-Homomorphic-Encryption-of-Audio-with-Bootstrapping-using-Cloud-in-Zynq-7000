import argparse
import os
import struct
import time
import numpy as np
import serial
from thingspeak_ckks_cloud import (
    cloud_homomorphic_add,
    cloud_homomorphic_mult,
    thingspeak_upload_entry,
)

SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))
ENC_ROOT = os.path.dirname(SCRIPT_DIR)
AUDIO_DIR = os.path.join(ENC_ROOT, "audio_vectors")

PORT = "COM6"
BAUD = 115200
N = 1024
NUM_FRAMES = 40
TOTAL_SAMPLES = N * NUM_FRAMES

def load_pcm_i16(lang: str) -> np.ndarray:
    mem_path = os.path.join(AUDIO_DIR, f"audio_{lang.lower()}.mem")
    with open(mem_path, encoding="ascii") as f:
        u16 = [int(x.strip(), 16) for x in f if x.strip()]
    return np.array([x - 65536 if x >= 32768 else x for x in u16], dtype=np.int16)

def stream_audio_to_enc_fpga(port: str, baud: int, pcm: np.ndarray):
    ser = serial.Serial(port, baud, timeout=5)
    ser.reset_input_buffer()
    ser.reset_output_buffer()
    time.sleep(0.3)

    ser.write(b"A\n")
    ser.flush()

    ready = False
    t0 = time.time()
    while time.time() - t0 < 5:
        line = ser.readline().decode("utf-8", errors="ignore").strip()
        if "AUDIO_ENC_READY" in line:
            ready = True
            break
    if not ready:
        ser.close()
        raise RuntimeError("ENC FPGA did not respond with AUDIO_ENC_READY")

    c1_out = np.zeros(TOTAL_SAMPLES, dtype=np.uint64)
    c2_out = np.zeros(TOTAL_SAMPLES, dtype=np.uint64)

    for fr in range(NUM_FRAMES):
        frame_bytes = pcm[fr * N:(fr + 1) * N].astype("<i2").tobytes()
        ser.write(frame_bytes)
        ser.flush()
        raw_ct = ser.read(N * 16)
        if len(raw_ct) != N * 16:
            ser.close()
            raise RuntimeError(f"Short read on frame {fr}: {len(raw_ct)}/{N*16}")
        for idx in range(N):
            c1, c2 = struct.unpack_from("<QQ", raw_ct, idx * 16)
            c1_out[fr * N + idx] = c1
            c2_out[fr * N + idx] = c2

    ser.close()
    return c1_out, c2_out

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--port", default=PORT)
    parser.add_argument("--baud", type=int, default=BAUD)
    parser.add_argument("--lang-x", default="hindi")
    parser.add_argument("--lang-y", default="tamil")
    parser.add_argument("--write-key", default=None)
    args = parser.parse_args()

    pcm_x = load_pcm_i16(args.lang_x)
    pcm_y = load_pcm_i16(args.lang_y)

    print(f"Streaming {args.lang_x} (5s, {len(pcm_x)} samples) to ENC FPGA on {args.port}...")
    c1x, c2x = stream_audio_to_enc_fpga(args.port, args.baud, pcm_x)
    print(f"Streaming {args.lang_y} (5s, {len(pcm_y)} samples) to ENC FPGA on {args.port}...")
    c1y, c2y = stream_audio_to_enc_fpga(args.port, args.baud, pcm_y)

    if args.write_key:
        resp = thingspeak_upload_entry(
            args.write_key,
            {
                "field1": str(int(c1x[0])),
                "field2": str(int(c2x[0])),
                "field3": str(int(c1y[0])),
                "field4": str(int(c2y[0])),
                "field5": str(1 << 52),
            },
        )
        print("Uploaded encrypted audio packet to ThingSpeak:", resp)

if __name__ == "__main__":
    main()
