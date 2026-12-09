# AU16 — AU cộng/trừ 16 bit và bộ dịch phải

## Khối

| Khối | Cổng | Chức năng |
|---|---|---|
| `au16` | `A, B, Sub, Cin, SH → Y, Cout, Q` | Khối gộp: AU + bộ dịch |
| `addsub16` | `A, B, Sub, Cin → Y, Cout` | AU cộng/trừ 16 bit |
| `addsub16_pipe2` | `A, B, Sub, Cin, CLK → Y, Cout` | AU 2 tầng, kết quả trễ 1 chu kỳ |
| `shifter16` | `D, SH[3:0] → Q` | Dịch phải số học 0…15 bit |
| `shift16_1/2/4/8` | `D, EN → Q` | 4 tầng dịch 1/2/4/8 bit |
| `fa1`, `mux2_1` | — | Bộ cộng toàn phần, mux 2:1 |

```
Y = A + (B ⊕ Sub) + Cin
```

| Sub | Cin | Kết quả |
|---|---|---|
| 0 | 0 | `A + B` |
| 1 | 1 | `A − B` |
| 1 | 0 | `A − B − 1` |

`Q = A >>> SH` — dịch số học, điền bit dấu.

## Mô phỏng (ModelSim)

```powershell
$ms = "C:\altera\13.0sp1\modelsim_ase\win32aloem"
cd AU16
& "$ms\vlib.exe" work
& "$ms\vlog.exe" -quiet (Get-ChildItem rtl\*.v) sim\tb_de_xuat.v sim\tb_au16.v sim\tb_pipe2.v
& "$ms\vsim.exe" -c -quiet -do "run -all; quit -f" work.tb_de_xuat
& "$ms\vsim.exe" -c -quiet -do "run -all; quit -f" work.tb_au16
& "$ms\vsim.exe" -c -quiet -do "run -all; quit -f" work.tb_pipe2
```

Kết quả: `PASS (8 ca)`, `PASS (37 checks)`, `PASS (29 checks)`.

## Quartus

Mở `quartus/au16.qpf` (Quartus II 13.0.1, Cyclone II `EP2C35F672C6`).
`Waveform.vwf` có 8 ca, mỗi ca 100 ns. Muốn chạy: compile trước, rồi
Tools → Run Simulation Tool → Run Functional Simulation.

## Cấu trúc

```
AU16/
├─ blocks/    sơ đồ khối .bdf + symbol .bsf
├─ quartus/   project và Waveform.vwf
├─ rtl/       file .v chuyển từ .bdf (mô phỏng không cần Quartus)
├─ sim/       3 testbench (8 ca, 37 check, 29 check)
└─ docs/      báo cáo chi tiết phần việc
```
