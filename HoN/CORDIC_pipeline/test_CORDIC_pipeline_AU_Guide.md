# Hướng dẫn mô phỏng `test_CORDIC_pipeline_AU` (Chỉ Pipeline AU 2 tầng)

Bộ waveform này kiểm chứng mạch **chỉ pipeline AU 2 tầng** (`test_CORDIC_pipeline_AU`, gồm 1 khối `Control_pipeline` + 1 khối `Datapath_pipeline_AU` + `Check13` đếm đủ 14 vòng `i = 0..13`) trong `HoN/CORDIC_pipeline/`. Mỗi file `.vwf` chỉ chạy **một trường hợp độc lập** (một giá trị `Z` cố định và một xung `Start`), dài **50 µs = 50000 ns** (nằm trong giới hạn `10 ns .. 100 µs` của Quartus II Waveform Editor).

## 1. Cấu hình project và các file đã đổi tên / tạo mới

- **Project / Revision:** `HoN/CORDIC_pipeline/CORDIC.qpf` / `CORDIC`
- **Top-level entity:** `test_CORDIC_pipeline_AU` (wrapper `test_CORDIC_pipeline_AU.bdf`, khối lõi `CORDIC_pipeline_AU.bdf`)
- **Thiết bị / Công cụ:** Cyclone II `EP2C35F672C6`, Quartus II 13.0.1 SP1
- **Thay đổi cấu trúc mạch:**
  - Tạo `Datapath_pipeline_AU.bdf`/`.bsf` (từ `Datapath.bdf`/`.bsf`, xóa 2 chân dư `InX`/`InY` nối thẳng `Bus4`/`Bus5`).
  - Tạo `CORDIC_pipeline_AU.bdf`/`.bsf` (từ `CORDIC.bdf`/`.bsf`, đổi symbol bên trong sang `Datapath_pipeline_AU`).
  - Tạo `test_CORDIC_pipeline_AU.bdf` (từ `test_CORDIC.bdf`, đổi symbol bên trong sang `CORDIC_pipeline_AU`).
  - Xóa các file cũ (`Datapath.bdf`/`.bsf`, `CORDIC.bdf`/`.bsf`, `test_CORDIC.bdf`); bản sao lưu giữ tại `Work/CORDIC_pipeline_backup/`.
  - **Tài nguyên sau Fitter:** `311 LE` (< 1%), `114 registers`, `59 pins` (`Full Compilation: 0 errors, 94 warnings`).

| Thứ tự | File kích thích (`.vwf`) | Góc kiểm thử | `Z` vào (hex) | Thời lượng |
|---|---|---|---|---|
| 01 | [test_CORDIC_pipeline_AU_01_Pos45.vwf](test_CORDIC_pipeline_AU_01_Pos45.vwf) | `+π/4` (~`+45°`) | `1922` | `50 µs` |
| 02 | [test_CORDIC_pipeline_AU_02_Neg45.vwf](test_CORDIC_pipeline_AU_02_Neg45.vwf) | `−π/4` (~`−45°`) | `E6DE` | `50 µs` |
| 03 | [test_CORDIC_pipeline_AU_03_Pos60.vwf](test_CORDIC_pipeline_AU_03_Pos60.vwf) | `+π/3` (~`+60°`) | `2183` | `50 µs` |

## 2. Thiết lập clock, kích thích và lịch chạy (100 chu kỳ từ Start đến Done)

| Tín hiệu / Mốc | Cấu hình / Hành vi thực tế đã kiểm chứng |
|---|---|
| `CLK` | Chu kỳ **400 ns** (thấp 200 ns, cao 200 ns; cạnh lên tại 200, 600, 1000… ns). Chỉ phục vụ kiểm thử chức năng, không phải tần số KIT. |
| `Z[15..0]` | Giá trị cố định suốt `0–50 µs` theo từng file |
| `Start` | `0` trong `0–400 ns`; `1` trong `400–800 ns` (bắt tại cạnh lên `600 ns`); `0` trong `800–50000 ns` |
| Vòng lặp | 14 vòng (`i = 0..13`), mỗi vòng 7 chu kỳ (`Control_pipeline` + AU 2 tầng) |
| Cửa sổ xuất (`Done = 1`, `State = D`) | Chu kỳ **100**, cửa sổ **`40200 ≤ t < 40600 ns`**, **`i = E` (`14`)** |
| Mẫu chính để đọc (`TIME_BAR`) | **`40300 ns` (`40,3 µs`)** — `Done = 1`, `State = D`, `i = E` |
| Ngoài cửa sổ xuất | `Done = 0`; `Cos[15..0]` và `Sin[15..0]` về trạng thái trở kháng cao **`ZZZZ`** |

## 3. Cách compile và mô phỏng thủ công trên Quartus

1. Mở [CORDIC.qpf](CORDIC.qpf), kiểm tra Top-Level Entity là **`test_CORDIC_pipeline_AU`**.
2. Chạy **Processing → Start Compilation** (đảm bảo `0 errors`).
3. Vào **Assignments → Settings → Simulator Settings**:
   - **Simulation mode:** `Functional`
   - **Simulation input:** chọn đúng 1 trong 3 file `.vwf` ở bảng mục 1 (mặc định đang trỏ `test_CORDIC_pipeline_AU_01_Pos45.vwf`).
   - Giữ **Overwrite simulation input file with simulation results** ở trạng thái tắt (`OFF`).
4. Chạy **Processing → Generate Functional Simulation Netlist**, sau đó **Processing → Start Simulation**.
5. Mở file kết quả `db/CORDIC.sim.vwf`, chọn radix **Hexadecimal** cho `Z`, `State`, `i`, `Cos`, `Sin`, zoom vùng **`39,8–41,0 µs`** và đọc tại **`40,3 µs` (`40300 ns`)**.

Hoặc chạy trực tiếp bằng PowerShell trong `HoN/CORDIC_pipeline/` (đổi tên file sau `--vector_source=` theo từng ca):

```powershell
$QuartusBin = 'C:\Software\Quatus\quatus_EXE\quartus\bin64'
& "$QuartusBin\quartus_map.exe" CORDIC --generate_functional_sim_netlist
& "$QuartusBin\quartus_sim.exe" CORDIC --mode=functional --vector_source=test_CORDIC_pipeline_AU_01_Pos45.vwf --simulation_results_format=VWF --overwrite_waveform=off
```

## 4. Quy ước số và bảng kết quả kỳ vọng vs thực tế

- **Quy ước số:** 16 bit bù hai, 13 bit phần lẻ (`giá trị thực = signed16(raw) / 8192`). Hằng số: `K = 0x136F`, `LUT[0..13] = 1922, 0ED6, 07D7, 03FB, 0200, 0100, 0080, 0040, 0020, 0010, 0008, 0004, 0002, 0001`.
- **Đọc tại `40300 ns` (`Done = 1`, `State = D`, `i = E`):**

| Ca | `Z` vào (hex) | `Cos` KV (hex / thực) | `Cos` TT (hex / thực) | `Sin` KV (hex / thực) | `Sin` TT (hex / thực) | Góc dư KV (hex) | Ngoài cửa sổ `Done` | Trạng thái |
|---|---|---|---|---|---|---|---|---|
| `01_Pos45` | `1922` | `16A0` (`0.70703`) | `16A0` (`0.70703`) | `16A0` (`0.70703`) | `16A0` (`0.70703`) | `FFFF` | `ZZZZ` | **PASS** |
| `02_Neg45` | `E6DE` | `16A2` (`0.70728`) | `16A2` (`0.70728`) | `E960` (`-0.70703`) | `E960` (`-0.70703`) | `FFFF` | `ZZZZ` | **PASS** |
| `03_Pos60` | `2183` | `0FFF` (`0.49988`) | `0FFF` (`0.49988`) | `1BBA` (`0.86646`) | `1BBA` (`0.86646`) | `0000` | `ZZZZ` | **PASS** |

- **Tổng kết kiểm chứng (14/12/2026):**
  - Full Compilation: **0 errors, 94 warnings**.
  - Functional Simulation (3/3 ca): **0 errors, 0 warnings**, **3/3 PASS** — khớp 100% từng bit với mô hình fixed-point 14 vòng chuẩn, cửa sổ `Done = 1` rộng đúng 1 chu kỳ tại `40200–40600 ns` (chu kỳ thứ 100).

## 5. Bản sao kết quả và giới hạn kiểm chứng

Các bản sao waveform kết quả, script kiểm chứng, CSV và log lưu tại [Work/CORDIC_pipeline_AU_validation/](../../Work/CORDIC_pipeline_AU_validation/):

- [test_CORDIC_pipeline_AU_01_Pos45_Result.vwf](../../Work/CORDIC_pipeline_AU_validation/test_CORDIC_pipeline_AU_01_Pos45_Result.vwf)
- [test_CORDIC_pipeline_AU_02_Neg45_Result.vwf](../../Work/CORDIC_pipeline_AU_validation/test_CORDIC_pipeline_AU_02_Neg45_Result.vwf)
- [test_CORDIC_pipeline_AU_03_Pos60_Result.vwf](../../Work/CORDIC_pipeline_AU_validation/test_CORDIC_pipeline_AU_03_Pos60_Result.vwf)

**Giới hạn kiểm chứng:** Đợt này mới mô phỏng chức năng (Functional Simulation) cho 3 góc đơn trong miền lõi (`+π/4`, `−π/4`, `+π/3`). Chưa kiểm thử toàn miền `−π..π`, chưa có file ràng buộc timing `CORDIC.sdc` hay nạp kiểm chứng trên KIT DE2.
