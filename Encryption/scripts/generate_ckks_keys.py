import json
import os
import numpy as np

SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))
ENC_ROOT = os.path.dirname(SCRIPT_DIR)
KEY_DIR = os.path.join(ENC_ROOT, "keys")

N = 1024
D = 1 << 15
Q0 = 1 << 22
L = 2
QL = Q0 * (D ** L)
W = 1 << 52
H_WEIGHT = 8

S_TAPS = [
    (13, +1),
    (97, -1),
    (211, +1),
    (349, -1),
    (503, +1),
    (641, +1),
    (787, -1),
    (919, +1),
]

def negacyclic_mul(a: list[int], b: list[int], mod: int) -> list[int]:

    n = len(a)
    res = [0] * n
    for i, ai in enumerate(a):
        if ai == 0:
            continue
        for j, bj in enumerate(b):
            if bj == 0:
                continue
            k = i + j
            if k < n:
                res[k] = (res[k] + ai * bj) % mod
            else:
                res[k - n] = (res[k - n] - ai * bj) % mod
    return res

def sparse_mul(poly: list[int], taps: list[tuple[int, int]], mod: int) -> list[int]:

    n = len(poly)
    res = [0] * n
    for idx, sgn in taps:
        for i in range(n):
            if i >= idx:
                res[i] = (res[i] + sgn * poly[i - idx]) % mod
            else:
                res[i] = (res[i] - sgn * poly[n + i - idx]) % mod
    return res

def main():
    os.makedirs(KEY_DIR, exist_ok=True)
    rng = np.random.default_rng(20261202)

    S = [0] * N
    for idx, sgn in S_TAPS:
        S[idx] = sgn

    A = [int(rng.integers(0, QL, dtype=np.int64)) for _ in range(N)]
    E = [int(x) for x in rng.integers(-1, 2, size=N)]

    AS = sparse_mul(A, S_TAPS, QL)
    B = [(-AS[i] + E[i]) % QL for i in range(N)]

    check = [(B[i] + AS[i]) % QL for i in range(N)]
    expected = [E[i] % QL for i in range(N)]
    assert check == expected, "Public key relation B + A*S == E (mod QL) failed!"

    WQL = W * QL
    import random as _py_rng
    _r = _py_rng.Random(20261202)
    A_eval = [_r.randrange(WQL) for _ in range(N)]
    E_eval = [int(x) for x in rng.integers(-1, 2, size=N)]
    S2 = negacyclic_mul(S, S, WQL)
    A_eval_S = sparse_mul(A_eval, S_TAPS, WQL)
    B_eval = [(-A_eval_S[i] + E_eval[i] + W * S2[i]) % WQL for i in range(N)]

    with open(os.path.join(KEY_DIR, "pk_a.mem"), "w", encoding="ascii") as fa:
        for v in A:
            fa.write(f"{v:016X}\n")
    with open(os.path.join(KEY_DIR, "pk_b.mem"), "w", encoding="ascii") as fb:
        for v in B:
            fb.write(f"{v:016X}\n")

    pub_bundle = {
        "N": N,
        "D": D,
        "Q0": Q0,
        "L": L,
        "QL": QL,
        "W": W,
        "H_WEIGHT": H_WEIGHT,
        "P_A": A,
        "P_B": B,
        "A_eval": A_eval,
        "B_eval": B_eval,
    }
    with open(os.path.join(KEY_DIR, "ckks_public_bundle.json"), "w", encoding="utf-8") as fp:
        json.dump(pub_bundle, fp)

    sec_bundle = {
        "N": N,
        "S_taps": S_TAPS,
        "S": S,
    }
    with open(os.path.join(KEY_DIR, "ckks_secret_key.json"), "w", encoding="utf-8") as fs:
        json.dump(sec_bundle, fs)

    print(f"Generated CKKS Keys successfully in {KEY_DIR}")
    print(f"  N={N}, D={D}, Q0={Q0}, QL={QL} (2^52), W={W} (2^52), h={H_WEIGHT}")
    print(f"  Verified Eq. (4): B + A*S == E (mod Q_L) across all {N} coefficients.")

if __name__ == "__main__":
    main()
