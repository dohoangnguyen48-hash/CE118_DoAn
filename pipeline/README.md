# Pipeline — AU 2 tầng và FSM (việc 1)

Bản **vẽ bằng sơ đồ nguyên lý (BDF)** của mạch cơ bản: giữ nguyên datapath, thay AU 1 tầng
bằng **AU 2 tầng** (`addsub16_pipe2`), và viết lại FSM để chờ tầng 2 trả kết quả.

Toàn bộ mạch là file `.bdf`, không dùng Verilog cho phần thiết kế. File `.v` chỉ sinh ra để
mô phỏng (xem mục "Mô phỏng").

## Kết quả đo

Cùng một bộ cài đặt Quartus cho cả ba cột: `OPTIMIZATION_TECHNIQUE = SPEED`,
`PHYSICAL_SYNTHESIS_COMBO_LOGIC = ON`, `PHYSICAL_SYNTHESIS_REGISTER_RETIMING = ON`,
clock 20 ns, device EP2C35F672C6.

| Chỉ tiêu | Mạch cơ bản (BDF) | **Pipeline (BDF)** | Pipeline (Verilog) |
|---|---|---|---|
| Logic elements | 339 | **306** | 307 |
| Thanh ghi | 124 | **117** | 134 |
| Fmax (Slow 1200 mV 85 °C) | 98,70 MHz | **103,50 MHz** | 91,68 MHz |
| Slack @ 20 ns | +9,868 ns | **+10,338 ns** | +8,32 ns |
| Số chu kỳ / 1 góc | 85 | **99** | 99 |
| Sai số / lý tưởng (5 góc mốc) | ≤ 2 LSB | **≤ 2 LSB** | ≤ 2 LSB |
| Sai số / lý tưởng (quét 14281 góc) | ≤ 10 LSB | **≤ 10 LSB** | ≤ 10 LSB |
| Sai số / model số nguyên | 0 LSB | **0 LSB** | 0 LSB |

## Đường tới hạn — vì sao Fmax chỉ tăng 5 %

Đường tới hạn của **cả hai** mạch không phải bộ cộng mà là:

```
State_reg → OutputLogic (LoadR1) → bus ba trạng thái → shifter16 (4 tầng) → Register_16bit
```

Quartus in ra đúng đường này (`quartus_sta`, chân `CLK`, slack +10,338 ns):

| Bước | Cell | Trễ luỹ kế |
|---|---|---|
| 1 | `pl_state:u_st\|u_ff2` | 2,678 ns |
| 2 | `pl_out\|u_TriR3_r1` | 3,750 ns |
| 3 | `u_dp\|u_tri0[8]` (bus ba trạng thái) | 5,207 ns |
| 4 | `shifter16\|u_s2\|u_m8` (tầng dịch 2) | 7,066 ns |
| 5 | `u_dp\|BUS_D[8]` (gộp bus) | 9,564 ns |
| 6 | `Register_16bit:b2v_inst2\|inst9` | 12,360 ns |

Cyclone II không có bus ba trạng thái thật trong fabric, nên 16 khối `TRI` bị Quartus dịch
thành một mux rộng; mux này cộng với bộ dịch 4 tầng chiếm gần hết chu kỳ. Vì vậy chia bộ
cộng thành 2 tầng chỉ lời **+5 %** — muốn hơn nữa phải bỏ bus ba trạng thái (đổi kiến trúc
datapath của mạch cơ bản) hoặc pipeline chính khối điều khiển (việc 2 → ver3).

## Kiểm chứng

### 5 góc mốc — `sim/tb_pipeline.v`

0°, 15°, 45°, 78°, 90° → **PASS 10 checks**, sai số ≤ 2 LSB, 99 chu kỳ mỗi góc.

### Quét toàn dải — `sim/tb_sweep.v`

14281 mã góc (0 … 14280, tức 0 … 99,88°), chạy trọn trong một lần mô phỏng:

| Chỉ tiêu | Giá trị |
|---|---|
| Số mã góc | 14281 |
| Sai số Sin cực đại | **9 LSB** (mã góc 122 ≈ 0,85°) |
| Sai số Cos cực đại | **10 LSB** (mã góc 13257 ≈ 92,9°) |
| Sai số tuyệt đối trung bình | 1,76 LSB |
| Số mã vượt 2 LSB | 5437 (38,1 %) |
| Số mã vượt 4 LSB | 1057 (7,4 %) |
| Số mã vượt 8 LSB | 6 |
| Số chu kỳ mỗi góc | 99 (không đổi) |

> **Lưu ý về con số "≤ 2 LSB".** Con số ≤ 2 LSB chỉ đúng cho 5 góc mốc đã chọn. Quét đủ
> dải thì sai số cực đại là 10 LSB. Khi viết báo cáo phải ghi rõ phạm vi đo, đừng viết
> "sai số ≤ 2 LSB" mà không nói là đo trên 5 góc.

10 LSB ở Q3.13 = 0,0012 rad ≈ **0,070°**.

### Sai số này là của thuật toán, không phải lỗi mạch

Ba bằng chứng, đều tái tạo được:

1. **Mạch cơ bản quét cùng dải cho kết quả giống hệt từng bit.** Hai file dump
   `pipeline/sweep_pipeline.txt` và `basic/sweep_basic.txt` khớp nhau ở cả 14281 dòng
   (so bằng `.dsh/tools/compare_sweep.py`) → đổi AU 1 tầng sang 2 tầng không làm thay đổi
   một LSB nào.
2. **Model số nguyên của đúng kiến trúc này** (`sim/model_pipeline.py`: 14 vòng, 16 bit,
   bảng `A[i]` 14 mục) cho đúng cùng kết quả — 0/14281 mã lệch bit so với RTL.
3. **Nguyên nhân đã xác định: phép dịch phải trong vòng lặp làm tròn xuống.** Đổi sang
   làm tròn khi dịch (vẫn 14 vòng, vẫn 16 bit) thì mô hình cho sai số cực đại 5 LSB và
   chỉ còn **5** mã vượt 4 LSB thay vì 1057.

Hai hướng giảm sai số nếu nhóm muốn (đều là đổi kiến trúc, không phải sửa lỗi):

- Làm tròn thay vì cắt khi dịch: cần một bộ cộng nhỏ trước mỗi bộ dịch.
- Thêm 2–3 bit bảo vệ cho `x`, `y` trong vòng lặp (datapath 18–19 bit, ngõ ra vẫn 16 bit).

Sửa `A[4]` từ 512 về 511 (giá trị đúng của `atan 2⁻⁴`) **không** cải thiện: mô hình cho
10 LSB thay vì 9. Bảng `A[i]` hiện tại không phải nguồn sai số chính.

## Cấu trúc

```
pipeline/
├─ CORDIC_pipeline.bdf        top: nối datapath_pipe + control_pipeline_AU + eq13
├─ control_pipeline_AU.bdf    FSM, gọi 4 khối con bên dưới
│  ├─ pl_decode.bdf           Q[3..0] → S0..S12 (giải mã one-hot)
│  ├─ pl_next.bdf             S0..S12, Start, z_MSB, Eq13 → D3..D0
│  ├─ pl_state.bdf            4 DFF, D3..D0 → Q3..Q0
│  └─ pl_out.bdf              S0..S12 → 23 tín hiệu điều khiển
├─ datapath_pipe.bdf          datapath cơ bản, AU đổi thành addsub16_pipe2
├─ eq13.bdf                   so sánh i == 13
├─ addsub16*.bdf, au16.bdf, fa1.bdf, mux2_1.bdf, Mux21.bdf   khối số học
├─ shifter16.bdf, shift16_*.bdf                              bộ dịch
├─ Register_16bit.bdf, Up_couter.bdf, K_const.bdf, Zero_const.bdf
├─ ROM_LUT.sv                 ROM 14 × 16 bit (bảng A[i])
├─ sim/
│  ├─ tb_pipeline.v           testbench 5 góc
│  ├─ tb_sweep.v              testbench quét 14281 góc
│  └─ model_pipeline.py       model số nguyên của kiến trúc
├─ rtl/                       bản Verilog cũ, để đối chiếu — KHÔNG nằm trong project
├─ pipeline.qpf / .qsf / .sdc
└─ README.md
```

## FSM 13 trạng thái

Khác mạch cơ bản ở chỗ kết quả AU có sau 1 chu kỳ, nên mỗi phép phải **phát** ở trạng thái
trước và **nạp** ở trạng thái sau.

| Trạng thái | Tín hiệu bật | Việc |
|---|---|---|
| S0 | — | chờ `Start` |
| S1 | `TriInZ, TriZero, TriKconst, RST_Cnt, LoadR1..3` | nạp z, x = K, y = 0, i = 0 |
| S2 | `TriShift, TriR1, LoadR4` | dịch y |
| S3 | `TriShift, TriR2, LoadR5` | dịch x |
| S4 (z≥0) | `TriR1, TriR5, Sel_AU` | phát phép 1 |
| S5 | `TriAU, LoadR1, TriR2, TriR4` | nạp kết quả 1, phát phép 2 |
| S6 | `TriAU, LoadR2, TriROM, TriR3, Sel_AU` | nạp kết quả 2, phát phép 3 |
| S7 (z<0) | `TriR1, TriR5` | phát phép 1 (cộng) |
| S8 | `TriAU, LoadR1, TriR2, TriR4, Sel_AU` | nạp kết quả 1, phát phép 2 |
| S9 | `TriAU, LoadR2, TriROM, TriR3` | nạp kết quả 2, phát phép 3 |
| **S12** | `TriAU, LoadR3` | **nạp kết quả 3 (trạng thái thêm)** |
| S10 | `En_Cnt` | tăng i |
| S11 | `TriR2_Out, TriX, TriY, TriR1` | xuất Sin, Cos, bật `Done` |

Thời gian: **99 chu kỳ** cho một góc.

Cách đếm cho khớp nhau (dễ nhầm):

| Cách đếm | Con số |
|---|---|
| 14 vòng × 7 chu kỳ + 1 (S11) | **99 chu kỳ** — độ trễ từ lúc nhận `Start` (bắt đầu chu kỳ S1) đến khi `Done` = 1 (bắt đầu chu kỳ S11) |
| Số trạng thái đã đi qua, S1 → S11 | 1 + 14 × 7 + 1 = **100 trạng thái** |
| Kể cả S0 (chờ `Start`) | **101 trạng thái** |

`tb_pipeline` đo ra 99 vì nó đếm số cạnh clock có trạng thái thuộc S2…S11 (không tính cạnh
vào S1). Ba con số 99 / 100 / 101 là ba cách đếm khác nhau trên cùng một chuỗi trạng thái,
không phải mâu thuẫn. Con số dùng trong báo cáo là **99 chu kỳ**.

Bảng chuyển trạng thái suy trực tiếp từ mã trạng thái kế tiếp, không viết tay:

| | S0 | S1 | S2 | S3 | S4 | S5 | S6 | S7 | S8 | S9 | S10 | S11 | S12 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| kế tiếp | S1/S0 | S2 | S3 | S4/S7 | S5 | S6 | S12 | S8 | S9 | S12 | S11/S2 | S0 | S10 |

## Tổng hợp

```powershell
powershell -File D:\CE118_da\.dsh\tools\build_pipeline.ps1
```

Script chạy `quartus_map` → `quartus_fit` → `quartus_sta` rồi in LE, thanh ghi, Fmax.
Report đầy đủ ở `out/pipeline.fit.rpt` và `out/pipeline.sta.rpt`.

## Mô phỏng

```powershell
powershell -File D:\CE118_da\.dsh\tools\sim_bdf.ps1 -Project pipeline -Tb pipeline
powershell -File D:\CE118_da\.dsh\tools\sim_bdf.ps1 -Project pipeline -Tb sweep
```

Script tự: chuyển `.bdf` → Verilog bằng `quartus_map --convert_bdf_to_verilog`, sửa
hoa/thuong tên module, rồi chạy `vlog` + `vsim`.

### Vì sao phải thêm trạng thái cấp nguồn khi mô phỏng

Các thanh ghi trong mạch **không có chân reset** (giống mạch cơ bản của nhóm). Trên FPGA
Cyclone II, DFF tự nạp `Q = 0` lúc cấu hình nên FSM bắt đầu ở S0 — đúng ý đồ. Nhưng ModelSim
khởi tạo `reg` là `X`, nên netlist sinh từ BDF sẽ kẹt ở `X` và không bao giờ chạy.

`.dsh/tools/netlist_for_sim.py` thêm một khối `initial` gán 0 cho mọi thanh ghi **chỉ trong
bản netlist dùng để mô phỏng**, mô phỏng đúng trạng thái cấp nguồn đó. File `.bdf` không bị
sửa. Nếu sau này cần reset thật (ví dụ nút bấm trên DE2) thì phải thêm chân reset vào
`pl_state.bdf` và đường `CLRN` của các `Register_16bit`.

## Việc còn lại

- [ ] `datapath_pipeline_au_stage_1` / `_stage_2` (pipeline cả datapath) → ver3
- [ ] Hai bộ controller cho hai tầng, `check6` và `check13`
- [ ] Đưa lên DE2, gán pin, hiển thị LED 7 đoạn
