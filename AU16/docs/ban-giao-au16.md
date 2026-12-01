# Bàn giao: AU cộng/trừ 16 bit + bộ dịch phải

**Người làm:** [điền tên] · **Ngày:** 2026-11-30 · **Trạng thái:** ✅ hoàn thành, đã kiểm chứng
**Phần việc:** "Vẽ và kiểm tra khối AU cộng/trừ 16 bit, bộ dịch phải"

---

## 1. Sản phẩm

| Khối | Cổng | Chức năng |
|---|---|---|
| `addsub16` | `A,B[15:0], Sub, Cin → Y[15:0], Cout` | **AU cộng/trừ 16 bit**, có `Cin` để ghép chuỗi |
| `shifter16` | `D[15:0], SH[3:0] → Q[15:0]` | **Dịch phải số học 0…15 bit**, giữ dấu |
| `shift16_1/2/4/8` | `D[15:0], EN → Q[15:0]` | 4 tầng dịch 1/2/4/8 bit (khối con của `shifter16`) |
| `au16` | `A,B[15:0], Sub, Cin, SH[3:0] → Y[15:0], Cout, Q[15:0]` | **Khối gộp** AU + bộ dịch, dùng để trình bày |
| `fa1` | `A, B, Cin → S, Cout` | Bộ cộng toàn phần (khối con của AU) |
| `mux2_1` | `D0, D1, Sel → Y` | Mux 2:1 (khối con của bộ dịch) |

Tất cả là **sơ đồ khối Quartus (`.bdf`)** — mở được trong Block Editor, đúng yêu cầu "vẽ mạch
trên Quartus". Kèm `.bsf` để đặt vào BDF cha.

## 2. Quy ước chức năng

### `addsub16`

`Y = A + (B XOR Sub) + Cin`

| `Sub` | `Cin` | Kết quả | Dùng khi |
|---|---|---|---|
| 0 | 0 | `A + B` | cộng |
| 1 | 1 | `A − B` | trừ chuẩn |
| 1 | 0 | `A − B − 1` | trừ có mượn vào (ghép chuỗi) |

Bên trong: 16 × `FA1` nối chuỗi nhớ + 16 × `XOR` làm mặt nạ `B`.

### `shifter16`

`Q = D >>> SH` — **dịch số học**: mỗi tầng điền **bit dấu `D[15]`**, không điền 0.
Điền 0 sẽ làm toàn bộ số âm sai (ví dụ `-1 >>> 15` phải là `0xFFFF`, không phải `0x0000`).

Bên trong: `shift16_8 → shift16_4 → shift16_2 → shift16_1`, `SH[3]`…`SH[0]` chọn từng tầng.

## 3. Tài nguyên (đo thật, Cyclone II `EP2C35F672C6`, Quartus 13.0.1 SP1)

| Khối | Logic elements | Thanh ghi |
|---|---|---|
| `addsub16` | **32** | 0 |
| `shifter16` (4 tầng) | **66** | 0 |
| **`au16` (gộp)** | **97 / 33.216 (< 1 %)** | **0** |
| `au16` — chân I/O | 71 / 475 (15 %) | |

Cả hai khối **thuần tổ hợp**, không có thanh ghi ⇒ **không có Fmax riêng**. Fmax chỉ có nghĩa
khi ghép vào datapath có thanh ghi; lúc đó số liệu phải lấy từ lần compile của cả mạch.

## 4. Kiểm tra: **37/37 PASS**

Chạy trên RTL do **Quartus tự chuyển từ `.bdf`** (không phải bản viết tay), kỳ vọng ghi bằng
số cụ thể, không lấy từ RTL.

| Nhóm | Số ca | Ca tiêu biểu |
|---|---|---|
| AU 16 bit | 12 | `0x00FF+1 = 0x0100` (nhớ xuyên byte) · `0xFFFF+1 = 0x0000, Cout=1` (tràn) · `3−5 = 0xFFFE` · `0−1 = 0xFFFF` · `A−B−1` |
| Bộ dịch 16 bit | 12 | `2¹⁴>>>14 = 1` · `2¹⁴>>>15 = 0` · `−2¹⁵>>>1 = 0xC000` · `−1>>>15 = 0xFFFF` |
| Khối gộp `au16` | 5 | `0x8000>>>8 = 0xFF80` |
| `fa1` | 8 | bảng chân trị đủ 8 tổ hợp |

Log: `.dsh/evidence/tb_au16.log`

**Cách chạy lại:**

```powershell
$qm = "C:\altera\13.0sp1\quartus\bin64\quartus_map.exe"
foreach ($b in "addsub16","au16","fa1","mux2_1","shift16_1","shift16_2","shift16_4","shift16_8","shifter16") {
    & $qm "--convert_bdf_to_verilog=D:\CE118_da\blocks\$b.bdf"   # sinh .v cạnh .bdf
}
$ms = "C:\altera\13.0sp1\modelsim_ase\win32aloem"
& "$ms\vlib.exe" work
& "$ms\vlog.exe" -quiet *.v                                      # gồm cả tb_au16.v
& "$ms\vsim.exe" -c -quiet -do "run -all; quit -f" work.tb_au16
```

Kỳ vọng: `[FINISH] PASS (37 checks)`.

## 5. Project Quartus để mở trực tiếp

`quartus/au16.qpf` — top = `au16`, đủ 9 khối, đã compile sinh `output_files/au16.sof`.

Muốn mô phỏng trong Quartus GUI: mở project → set top-level `au16` → tạo `.vwf` với `A`, `B`,
`Sub`, `Cin`, `SH` → Run Functional Simulation.

## 6. Cách ghép vào datapath CORDIC (khi cả nhóm lắp)

```
d  = z[15] ? -1 : +1                    // dấu của z
x' = x − d·(y >>> i)  → AU: A=x, B=(y>>>i), Sub = (z<0)?0:1
y' = y + d·(x >>> i)  → AU: A=y, B=(x>>>i), Sub = (z<0)?1:0   ← cực tính NGƯỢC với x'
z' = z − d·A[i]       → AU: A=z, B=A[i],     Sub = (z<0)?0:1
```

Ba lưu ý bắt buộc:

1. **Ba bộ cộng không cùng cực tính.** `x'` và `z'` **trừ** khi `z ≥ 0`; `y'` lại **cộng** khi
   `z ≥ 0`. Dùng chung một `Sel` là sai toàn bộ nửa âm.
2. **Bộ dịch là dịch số học** — điền bit dấu, không điền 0.
3. **Chưa có tách góc phần tư**: CORDIC thuần chỉ đúng ±99,7°. Muốn đúng 360° phải thêm khối
   tách `q = phase[15:14]` và đổi dấu kết quả theo `q` (việc này nằm ngoài phần 1).

## 7. Chưa làm (ngoài phạm vi phần 1)

Thanh ghi 16 bit, ROM `A[i]` 16 bit, bộ đếm vòng lặp, FSM, khối góc phần tư, khối làm tròn
Q2.21 → Q1.14, và đánh giá sai số khi chỉ dùng 16 bit nội bộ.

## 8. Câu hỏi cần trưởng nhóm chốt

1. **Số vòng lặp**: 14 hay 16?
2. **Định dạng nội bộ**: 16 bit (Q2.13) hay 24 bit (Q2.21)? Nếu 16 bit, cần đánh giá sai số
   trước khi cam kết ngưỡng LSB.
3. **Có tách góc phần tư không?** Nếu không, mạch chỉ đúng ±99,7°.
4. **Bảng chân trị controller** cần chốt chung trước khi chia 17/23 tín hiệu, vì các tín hiệu
   phụ thuộc cùng một bảng trạng thái.
