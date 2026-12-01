# Phần việc 1 — AU cộng/trừ 16 bit và bộ dịch phải

**Người làm:** Đỗ Hoàng Nguyên · **Ngày:** 2026-11-30
**Mã đầu việc:** RTL-01 (theo kế hoạch nhóm)

Mạch cộng/trừ 16 bit và bộ dịch phải số học 16 bit, vẽ bằng sơ đồ khối Quartus (`.bdf`),
có kiểm tra bằng mô phỏng.

---

## 1. Có gì trong thư mục này

```
AU16/
├─ blocks/     9 sơ đồ khối .bdf + 9 symbol .bsf   ← XEM MẠCH (mở bằng Quartus)
├─ quartus/    au16.qpf / au16.qsf / Waveform.vwf  ← project + 8 ca kiểm tra
├─ rtl/        9 file .v chuyển từ .bdf            ← chạy mô phỏng KHÔNG cần Quartus
├─ sim/        tb_de_xuat.v (8 ca) · tb_au16.v (37 ca)
└─ docs/       ban-giao-au16.md (báo cáo chi tiết phần việc)
```

## 2. Các khối

| Khối | Cổng | Chức năng |
|---|---|---|
| `au16` | `A,B[15:0], Sub, Cin, SH[3:0] → Y[15:0], Cout, Q[15:0]` | **Khối gộp** — AU + bộ dịch |
| `addsub16` | `A,B[15:0], Sub, Cin → Y[15:0], Cout` | AU cộng/trừ 16 bit |
| `shifter16` | `D[15:0], SH[3:0] → Q[15:0]` | Dịch phải số học 0…15 bit |
| `shift16_1/2/4/8` | `D[15:0], EN → Q[15:0]` | 4 tầng dịch 1/2/4/8 bit |
| `fa1`, `mux2_1` | — | Khối con: bộ cộng toàn phần, mux 2:1 |

`Y = A + (B XOR Sub) + Cin` — `Sub=0` cộng, `Sub=1, Cin=1` trừ, `Sub=1, Cin=0` là `A−B−1`.
`Q = A >>> SH` (dịch **số học**, điền bit dấu).

> **Lưu ý:** khối gộp `au16` lấy ngõ vào bộ dịch từ **`A`**, không có cổng `D` riêng.

## 3. Chạy mô phỏng (không cần Quartus)

Cần ModelSim-Altera (đi kèm Quartus) — trên máy phòng lab là
`C:\altera\13.0sp1\modelsim_ase\win32aloem`.

```powershell
$ms = "C:\altera\13.0sp1\modelsim_ase\win32aloem"
cd AU16
& "$ms\vlib.exe" work
& "$ms\vlog.exe" -quiet (Get-ChildItem rtl\*.v) sim\tb_de_xuat.v sim\tb_au16.v
& "$ms\vsim.exe" -c -quiet -do "run -all; quit -f" work.tb_de_xuat
& "$ms\vsim.exe" -c -quiet -do "run -all; quit -f" work.tb_au16
```

Kết quả mong đợi:

```
[FINISH] PASS (8 ca de ra + 8 kiem tra, 0 loi)
[FINISH] PASS (37 checks)
```

## 4. Xem mạch trong Quartus

Mở `quartus/au16.qpf` (Quartus II 13.0.1, Cyclone II `EP2C35F672C6`).
Trong Project Navigator, double-click một `.bdf` để xem sơ đồ:

- `au16.bdf` → khối gộp, thấy 2 symbol con
- `addsub16.bdf` → 16 bộ cộng toàn phần + 16 cổng XOR
- `shifter16.bdf` → 4 tầng dịch
- `shift16_8.bdf` → 16 mux 2:1

## 5. Chạy mô phỏng trong Quartus

`quartus/Waveform.vwf` đã dựng sẵn **8 ca**, mỗi ca 100 ns (0–800 ns):

| # | Thời gian | A | B | Sub | Cin | SH | Kỳ vọng |
|---|---|---|---|---|---|---|---|
| 1 | 0–100 | 00FF | 0001 | 0 | 0 | 0 | `Y=0100, Cout=0` |
| 2 | 100–200 | FFFF | 0001 | 0 | 0 | 0 | `Y=0000, Cout=1` |
| 3 | 200–300 | 0003 | 0005 | 1 | 1 | 0 | `Y=FFFE` |
| 4 | 300–400 | 0005 | 0003 | 1 | 0 | 0 | `Y=0001, Cout=1` |
| 5 | 400–500 | 4000 | 0000 | 0 | 0 | 14 | `Q=0001` |
| 6 | 500–600 | 4000 | 0000 | 0 | 0 | 15 | `Q=0000` |
| 7 | 600–700 | 8000 | 0000 | 0 | 0 | 8 | `Q=FF80` |
| 8 | 700–800 | 8000 | 0000 | 0 | 0 | 1 | `Q=C000` |

Cách chạy: **Tools → Run Simulation Tool → Run Functional Simulation**.

Project đang đặt `EDA_SIMULATION_TOOL = ModelSim-Altera`, nên Quartus sẽ sinh testbench
rồi mở ModelSim. **Phải compile trước một lần** (Processing → Start Compilation, ~18 s),
vì bước sinh testbench cần database tổng hợp (`db/`).

Muốn dùng simulator của Quartus (không mở ModelSim, kết quả ghi thẳng vào `.vwf`):
Assignments → Settings → EDA Tool Settings → Simulation → **Tool name: None**, rồi
Run Functional Simulation.

## 6. Tài nguyên (Cyclone II `EP2C35F672C6`)

| Khối | Logic elements | Thanh ghi |
|---|---|---|
| `addsub16` | 32 | 0 |
| `shifter16` | 66 | 0 |
| `au16` (gộp) | **97 / 33.216 (< 1 %)** | 0 |

Cả hai thuần tổ hợp nên không có Fmax riêng; Fmax chỉ đo khi ghép vào datapath có thanh ghi.

## 7. Kết quả kiểm tra đã chạy

| Đường kiểm | Kết quả |
|---|---|
| ModelSim trên `rtl/` (8 ca của nhóm) | 8/8 PASS |
| ModelSim trên `rtl/` (bộ đầy đủ) | 37/37 PASS |
| Quartus Simulator trên `Waveform.vwf` | 8/8 PASS |
| ModelSim trên testbench Quartus sinh (netlist sau tổng hợp) | `Simulation passed !` |

## 8. Chưa làm (ngoài phạm vi phần 1)

Thanh ghi 16 bit, ROM `A[i]` 16 bit, bộ đếm vòng lặp, FSM, khối tách góc phần tư,
khối làm tròn Q2.21 → Q1.14.
