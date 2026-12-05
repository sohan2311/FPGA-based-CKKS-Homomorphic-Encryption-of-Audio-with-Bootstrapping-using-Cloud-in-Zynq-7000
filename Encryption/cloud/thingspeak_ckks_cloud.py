import argparse
import json
import os
import urllib.parse
import urllib.request
import wave
import numpy as np

SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))
ENC_ROOT = os.path.dirname(SCRIPT_DIR)
SIM_WORK = os.path.join(ENC_ROOT, "sim_work")
KEY_DIR = os.path.join(ENC_ROOT, "keys")
AUDIO_DIR = os.path.join(ENC_ROOT, "audio_vectors")
RESULTS_DIR = os.path.join(ENC_ROOT, "results")

N = 1024
NUM_FRAMES = 40
SAMPLE_RATE = 8192

P1 = 18446744069414584321
G1 = 7
P2 = 4179340454199820289
G2 = 3
P3 = 576460752303421441
G3 = 19

def _bit_reverse(arr, logn):
    out = list(arr)
    n = len(out)
    for i in range(n):
        j = int(f"{i:0{logn}b}"[::-1], 2)
        if i < j:
            out[i], out[j] = out[j], out[i]
    return out

def _ntt_negacyclic(a, p, g, inverse=False):

    n = len(a)
    logn = n.bit_length() - 1
    psi = pow(g, (p - 1) // (2 * n), p)
    if inverse:
        psi_inv = pow(psi, p - 2, p)
        x = list(a)
    else:
        psi_pows = [1] * n
        for i in range(1, n):
            psi_pows[i] = (psi_pows[i - 1] * psi) % p
        x = [(a[i] * psi_pows[i]) % p for i in range(n)]

    omega = pow(psi, 2, p)
    if inverse:
        omega = pow(omega, p - 2, p)

    x = _bit_reverse(x, logn)
    m = 2
    while m <= n:
        w_m = pow(omega, n // m, p)
        half = m // 2
        for k in range(0, n, m):
            w = 1
            for j in range(half):
                u = x[k + j]
                t = (w * x[k + j + half]) % p
                x[k + j] = (u + t) % p
                x[k + j + half] = (u - t) % p
                w = (w * w_m) % p
        m *= 2

    if inverse:
        n_inv = pow(n, p - 2, p)
        psi_inv_pows = [1] * n
        for i in range(1, n):
            psi_inv_pows[i] = (psi_inv_pows[i - 1] * psi_inv) % p
        x = [((x[i] * n_inv) % p * psi_inv_pows[i]) % p for i in range(n)]
    return x

def negacyclic_poly_mul_exact(a: list[int], b: list[int], mod_q: int) -> list[int]:

    a1 = _ntt_negacyclic([x % P1 for x in a], P1, G1, inverse=False)
    b1 = _ntt_negacyclic([x % P1 for x in b], P1, G1, inverse=False)
    c1 = _ntt_negacyclic([(a1[i] * b1[i]) % P1 for i in range(N)], P1, G1, inverse=True)

    a2 = _ntt_negacyclic([x % P2 for x in a], P2, G2, inverse=False)
    b2 = _ntt_negacyclic([x % P2 for x in b], P2, G2, inverse=False)
    c2 = _ntt_negacyclic([(a2[i] * b2[i]) % P2 for i in range(N)], P2, G2, inverse=True)

    a3 = _ntt_negacyclic([x % P3 for x in a], P3, G3, inverse=False)
    b3 = _ntt_negacyclic([x % P3 for x in b], P3, G3, inverse=False)
    c3 = _ntt_negacyclic([(a3[i] * b3[i]) % P3 for i in range(N)], P3, G3, inverse=True)

    p1_inv_p2 = pow(P1, P2 - 2, P2)
    P12 = P1 * P2
    p12_inv_p3 = pow(P12, P3 - 2, P3)
    P123 = P12 * P3
    half_P123 = P123 // 2

    out = [0] * N
    for i in range(N):
        t12 = ((c2[i] - c1[i]) * p1_inv_p2) % P2
        x12 = c1[i] + P1 * t12
        t123 = ((c3[i] - x12) * p12_inv_p3) % P3
        val = x12 + P12 * t123
        if val >= half_P123:
            val -= P123
        out[i] = val % mod_q
    return out

def cloud_homomorphic_add(c1x, c2x, c1y, c2y, mod_q):

    c1_add = [(c1x[i] + c1y[i]) % mod_q for i in range(len(c1x))]
    c2_add = [(c2x[i] + c2y[i]) % mod_q for i in range(len(c2x))]
    return c1_add, c2_add

def _center(vals, mod_q):
    half = mod_q // 2
    return [v - mod_q if v >= half else v for v in vals]

def cloud_homomorphic_mult(c1x, c2x, c1y, c2y, b_eval, a_eval, w_aux, d_scale, mod_qi, mod_qi_prev):

    c1x_s = _center(c1x, mod_qi)
    c2x_s = _center(c2x, mod_qi)
    c1y_s = _center(c1y, mod_qi)
    c2y_s = _center(c2y, mod_qi)

    d1 = negacyclic_poly_mul_exact(c1x_s, c1y_s, mod_qi)
    p12 = negacyclic_poly_mul_exact(c1x_s, c2y_s, mod_qi)
    p21 = negacyclic_poly_mul_exact(c2x_s, c1y_s, mod_qi)
    d2 = [(p12[i] + p21[i]) % mod_qi for i in range(N)]
    d3 = negacyclic_poly_mul_exact(c2x_s, c2y_s, mod_qi)

    d3_s = _center(d3, mod_qi)
    wql = w_aux * mod_qi
    be_s = _center(b_eval, wql)
    ae_s = _center(a_eval, wql)

    P123 = P1 * P2 * P3
    d3_be = _center(negacyclic_poly_mul_exact(d3_s, be_s, P123), P123)
    d3_ae = _center(negacyclic_poly_mul_exact(d3_s, ae_s, P123), P123)

    c1_relin = [((d1[i] + ((d3_be[i] + (w_aux >> 1)) // w_aux)) % mod_qi) for i in range(N)]
    c2_relin = [((d2[i] + ((d3_ae[i] + (w_aux >> 1)) // w_aux)) % mod_qi) for i in range(N)]

    c1_rs_in = _center(c1_relin, mod_qi)
    c2_rs_in = _center(c2_relin, mod_qi)
    c1_xy = [(((c1_rs_in[i] + (d_scale >> 1)) // d_scale) % mod_qi_prev) for i in range(N)]
    c2_xy = [(((c2_rs_in[i] + (d_scale >> 1)) // d_scale) % mod_qi_prev) for i in range(N)]
    return (d1, d2, d3), (c1_relin, c2_relin), (c1_xy, c2_xy)

def thingspeak_upload_entry(write_api_key: str, fields: dict, timeout: int = 10) -> dict:

    params = {"api_key": write_api_key}
    params.update(fields)
    url = "https://api.thingspeak.com/update.json"
    data = urllib.parse.urlencode(params).encode("utf-8")
    req = urllib.request.Request(url, data=data, method="POST")
    with urllib.request.urlopen(req, timeout=timeout) as resp:
        return json.loads(resp.read().decode("utf-8"))

def thingspeak_fetch_feeds(channel_id: str, read_api_key: str = "", results: int = 5, timeout: int = 10) -> dict:

    q = f"results={results}"
    if read_api_key:
        q += f"&api_key={urllib.parse.quote(read_api_key)}"
    url = f"https://api.thingspeak.com/channels/{channel_id}/feeds.json?{q}"
    with urllib.request.urlopen(url, timeout=timeout) as resp:
        return json.loads(resp.read().decode("utf-8"))

def load_rtl_cipher(lang_lower: str):
    path = os.path.join(SIM_WORK, f"rtl_cipher_{lang_lower}.txt")
    c1 = [[0] * N for _ in range(NUM_FRAMES)]
    c2 = [[0] * N for _ in range(NUM_FRAMES)]
    with open(path, encoding="ascii") as f:
        for line in f:
            fr, idx, h1, h2 = line.split()
            c1[int(fr)][int(idx)] = int(h1, 16)
            c2[int(fr)][int(idx)] = int(h2, 16)
    return c1, c2

def load_orig_audio(lang_lower: str):
    path = os.path.join(AUDIO_DIR, f"audio_{lang_lower}.mem")
    with open(path, encoding="ascii") as f:
        u16 = [int(x.strip(), 16) for x in f if x.strip()]
    i16 = [x - 65536 if x >= 32768 else x for x in u16]
    return [i16[fr * N:(fr + 1) * N] for fr in range(NUM_FRAMES)]

def decrypt_poly(c1, c2, s_poly, mod_q):
    c2s = negacyclic_poly_mul_exact(c2, s_poly, mod_q)
    m = [(c1[i] + c2s[i]) % mod_q for i in range(N)]
    return _center(m, mod_q)

def save_wav(path: str, samples_i16):
    arr = np.clip(np.array(samples_i16, dtype=np.int64), -32768, 32767).astype("<i2")
    with wave.open(path, "wb") as wf:
        wf.setnchannels(1)
        wf.setsampwidth(2)
        wf.setframerate(SAMPLE_RATE)
        wf.writeframes(arr.tobytes())

def run_cloud_verification(lang_x="hindi", lang_y="tamil", write_key=None, channel_id=None, read_key=None):
    os.makedirs(RESULTS_DIR, exist_ok=True)
    with open(os.path.join(KEY_DIR, "ckks_public_bundle.json"), encoding="utf-8") as f:
        pub = json.load(f)
    with open(os.path.join(KEY_DIR, "ckks_secret_key.json"), encoding="utf-8") as f:
        sec = json.load(f)

    QL = pub["QL"]
    D = pub["D"]
    Q1 = pub["Q0"] * D
    W = pub["W"]
    B_eval = pub["B_eval"]
    A_eval = pub["A_eval"]
    S = sec["S"]

    c1x_all, c2x_all = load_rtl_cipher(lang_x)
    c1y_all, c2y_all = load_rtl_cipher(lang_y)
    mx_orig = load_orig_audio(lang_x)
    my_orig = load_orig_audio(lang_y)

    print("=" * 90)
    print(f"  Cloud Homomorphic Verification on RTL Ciphertexts: '{lang_x}' (+) and (*) '{lang_y}'")
    print("=" * 90)

    add_dec_all = []
    add_ref_all = []
    mult_dec_all = []
    mult_ref_all = []

    out_add_path = os.path.join(RESULTS_DIR, f"cloud_cadd_{lang_x}_{lang_y}.txt")
    out_mult_path = os.path.join(RESULTS_DIR, f"cloud_cmult_{lang_x}_{lang_y}.txt")

    with open(out_add_path, "w", encoding="ascii") as fa, open(out_mult_path, "w", encoding="ascii") as fm:
        for fr in range(NUM_FRAMES):

            c1_add, c2_add = cloud_homomorphic_add(c1x_all[fr], c2x_all[fr], c1y_all[fr], c2y_all[fr], QL)
            m_add_dec = decrypt_poly(c1_add, c2_add, S, QL)
            m_add_ref = [mx_orig[fr][i] + my_orig[fr][i] for i in range(N)]
            add_dec_all.extend(m_add_dec)
            add_ref_all.extend(m_add_ref)

            for idx in range(N):
                fa.write(f"{fr} {idx} {c1_add[idx]:016x} {c2_add[idx]:016x}\n")

            (d1, d2, d3), _, (c1_xy, c2_xy) = cloud_homomorphic_mult(
                c1x_all[fr], c2x_all[fr], c1y_all[fr], c2y_all[fr],
                B_eval, A_eval, W, D, QL, Q1
            )
            m_mult_dec = decrypt_poly(c1_xy, c2_xy, S, Q1)

            conv_raw = _center(negacyclic_poly_mul_exact(mx_orig[fr], my_orig[fr], QL), QL)
            m_mult_ref = [round(v / D) for v in conv_raw]
            mult_dec_all.extend(m_mult_dec)
            mult_ref_all.extend(m_mult_ref)

            for idx in range(N):
                fm.write(f"{fr} {idx} {c1_xy[idx]:016x} {c2_xy[idx]:016x}\n")

    add_err = np.array(add_dec_all, dtype=np.int64) - np.array(add_ref_all, dtype=np.int64)
    add_snr = 10.0 * np.log10(np.mean(np.array(add_ref_all, dtype=np.float64) ** 2) / np.mean(add_err ** 2))

    mult_err = np.array(mult_dec_all, dtype=np.int64) - np.array(mult_ref_all, dtype=np.int64)
    mult_snr = 10.0 * np.log10(np.mean(np.array(mult_ref_all, dtype=np.float64) ** 2) / np.mean(mult_err ** 2))

    save_wav(os.path.join(RESULTS_DIR, f"cloud_add_dec_{lang_x}_{lang_y}.wav"), add_dec_all)

    summary = {
        "pair": [lang_x, lang_y],
        "homomorphic_addition": {
            "frames": NUM_FRAMES,
            "samples": len(add_dec_all),
            "max_abs_err_M": int(np.max(np.abs(add_err))),
            "mse": round(float(np.mean(add_err ** 2)), 4),
            "snr_db": round(float(add_snr), 2),
        },
        "homomorphic_multiplication": {
            "frames": NUM_FRAMES,
            "samples": len(mult_dec_all),
            "max_abs_err_M": int(np.max(np.abs(mult_err))),
            "mse": round(float(np.mean(mult_err ** 2)), 4),
            "snr_db": round(float(mult_snr), 2),
        },
    }
    print(f"  FHE.Add (Enc({lang_x}) + Enc({lang_y})):  MaxErr={summary['homomorphic_addition']['max_abs_err_M']:3d} | SNR={add_snr:5.2f} dB")
    print(f"  FHE.Mul (Enc({lang_x}) * Enc({lang_y})):  MaxErr={summary['homomorphic_multiplication']['max_abs_err_M']:3d} | SNR={mult_snr:5.2f} dB")

    if write_key:
        fields = {
            "field1": str(c1x_all[0][0]),
            "field2": str(c2x_all[0][0]),
            "field3": str(c1y_all[0][0]),
            "field4": str(c2y_all[0][0]),
            "field5": str(c1_add[0]),
            "field6": str(c2_add[0]),
            "field7": str(c1_xy[0]),
            "field8": str(c2_xy[0]),
        }
        resp = thingspeak_upload_entry(write_key, fields)
        print(f"  ThingSpeak Live Upload Response: {resp}")
        if channel_id:
            feeds = thingspeak_fetch_feeds(channel_id, read_key or "", results=1)
            print(f"  ThingSpeak Live Readback: {feeds.get('feeds', [])}")

    with open(os.path.join(RESULTS_DIR, f"cloud_ops_{lang_x}_{lang_y}.json"), "w", encoding="utf-8") as jf:
        json.dump(summary, jf, indent=2)
    print("=" * 90)
    return summary

if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--lang-x", default="hindi")
    parser.add_argument("--lang-y", default="tamil")
    parser.add_argument("--write-key", default=None, help="ThingSpeak Write API Key for live upload")
    parser.add_argument("--channel-id", default=None, help="ThingSpeak Channel ID for live readback")
    parser.add_argument("--read-key", default=None, help="ThingSpeak Read API Key")
    args = parser.parse_args()
    run_cloud_verification(args.lang_x, args.lang_y, args.write_key, args.channel_id, args.read_key)
