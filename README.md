# CE118_DoAn

Đồ án CE118 — mạch tính sin/cos fixed-point 16 bit bằng CORDIC.

## Nội dung từng nhánh / thư mục

| Thư mục | Nội dung | Người làm |
|---|---|---|
| `HoN/MemBlock_Kconst/` | Khối nhớ, hằng số K | HoN |
| `AU16/` | **AU cộng/trừ 16 bit + bộ dịch phải** | Đỗ Hoàng Nguyên |

## AU16 — AU cộng/trừ 16 bit và bộ dịch phải

- 9 sơ đồ khối Quartus (`.bdf`) + symbol `.bsf`: `addsub16`, `shifter16`, `shift16_1/2/4/8`,
  `au16` (khối gộp), `fa1`, `mux2_1`
- Project `AU16/quartus/au16.qpf` — mở bằng Quartus II 13.0.1, Cyclone II `EP2C35F672C6`
- `AU16/quartus/Waveform.vwf` — 8 ca kiểm tra, mỗi ca 100 ns
- `AU16/rtl/` — 9 file Verilog chuyển từ `.bdf`, mô phỏng được **không cần Quartus**
- `AU16/sim/` — 2 testbench: 8 ca của nhóm và bộ đầy đủ 37 ca

Hướng dẫn chạy chi tiết: xem **`AU16/README.md`**.

Kết quả đã kiểm:

```
[FINISH] PASS (8 ca de ra + 8 kiem tra, 0 loi)
[FINISH] PASS (37 checks)
```
