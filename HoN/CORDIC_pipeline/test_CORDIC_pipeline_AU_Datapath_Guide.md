# Hướng dẫn mô phỏng `test_CORDIC_pipeline_AU_Datapath` (Pipeline 7 + 7 vòng)

Bộ waveform này kiểm chứng mạch tích hợp 2 tầng pipeline AU + Datapath (`test_CORDIC_pipeline_AU_Datapath`) trong `HoN/CORDIC_pipeline/` sau khi chia 14 vòng lặp CORDIC thành **tầng 1 (`i = 0..6`)** và **tầng 2 (`i = 7..13`)**. Mỗi file `.vwf` chỉ chạy **một trường hợp độc lập** (một giá trị `Z` cố định và một xung `Start`), dài **50 µs = 50000 ns** (nằm trong giới hạn `10 ns .. 100 µs` của Quartus II Waveform Editor).

## 1. Cấu hình project và danh sách waveform kích thích

- **Project / Revision:** `HoN/CORDIC_pipeline/CORDIC.qpf` / `CORDIC`
- **Top-level entity:** `test_CORDIC_pipeline_AU_Datapath` (wrapper `test_CORDIC_pipeline_AU_Datapath.bdf`, khối lõi `CORDIC_pipeline_AU_Datapath.bdf`)
- **Thiết bị / Công cụ:** Cyclone II `EP2C35F672C6`, Quartus II 13.0.1 SP1
- **Thay đổi mạch đã thực hiện:**
  - Tách `Datapath_pipeline_1` (tầng 1: `K_const`, `Zero_const`, `Up_couter`) và `Datapath_pipeline_2` (tầng 2: `InX`/`InY` qua cổng `TRI`, `Up_couter_7`).
  - Thêm `Check6.bdf`/`.bsf` (phát hiện `i = 6`, `0110`) cho tầng 1 và `Up_couter_7.bdf`/`.bsf` (nạp `i2 = 7`, `0111` khi `Reset = 1`) cho tầng 2; giữ nguyên `Control_pipeline`.
  - Phân tách toàn bộ 23 tín hiệu điều khiển theo hậu tố `_1` / `_2`, khôi phục chân `State2[3..0]`, sửa tên 2 bus `State1[3..0]` / `State2[3..0]` và cập nhật `CORDIC.qsf`.
  - **Tài nguyên sau Fitter:** `593 LE` (2%), `228 registers`, `67 pins` (`Full Compilation: 0 errors`).

| Thứ tự | File kích thích (`.vwf`) | Góc kiểm thử | `Z` vào (hex) | Thời lượng |
|---|---|---|---|---|
| 01 | [test_CORDIC_pipeline_AU_Datapath_01_Pos45.vwf](test_CORDIC_pipeline_AU_Datapath_01_Pos45.vwf) | `+π/4` (~`+45°`) | `1922` | `50 µs` |
| 02 | [test_CORDIC_pipeline_AU_Datapath_02_Neg45.vwf](test_CORDIC_pipeline_AU_Datapath_02_Neg45.vwf) | `−π/4` (~`−45°`) | `E6DE` | `50 µs` |
| 03 | [test_CORDIC_pipeline_AU_Datapath_03_Pos60.vwf](test_CORDIC_pipeline_AU_Datapath_03_Pos60.vwf) | `+π/3` (~`+60°`) | `2183` | `50 µs` |

## 2. Thiết lập clock, kích thích và lịch chạy (102 chu kỳ)

| Tín hiệu / Mốc | Cấu hình / Hành vi thực tế đã kiểm chứng |
|---|---|
| `CLK` | Chu kỳ **400 ns** (thấp 200 ns, cao 200 ns; cạnh lên tại 200, 600, 1000… ns). Chỉ phục vụ kiểm thử chức năng, không phải tần số KIT. |
| `Z[15..0]` | Giá trị cố định suốt `0–50 µs` theo từng file |
| `Start` | `0` trong `0–400 ns`; `1` trong `400–800 ns` (bắt tại cạnh lên `600 ns`); `0` trong `800–50000 ns` |
| Tầng 1 hoàn tất 7 vòng (`State1 = D`) | Chu kỳ **51**, cửa sổ `20600 ≤ t < 21000 ns`, **`i1 = 7`**, phát xung `Done` tầng 1 (`S`) sang `Start` tầng 2 |
| Tầng 2 khởi tạo (`State2 = 1`) | Chu kỳ **52**, cửa sổ `21000 ≤ t < 21400 ns`, nạp `InX`/`InY`/`Z_temp1` từ tầng 1 và nạp **`i2 = 7`** |
| Cửa sổ xuất cuối (`Done = 1`, `State2 = D`) | Chu kỳ **102**, cửa sổ **`41000 ≤ t < 41400 ns`**, **`i2 = E` (`14`)** |
| Mẫu chính để đọc (`TIME_BAR`) | **`41100 ns` (`41,1 µs`)** — `Done = 1`, `State2 = D`, `i2 = E` |
| Ngoài cửa sổ xuất | `Done = 0`; `Cos[15..0]` và `Sin[15..0]` ở trạng thái trở kháng cao **`ZZZZ`** |

## 3. Cách compile và mô phỏng thủ công trên Quartus

1. Mở [CORDIC.qpf](CORDIC.qpf), kiểm tra Top-Level Entity là **`test_CORDIC_pipeline_AU_Datapath`**.
2. Chạy **Processing → Start Compilation** (đảm bảo `0 errors`).
3. Vào **Assignments → Settings → Simulator Settings**:
   - **Simulation mode:** `Functional`
   - **Simulation input:** chọn đúng 1 trong 3 file `.vwf` ở bảng mục 1 (mặc định đang trỏ `test_CORDIC_pipeline_AU_Datapath_01_Pos45.vwf`).
   - Giữ **Overwrite simulation input file with simulation results** ở trạng thái tắt (`OFF`).
4. Chạy **Processing → Generate Functional Simulation Netlist**, sau đó **Processing → Start Simulation**.
5. Mở file kết quả `db/CORDIC.sim.vwf`, chọn radix **Hexadecimal** cho `Z`, `State1`, `i1`, `State2`, `i2`, `Cos`, `Sin`, zoom vùng **`40,6–41,8 µs`** và đọc tại **`41,1 µs` (`41100 ns`)**.

Hoặc chạy trực tiếp bằng PowerShell trong `HoN/CORDIC_pipeline/` (đổi tên file sau `--vector_source=` theo từng ca):

```powershell
$QuartusBin = 'C:\Software\Quatus\quatus_EXE\quartus\bin64'
& "$QuartusBin\quartus_map.exe" CORDIC --generate_functional_sim_netlist
& "$QuartusBin\quartus_sim.exe" CORDIC --mode=functional --vector_source=test_CORDIC_pipeline_AU_Datapath_01_Pos45.vwf --simulation_results_format=VWF --overwrite_waveform=off
```

## 4. Quy ước số và bảng kết quả kỳ vọng vs thực tế

- **Quy ước số:** 16 bit bù hai, 13 bit phần lẻ (`giá trị thực = signed16(raw) / 8192`). Hằng số: `K = 0x136F`, `LUT[0..13] = 1922, 0ED6, 07D7, 03FB, 0200, 0100, 0080, 0040, 0020, 0010, 0008, 0004, 0002, 0001`.
- **Đọc tại `41100 ns` (`Done = 1`, `State2 = D`, `i2 = E`), mọi ca đều có `State1 = D, i1 = 7` tại `20700 ns` và `State2 = 1, i2 = 7` tại `21100 ns`:**

| Ca | `Z` vào (hex) | `Cos` KV (hex / thực) | `Cos` TT (hex / thực) | `Sin` KV (hex / thực) | `Sin` TT (hex / thực) | Góc dư KV (hex) | Ngoài cửa sổ `Done` | Trạng thái |
|---|---|---|---|---|---|---|---|---|
| `01_Pos45` | `1922` | `16A0` (`0.70703`) | `16A0` (`0.70703`) | `16A0` (`0.70703`) | `16A0` (`0.70703`) | `FFFF` | `ZZZZ` | **PASS** |
| `02_Neg45` | `E6DE` | `16A2` (`0.70728`) | `16A2` (`0.70728`) | `E960` (`-0.70703`) | `E960` (`-0.70703`) | `FFFF` | `ZZZZ` | **PASS** |
| `03_Pos60` | `2183` | `0FFF` (`0.49988`) | `0FFF` (`0.49988`) | `1BBA` (`0.86646`) | `1BBA` (`0.86646`) | `0000` | `ZZZZ` | **PASS** |

- **Tổng kết kiểm chứng (14/12/2026):**
  - Full Compilation: **0 errors**, 174 warnings.
  - Functional Simulation (3/3 ca): **0 errors, 0 warnings**, **3/3 PASS** — khớp 100% từng bit với mô hình fixed-point 14 vòng chuẩn và đạt đúng độ trễ **102 chu kỳ** (`51` chu kỳ tầng 1 + `51` chu kỳ tầng 2).

## 5. Bản sao kết quả và giới hạn kiểm chứng

Các bản sao waveform kết quả, script kiểm chứng, CSV và log lưu tại [Work/CORDIC_pipeline_validation/](../../Work/CORDIC_pipeline_validation/):

- [test_CORDIC_pipeline_AU_Datapath_01_Pos45_Result.vwf](../../Work/CORDIC_pipeline_validation/test_CORDIC_pipeline_AU_Datapath_01_Pos45_Result.vwf)
- [test_CORDIC_pipeline_AU_Datapath_02_Neg45_Result.vwf](../../Work/CORDIC_pipeline_validation/test_CORDIC_pipeline_AU_Datapath_02_Neg45_Result.vwf)
- [test_CORDIC_pipeline_AU_Datapath_03_Pos60_Result.vwf](../../Work/CORDIC_pipeline_validation/test_CORDIC_pipeline_AU_Datapath_03_Pos60_Result.vwf)

**Giới hạn kiểm chứng:** Đợt này mới mô phỏng chức năng (Functional Simulation) cho 3 góc đơn trong miền lõi (`+π/4`, `−π/4`, `+π/3`). Chưa kiểm thử nạp nhiều input chồng lấp liên tiếp (throughput 52 chu kỳ/kết quả), chưa kiểm thử toàn miền `−π..π`, và chưa có file ràng buộc timing `CORDIC.sdc` hay nạp kiểm chứng trên KIT DE2.
