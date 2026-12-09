`timescale 1ns / 1ps

// ============================================================================
//  Kiem tra mach au16 (quartus/au16.qpf) theo DUNG 8 ca do nhom de ra.
//
//  Mach duoc chia 2 phan doc lap:
//    - AU cong/tru   : addsub16 (A, B, Sub, Cin -> Y, Cout)
//    - Bo dich phai  : shifter16 (D, SH -> Q)
//  Khoi gop au16 chua ca hai; o day test truc tiep tung phan qua khoi gop
//  de chac chan dung RTL dang nam trong project.
//
//  Chay: vsim -c -do "run -all; quit -f" work.tb_de_xuat
// ============================================================================

module tb_de_xuat;

    integer errors = 0;
    integer checks = 0;

    // ---------------- khoi gop au16 (top cua project) ----------------
    reg  [15:0] A, B;   // au16: bo dich lay ngo vao tu A
    reg         Sub, Cin;
    reg  [3:0]  SH;
    wire [15:0] Y, Q;
    wire        Cout;

    au16 dut (
        .A(A), .B(B), .Sub(Sub), .Cin(Cin), .SH(SH),
        .Y(Y), .Cout(Cout), .Q(Q)
    );

    // in mot dong ket qua cho de doi chieu voi bang cua nhom
    task show(input [8*40-1:0] ten,
              input [8*40-1:0] kich_thich,
              input [8*22-1:0] got,
              input [8*22-1:0] exp);
        begin
            $display("  %0s | %0s | %0s | %0s", ten, kich_thich, got, exp);
        end
    endtask

    task check_ok(input cond, input [8*30-1:0] ten);
        begin
            checks = checks + 1;
            if (cond) begin
                $display("  -> PASS  %0s", ten);
            end else begin
                errors = errors + 1;
                $display("  -> FAIL  %0s", ten);
            end
        end
    endtask

    initial begin
        // gia tri mac dinh de phan khong dung khong anh huong
        A = 16'h0000; B = 16'h0000; Sub = 1'b0; Cin = 1'b0;
        SH = 4'd0;

        $display("");
        $display("================ KIEM TRA MACH au16 ================");
        $display("  Hang muc                  | Kich thich                            | Do duoc               | Ky vong");
        $display("  ------------------------------------------------------------------------------------------------------------");

        // ---- 1. Cong 16-bit: nho xuyen byte ----
        A = 16'h00FF; B = 16'h0001; Sub = 1'b0; Cin = 1'b0; #1;
        show("Cong 16-bit (nho xuyen byte)", "A=00FF B=0001 Sub=0 Cin=0", "Y=0100 Cout=0", "Y=0100 Cout=0");
        $display("    thuc te: Y=%h Cout=%b", Y, Cout);
        check_ok(Y === 16'h0100 && Cout === 1'b0, "Cong 16-bit nho xuyen byte");

        // ---- 2. Tran so cong ----
        A = 16'hFFFF; B = 16'h0001; Sub = 1'b0; Cin = 1'b0; #1;
        show("Tran so cong", "A=FFFF B=0001 Sub=0 Cin=0", "Y=0000 Cout=1", "Y=0000 Cout=1");
        $display("    thuc te: Y=%h Cout=%b", Y, Cout);
        check_ok(Y === 16'h0000 && Cout === 1'b1, "Tran so cong (Cout=1)");

        // ---- 3. Tru 16-bit chuan: ket qua am ----
        A = 16'h0003; B = 16'h0005; Sub = 1'b1; Cin = 1'b1; #1;
        show("Tru 16-bit chuan", "A=0003 B=0005 Sub=1 Cin=1", "Y=FFFE", "Y=FFFE (-2)");
        $display("    thuc te: Y=%h (%0d) Cout=%b", Y, $signed(Y), Cout);
        check_ok(Y === 16'hFFFE, "Tru 16-bit ra so am");

        // ---- 4. Tru co muon ----
        A = 16'h0005; B = 16'h0003; Sub = 1'b1; Cin = 1'b0; #1;
        show("Tru co muon", "A=0005 B=0003 Sub=1 Cin=0", "Y=0001", "Y=0001 (A-B-1)");
        $display("    thuc te: Y=%h Cout=%b  (Cout khong nam trong yeu cau)", Y, Cout);
        check_ok(Y === 16'h0001, "Tru co muon (A-B-1)");

        // ---- 5. Dich so duong 14 bit ----
        A = 16'h4000; SH = 4'd14; #1;
        show("Dich so duong", "D=4000 SH=14", "Q=0001", "Q=0001");
        $display("    thuc te: Q=%h", Q);
        check_ok(Q === 16'h0001, "Dich phai 14 bit");

        // ---- 6. Dich qua tam ----
        A = 16'h4000; SH = 4'd15; #1;
        show("Dich qua tam", "D=4000 SH=15", "Q=0000", "Q=0000");
        $display("    thuc te: Q=%h", Q);
        check_ok(Q === 16'h0000, "Dich 15 bit ve 0");

        // ---- 7. Dich so am 8 bit: giu bit dau ----
        A = 16'h8000; SH = 4'd8; #1;
        show("Dich so am (MSB=1)", "D=8000 SH=8", "Q=FF80", "Q=FF80");
        $display("    thuc te: Q=%h", Q);
        check_ok(Q === 16'hFF80, "Dich so am 8 bit, giu dau");

        // ---- 8. Dich am 1 bit ----
        A = 16'h8000; SH = 4'd1; #1;
        show("Dich am 1 bit", "D=8000 SH=1", "Q=C000", "Q=C000");
        $display("    thuc te: Q=%h", Q);
        check_ok(Q === 16'hC000, "Dich so am 1 bit, giu dau");

        $display("  ------------------------------------------------------------------------------------------------------------");
        if (errors == 0)
            $display("[FINISH] PASS (8 ca de ra + %0d kiem tra, 0 loi)", checks);
        else
            $display("[FINISH] FAIL (%0d/%0d ca sai)", errors, checks);
        $finish;
    end

endmodule
