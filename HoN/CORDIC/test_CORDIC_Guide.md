# Hướng dẫn chạy từng waveform CORDIC

Mỗi waveform dưới đây chỉ chạy **một trường hợp**, với **một giá trị Z cố định** và **một xung Start**. Mỗi file dài **90 µs = 90000 ns**. Các đường dẫn không ghi chú khác được tính từ `HoN/CORDIC/`.

## 1. Chọn waveform cần chạy

| Thứ tự | File kích thích | Trường hợp | Z vào (hex) | Thời lượng |
|---|---|---|---|---|
| 01 | [test_CORDIC_01_Zero.vwf](test_CORDIC_01_Zero.vwf) | Góc 0; nên chạy đầu tiên | 0000 | 90 µs |
| 02 | [test_CORDIC_02_Pos45.vwf](test_CORDIC_02_Pos45.vwf) | Góc +π/4, xấp xỉ +45° | 1922 | 90 µs |
| 03 | [test_CORDIC_03_Neg45.vwf](test_CORDIC_03_Neg45.vwf) | Góc −π/4, xấp xỉ −45° | E6DE | 90 µs |
| 04 | [test_CORDIC_04_Pos60.vwf](test_CORDIC_04_Pos60.vwf) | Góc +π/3, xấp xỉ +60° | 2183 | 90 µs |

Project `CORDIC.qpf`, revision `CORDIC`, top-level `test_CORDIC`, wrapper `test_CORDIC.bdf`. Thiết bị: Cyclone II `EP2C35F672C6`, Quartus II 13.0.1 SP1. QSF đăng ký cả 4 file; trước mỗi lần chạy, kiểm tra và chọn lại Simulation input theo ca muốn thử. Waveform đã bổ sung output **State[3..0] = {Q3, Q2, Q1, Q0}** để quan sát trạng thái hiện tại của Controller.

File gộp 8 ca `test_CORDIC.vwf` dài 720 µs đã được bỏ khỏi project. Theo thông báo của Waveform Editor trên máy này, `DATA_DURATION` phải từ 10 ns đến 100 µs và `SIMULATION_TIME` không vượt 100 µs. CLI đã chạy được file cũ nhưng điều đó chưa bảo đảm người dùng mở được bằng editor. Các file mới và kết quả mô phỏng mới đều có hai trường thời gian bằng **90000 ns**.

## 2. Tự chạy ca đầu tiên trong Quartus

1. Đóng tab waveform cũ nếu còn mở. Mở **CORDIC.qpf**, kiểm tra top-level là **test_CORDIC**.
2. Chạy **Processing → Start Compilation**, chờ compile thành công.
3. Chọn **File → Open**, mở **test_CORDIC_01_Zero.vwf**. Trong file này, bus input Z phải giữ **0000** suốt 0–90 µs; Start chỉ có một xung ở 1–2 µs.
4. Trong **Assignments → Settings → Simulator**, chọn **Simulation mode = Functional** và **Simulation input = test_CORDIC_01_Zero.vwf**. Nếu có thiết lập thời điểm kết thúc, đặt **90 µs**. Giữ tùy chọn ghi đè waveform kích thích bằng kết quả ở trạng thái tắt, rồi Apply/OK.
5. Chạy **Generate Functional Simulation Netlist**, sau đó **Start Simulation** (trong menu Processing hoặc Simulator Tool của giao diện đang dùng).
6. Mở waveform **kết quả** do simulator sinh; lần chạy đã kiểm chứng nằm tại **db/CORDIC.sim.vwf**. Đọc file này để xem output, vì output trong file kích thích vẫn để X cho simulator tính.
7. Đặt radix **Hexadecimal** cho Z, State, i, Cos, Sin. Zoom vùng **84–89 µs**, đặt con trỏ tại **86,75 µs = 86750 ns**. Ca đầu phải cho **State = B, i = E, Cos = 2002, Sin = 0002**. `A` là S10 và `B` là S11, không phải lỗi hiển thị.

## 3. Chạy ca khác

Thực hiện riêng từng ca, không ghép nội dung các file:

1. Mở waveform muốn chạy trong bảng mục 1.
2. Đổi **Simulation input** trong cấu hình Simulator sang **đúng tên file vừa chọn**, giữ mode Functional và thời lượng 90 µs. Chỉ mở tab VWF không tự bảo đảm simulator đổi input.
3. Chạy lại simulation; nếu Quartus yêu cầu sinh lại functional netlist thì thực hiện trước.
4. Kiểm tra bus Z trong waveform kết quả đúng giá trị của ca vừa chọn. Mỗi lần chạy có thể ghi đè **db/CORDIC.sim.vwf**, nên không dùng kết quả của ca trước để đối chiếu ca mới.
5. Đọc tại **86,75 µs cho mọi file**, theo bảng mục 5. Không cộng offset 90 µs như waveform gộp cũ.

Nếu không thấy các lệnh mô phỏng ở vị trí trên, có thể dùng các lệnh đã kiểm chứng dưới đây trong PowerShell tại `HoN/CORDIC/`. Chúng gọi trực tiếp Quartus, không cần file `.py` hoặc `.ps1`:

```powershell
$QuartusBin = 'C:\Software\Quatus\quatus_EXE\quartus\bin64'
& "$QuartusBin\quartus_map.exe" CORDIC --generate_functional_sim_netlist
& "$QuartusBin\quartus_sim.exe" CORDIC --mode=functional --vector_source=test_CORDIC_01_Zero.vwf --simulation_results_format=VWF --overwrite_waveform=off
```

Nếu cài Quartus ở vị trí khác, thay đường dẫn `$QuartusBin`. Để chạy ca 02, 03 hoặc 04, chỉ thay tên file sau `--vector_source=` bằng tên tương ứng trong bảng mục 1. Sau đó mở `db/CORDIC.sim.vwf` để xem kết quả.

## 4. Lịch chạy chung của một trường hợp

| Thao tác / tín hiệu | Thời điểm hoặc hành vi |
|---|---|
| CLK | Chu kỳ 1 µs; thấp 500 ns, cao 500 ns; cạnh lên ở 500, 1500, 2500… ns |
| Z input | Một giá trị cố định suốt 0–90 µs, theo file được chọn |
| Start | 0 trong 0–1 µs; 1 trong 1–2 µs; 0 trong 2–90 µs |
| Khởi tạo | Nạp K, 0, góc và reset bộ đếm tại 2,5 µs |
| Vòng lặp | 14 vòng, i = 0..13, mỗi vòng 6 chu kỳ |
| Cửa sổ xuất S11 | **86,5 ≤ t < 87,5 µs**, **State = B** |
| Mẫu chính để đọc | **86,75 µs**, State = B, i = E |
| Sau khi xuất | State về 0; Sin/Cos trở về trạng thái trở kháng cao; i vẫn giữ E |

Mạch hiện không có chân Done. Dùng **State = B** để nhận biết cửa sổ xuất S11; riêng i = E chưa đủ để kết luận output đang hợp lệ. Chữ **Z** xuất hiện ở output ngoài cửa sổ này nghĩa là **trở kháng cao**, khác với bus đầu vào mang tên Z.

### Đọc chuỗi State

| State (hex) | Trạng thái | Điều khiển Datapath trong chu kỳ đó |
|---|---|---|
| 0 | S0 | Chờ Start |
| 1 | S1 | Khởi tạo x = K, y = 0, z = góc vào, reset i |
| 2 | S2 | Chuẩn bị R4 = x dịch phải số học i |
| 3 | S3 | Chuẩn bị R5 = y dịch phải số học i; chọn nhánh theo dấu z |
| 4 | S4 | Nhánh z không âm: x = x − R5 |
| 5 | S5 | Nhánh z không âm: y = y + R4 |
| 6 | S6 | Nhánh z không âm: z = z − LUT[i] |
| 7 | S7 | Nhánh z âm: x = x + R5 |
| 8 | S8 | Nhánh z âm: y = y − R4 |
| 9 | S9 | Nhánh z âm: z = z + LUT[i] |
| A | S10 | Tăng i; nếu vừa xử lý i = 13 thì sang S11, nếu chưa thì về S2 |
| B | S11 | Xuất Cos/Sin trong một chu kỳ, rồi về S0 |

Chuỗi tổng quát: **0 → 1 → 2 → 3 → (4 → 5 → 6 hoặc 7 → 8 → 9) → A**; tiếp tục từ 2 cho vòng sau, hoặc sang **B → 0** khi xong 14 vòng. Đây là mã nhị phân của state register, không phải tín hiệu one-hot.

State đang hiển thị quyết định các tín hiệu điều khiển trong chu kỳ; thanh ghi Datapath cập nhật ở cạnh lên kết thúc chu kỳ đó, đồng thời Controller sang state tiếp theo. Ví dụ State = 1 trong 1,5–2,5 µs, dữ liệu khởi tạo được nạp tại 2,5 µs, khi State vừa chuyển thành 2.

Clock 1 µs ở đây chỉ dùng kiểm tra chức năng; không phải tần số KIT hoặc ràng buộc timing FPGA.

## 5. Bảng kỳ vọng và kết quả thực tế

Dữ liệu 16 bit bù hai, 13 bit phần lẻ: `giá trị thực = signed16(raw)/8192`. Mô hình tham chiếu dùng đúng K = `136F`, LUT đang có, dịch phải số học, cắt về 16 bit và thực hiện 14 vòng. Các giá trị dưới đây là **hex**; tất cả được lấy mẫu tại **86750 ns của từng file riêng**.

“KV” là kỳ vọng; “TT” là kết quả mô phỏng thực tế. Góc dư chỉ là kỳ vọng của mô hình; waveform này chưa đo góc dư nội bộ.

| File / ca | Z vào | State KV / TT | i KV / TT | Cos KV | Cos TT | Sin KV | Sin TT | Góc dư KV | Kết quả |
|---|---|---|---|---|---|---|---|---|---|
| 01_Zero | 0000 | B / B | E / E | 2002 | 2002 | 0002 | 0002 | FFFF | PASS |
| 02_Pos45 | 1922 | B / B | E / E | 16A0 | 16A0 | 16A0 | 16A0 | FFFF | PASS |
| 03_Neg45 | E6DE | B / B | E / E | 16A2 | 16A2 | E960 | E960 | FFFF | PASS |
| 04_Pos60 | 2183 | B / B | E / E | 0FFF | 0FFF | 1BBA | 1BBA | 0000 | PASS |

Đã chạy lại cả 4 file riêng với output State ngày **11/12/2026**:

- Full Compilation: **0 errors, 109 warnings**.
- Mỗi lần Functional Simulation: **0 errors, 0 warnings**.
- **4/4 trường hợp PASS, tổng 764/764 điểm kiểm tra khớp**, mỗi file 191 điểm: 93 mẫu State (gồm toàn bộ 90 cạnh lên, trạng thái khởi động và hai điểm trong cửa sổ xuất), 86 mẫu bộ đếm, 6 mẫu Cos/Sin trong cửa sổ xuất và 6 mẫu trạng thái trở kháng cao ngoài cửa sổ xuất.
- Mẫu bộ đếm tại `2750 + 1000*k` ns, k = 0..85; kỳ vọng `min(floor(k/6),14)`. Mẫu Cos/Sin hợp lệ tại 86510, 86750, 87490 ns. Mẫu kiểm tra ngõ ra tắt tại 250, 85000, 88000 ns.
- Đã kiểm tra mỗi input chỉ có một xung Start, một giá trị Z và hai trường thời gian phù hợp giới hạn 100 µs; kiểm tra lại cả header waveform kết quả. Chưa kiểm tra trực tiếp thao tác mở file trong GUI.

Các bản kết quả riêng được lưu ở `Work/`, có thể mở để đối chiếu:

| Trường hợp | Waveform kết quả đã chạy |
|---|---|
| 01_Zero | [test_CORDIC_01_Zero_Result.vwf](../../Work/CORDIC_validation/test_CORDIC_01_Zero_Result.vwf) |
| 02_Pos45 | [test_CORDIC_02_Pos45_Result.vwf](../../Work/CORDIC_validation/test_CORDIC_02_Pos45_Result.vwf) |
| 03_Neg45 | [test_CORDIC_03_Neg45_Result.vwf](../../Work/CORDIC_validation/test_CORDIC_03_Neg45_Result.vwf) |
| 04_Pos60 | [test_CORDIC_04_Pos60_Result.vwf](../../Work/CORDIC_validation/test_CORDIC_04_Pos60_Result.vwf) |

Log, script hỗ trợ và CSV gốc nằm trong [Work/CORDIC_validation](../../Work/CORDIC_validation/); chúng không cần để chạy thủ công trong Quartus. Bảng trên đã gộp kỳ vọng và kết quả thực tế nên project không có file Expected/Results CSV riêng.

## 6. Nguồn mạch và giới hạn kiểm chứng

Lỗi thiếu entity trước đây được sửa bằng hai nguồn: `ROM_LUT.sv` từ `../Datapath/`, và `lpm_decode1.vhd` từ `Work/CE118_DoAn-QuangNhon/CE118_DoAn-QuangNhon/Controller_v1/` (đường dẫn từ gốc repository). Các nguồn đã được khai báo trong QSF.

Lần bổ sung output State phát hiện lỗi 275036: ba đoạn dọc gom Q3…Q0 trong `CORDIC.bdf` là dây đơn, khiến các bit state bị nối thành cùng một net. Đã chuyển ba đoạn này thành bus và đặt nhãn `State[3]`, `State[2]`, `State[1]`, `State[0]` cho các nhánh bit, nối với bus `State[3..0]`. Đã đối chiếu symbol Controller/CORDIC và wrapper: Q3 xuất ra bit 3, Q0 xuất ra bit 0. Các tín hiệu điều khiển và thuật toán giữ nguyên; bốn VWF được bổ sung State để kiểm tra cả hai nhánh theo dấu z.

Vẫn còn cảnh báo về tên bus Q, S0 không dùng trong OutputLogic, chuyển TRI nội bộ thành logic chọn, license, chưa gán chân KIT, thiếu `CORDIC.sdc` và **Timing requirements not met**. PASS xác nhận chức năng của các ca/thời điểm đã kiểm tra, chưa xác nhận toàn miền góc hoặc timing/vận hành trên KIT.
