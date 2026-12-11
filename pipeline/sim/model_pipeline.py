"""Model so nguyen cho dung kien truc cua mach (14 vong, 16 bit, Q3.13).

Dung de tra loi: sai so 9 LSB o ma goc 122 la loi MACH hay sai so CO HUU cua
thuat toan (bang A[i] chi 14 muc, so hoc 16 bit, dich phai so hoc)?

Mo ta vong lap giong het datapath BDF:
    x0 = K = 0x136F, y0 = 0, z0 = phase (Q3.13, 16 bit co dau)
    moi vong i = 0..13:
        neu z >= 0:  x <- x - (y >> i) ; y <- y + (x>>i) ; z <- z - A[i]
        neu z <  0:  x <- x + (y >> i) ; y <- y - (x>>i) ; z <- z + A[i]
    ket qua Sin = y, Cos = x  (16 bit, tran tu dong)

Chay:  python model_pipeline.py
"""

import math

A = [0x1922, 0x0ED6, 0x07D7, 0x03FB, 0x0200, 0x0100, 0x0080, 0x0040,
     0x0020, 0x0010, 0x0008, 0x0004, 0x0002, 0x0001]
K = 0x136F
ITER = 14


def s16(v):
    """Cat ve 16 bit co dau."""
    v &= 0xFFFF
    return v - 0x10000 if v & 0x8000 else v


def sar(v, n):
    """Dich phai so hoc (giong >>> tren reg co dau trong Verilog)."""
    return v >> n


def cordic(phase):
    x, y, z = K, 0, s16(phase)
    for i in range(ITER):
        if z >= 0:
            x, y, z = s16(x - sar(y, i)), s16(y + sar(x, i)), s16(z - A[i])
        else:
            x, y, z = s16(x + sar(y, i)), s16(y - sar(x, i)), s16(z + A[i])
    return s16(y), s16(x)


def ideal(code):
    """Gia tri ly tuong Q3.13, lam tron half-away-from-zero nhu spec."""
    a = code / 8192.0
    return (round_half_away(math.sin(a) * 8192.0),
            round_half_away(math.cos(a) * 8192.0))


def round_half_away(v):
    return int(v + 0.5) if v >= 0 else -int(-v + 0.5)


def main():
    print("So sanh model voi bang A[i] dung cong thuc:")
    for i, a in enumerate(A):
        want = round_half_away(math.atan(2.0 ** -i) * 8192.0)
        flag = "" if want == a else f"   <-- lech (dung {want})"
        print(f"  A[{i:2d}] = {a:5d}   cong thuc {want:5d}{flag}")

    print("\nTai ma goc 122 (0,85 do):")
    s, c = cordic(122)
    si, ci = ideal(122)
    print(f"  model  Sin={s:6d}  Cos={c:6d}")
    print(f"  ly tuong Sin={si:6d}  Cos={ci:6d}")
    print(f"  sai so  Sin={abs(s-si):5d}  Cos={abs(c-ci):5d} LSB")

    print("\nQuet 0..14280:")
    ms = mc = 0
    cs = cc = 0
    bad = 0
    for code in range(14281):
        s, c = cordic(code)
        si, ci = ideal(code)
        es, ec = abs(s - si), abs(c - ci)
        if es > ms:
            ms, cs = es, code
        if ec > mc:
            mc, cc = ec, code
        if es > 4 or ec > 4:
            bad += 1
    print(f"  sai so Sin cuc dai : {ms} LSB (ma goc {cs})")
    print(f"  sai so Cos cuc dai : {mc} LSB (ma goc {cc})")
    print(f"  so ma sai qua 4 LSB: {bad} / 14281")


if __name__ == "__main__":
    main()
