`timescale 1ns/1ps

// Kiem rieng khoi dieu khien pipeline (FSM 13 trang thai).
// Testbench gia lap bo dem i giong datapath: En_Cnt o S10 tang i o canh ke tiep,
// Eq13 = (i == 13) chi co hieu luc trong chu ky S10.

module tb_fsm;

    reg CLK = 0;
    always #5 CLK = ~CLK;

    reg Start = 0, z_MSB = 0, Eq13 = 0;
    wire [3:0] Q;
    wire TriInZ, TriZero, TriKconst, RST_Cnt;
    wire LoadR1, LoadR2, LoadR3, LoadR4, LoadR5;
    wire TriShift, TriR1, TriR2, TriR3, TriR4, TriR5, TriROM, TriAU;
    wire Sel_AU, En_Cnt, Set_Cnt, TriR2_Out, TriX, TriY;

    control_pipeline_AU dut (
        .CLK(CLK), .Start(Start), .z_MSB(z_MSB), .Eq13(Eq13),
        .TriInZ(TriInZ), .TriZero(TriZero), .TriKconst(TriKconst), .RST_Cnt(RST_Cnt),
        .LoadR1(LoadR1), .LoadR2(LoadR2), .LoadR3(LoadR3), .LoadR4(LoadR4), .LoadR5(LoadR5),
        .TriShift(TriShift), .TriR1(TriR1), .TriR2(TriR2), .TriR3(TriR3), .TriR4(TriR4),
        .TriR5(TriR5), .TriROM(TriROM), .TriAU(TriAU), .Sel_AU(Sel_AU), .En_Cnt(En_Cnt),
        .Set_Cnt(Set_Cnt), .TriR2_Out(TriR2_Out), .TriX(TriX), .TriY(TriY), .Q(Q));

    integer errors = 0, checks = 0;
    integer n, i, cnt;
    reg [3:0] hist [0:255];

    // tin hieu bat duoc trong mot chu ky S12
    reg s12_au, s12_ld3, s12_ld1, s12_rom, s12_cnt;

    task chk(input cond, input [8*70-1:0] msg);
        begin
            checks = checks + 1;
            if (!cond) begin
                errors = errors + 1;
                $display("  FAIL: %0s", msg);
            end
        end
    endtask

    // chay mot goc; hist[0] = S1 ... hist[n-1] = S11 (Done)
    task run_angle(input zmsb);
        begin
            while (Q !== 4'd0) begin @(posedge CLK); #1; end   // doi ve S0

            @(negedge CLK); Start = 1; z_MSB = zmsb; Eq13 = 0; cnt = 0; n = 0;
            @(posedge CLK); #1;                 // S0 -> S1
            hist[n] = Q; n = n + 1;
            @(negedge CLK); Start = 0;

            while (Q !== 4'd11 && n < 250) begin
                @(posedge CLK); #1;
                hist[n] = Q; n = n + 1;
                if (Q === 4'd12) begin
                    s12_au = TriAU; s12_ld3 = LoadR3; s12_ld1 = LoadR1; s12_rom = TriROM;
                end
                if (Q === 4'd10) begin
                    Eq13 = (cnt == 13);
                    cnt = cnt + 1;
                    s12_cnt = En_Cnt;
                end else begin
                    Eq13 = 0;
                end
            end
            Eq13 = 0;
        end
    endtask

    initial begin
        $display("=== Kiem FSM 13 trang thai (control_pipeline_AU) ===");

        // ---- nhanh z >= 0 ----
        run_angle(1'b0);
        $display("  nhanh z >= 0 : %0d trang thai (S1..S11) = %0d khoang chu ky", n, n-1);
        $write("    chuoi dau: ");
        for (i = 0; i < 9; i = i + 1) $write("S%0d ", hist[i]);
        $write("... S%0d S%0d\n", hist[n-2], hist[n-1]);

        chk(hist[0] === 4'd1,  "S1: nap z, x = K, y = 0, i = 0");
        chk(hist[1] === 4'd2,  "S1 -> S2");
        chk(hist[2] === 4'd3,  "S2 -> S3");
        chk(hist[3] === 4'd4,  "S3 -> S4 (z >= 0)");
        chk(hist[4] === 4'd5,  "S4 -> S5");
        chk(hist[5] === 4'd6,  "S5 -> S6");
        chk(hist[6] === 4'd12, "S6 -> S12 (nap ket qua phep 3)");
        chk(hist[7] === 4'd10, "S12 -> S10 (tang i)");
        chk(hist[8] === 4'd2,  "S10 -> S2 (vong tiep)");
        chk(n == 100,          "100 trang thai tu S1 den S11 = 99 khoang chu ky");
        chk(hist[n-1] === 4'd11, "ket thuc o S11 (Done)");

        begin : dem
            integer c12, c10;
            c12 = 0; c10 = 0;
            for (i = 0; i < n; i = i + 1) begin
                if (hist[i] === 4'd12) c12 = c12 + 1;
                if (hist[i] === 4'd10) c10 = c10 + 1;
            end
            $display("    so lan S12 = %0d, so lan S10 = %0d (phai la 14)", c12, c10);
            chk(c12 == 14, "14 vong lap, moi vong dung 1 lan S12");
            chk(c10 == 14, "S10 xuat hien 14 lan");
        end

        for (i = 0; i < n; i = i + 1)
            if (hist[i] > 4'd12) chk(0, "co trang thai ngoai 0..12");

        $display("    tai S12: TriAU=%b LoadR3=%b LoadR1=%b TriROM=%b",
                 s12_au, s12_ld3, s12_ld1, s12_rom);
        chk(s12_au == 1'b1,  "S12 bat TriAU (lay ket qua AU)");
        chk(s12_ld3 == 1'b1, "S12 bat LoadR3 (nap z)");
        chk(s12_ld1 == 1'b0, "S12 khong bat LoadR1");
        chk(s12_rom == 1'b0, "S12 khong bat TriROM");

        // ---- nhanh z < 0 ----
        run_angle(1'b1);
        $write("  nhanh z <  0 : %0d trang thai = %0d khoang chu ky, chuoi dau: ", n, n-1);
        for (i = 0; i < 8; i = i + 1) $write("S%0d ", hist[i]);
        $write("\n");
        chk(hist[3] === 4'd7,  "z < 0: S3 -> S7");
        chk(hist[4] === 4'd8,  "S7 -> S8");
        chk(hist[5] === 4'd9,  "S8 -> S9");
        chk(hist[6] === 4'd12, "S9 -> S12");
        chk(hist[7] === 4'd10, "S12 -> S10");
        chk(n == 100,          "nhanh z < 0 cung 100 trang thai");
        chk(hist[n-1] === 4'd11, "nhanh z < 0 ket thuc o S11");

        $display("  ---------------------------------------------------------");
        if (errors == 0) $display("[FINISH] PASS (%0d check)", checks);
        else             $display("[FINISH] FAIL (%0d/%0d)", errors, checks);
        $finish;
    end

endmodule
