`timescale 1ns / 1ps

// ============================================================================
//  Kiem tra mach au16 theo 8 ca cua nhom.
//  Giao dien: A, B, Sub, SH -> Y, Cout, Q   (Cin da noi san bang Sub)
//
//  Luu y: ca "Tru co muon (Cin=0)" khong con vi Cin da noi san.
//  Ky vong: [FINISH] PASS (8 ca)
// ============================================================================

module tb_de_xuat;

    integer errors = 0;
    integer checks = 0;

    reg  [15:0] A, B;
    reg         Sub;
    reg  [3:0]  SH;
    wire [15:0] Y, Q;
    wire        Cout;

    au16 dut (.A(A), .B(B), .Sub(Sub), .SH(SH), .Y(Y), .Cout(Cout), .Q(Q));

    task show(input [8*30-1:0] ten, input [8*36-1:0] kich_thich,
              input [8*26-1:0] got, input [8*26-1:0] exp);
        begin
            $display("  %0s | %0s | %0s | %0s", ten, kich_thich, got, exp);
        end
    endtask

    task ok(input cond, input [8*34-1:0] ten);
        begin
            checks = checks + 1;
            if (cond) $display("  -> PASS  %0s", ten);
            else begin
                errors = errors + 1;
                $display("  -> FAIL  %0s", ten);
            end
        end
    endtask

    initial begin
        A = 0; B = 0; Sub = 0; SH = 0;

        $display("");
        $display("============ KIEM TRA MACH au16 ============");
        $display("  Hang muc                      | Kich thich                  | Do duoc              | Ky vong");
        $display("  --------------------------------------------------------------------------------------------------");

        // 1
        A = 16'h00FF; B = 16'h0001; Sub = 1'b0; SH = 4'd0; #1;
        show("Cong 16-bit (nho xuyen byte)", "A=00FF B=0001 Sub=0", "Y=0100 Cout=0", "Y=0100 Cout=0");
        $display("    thuc te: Y=%h Cout=%b", Y, Cout);
        ok(Y === 16'h0100 && Cout === 1'b0, "Cong 16-bit nho xuyen byte");

        // 2
        A = 16'hFFFF; B = 16'h0001; Sub = 1'b0; SH = 4'd0; #1;
        show("Tran so cong", "A=FFFF B=0001 Sub=0", "Y=0000 Cout=1", "Y=0000 Cout=1");
        $display("    thuc te: Y=%h Cout=%b", Y, Cout);
        ok(Y === 16'h0000 && Cout === 1'b1, "Tran so cong");

        // 3
        A = 16'h0003; B = 16'h0005; Sub = 1'b1; SH = 4'd0; #1;
        show("Tru ra so am", "A=0003 B=0005 Sub=1", "Y=FFFE Cout=0", "Y=FFFE Cout=0");
        $display("    thuc te: Y=%h (%0d) Cout=%b", Y, $signed(Y), Cout);
        ok(Y === 16'hFFFE && Cout === 1'b0, "Tru ra so am");

        // 4
        A = 16'h0005; B = 16'h0003; Sub = 1'b1; SH = 4'd0; #1;
        show("Tru ra so duong", "A=0005 B=0003 Sub=1", "Y=0002 Cout=1", "Y=0002 Cout=1");
        $display("    thuc te: Y=%h Cout=%b", Y, Cout);
        ok(Y === 16'h0002 && Cout === 1'b1, "Tru ra so duong");

        // 5
        A = 16'h4000; B = 16'h0000; Sub = 1'b0; SH = 4'd14; #1;
        show("Dich so duong SH=14", "A=4000 SH=14", "Q=0001", "Q=0001");
        $display("    thuc te: Q=%h", Q);
        ok(Q === 16'h0001, "Dich phai 14 bit");

        // 6
        A = 16'h4000; B = 16'h0000; Sub = 1'b0; SH = 4'd15; #1;
        show("Dich qua tam SH=15", "A=4000 SH=15", "Q=0000", "Q=0000");
        $display("    thuc te: Q=%h", Q);
        ok(Q === 16'h0000, "Dich 15 bit ve 0");

        // 7
        A = 16'h8000; B = 16'h0000; Sub = 1'b0; SH = 4'd8; #1;
        show("Dich so am SH=8", "A=8000 SH=8", "Q=FF80", "Q=FF80");
        $display("    thuc te: Q=%h", Q);
        ok(Q === 16'hFF80, "Dich so am 8 bit, giu dau");

        // 8
        A = 16'h8000; B = 16'h0000; Sub = 1'b0; SH = 4'd1; #1;
        show("Dich am 1 bit SH=1", "A=8000 SH=1", "Q=C000", "Q=C000");
        $display("    thuc te: Q=%h", Q);
        ok(Q === 16'hC000, "Dich so am 1 bit, giu dau");

        $display("  --------------------------------------------------------------------------------------------------");
        if (errors == 0)
            $display("[FINISH] PASS (%0d ca de ra, 0 loi)", checks);
        else
            $display("[FINISH] FAIL (%0d/%0d ca sai)", errors, checks);
        $finish;
    end

endmodule
