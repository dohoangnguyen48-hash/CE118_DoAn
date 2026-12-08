# Hướng dẫn đọc và kiểm thử Datapath

Tài liệu chuyển từ `test_Datapath_Guide.txt`, dành cho người tiếp nhận mạch và agent hỗ trợ. Các đường dẫn trong tài liệu tính từ thư mục `HoN/Datapath/`, trừ khi ghi rõ khác.

## 1. Phạm vi và cấu trúc mạch

- Mạch: `Datapath.bdf` và các khối con cùng thư mục; project `Datapath.qpf`.
- Top-level mô phỏng: `test_Datapath.bdf`, chứa symbol `Datapath` với instance `inst`.
- Đầu ra góc dư ở wrapper là `Z_Value[15..0]`; bên trong Datapath là `Z_Val[15..0]`.
- Bộ test cấp điều khiển trực tiếp cho Datapath, không kiểm chứng Controller, Start hay Done.
- Môi trường đã dùng: Quartus II 13.0.1 SP1 64-bit, Cyclone II `EP2C35F672C6`.

| Thành phần | Chức năng |
|---|---|
| R1, R2, R3 | Giữ x, y, z tương ứng |
| R4, R5 | Giữ t1 = x dịch phải i, t2 = y dịch phải i |
| `addsub16`, `fa1` | Cộng/trừ 16 bit; `Sel_AU = 0`: cộng, `1`: trừ |
| `shifter16`, `shift16_1/2/4/8` | Dịch phải số học, điền bit dấu |
| `ROM_LUT.sv`, entity `rom16_16_verilog` | LUT góc arctan theo i |
| `Up_couter` | Bộ đếm i 4 bit; giữ đúng tên file hiện tại |
| `Register_16bit`, các MUX | Nạp/giữ thanh ghi |
| `K_const`, `Zero_const` | Hằng số khởi tạo K và 0 |

Bus A nối TRI của R1/R2/R3 (`inst7/inst8/inst9`) tới ngõ A của AU, đầu vào shifter và TRI xuất Cos (`inst17`). Bus B nối TRI của R4/R5 (`inst10/inst11`), R2_Out (`inst13`) và ROM (`inst23`) tới ngõ B của AU (`inst14`) và TRI xuất Sin (`inst18`). Mỗi bus chỉ cho phép một nguồn lái khi sử dụng. Các nhận xét cũ cho rằng R4/R5 nối sang bus A không mô tả bản hiện tại.

## 2. File bàn giao và thứ tự chạy

Các file `.qpf`, `.qsf`, `.bdf`, `.bsf`, `.sv` là project và nguồn thiết kế. Bộ test dùng wrapper, 9 waveform sau và [CSV kỳ vọng](test_Datapath_Expected.csv). Không cần thư mục build/cache hoặc `Work/` để chạy thủ công.

| Thứ tự | Waveform | Thời lượng | Nội dung |
|---|---|---|---|
| 01 | `test_Datapath_01_Load_Hold.vwf` | 10 us | Khởi tạo K/0/Z, giữ khi load=0, nạp góc âm, nạp lại R2 |
| 02 | `test_Datapath_02_Counter.vwf` | 23 us | Reset, enable, giữ, đếm 0..15, wrap, set rồi wrap |
| 03 | `test_Datapath_03_AU_ROM.vwf` | 75 us | Đủ 16 địa chỉ ROM, cộng/trừ qua R3, carry xuyên byte và overflow |
| 04 | `test_Datapath_04_Shift.vwf` | 161 us | Dịch số học 0..15 với 0x1235 và 0x8001, đọc R4/R5 qua Sin |
| 05 | `test_Datapath_05_Temp_Bus.vwf` | 11 us | Đọc riêng R4/R5, phối hợp hai toán hạng AU |
| 06 | `test_Datapath_06_CORDIC_Zero.vwf` | 87 us | 14 vòng, Z=0x0000 |
| 07 | `test_Datapath_07_CORDIC_Pos45.vwf` | 87 us | 14 vòng, Z=0x1922 (+pi/4 lượng tử hóa) |
| 08 | `test_Datapath_08_CORDIC_Neg45.vwf` | 87 us | 14 vòng, Z=0xE6DE (-pi/4 lượng tử hóa) |
| 09 | `test_Datapath_09_CORDIC_Pi3.vwf` | 87 us | 14 vòng, Z=0x2183 (pi/3 lượng tử hóa) |

`Register_16bit.vwf` và `test_Up_counter.vwf` là waveform kiểm tra khối riêng có sẵn, không thuộc 9 ca trên.

## 3. Cách chạy trên máy khác

1. Checkout nhánh `HoN`, mở `HoN/Datapath/Datapath.qpf` và kiểm tra top-level là `test_Datapath`.
2. Mở một VWF trong bảng. Trong Simulator Settings / Simulation input, chọn chính VWF đó làm nguồn kích thích. QSF hiện có đường dẫn waveform tuyệt đối của máy tác giả: cần chọn lại đường dẫn trên máy nhận; chỉ mở VWF chưa bảo đảm simulator dùng file mới.
3. Sinh lại Functional Simulation Netlist cho đúng top-level, rồi chạy Functional Simulation bằng Quartus đang dùng.
4. Mở waveform kết quả do simulator sinh ra. Các output trong VWF đầu vào cố ý là X để simulator tính, không chứa sẵn kết quả.
5. Chọn radix Hexadecimal cho Z, Z_Value, Cos, Sin và i. Lọc CSV theo cột `File` đúng tên VWF rồi đối chiếu tại `Sample_ns`.
6. Chạy lần lượt 01..09; đổi lại nguồn input mỗi lần đổi ca. Nếu lệch, tìm dòng đầu tiên lệch và lần theo tín hiệu điều khiển, bus, thanh ghi ở bước đó.

Không cần script nằm trong `Work/` để làm theo quy trình này. Tài liệu không yêu cầu sửa mạch, symbol hay waveform kích thích để đạt PASS.

## 4. Thời gian và định dạng CSV

Đơn vị ns. Clock chu kỳ 1000 ns: thấp 500 ns rồi cao 500 ns. Với chu kỳ k bắt đầu từ 1:

```text
Đặt điều khiển: (k-1)*1000 ns
Cạnh lên:       (k-1)*1000 + 500 ns
Sample_ns:      (k-1)*1000 + 750 ns
```

Mỗi bước đặt lại các điều khiển không dùng về 0, không giữ enable từ bước trước. Clock này dùng kiểm tra chức năng, không đại diện tần số KIT hay kết quả timing.

| Cột / ký hiệu | Cách hiểu |
|---|---|
| `File`, `Cycle`, `Action` | Ca test, số chu kỳ và thao tác |
| `Start_ns`, `Rising_ns`, `Sample_ns` | Thời điểm đặt điều khiển, cạnh lên, lấy mẫu |
| `Active_inputs` | Input khác 0; input không liệt kê bằng 0, CLK chạy riêng |
| `i`, `Z_Value`, `Cos`, `Sin` | Output kỳ vọng sau cạnh clock, tại Sample_ns; giá trị số ở dạng hex |
| `R1`..`R5` | Trạng thái mô hình kỳ vọng, không phải chân mới thêm vào BDF |
| `IGNORE` | Chưa khởi tạo, không dùng kết luận lỗi |
| `ZZZZ` | Output tắt TRI, không so giá trị số ở bước này |

Muốn quan sát R1..R5 thực tế, thêm node nội bộ từ Node Finder nếu công cụ giữ các node đó. Chỉ so Cos/Sin khi đường xuất được bật và nguồn hợp lệ; cách tổng hợp tri-state có thể ảnh hưởng biểu diễn tín hiệu không được sử dụng.

Fixed point: 16 bit bù hai, 13 bit phần lẻ; `giá trị thực = signed16(raw)/8192`. Mô hình cắt kết quả về 16 bit và dịch phải điền bit dấu. ROM hiện tại trả 0x0001 ở cả địa chỉ 14 và 15; CORDIC chỉ dùng địa chỉ 0..13.

## 5. Lịch 14 vòng CORDIC và kết quả kỳ vọng

Khởi tạo `R1=0x136F`, `R2=0`, `R3=Z`, `i=0`. Mỗi vòng gồm:

1. R4 nhận x dịch phải i, giữ x cũ.
2. R5 nhận y dịch phải i, giữ y cũ.
3. Cập nhật x với R5.
4. Cập nhật y với R4.
5. Cập nhật z với ROM[i].
6. Tăng i.

Nếu z đầu vòng không âm: x trừ R5, y cộng R4, z trừ ROM[i]; nếu âm thì đảo cộng/trừ. Dấu được tính trước cho từng vòng trong mô hình fixed point; waveform không phải Controller có phản hồi tự động.

Sau vòng i=13, bộ đếm lên 14 (hex E), không chạy vòng i=14. Bật đường xuất x/y trong 2 chu kỳ cuối. Tổng 87 chu kỳ ở đây là **1 khởi tạo + 84 tính toán/tăng đếm + 2 đọc/giữ**; không dùng để suy ra latency của Controller trong báo cáo.

Kết quả ở cả 85750 ns và 86750 ns, tất cả giá trị trong bảng là hex:

| Góc | Z input | Cos | Sin | Z_Value | i |
|---|---|---|---|---|---|
| 0 | 0000 | 2002 | 0002 | FFFF | E |
| +pi/4 | 1922 | 16A0 | 16A0 | FFFF | E |
| -pi/4 | E6DE | 16A2 | E960 | FFFF | E |
| pi/3 | 2183 | 0FFF | 1BBA | 0000 | E |

Đây là kết quả fixed point với hằng số hiện có; không ép bằng tuyệt đối sin/cos số thực.

## 6. Kết quả kiểm chứng đã lưu ngày 2026-12-08

Theo hướng dẫn gốc và kết quả lưu cục bộ, sau sửa kết nối TRI R4/R5, cả 9 ca đã chạy bằng Quartus II 13.0.1 SP1. Mỗi ca được so các output i, Z_Value và Cos/Sin hợp lệ tại Sample_ns:

| Ca | Số điểm khớp / tổng | Kết quả |
|---|---|---|
| 01 Load/Hold | 28/28 | PASS |
| 02 Counter | 46/46 | PASS |
| 03 AU/ROM | 166/166 | PASS |
| 04 Shift | 386/386 | PASS |
| 05 Temp/Bus | 30/30 | PASS |
| 06 CORDIC Zero | 178/178 | PASS |
| 07 CORDIC +45 | 178/178 | PASS |
| 08 CORDIC -45 | 178/178 | PASS |
| 09 CORDIC pi/3 | 178/178 | PASS |
| Tổng | 1368/1368 | 9/9 PASS |

SHA256 của `Datapath.bdf` ứng với kết quả đã lưu:

```text
BF8B9F0DFAA53B7573C579E386891C0DAABCE7E0F760B5C8CA24188163B8B66D
```

Lần chuẩn bị tài liệu bàn giao này đã đối chiếu hash và bản ghi kết quả; **không chạy lại Quartus**. Hướng dẫn gốc ghi sinh netlist 0 lỗi, 1 cảnh báo giới hạn license parallel compilation; cả 9 mô phỏng 0 lỗi, 0 cảnh báo, không đổi VWF/CSV kỳ vọng để đạt PASS.

Bản ghi và script tự động trên máy tác giả nằm trong `Work/Datapath_validation/` và không được đưa lên Git. Người nhận dùng mục 3 để chạy lại; không coi script hay log cục bộ là file có sẵn trong bản clone.

PASS chỉ áp dụng các ca và thời điểm đã liệt kê, chưa chứng minh đúng mọi chức năng, Controller, toàn miền góc hoặc timing.

## 7. Ghi chú cho agent tiếp nhận

- Đọc tài liệu này, `test_Datapath_Expected.csv`, wrapper và mạch nguồn trước khi kết luận.
- Giữ đúng tên chân thực tế, gồm `TriShif`, `TriROM`, `EnCount`, `ResetCount`, `SetCount`, `LoadR1`..`LoadR5` và các TRI; không suy tên chân từ báo cáo tham khảo.
- Không sửa expected hoặc input VWF chỉ để khớp kết quả sai. Khi thay đổi mạch, kiểm tra lại và ghi rõ kết quả mới.
- Phân biệt expected trong CSV, kết quả kiểm chứng đã lưu và mô phỏng thực sự vừa chạy.
- Không đưa thư mục `Work/` lên Git; thay đổi thiết kế của HoN chỉ push nhánh `HoN`, không merge vào `main`.
