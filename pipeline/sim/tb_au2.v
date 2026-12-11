`timescale 1ns/1ps

// Kiem rieng khoi AU 2 tang (addsub16_pipe2):
//   - do tre dung 1 chu ky (ket qua cua bo vao o chu ky truoc)
//   - cong / tru dung 16 bit, ke ca tran
//   - Cout dung

module tb_au2;

    reg CLK = 0;
    always #5 CLK = ~CLK;

    reg  [15:0] A = 0, B = 0;
    reg         Sub = 0, Cin = 0;
    wire [15:0] Y;
    wire        Cout;

    addsub16_pipe2 dut (.A(A), .B(B), .Sub(Sub), .Cin(Cin), .CLK(CLK),
                        .Y(Y), .Cout(Cout));

    integer errors = 0, checks = 0;
    integer k;
    reg [15:0] ea, eb;   // bo vao da ap o truoc
    reg        esub, ecin;
    integer    ey, ecout;
    reg [16:0] wide;

    task chk(input cond, input [8*70-1:0] msg);
        begin
            checks = checks + 1;
            if (!cond) begin
                errors = errors + 1;
                $display("  FAIL: %0s", msg);
            end
        end
    endtask

    // Mach tinh: Y = A + (B ^ Sub) + Cin
    //   Sub = 0            -> A + B + Cin
    //   Sub = 1, Cin = 1   -> A + ~B + 1 = A - B      (dung nhu datapath: Cin noi voi Sel_AU)
    //   Sub = 1, Cin = 0   -> A + ~B     = A - B - 1  (khong dung mot minh)
    task run(input [15:0] a, input [15:0] b, input sub, input cin);
        begin
            A = a; B = b; Sub = sub; Cin = cin;
            wide = {1'b0, a} + {1'b0, (sub ? ~b : b)} + cin;
            ea = a; eb = b; esub = sub; ecin = cin;
            ey = wide[15:0]; ecout = wide[16];
            @(posedge CLK); #1;      // ket qua phai xuat hien o day (tre 1 chu ky)
        end
    endtask

    initial begin
        $display("=== Kiem AU 2 tang: do tre + so hoc ===");
        $display("   A       B      Sub Cin |    Y       Cout |  mong doi");
        $display("   ---------------------------------------------------------");

        // 1. Nap bo vao dau tien, chua co ket qua (Y con la X/0)
        A = 16'h1234; B = 16'h0F0F; Sub = 0; Cin = 0;
        #2;
        $display("   nap 1234 0F0F truoc chu ky dau, Y = %h", Y);

        // 2. Chay cac ca
        run(16'h1234, 16'h0F0F, 1'b0, 1'b0);
        $display("   %h %h   %b   %b  | %h  %b     | %h", ea, eb, esub, ecin, Y, Cout, ey);
        chk(Y === ey, "1234 + 0F0F");

        // tru dung cach datapath dung: Sub = Cin = 1
        run(16'h0000, 16'h0001, 1'b1, 1'b1);
        $display("   %h %h   %b   %b  | %h  %b     | %h  (0 - 1, muon 2 so)", ea, eb, esub, ecin, Y, Cout, ey);
        chk(Y === ey && Y === 16'hFFFF, "0 - 1 = FFFF khi Cin = 1");

        run(16'hFFFF, 16'h0001, 1'b0, 1'b0);
        $display("   %h %h   %b   %b  | %h  %b     | %h  (tran tren)", ea, eb, esub, ecin, Y, Cout, ey);
        chk(Y === ey && Cout === ecout[0], "FFFF + 1 = 0, Cout=1");

        run(16'h7FFF, 16'h0001, 1'b0, 1'b0);
        chk(Y === ey, "7FFF + 1");

        run(16'h8000, 16'h0001, 1'b1, 1'b1);
        chk(Y === ey, "8000 - 1");

        run(16'h00FF, 16'h00FF, 1'b1, 1'b1);
        chk(Y === ey && Y === 16'h0000, "00FF - 00FF = 0");

        // Sub = 1 nhung Cin = 0: ket qua phai la A - B - 1 (dung theo cong thuc)
        run(16'h0010, 16'h0001, 1'b1, 1'b0);
        $display("   %h %h   %b   %b  | %h  %b     | %h  (Sub=1, Cin=0 -> A-B-1)", ea, eb, esub, ecin, Y, Cout, ey);
        chk(Y === ey && Y === 16'h000E, "Sub=1 Cin=0 cho A - B - 1");

        // ca co Cin = 1 khi cong
        run(16'h1234, 16'h0001, 1'b0, 1'b1);
        chk(Y === ey, "1234 + 1 + 1");

        // hai bo vao giong het nhau lien tiep: kiem tra khong bi lech chu ky
        run(16'h5555, 16'hAAAA, 1'b0, 1'b0);
        chk(Y === ey, "5555 + AAAA");
        run(16'h5555, 16'hAAAA, 1'b0, 1'b0);
        chk(Y === ey, "lap lai 5555 + AAAA");

        $display("   ---------------------------------------------------------");
        if (errors == 0) $display("[FINISH] PASS (%0d check)", checks);
        else             $display("[FINISH] FAIL (%0d/%0d)", errors, checks);
        $finish;
    end

endmodule
