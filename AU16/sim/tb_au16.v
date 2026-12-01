`timescale 1ns / 1ps

// ============================================================================
//  CE118 - Phan viec: "Ve va kiem tra khoi AU cong/tru 16 bit, bo dich phai"
//
//  Kiem tra tren RTL do Quartus sinh tu cac file .bdf:
//    addsub16           - AU cong/tru 16 bit (co Cin de ghep chuoi)
//    shifter16 + 4 tang - bo dich phai so hoc 16 bit
//    au16               - khoi gop AU + bo dich
//    fa1                - bo cong toan phan (vien gach)
//
//  Gia tri ky vong ghi bang so cu the, khong lay tu RTL.
//  Chay: vsim -c -do "run -all; quit -f" work.tb_au16
//  Ky vong: [FINISH] PASS (37 checks)
// ============================================================================

module tb_au16;

    integer errors = 0;
    integer checks = 0;

    task chk(input cond, input [8*62-1:0] msg);
        begin
            checks = checks + 1;
            if (!cond) begin
                errors = errors + 1;
                $display("FAIL: %0s", msg);
            end
        end
    endtask

    // ---------------- AU 16 bit ----------------
    reg  [15:0] a16, b16;
    reg         sub16, cin16;
    wire [15:0] y16;
    wire        cout16;

    addsub16 u_au16 (.A(a16), .B(b16), .Sub(sub16), .Cin(cin16),
                     .Y(y16), .Cout(cout16));

    task au16test(input [15:0] a, input [15:0] b, input sub, input cin,
                  input [15:0] ey, input ecout, input [8*44-1:0] msg);
        begin
            a16 = a; b16 = b; sub16 = sub; cin16 = cin; #1;
            chk(y16 === ey && cout16 === ecout, msg);
            if (y16 !== ey || cout16 !== ecout)
                $display("      A=%h B=%h Sub=%b Cin=%b -> Y=%h Cout=%b | mong doi Y=%h Cout=%b",
                         a, b, sub, cin, y16, cout16, ey, ecout);
        end
    endtask

    // ---------------- bo dich 16 bit ----------------
    reg  [15:0] s16d;
    reg  [3:0]  s16sh;
    wire [15:0] s16q;
    shifter16 u_sh16 (.D(s16d), .SH(s16sh), .Q(s16q));

    task sh16(input [15:0] d, input [3:0] sh, input [15:0] exp, input [8*46-1:0] msg);
        begin
            s16d = d; s16sh = sh; #1;
            chk(s16q === exp, msg);
            if (s16q !== exp) $display("      D=%h SH=%0d -> %h | mong doi %h", d, sh, s16q, exp);
        end
    endtask

    // ---------------- khoi gop au16 ----------------
    reg  [15:0] ga, gb;
    reg         gsub, gcin;
    reg  [3:0]  gsh;
    wire [15:0] gy, gq;
    wire        gcout;
    au16 u_gop (.A(ga), .B(gb), .Sub(gsub), .Cin(gcin), .SH(gsh),
                .Y(gy), .Cout(gcout), .Q(gq));

    task gop(input [15:0] a, input [15:0] b, input sub, input cin, input [3:0] sh,
             input [15:0] ey, input ecout, input [15:0] eq, input [8*40-1:0] msg);
        begin
            ga = a; gb = b; gsub = sub; gcin = cin; gsh = sh; #1;
            chk(gy === ey && gcout === ecout && gq === eq, msg);
            if (gy !== ey || gcout !== ecout || gq !== eq)
                $display("      A=%h B=%h Sub=%b Cin=%b SH=%0d -> Y=%h Cout=%b Q=%h | mong doi Y=%h Cout=%b Q=%h",
                         a, b, sub, cin, sh, gy, gcout, gq, ey, ecout, eq);
        end
    endtask

    // ---------------- bo cong toan phan 1 bit ----------------
    reg  f_a, f_b, f_cin;
    wire f_s, f_cout;
    fa1 u_fa (.A(f_a), .B(f_b), .Cin(f_cin), .S(f_s), .Cout(f_cout));

    integer t;

    initial begin
        $display("=== 1. AU 16 bit (addsub16) ===");
        au16test(16'h0000, 16'h0000, 1'b0, 1'b0, 16'h0000, 1'b0, "A1  0 + 0");
        au16test(16'h0005, 16'h0003, 1'b0, 1'b0, 16'h0008, 1'b0, "A2  5 + 3");
        au16test(16'h00FF, 16'h0001, 1'b0, 1'b0, 16'h0100, 1'b0, "A3  nho xuyen byte (FF+1)");
        au16test(16'hFFFF, 16'h0001, 1'b0, 1'b0, 16'h0000, 1'b1, "A4  tran 16 bit -> Cout=1");
        au16test(16'h7FFF, 16'h0001, 1'b0, 1'b0, 16'h8000, 1'b0, "A5  7FFF+1 = 8000 (khong tran)");
        au16test(16'hAAAA, 16'h5555, 1'b0, 1'b1, 16'h0000, 1'b1, "A6  A+B+1 co Cin");
        au16test(16'h0005, 16'h0003, 1'b1, 1'b1, 16'h0002, 1'b1, "A7  5 - 3 (Sub=1,Cin=1)");
        au16test(16'h0003, 16'h0005, 1'b1, 1'b1, 16'hFFFE, 1'b0, "A8  3 - 5 = -2");
        au16test(16'h1234, 16'h1234, 1'b1, 1'b1, 16'h0000, 1'b1, "A9  x - x = 0");
        au16test(16'h0000, 16'h0001, 1'b1, 1'b1, 16'hFFFF, 1'b0, "A10 0 - 1 = -1");
        au16test(16'h8000, 16'h8000, 1'b1, 1'b1, 16'h0000, 1'b1, "A11 8000-8000");
        au16test(16'h0005, 16'h0003, 1'b1, 1'b0, 16'h0001, 1'b1, "A12 A-B-1 (Cin=0, ghep chuoi)");

        $display("=== 2. Bo dich phai 16 bit (shifter16, SH = 0..15) ===");
        sh16(16'h4000, 4'd0,  16'h4000, "B1  SH=0 giu nguyen");
        sh16(16'h4000, 4'd1,  16'h2000, "B2  SH=1");
        sh16(16'h4000, 4'd4,  16'h0400, "B3  SH=4: 2^14 >> 4 = 2^10");
        sh16(16'h4000, 4'd7,  16'h0080, "B4  SH=7: 2^14 >> 7 = 2^7");
        sh16(16'h4000, 4'd14, 16'h0001, "B5  SH=14: con 1");
        sh16(16'h4000, 4'd15, 16'h0000, "B6  SH=15: het bit");
        sh16(16'h7FFF, 4'd1,  16'h3FFF, "B7  so duong lon nhat");
        sh16(16'h8000, 4'd1,  16'hC000, "B8  -2^15 >> 1: dien bit dau");
        sh16(16'h8000, 4'd4,  16'hF800, "B9  -2^15 >> 4");
        sh16(16'h8000, 4'd15, 16'hFFFF, "B10 -2^15 >> 15 = -1");
        sh16(16'hFFFF, 4'd1,  16'hFFFF, "B11 -1 >> 1 = -1");
        sh16(16'hFFFF, 4'd15, 16'hFFFF, "B12 -1 >> 15 = -1 (khong thanh 0)");

        $display("=== 3. Khoi gop au16 (AU + bo dich) ===");
        gop(16'h0005, 16'h0003, 1'b0, 1'b0, 4'd1,  16'h0008, 1'b0, 16'h0002, "C1  cong + dich");
        gop(16'h00FF, 16'h0001, 1'b0, 1'b0, 4'd4,  16'h0100, 1'b0, 16'h000F, "C2  nho xuyen byte");
        gop(16'h0003, 16'h0005, 1'b1, 1'b1, 4'd2,  16'hFFFE, 1'b0, 16'h0000, "C3  tru ra so am");
        gop(16'h8000, 16'h0000, 1'b0, 1'b0, 4'd8,  16'h8000, 1'b0, 16'hFF80, "C4  am dich 8 bit");
        gop(16'hFFFF, 16'h0001, 1'b0, 1'b0, 4'd15, 16'h0000, 1'b1, 16'hFFFF, "C5  tran + dich het");

        $display("=== 4. Bo cong toan phan (fa1) ===");
        for (t = 0; t < 8; t = t + 1) begin
            {f_a, f_b, f_cin} = t[2:0]; #1;
            chk({f_cout, f_s} === (f_a + f_b + f_cin), "D1  bang chan tri fa1");
        end

        if (errors == 0)
            $display("[FINISH] PASS (%0d checks)", checks);
        else
            $display("[FINISH] FAIL (%0d/%0d checks failed)", errors, checks);
        $finish;
    end

endmodule
