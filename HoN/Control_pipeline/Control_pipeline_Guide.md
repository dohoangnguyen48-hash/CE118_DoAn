# Control_pipeline

Thiết kế bộ điều khiển cho **một Datapath dùng AU pipeline hai tầng**, theo mục 4.2 của [Report_Final.pdf](../../Work/Report_Final.pdf), trang in 51-55 (trang PDF 61-65). Gồm 14 sơ đồ `.bdf`, 14 symbol `.bsf` và 5 waveform kích thích `.vwf`. Toàn bộ mạch dùng cổng logic và DFF của Quartus. Đã bỏ các chú thích, tiêu đề và công thức dạng text khỏi sơ đồ; giữ tên chân, tên cổng và label net phục vụ nối mạch.

## Mở và kiểm tra trình bày

1. Mở [Control_pipeline.qpf](Control_pipeline.qpf) bằng Quartus II 13.0 SP1. Giữ top-level `Control_pipeline`, Cyclone II `EP2C35F672C6`.
2. Mở [OutputLogic.bdf](OutputLogic.bdf) để xem phần ghép các khối nhỏ: hàng 1 là R1/R2/R3; hàng 2 là R4/R5/Sel_AU_TriAU; hàng 3 là TriRom/TriShift/En_Set_RST_Cnt; phía dưới là các tín hiệu lẻ.
3. Mở riêng `R1.bdf`...`R5.bdf` để xem từng phương trình. Các mạch đơn giản nối dây trực tiếp; các đường trạng thái dùng chung trong sơ đồ ghép được đặt label để tránh dây giao nhau.
4. Mở [Control_pipeline.bdf](Control_pipeline.bdf) để xem bộ điều khiển hoàn chỉnh: `Next_State`, `State_reg`, `State_decode`, `OutputLogic`. Dây Q3..Q0 giữa thanh ghi và bộ giải mã được nối trực tiếp.
5. Các file `.bsf` tương ứng đã có sẵn để dùng lại trong sơ đồ cha. Nếu sửa chân sau này, cập nhật symbol rồi cập nhật instance ở sơ đồ cha.

Các tên đã đổi đồng bộ trong BDF, BSF, instance ở sơ đồ cha và cấu hình QSF:

| Tên cũ | Tên mới | Tín hiệu tạo ra |
|---|---|---|
| Rom | TriRom | TriRom |
| ShiftRight | TriShift | TriShift |
| Au | Sel_AU_TriAU | Sel_AU, TriAU |
| UpCounter | En_Set_RST_Cnt | En_Cnt, Set_Cnt, RST_Cnt |

R1...R5 giữ cách nhóm theo từng thanh ghi như yêu cầu ban đầu; mỗi khối tạo cặp LoadR/TriR tương ứng. Các file mang tên cũ đã được thay bằng file tên mới.

Ảnh xem trước được render từ dữ liệu BDF, không phải ảnh chụp cửa sổ Quartus:

- [Bố cục ghép các khối điều khiển](../../Work/Control_pipeline_review/OutputLogic_Preview.png)
- [Bộ điều khiển đầy đủ](../../Work/Control_pipeline_review/Control_pipeline_Preview.png)
- [Ví dụ mạch điều khiển R1](../../Work/Control_pipeline_review/R1_Preview.png)
- [Logic chuyển trạng thái](../../Work/Control_pipeline_review/Next_State_Preview.png)

## Các tín hiệu đã chốt

`S0`...`S13` là tín hiệu giải mã trạng thái, mỗi lần chỉ một tín hiệu bằng 1. Dấu `+` dưới đây là OR. Ngõ ra tác động mức 1; các ô don't-care được chọn bằng 0. `Set_Cnt` luôn nối GND.

| Khối | Tín hiệu | Phương trình đã vẽ | Căn cứ |
|---|---|---|---|
| R1 | LoadR1 | S1 + S5 + S9 | Khởi tạo ở S1; ghi x sau độ trễ AU ở S5/S9 |
| R1 | TriR1 | S2 + S4 + S8 + S13 | Dịch x; đưa x vào AU; xuất cos |
| R2 | LoadR2 | S1 + S6 + S10 | Khởi tạo y; ghi y ở S6/S10 |
| R2 | TriR2 | S3 + S5 + S9 | Dịch y; đưa y vào AU |
| R3 | LoadR3 | S1 + S7 + S11 | Khởi tạo z; ghi z ở S7/S11 |
| R3 | TriR3 | S6 + S10 | Đưa z vào AU |
| R4 | LoadR4 | S2 | Lưu x dịch phải |
| R4 | TriR4 | S5 + S9 | Dùng x dịch phải để tính y |
| R5 | LoadR5 | S3 | Lưu y dịch phải |
| R5 | TriR5 | S4 + S8 | Dùng y dịch phải để tính x |
| Sel_AU_TriAU | Sel_AU | S4 + S6 + S9 | Trừ x, trừ z ở nhánh z không âm; trừ y ở nhánh z âm |
| Sel_AU_TriAU | TriAU | S5 + S6 + S7 + S9 + S10 + S11 | Đưa kết quả AU vào bus ghi khi có Load tương ứng |
| TriRom | TriRom | S6 + S10 | LUT[i] làm toán hạng tính z |
| TriShift | TriShift | S2 + S3 | Nạp kết quả dịch vào R4/R5 |
| En_Set_RST_Cnt | En_Cnt | S12 | Tăng i sau khi ghi x/y/z xong |
| En_Set_RST_Cnt | Set_Cnt | 0 | Không dùng chức năng set bộ đếm |
| En_Set_RST_Cnt | RST_Cnt | S1 | Đặt i về 0 khi khởi tạo |
| Tín hiệu lẻ | TriInZ, TriZero, TriKconst | S1 | Cấp ba nguồn khởi tạo trên các đường dữ liệu tương ứng |
| Tín hiệu lẻ | TriR2_Out, TriX, TriY | S13 | Xuất sin và cos |
| Tín hiệu hoàn tất | Done | S13 | Đánh dấu chu kỳ xuất kết quả; S13 tiếp theo về S0 |

Các khối `R1`...`R5` ở project này là **logic tạo tín hiệu điều khiển**, không phải thanh ghi dữ liệu 16 bit. Các khối còn lại cũng chỉ tạo tín hiệu điều khiển Datapath.

## Vì sao không chép nguyên các công thức cuối mục

Bảng 4.1 và lịch đọc/ghi cho thấy AU hai tầng nhận ba phép toán liên tiếp trong S4/S5/S6 hoặc S8/S9/S10, rồi ghi kết quả trễ một chu kỳ ở S5/S6/S7 hoặc S9/S10/S11. Bảng 4.3 khớp lịch này. Nhiều công thức cuối mục 4.2.4 vẫn giữ chỉ số trạng thái của mạch không pipeline nên không thể dùng nguyên văn.

| Vị trí báo cáo | Mâu thuẫn | Xử lý trong sơ đồ |
|---|---|---|
| Trang in 54, công thức Load/TRI | Nhiều chỉ số còn là S4/S7, S5/S8, S6/S9 của mạch cũ | Dùng bảng tín hiệu đã đối chiếu với lịch AU hai tầng ở trên |
| Trang in 54, TriR2 | Công thức thêm S1 và dùng trạng thái cũ | S1 đã dùng TriZero để khởi tạo y; TriR2 chỉ bật ở S3/S5/S9 |
| Trang in 55, Sel_AU/TriAU | Công thức cũ không khớp bảng 4.3 | Sel_AU = S4 + S6 + S9; TriAU theo chu kỳ ghi kết quả |
| Trang in 52, hàng S6 -> S7 | Tên S7 nhưng mã trạng thái kế tiếp in `0011` | S7 phải là `0111` |
| Trang in 53, D3 | Viết nhánh S3 với zMSB = 0 để bật bit 3 | zMSB = 1 mới đến S8 (`1000`), nên dùng S3 AND z_MSB |
| Trang in 53, D2 | Có S3 không kèm điều kiện | Chỉ S3 AND NOT z_MSB được đi S4 (`0100`) |
| Trang in 53, điều kiện dừng | Ghi i = 16, không phù hợp bộ đếm 4 bit và 14 vòng tính | Chân `Eq13` biểu diễn i = 13, kiểm tra ở S12 trước cạnh tăng i |

## Giao diện và luồng FSM

Đầu vào của `Control_pipeline` đều 1 bit:

| Chân | Ý nghĩa |
|---|---|
| Start | Mức 1 ở S0 để bắt đầu một lượt tính |
| z_MSB | Bit dấu của z hiện tại trong R3; 0 chọn nhánh trừ x/z, 1 chọn nhánh cộng x/z |
| Eq13 | Kết quả so sánh giá trị bộ đếm hiện tại với 13, lấy từ Datapath/khối Check13 |
| CLK | Clock cạnh lên dùng chung với AU và các thanh ghi Datapath |

Ngoài 24 tín hiệu điều khiển trong bảng, có Q3/Q2/Q1/Q0 để quan sát trạng thái hiện tại. Không thêm chân reset mới: PRN và CLRN của bốn DFF được nối mức 1. Mô phỏng functional của Quartus đã xác nhận trạng thái ban đầu Q3Q2Q1Q0 = 0000 tại 10 ns; không dùng waveform ép giá trị vào các ngõ ra Q.

| Trạng thái | Công việc | Kế tiếp |
|---|---|---|
| S0 | Chờ | Start=0: S0; Start=1: S1 |
| S1 | x=K, y=0, z=InZ, i=0 | S2 |
| S2 | R4 = x >> i | S3 |
| S3 | R5 = y >> i, xét dấu z | z_MSB=0: S4; z_MSB=1: S8 |
| S4 | Nhận x - R5 vào AU tầng 1 | S5 |
| S5 | Ghi x; nhận y + R4 vào AU | S6 |
| S6 | Ghi y; nhận z - LUT[i] vào AU | S7 |
| S7 | Ghi z | S12 |
| S8 | Nhận x + R5 vào AU tầng 1 | S9 |
| S9 | Ghi x; nhận y - R4 vào AU | S10 |
| S10 | Ghi y; nhận z + LUT[i] vào AU | S11 |
| S11 | Ghi z | S12 |
| S12 | Xét i hiện tại rồi tăng i ở cạnh lên | Eq13=0: S2; Eq13=1: S13 |
| S13 | Xuất cos/sin, Done=1 | S0 |
| Mã 14/15 | Tất cả điều khiển bằng 0 | S0 |

Ở lần cuối, i đang bằng 13 trong S12. Tại cạnh rời S12, bộ đếm có thể lên 14 đồng thời FSM đến S13; không bắt đầu vòng i=14. Start là tín hiệu mức, vì vậy giữ Start ở 1 đến khi FSM trở lại S0 sẽ yêu cầu lượt tính tiếp theo. Kết quả trên ngõ ra tri-state chỉ hợp lệ khi S13; thiết kế này chưa thêm thanh ghi giữ ngõ ra.

Các phương trình trạng thái đã vẽ (`!` là NOT, `&` là AND):

```text
NegBranch  = S3 & z_MSB
PosBranch  = S3 & !z_MSB
LastIter   = S12 & Eq13
MoreIter   = S12 & !Eq13
AcceptStart = S0 & Start

D3 = NegBranch + S7 + S8 + S9 + S10 + S11 + LastIter
D2 = PosBranch + S4 + S5 + S6 + S7 + S11 + LastIter
D1 = S1 + S2 + S5 + S6 + S9 + S10 + MoreIter
D0 = AcceptStart + S2 + S4 + S6 + S8 + S10 + LastIter
```

## Kiểm tra đã thực hiện

| Kiểm tra | Kết quả |
|---|---|
| Quartus II 13.0 SP1 Analysis & Synthesis, đúng FPGA/top-level | PASS, 0 lỗi |
| Toàn bộ 16 mã giải mã trạng thái | PASS |
| 16 hàng tín hiệu đầu ra, kể cả S0 và hai mã không dùng | PASS |
| 128 tổ hợp trạng thái/Start/z_MSB/Eq13 | PASS |
| 128 tổ hợp dây nối đầu ra ở sơ đồ cha | PASS |
| Đối chiếu 14 giao diện BDF với BSF, dây D/Q/CLK và PRN/CLRN của DFF | PASS |
| Tối đa một nguồn lái trên từng nhóm bus dùng chung | PASS ở các trạng thái ổn định |
| Bỏ text chú thích trong 14 BDF, giữ label net | PASS, không còn text độc lập |
| Render và xem bố cục các sơ đồ | Đã kiểm tra |
| 5 waveform functional chạy bằng Quartus Simulator | PASS, 32.356 mẫu tín hiệu khớp kỳ vọng |
| Mô phỏng ghép AU/Datapath, timing sau placement/routing | Chưa thực hiện |

Quartus báo 3 cảnh báo: một cảnh báo tính năng compile song song không có license và hai thông báo về ngõ ra `Set_Cnt` nối GND. Không có cảnh báo chân hở hay chồng chân trong lượt synthesis cuối.

Synthesis và mô phỏng được chạy trên bản sao nguồn trong `Work/Control_pipeline_review/Quartus_project` để giữ sản phẩm kiểm tra trong `Work/`. Log: [Synthesis.log](../../Work/Control_pipeline_review/Synthesis.log), [Functional_netlist.log](../../Work/Control_pipeline_review/Functional_netlist.log), [Structural_checks.log](../../Work/Control_pipeline_review/Structural_checks.log). Các lượt Quartus Simulator đều báo 0 lỗi, 0 cảnh báo.

## Waveform: phạm vi và quy ước

Top-level của cả 5 waveform là **Control_pipeline**. Đây là mô phỏng riêng controller: `z_MSB` và `Eq13` được kích thích từ file VWF, chưa lấy phản hồi từ Datapath. Vì thế, 14 xung En_Cnt chứng minh controller đi đủ 14 vòng theo kịch bản; chưa chứng minh giá trị bộ đếm thực tế, kết quả sin/cos hoặc độ trễ AU khi ghép toàn mạch.

Mỗi file là một kịch bản độc lập, bắt đầu từ S0. Riêng `05_Restart` là một ca kiểm tra khả năng chạy lại, gồm hai yêu cầu liên tiếp trong cùng kịch bản; không ghép các ca kiểm thử khác nhau. Không có tín hiệu reset được thêm vào thiết kế.

- Clock 100 ns, duty 50%, ban đầu bằng 0; cạnh lên tại 50, 150, 250... ns. Đây chỉ là clock mô phỏng chức năng.
- Mọi thay đổi Start/z_MSB/Eq13 nằm ở cạnh xuống, cách cạnh lấy mẫu 50 ns. Ngõ ra trong VWF kích thích đều để X; Quartus tự tính ngõ ra khi chạy.
- Tất cả chân là 1 bit, radix Binary. Đọc trạng thái theo thứ tự Q3 Q2 Q1 Q0; S12 = 1100 (hex C), S13 = 1101 (hex D).
- X là giá trị chưa xác định, không phải 0; controller này không tạo ngõ ra trở kháng cao Z. Bộ kiểm tra đã so cả 28 ngõ ra sau cạnh clock 10 ns và 90 ns.
- Thời lượng lần lượt 1,2 µs; 11 µs; 11 µs; 11 µs; 21,5 µs. Cả VWF đầu vào và kết quả đều có DATA_DURATION từ 10 ns đến 100 µs, SIMULATION_TIME không vượt 100 µs.

## Waveform: từng kịch bản và kết quả thực tế

| File kích thích | Mục đích và kích thích | Thời lượng | Kỳ vọng | Thực tế |
|---|---|---|---|---|
| [test_Control_pipeline_01_Idle.vwf](test_Control_pipeline_01_Idle.vwf) | Start=0, z_MSB=0, Eq13=0 suốt ca | 1.200 ns | Giữ S0; mọi điều khiển bằng 0 | PASS; 699 mẫu khớp; không có Done/En_Cnt |
| [test_Control_pipeline_02_Positive14.vwf](test_Control_pipeline_02_Positive14.vwf) | Start=1 trong [100,200) ns; z_MSB=0; Eq13=1 trong [9.400,10.100) ns | 11.000 ns | Nhánh S4/S5/S6/S7; 14 xung En_Cnt; Done trong [10.050,10.150) ns | PASS; 6.387 mẫu khớp; đúng 14 xung và cửa sổ Done |
| [test_Control_pipeline_03_Negative14.vwf](test_Control_pipeline_03_Negative14.vwf) | Như ca 02 nhưng z_MSB=1 | 11.000 ns | Nhánh S8/S9/S10/S11; 14 xung En_Cnt; cùng cửa sổ Done | PASS; 6.387 mẫu khớp; đúng nhánh, đủ vòng, Done 100 ns |
| [test_Control_pipeline_04_Mixed14.vwf](test_Control_pipeline_04_Mixed14.vwf) | Như ca 02; dấu z luân phiên 0/1 mỗi vòng; thêm Start trong [1.000,1.100) ns khi đang bận | 11.000 ns | Đổi nhánh đúng dấu; bỏ qua Start khi bận; vẫn chỉ một lần Done | PASS; 6.402 mẫu khớp; 14 xung En_Cnt, Done trong [10.050,10.150) ns |
| [test_Control_pipeline_05_Restart.vwf](test_Control_pipeline_05_Restart.vwf) | z_MSB=0; Start trong [100,200) và [10.300,10.400) ns; Eq13 trong [9.400,10.100) và [19.600,20.300) ns | 21.500 ns | Nhận lại Start sau khi về S0; Done trong [10.050,10.150) và [20.250,20.350) ns | PASS; 12.481 mẫu khớp; 28 xung En_Cnt, hai Done đều rộng 100 ns |

Ở ca 04, z_MSB ban đầu bằng 0; từ vòng thứ k, giá trị k mod 2 được đặt tại `200 + 700*k` ns (k=0..13). Khi Eq13=0, S12 quay về S2; khi Eq13=1 trong vòng cuối, S12 đến S13. Các điều khiển Load/TRI/Sel đều được so với bảng tín hiệu ở trên trong từng trạng thái, không chỉ kiểm tra Done.

Các mốc dễ đọc ở ca 02:

| Thời điểm quan sát | Kỳ vọng | Thực tế |
|---|---|---|
| 10 ns | Q=0000, Done=0 | PASS |
| 200 ns | Q=0001; LoadR1/2/3, RST_Cnt, TriInZ/TriZero/TriKconst bằng 1 | PASS |
| 300 ns | Q=0010; LoadR4, TriR1, TriShift bằng 1 | PASS |
| 400 ns | Q=0011; LoadR5, TriR2, TriShift bằng 1 | PASS |
| 500/600/700/800 ns | Q lần lượt 0100/0101/0110/0111; ghi x/y/z ở S5/S6/S7 | PASS |
| 900 ns | Q=1100, En_Cnt=1 | PASS |
| 10.000 ns | Q=1100, En_Cnt=1, Done=0 ở vòng cuối | PASS |
| 10.100 ns | Q=1101; Done, TriR1, TriR2_Out, TriX, TriY bằng 1 | PASS |
| 10.200 ns | Q=0000; Done và các điều khiển bằng 0 | PASS |

Cạnh nhận Start đầu tiên là 150 ns; Done lên ở 10.050 ns, tức 99 chu kỳ sau cạnh nhận Start. Nếu đếm từ cạnh clock đầu tiên 50 ns thì Done xuất hiện ở cạnh thứ 101. Quy ước này được ghi rõ để tránh hiểu mốc 101 chu kỳ của báo cáo theo một cách đếm khác.

Bản kết quả `.vwf` nằm trong `Work/`, không ghi đè các file kích thích trong project:

| Ca | Waveform thực tế | Log mô phỏng |
|---|---|---|
| 01_Idle | [Kết quả](../../Work/Control_pipeline_review/test_Control_pipeline_01_Idle_Result.vwf) | [Log](../../Work/Control_pipeline_review/test_Control_pipeline_01_Idle_Simulation.log) |
| 02_Positive14 | [Kết quả](../../Work/Control_pipeline_review/test_Control_pipeline_02_Positive14_Result.vwf) | [Log](../../Work/Control_pipeline_review/test_Control_pipeline_02_Positive14_Simulation.log) |
| 03_Negative14 | [Kết quả](../../Work/Control_pipeline_review/test_Control_pipeline_03_Negative14_Result.vwf) | [Log](../../Work/Control_pipeline_review/test_Control_pipeline_03_Negative14_Simulation.log) |
| 04_Mixed14 | [Kết quả](../../Work/Control_pipeline_review/test_Control_pipeline_04_Mixed14_Result.vwf) | [Log](../../Work/Control_pipeline_review/test_Control_pipeline_04_Mixed14_Simulation.log) |
| 05_Restart | [Kết quả](../../Work/Control_pipeline_review/test_Control_pipeline_05_Restart_Result.vwf) | [Log](../../Work/Control_pipeline_review/test_Control_pipeline_05_Restart_Simulation.log) |

[Ảnh waveform từ kết quả thực tế ca 04](../../Work/Control_pipeline_review/test_Control_pipeline_Waveform.png) hiển thị hai vòng đầu và vòng cuối. Hàng State trong ảnh được ghép từ bốn ngõ ra Q, không phải một cổng mới trong mạch. [Dữ liệu kết quả tổng hợp](../../Work/Control_pipeline_review/Waveform_results.json) và CSV từng ca được giữ trong `Work/` để đối chiếu.

## Chạy thủ công trong Quartus

1. Mở `Control_pipeline.qpf`; xác nhận top-level vẫn là `Control_pipeline`. Chạy **Processing > Start > Start Analysis & Synthesis**.
2. Chạy **Processing > Generate Functional Simulation Netlist**.
3. Mở một file `test_Control_pipeline_*.vwf`. Trong **Assignments > Settings > Simulator Settings**, chọn chế độ **Functional**, Input là đúng file đang thử; không bật ghi đè waveform kích thích. Project mặc định trỏ ca `02_Positive14`.
4. Chạy **Processing > Start Simulation**; mở kết quả và đọc các mốc theo bảng trên. Nếu chỉ muốn xem kết quả đã chạy, mở trực tiếp file `_Result.vwf` ở `Work/`.
5. Với ca 02/03/04, đưa con trỏ đến 10.100 ns để xem S13 và Done=1; với ca 05, xem thêm 20.300 ns cho lượt thứ hai. Không coi các mức X trong file kích thích là kết quả mô phỏng.

Để chạy lại toàn bộ từ thư mục repository, dùng các lệnh sau. Script tự sao chép nguồn vào `Work/` trước khi compile và mô phỏng:

```powershell
python Work/Control_pipeline_review/Test_control_pipeline.py generate
python Work/Control_pipeline_review/Test_control_pipeline.py run
```

Các kiểm tra này xác nhận chức năng controller trên waveform đã nêu; chưa xác nhận timing sau placement/routing, hoạt động trên KIT, hoặc độ đúng sin/cos khi nối AU/Datapath.
