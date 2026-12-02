# ROADMAP — Checklist công việc

## Tổng quan

| # | Việc | Trạng thái |
|---|---|---|
| Cơ bản 1 | Vẽ và kiểm tra AU cộng/trừ 16 bit, bộ dịch phải | ✅ **xong** |
| Cơ bản 2 | Thanh ghi, ROM, hằng số; ghép Datapath và các bus | ⬜ chưa |
| Cơ bản 3 | Controller → ver1 | ⬜ chưa |
| Pipeline 1 | AU pipeline 2 tầng và FSM | ⬜ chưa |
| Pipeline 2 | Controller cho AU, Datapath tầng 2 → ver2, ver3 | ⬜ chưa |

## Mạch cơ bản — việc 1 ✅

- [x] `Add_Sub_16bit`: `S, In_A[15:0], In_B[15:0] → Result[15:0]`
- [x] `Shift_Right_n_bit`: `D[15:0], S[3:0] → Y[15:0]`, dịch số học
- [x] Kiểm tra 8 ca: nhớ xuyên byte, tràn, trừ ra âm, trừ có mượn, dịch 14/15 bit, dịch số âm
- [x] Compile 0 lỗi — 97 LE

Sản phẩm trong repo: `AU16/` (`addsub16`, `shifter16`, `shift16_1/2/4/8`, `au16`).

## Mạch cơ bản — việc 2

- [ ] `register_16_bit` ×5 — `Load_EN, CLK, D[15:0] → Q[15:0]`
- [ ] `TRI` ×14 — `D[15:0], EN → Bus[15:0]`, tri-state
- [ ] `rom16_16_verilog` — `addr[3:0] → data[15:0]`, 14 giá trị (**viết bằng Verilog**)
- [ ] `K_const` (`0x136F`), `Zero_Const` (`0x0000`)
- [ ] `Up_Counter` — `E, Reset, Set, CLK → Q[3:0]`, đếm 0 đến 13
- [ ] `check13` — `Data[3:0] → is13`
- [ ] `datapath_ver1` — 3 bus (X, Y, Z) + bus kết quả AU
- [ ] Bảng trạng thái → tín hiệu `TRI`: mỗi trạng thái chỉ một `TRI` bật
- [ ] Mô phỏng một vòng lặp bằng tay: nạp R1–R5, bật từng `TRI`, kiểm bus

## Mạch cơ bản — việc 3

- [ ] Sơ đồ ASM
- [ ] `control_ver1` — `Start, Clk, i_equal_13, z_MSB → LoadR1..5, TriR1..5, Done`
- [ ] `CORDIC_ver1` (Controller + Datapath) và `CORDIC_ver1_test`
- [ ] 6 góc mốc 0°, 45°, 90°, 180°, −90°, 179° khớp model
- [ ] `Done` rộng 1 chu kỳ
- [ ] Đếm trên waveform: 87 chu kỳ

## Mạch pipeline — việc 1

- [ ] `Add_Sub_16bit_Pipeline_2Stage` — `S, In_A[15:0], In_B[15:0], clk → Result[15:0]`
- [ ] Tầng 1: 8 bộ cộng bit 0–7; thanh ghi giữ tổng, nhớ ra, `S`; tầng 2: 8 bộ cộng bit 8–15
- [ ] Thanh ghi phụ giữ `In_A[15:8]`, `In_B[15:8]`, `S`
- [ ] Bảng trạng thái FSM mới, thêm 1 trạng thái chờ mỗi vòng
- [ ] Hai phép liên tiếp hoàn thành trong 4 chu kỳ, kết quả khớp AU 1 tầng

## Mạch pipeline — việc 2

- [ ] `control_pipeline_AU` (sửa từ `control_ver1`) → **ver2**
- [ ] ver2: 101 chu kỳ, Fmax ≥ 130 MHz, kết quả khớp ver1
- [ ] `datapath_pipeline_au_stage_1` (i = 0–6, `check6`) và `_stage_2` (i = 7–13, `check13`)
- [ ] `control_pipeline_AU_Stage_1/2`
- [ ] Thanh ghi bàn giao x, y, z, i tại trạng thái Output tầng 1
- [ ] **ver3**: 102 chu kỳ cho 1 input, 102 + 52n cho n input; hai input chồng nhau

## Kiểm chứng (làm song song)

- [ ] Model số nguyên bit-exact sinh vector `z, sin, cos`
- [ ] Testbench tự so, in PASS/FAIL
- [ ] Quét toàn dải: số ca lệch, sai số cực đại (LSB)
- [ ] Đo LE, thanh ghi, Fmax, số chu kỳ cho cả 3 phiên bản
- [ ] File `.sdc` với `create_clock -period 20`
- [ ] DE2: `CORDIC_ver1_KIT`, hiển thị sin/cos trên LED 7 đoạn
- [ ] Báo cáo 6 chương

## Thời gian

| Tuần | Mạch cơ bản | Mạch pipeline |
|---|---|---|
| 1 | việc 1 ✅ | bắt đầu việc 1 |
| 2 | việc 2 | việc 1 |
| 3 | việc 3 | việc 2 |
| 4 | kiểm chứng, đo, DE2, báo cáo | |

## Số liệu đích

| Phiên bản | Chu kỳ / 1 input | Fmax | LE | Thanh ghi |
|---|---|---|---|---|
| ver1 | 87 | 88,02 MHz | 304 | 88 |
| ver2 | 101 | 134,52 MHz | 315 | 113 |
| ver3 | 102 (102 + 52n) | 134,05 MHz | 1.106 | 226 |

## File cần code

- [ ] `rom16_16_verilog.v` — ROM 14 × 16 bit. Bắt buộc viết Verilog: vẽ bằng decoder và cổng OR tốn khoảng 14 × 16 đầu vào cổng, mỗi lần đổi giá trị phải vẽ lại.
- [ ] `*.sdc` — ràng buộc clock `create_clock -period 20`, cần cho TimeQuest đo Fmax.
- [ ] `tb_*.v` — testbench, chỉ cần khi mô phỏng bằng ModelSim. Mô phỏng bằng `Waveform.vwf` của Quartus thì không cần.

Các khối còn lại đều vẽ bằng `.bdf`.

## Hằng số

```
K = 0x136F (0,60725)
A[i] = 0x1922, 0x0ED6, 0x07D7, 0x03FB, 0x0200, 0x0100, 0x0080,
       0x0040, 0x0020, 0x0010, 0x0008, 0x0004, 0x0002, 0x0001     (i = 0..13)
```

Kiến trúc tham chiếu chỉ hội tụ trong |z| ≤ 99,876°. Muốn đúng ±180° cần thêm khối tách góc
phần tư: +2 chu kỳ, khoảng +70 LE.
