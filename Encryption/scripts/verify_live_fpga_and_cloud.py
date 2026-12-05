import argparse
import json
import os
import subprocess
import sys
import tempfile
import zipfile
import numpy as np

SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))
ENC_ROOT = os.path.dirname(SCRIPT_DIR)
ROOT_FIN = os.path.dirname(ENC_ROOT)
DEC_ROOT = os.path.join(ROOT_FIN, "Decryption")

sys.path.insert(0, os.path.join(ENC_ROOT, "cloud"))
from thingspeak_ckks_cloud import (
    cloud_homomorphic_add,
    cloud_homomorphic_mult,
    decrypt_poly,
    thingspeak_upload_entry,
    thingspeak_fetch_feeds,
)

XSDB = r"C:\AMDDesignTools\2025.2\Vivado\bin\xsdb.bat"
ENC_XSA = os.path.join(ENC_ROOT, "Encryption_CKKS", "design_1_wrapper.xsa")
ENC_BIT = os.path.join(ENC_ROOT, "Encryption_CKKS", "Encryption_CKKS.runs", "impl_1", "design_1_wrapper.bit")
DEC_XSA = os.path.join(DEC_ROOT, "Decryption_CKKS", "design_1_wrapper.xsa")
DEC_BIT = os.path.join(DEC_ROOT, "Decryption_CKKS", "Decryption_CKKS.runs", "impl_1", "design_1_wrapper.bit")
RESULTS_DIR = os.path.join(ENC_ROOT, "results")

BASE = 0x40000000
N = 1024
Q0 = 1 << 22
D = 1 << 15
QL = 1 << 52

def extract_ps7_init(xsa_path: str, out_dir: str) -> str:
    with zipfile.ZipFile(xsa_path, "r") as zf:
        for name in zf.namelist():
            if name.endswith("ps7_init.tcl"):
                zf.extract(name, out_dir)
                return os.path.join(out_dir, name).replace("\\", "/")
    raise FileNotFoundError(f"ps7_init.tcl not found inside {xsa_path}")

def run_xsdb(tcl_script: str) -> str:
    with tempfile.NamedTemporaryFile("w", suffix=".tcl", delete=False, encoding="ascii") as tf:
        tf.write(tcl_script)
        tcl_path = tf.name
    try:
        proc = subprocess.run([XSDB, tcl_path], capture_output=True, text=True)
        if proc.returncode != 0:
            raise RuntimeError(f"xsdb failed (rc={proc.returncode}):\n{proc.stderr}\n{proc.stdout}")
        return proc.stdout
    finally:
        if os.path.exists(tcl_path):
            os.remove(tcl_path)

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--langs", default="all", help="'all' or comma-separated list e.g. hindi,tamil")
    parser.add_argument("--write-key", default=None, help="Optional ThingSpeak Write API Key")
    parser.add_argument("--channel-id", default=None, help="Optional ThingSpeak Channel ID")
    parser.add_argument("--read-key", default=None, help="Optional ThingSpeak Read API Key")
    args = parser.parse_args()

    os.makedirs(RESULTS_DIR, exist_ok=True)
    with open(os.path.join(ENC_ROOT, "audio_vectors", "audio_manifest.json"), encoding="utf-8") as f:
        manifest = json.load(f)
    with open(os.path.join(ENC_ROOT, "keys", "ckks_public_bundle.json"), encoding="utf-8") as f:
        pub = json.load(f)
    with open(os.path.join(ENC_ROOT, "keys", "ckks_secret_key.json"), encoding="utf-8") as f:
        sec = json.load(f)

    S = sec["S"]
    Q1 = pub["Q0"] * pub["D"]
    W = pub["W"]

    all_langs = [e["language"] for e in manifest["languages"]]
    if args.langs != "all":
        wanted = {x.strip().lower() for x in args.langs.split(",")}
        all_langs = [l for l in all_langs if l.lower() in wanted]

    tmp_dir = tempfile.mkdtemp(prefix="ckks_fpga_")
    enc_ps7 = extract_ps7_init(ENC_XSA, os.path.join(tmp_dir, "enc"))
    dec_ps7 = extract_ps7_init(DEC_XSA, os.path.join(tmp_dir, "dec"))

    print("=" * 94)
    print("  LIVE HARDWARE VERIFICATION ON CONNECTED ZEDBOARD ZYNQ-7020 FPGA (xc7z020)")
    print("=" * 94)

    tcl_lines = [
        "connect",
        'targets -set -nocase -filter {name =~ "APU*"}',
        f'loadhw "{ENC_XSA.replace(os.sep, "/")}"',
        "rst -system",
        "after 300",
        f'fpga -file "{ENC_BIT.replace(os.sep, "/")}"',
        f'source "{enc_ps7}"',
        "ps7_init",
        "ps7_post_config",
        'targets -set -nocase -filter {name =~ "*Cortex-A9 MPCore #0*"}',
        "catch {stop}",

        f"mwr -force {BASE + 0x1C:#x} 0x20261202",
        f"mwr -force {BASE + 0x00:#x} 0x0000000B",
        "after 50",
        f"set st_bram [string trim [mrd -force -value {BASE + 0x08:#x}]]",
        'puts "BRAM_STATUS=$st_bram"',
        f"mwr -force {BASE + 0x00:#x} 0x00000000",
    ]

    lang_orig = {}
    for lang in all_langs:
        mem_path = os.path.join(ENC_ROOT, "audio_vectors", f"audio_{lang.lower()}.mem")
        with open(mem_path, encoding="ascii") as mf:
            u16 = [int(x.strip(), 16) for x in mf if x.strip()][:N]
        i16 = [x - 65536 if x >= 32768 else x for x in u16]
        lang_orig[lang] = i16

        tcl_lines.append(f"mwr -force {BASE + 0x00:#x} 0x00000008")
        for uval in u16:
            tcl_lines.append(f"mwr -force {BASE + 0x04:#x} {uval:#x}")
        tcl_lines.append("after 5")
        tcl_lines.append(f"set st_{lang} [string trim [mrd -force -value {BASE + 0x08:#x}]]")
        tcl_lines.append(f'puts "LANG_ST_{lang}=$st_{lang}"')
        for idx in range(N):
            tcl_lines.append(f"mwr -force {BASE + 0x20:#x} {idx}")
            tcl_lines.append(f"set c1l [string trim [mrd -force -value {BASE + 0x0C:#x}]]")
            tcl_lines.append(f"set c1h [string trim [mrd -force -value {BASE + 0x10:#x}]]")
            tcl_lines.append(f"set c2l [string trim [mrd -force -value {BASE + 0x14:#x}]]")
            tcl_lines.append(f"set c2h [string trim [mrd -force -value {BASE + 0x18:#x}]]")
            tcl_lines.append(f'puts "CT_{lang}_{idx}=$c1h $c1l $c2h $c2l"')

    bs_lang = all_langs[0]
    tcl_lines.append(f"mwr -force {BASE + 0x00:#x} 0x0000000C")
    for idx in range(N):
        m_val = lang_orig[bs_lang][idx]
        k_val = (idx % 11) - 5
        v_val = (m_val + k_val * Q0) & 0xFFFFFFFF
        c1_l0 = (m_val ^ 0x15A5A5) & 0x3FFFFF
        c2_l0 = (idx * 17) & 0x3FFFFF
        tcl_lines.append(f"mwr -force {BASE + 0x24:#x} {c1_l0:#x}")
        tcl_lines.append(f"mwr -force {BASE + 0x28:#x} {c2_l0:#x}")
        tcl_lines.append(f"mwr -force {BASE + 0x2C:#x} {v_val:#x}")
    tcl_lines.append("after 10")
    tcl_lines.append(f"set st_bs [string trim [mrd -force -value {BASE + 0x08:#x}]]")
    tcl_lines.append('puts "BS_STATUS=$st_bs"')
    for idx in range(N):
        tcl_lines.append(f"mwr -force {BASE + 0x20:#x} {idx}")
        tcl_lines.append(f"set bc1l [string trim [mrd -force -value {BASE + 0x30:#x}]]")
        tcl_lines.append(f"set bc1h [string trim [mrd -force -value {BASE + 0x34:#x}]]")
        tcl_lines.append(f"set bc2l [string trim [mrd -force -value {BASE + 0x38:#x}]]")
        tcl_lines.append(f"set bc2h [string trim [mrd -force -value {BASE + 0x3C:#x}]]")
        tcl_lines.append(f"set bm   [string trim [mrd -force -value {BASE + 0x40:#x}]]")
        tcl_lines.append(f'puts "BS_{idx}=$bc1h $bc1l $bc2h $bc2l $bm"')
    tcl_lines.append("exit")

    print(f"[1/4] Programming Encryption_CKKS onto ZedBoard xc7z020 ({len(all_langs)} languages + BRAM 5s + 4-Stage Bootstrapping)...")
    enc_stdout = run_xsdb("\n".join(tcl_lines))

    fpga_cts = {l: ([0] * N, [0] * N) for l in all_langs}
    bs_c1 = [0] * N
    bs_c2 = [0] * N
    bs_m = [0] * N
    hw_report = {"languages": [], "bram_5s": {}, "bootstrapping": {}, "cloud_and_fpga_dec": {}}

    for line in enc_stdout.splitlines():
        line = line.strip()
        if line.startswith("BRAM_STATUS="):
            st = int(line.split("=")[1], 0)
            hw_report["bram_5s"] = {
                "status_hex": f"0x{st:08X}",
                "enc_all_done": st & 1,
                "frame_idx": (st >> 6) & 0x3F,
                "enc_cnt": (st >> 16) & 0xFFFF,
            }
            print(f"  BRAM 5s Hindi Status : 0x{st:08X} | enc_all_done={st&1} | frame_idx={(st>>6)&0x3F} | enc_cnt={(st>>16)&0xFFFF}")
        elif line.startswith("LANG_ST_"):
            tag, val = line.split("=")
            lang = tag.replace("LANG_ST_", "")
            st = int(val, 0)
            print(f"  FPGA Stream [{lang:10s}]: status=0x{st:08X} frame_done={(st>>1)&1} enc_cnt={(st>>16)&0xFFFF}")
        elif line.startswith("CT_"):
            tag, rest = line.split("=")
            _, lang, idx_s = tag.split("_")
            c1h, c1l, c2h, c2l = [int(x, 0) for x in rest.split()]
            idx = int(idx_s)
            fpga_cts[lang][0][idx] = (c1h << 32) | c1l
            fpga_cts[lang][1][idx] = (c2h << 32) | c2l
        elif line.startswith("BS_STATUS="):
            st = int(line.split("=")[1], 0)
            hw_report["bootstrapping"]["status_hex"] = f"0x{st:08X}"
            hw_report["bootstrapping"]["bs_done"] = (st >> 5) & 1
            hw_report["bootstrapping"]["bs_stages_seen"] = f"0x{(st >> 12) & 0xF:X}"
            print(f"  FPGA 4-Stage Bootstrapping Status: 0x{st:08X} | bs_done={(st>>5)&1} | bs_stages_seen=0x{(st>>12)&0xF:X} (expect 0xF)")
        elif line.startswith("BS_"):
            tag, rest = line.split("=")
            idx = int(tag.split("_")[1])
            bc1h, bc1l, bc2h, bc2l, bm = [int(x, 0) for x in rest.split()]
            bs_c1[idx] = (bc1h << 32) | bc1l
            bs_c2[idx] = (bc2h << 32) | bc2l
            bs_m[idx] = bm - 0x100000000 if bm >= 0x80000000 else bm

    print("\n  Live FPGA Encryption Verification:")
    for lang in all_langs:
        c1, c2 = fpga_cts[lang]
        dec = decrypt_poly(c1, c2, S, QL)
        err = np.array(dec, dtype=np.int64) - np.array(lang_orig[lang], dtype=np.int64)
        snr = 10.0 * np.log10(np.mean(np.array(lang_orig[lang], dtype=np.float64) ** 2) / np.mean(err ** 2))
        max_e = int(np.max(np.abs(err)))
        hw_report["languages"].append({"language": lang, "max_abs_err": max_e, "snr_db": round(float(snr), 2)})
        print(f"    {lang:10s}: MaxErr={max_e:2d}, SNR={snr:5.2f} dB")

    bs_dec = decrypt_poly(bs_c1, bs_c2, S, QL)
    bs_err = np.array(bs_dec, dtype=np.int64) - np.array(lang_orig[bs_lang], dtype=np.int64)
    hw_report["bootstrapping"]["language"] = bs_lang
    hw_report["bootstrapping"]["max_abs_err"] = int(np.max(np.abs(bs_err)))
    print(f"  Live FPGA 4-Stage Bootstrapping ({bs_lang}) MaxErr: {np.max(np.abs(bs_err))}")

    lx = "Hindi" if "Hindi" in fpga_cts else all_langs[0]
    ly = "Tamil" if "Tamil" in fpga_cts else all_langs[-1]
    c1x, c2x = fpga_cts[lx]
    c1y, c2y = fpga_cts[ly]

    print(f"\n[2/4] Running Cloud FHE.Add & FHE.Mult on FPGA-Encrypted ({lx}, {ly})...")
    c1_add, c2_add = cloud_homomorphic_add(c1x, c2x, c1y, c2y, QL)
    _, _, (c1_xy, c2_xy) = cloud_homomorphic_mult(
        c1x, c2x, c1y, c2y, pub["B_eval"], pub["A_eval"], W, D, QL, Q1
    )

    if args.write_key:
        resp = thingspeak_upload_entry(
            args.write_key,
            {
                "field1": str(c1x[0]),
                "field2": str(c2x[0]),
                "field3": str(c1y[0]),
                "field4": str(c2y[0]),
                "field5": str(c1_add[0]),
                "field6": str(c2_add[0]),
                "field7": str(c1_xy[0]),
                "field8": str(c2_xy[0]),
            },
        )
        print("  Live ThingSpeak Cloud Upload Response:", resp)
        if args.channel_id:
            feeds = thingspeak_fetch_feeds(args.channel_id, args.read_key or "", results=1)
            print("  Live ThingSpeak Readback:", feeds.get("feeds", []))

    print("\n[3/4] Programming Decryption_CKKS bitstream and decrypting Cloud C_add & C_mult on xc7z020...")
    dec_tcl = [
        "connect",
        'targets -set -nocase -filter {name =~ "APU*"}',
        f'loadhw "{DEC_XSA.replace(os.sep, "/")}"',
        "rst -system",
        "after 300",
        f'fpga -file "{DEC_BIT.replace(os.sep, "/")}"',
        f'source "{dec_ps7}"',
        "ps7_init",
        "ps7_post_config",
        'targets -set -nocase -filter {name =~ "*Cortex-A9 MPCore #0*"}',
        "catch {stop}",

        f"mwr -force {BASE + 0x00:#x} 0x00000004",
        f"mwr -force {BASE + 0x00:#x} 0x00000000",
    ]
    for idx in range(N):
        dec_tcl.append(f"mwr -force {BASE + 0x08:#x} {c1_add[idx] & 0xFFFFFFFF:#x}")
        dec_tcl.append(f"mwr -force {BASE + 0x0C:#x} {(c1_add[idx] >> 32) & 0xFFFFFFFF:#x}")
        dec_tcl.append(f"mwr -force {BASE + 0x10:#x} {c2_add[idx] & 0xFFFFFFFF:#x}")
        dec_tcl.append(f"mwr -force {BASE + 0x14:#x} {(c2_add[idx] >> 32) & 0xFFFFFFFF:#x}")
    dec_tcl.append("after 5")
    dec_tcl.append(f"set dec_st_add [string trim [mrd -force -value {BASE + 0x04:#x}]]")
    dec_tcl.append('puts "DEC_ADD_ST=$dec_st_add"')
    for idx in range(N):
        dec_tcl.append(f"mwr -force {BASE + 0x20:#x} {idx}")
        dec_tcl.append(f"set mval [string trim [mrd -force -value {BASE + 0x24:#x}]]")
        dec_tcl.append('puts "DEC_ADD_' + str(idx) + '=$mval"')

    dec_tcl.append(f"mwr -force {BASE + 0x00:#x} 0x00000005")
    dec_tcl.append(f"mwr -force {BASE + 0x00:#x} 0x00000001")
    for idx in range(N):
        dec_tcl.append(f"mwr -force {BASE + 0x08:#x} {c1_xy[idx] & 0xFFFFFFFF:#x}")
        dec_tcl.append(f"mwr -force {BASE + 0x0C:#x} {(c1_xy[idx] >> 32) & 0xFFFFFFFF:#x}")
        dec_tcl.append(f"mwr -force {BASE + 0x10:#x} {c2_xy[idx] & 0xFFFFFFFF:#x}")
        dec_tcl.append(f"mwr -force {BASE + 0x14:#x} {(c2_xy[idx] >> 32) & 0xFFFFFFFF:#x}")
    dec_tcl.append("after 5")
    dec_tcl.append(f"set dec_st_mul [string trim [mrd -force -value {BASE + 0x04:#x}]]")
    dec_tcl.append('puts "DEC_MUL_ST=$dec_st_mul"')
    for idx in range(N):
        dec_tcl.append(f"mwr -force {BASE + 0x20:#x} {idx}")
        dec_tcl.append(f"set mval [string trim [mrd -force -value {BASE + 0x24:#x}]]")
        dec_tcl.append('puts "DEC_MUL_' + str(idx) + '=$mval"')
    dec_tcl.append("exit")

    dec_stdout = run_xsdb("\n".join(dec_tcl))

    fpga_dec_add = [0] * N
    fpga_dec_mul = [0] * N
    for line in dec_stdout.splitlines():
        line = line.strip()
        if line.startswith("DEC_ADD_ST="):
            st = int(line.split("=")[1], 0)
            print(f"  FPGA DEC Add Status : 0x{st:08X} frame_done={st&1} dec_cnt={(st>>1)&0x7FF}")
        elif line.startswith("DEC_MUL_ST="):
            st = int(line.split("=")[1], 0)
            print(f"  FPGA DEC Mult Status: 0x{st:08X} frame_done={st&1} dec_cnt={(st>>1)&0x7FF}")
        elif line.startswith("DEC_ADD_"):
            idx = int(line.split("=")[0].split("_")[2])
            v = int(line.split("=")[1], 0)
            fpga_dec_add[idx] = v - 0x100000000 if v >= 0x80000000 else v
        elif line.startswith("DEC_MUL_"):
            idx = int(line.split("=")[0].split("_")[2])
            v = int(line.split("=")[1], 0)
            fpga_dec_mul[idx] = v - 0x100000000 if v >= 0x80000000 else v

    add_ref = np.array([lang_orig[lx][i] + lang_orig[ly][i] for i in range(N)], dtype=np.int64)
    add_err = np.array(fpga_dec_add, dtype=np.int64) - add_ref
    add_snr = 10.0 * np.log10(np.mean(add_ref.astype(np.float64) ** 2) / np.mean(add_err ** 2))

    mul_sw_ref = np.array(decrypt_poly(c1_xy, c2_xy, S, Q1), dtype=np.int64)
    mul_hw_diff = int(np.max(np.abs(np.array(fpga_dec_mul, dtype=np.int64) - mul_sw_ref)))

    hw_report["cloud_and_fpga_dec"] = {
        "pair": [lx, ly],
        "add_max_err": int(np.max(np.abs(add_err))),
        "add_snr_db": round(float(add_snr), 2),
        "mult_hw_vs_sw_diff": mul_hw_diff,
    }
    with open(os.path.join(RESULTS_DIR, "live_fpga_hardware_results.json"), "w", encoding="utf-8") as jf:
        json.dump(hw_report, jf, indent=2)

    print("\n[4/4] End-to-End Hardware -> Cloud -> Hardware Summary:")
    print(f"  Cloud FHE.Add + FPGA Decrypt ({lx}+{ly}): MaxErr={np.max(np.abs(add_err)):2d}, SNR={add_snr:5.2f} dB")
    print(f"  Cloud FHE.Mul + FPGA Decrypt ({lx}*{ly}): HW-vs-SW Diff={mul_hw_diff} (0 = bit-exact FPGA decryption!)")
    print("=" * 94)

if __name__ == "__main__":
    main()
