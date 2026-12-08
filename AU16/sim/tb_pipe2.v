`timescale 1ns / 1ps

// ============================================================================
//  Kiem tra khoi AU 16 bit PIPELINE 2 TANG (addsub16_pipe2)
//  Giao dien: A, B, Sub, CLK -> Y, Cout   (Cin da noi san bang Sub)
//
//  Kiem: do tre 1 chu ky; ket qua tung phep dung; N phep lien tiep can N+1 chu ky.
//  Ky vong: [FINISH] PASS (30 checks)
// ============================================================================

module tb_pipe2;

    reg         clk = 1'b0;
    always #5 clk = ~clk;

    reg  [15:0] A, B;
    reg         Sub;
    wire [15:0] Y;
    wire        Cout;

    addsub16_pipe2 dut (.A(A), .B(B), .Sub(Sub), .CLK(clk), .Y(Y), .Cout(Cout));

    integer errors = 0;
    integer checks = 0;

    task chk(input cond, input [8*52-1:0] msg);
        begin
            checks = checks + 1;
            if (!cond) begin
                errors = errors + 1;
                $display("FAIL: %0s", msg);
            end
        end
    endtask

    // ket qua ky vong tinh doc lap: A + (B xor Sub) + Sub
    function [16:0] au17(input [15:0] a, input [15:0] b, input s);
        reg [15:0] bb;
        begin
            bb = s ? ~b : b;
            au17 = {1'b0, a} + {1'b0, bb} + s;
        end
    endfunction

    task drive(input [15:0] a, input [15:0] b, input s);
        begin
            @(negedge clk);
            A = a; B = b; Sub = s;
            @(posedge clk); #1;
            chk({Cout, Y} === au17(a, b, s), "ket qua phep vua nap");
            if ({Cout, Y} !== au17(a, b, s))
                $display("      A=%h B=%h Sub=%b -> Y=%h Cout=%b, mong doi %h",
                         a, b, s, Y, Cout, au17(a, b, s));
        end
    endtask

    integer t;

    initial begin
        A = 0; B = 0; Sub = 0;

        $display("=== 1. Do tre 1 chu ky ===");
        @(negedge clk);
        A = 16'h00FF; B = 16'h0001; Sub = 1'b0;
        @(posedge clk); #1;
        chk(Y === 16'h0100 && Cout === 1'b0, "nap lan dau: Y = 0100");
        $display("  A=00FF B=0001 Sub=0 -> Y=%h Cout=%b", Y, Cout);

        $display("=== 2. Cac ca co ban ===");
        drive(16'hFFFF, 16'h0001, 1'b0);
        drive(16'h0003, 16'h0005, 1'b1);
        drive(16'h0005, 16'h0003, 1'b1);
        drive(16'h0F0F, 16'hF0F0, 1'b0);
        drive(16'h8000, 16'h8000, 1'b1);
        drive(16'h0000, 16'h0001, 1'b1);
        drive(16'h1234, 16'h5678, 1'b0);
        drive(16'h1234, 16'h5678, 1'b1);

        $display("=== 3. 16 phep lien tiep, khong phu thuoc nhau ===");
        for (t = 0; t < 16; t = t + 1)
            drive(16'h0100 * t + 16'h0007, 16'h00F0 + t, t[0]);

        $display("=== 4. Giu nguyen dau vao 3 chu ky ===");
        @(negedge clk);
        A = 16'hAAAA; B = 16'h5555; Sub = 1'b0;
        @(posedge clk); #1;
        chk(Y === 16'hFFFF && Cout === 1'b0, "AAAA+5555 = FFFF");
        @(posedge clk); #1;
        chk(Y === 16'hFFFF && Cout === 1'b0, "giu nguyen sau 2 chu ky");
        @(posedge clk); #1;
        chk(Y === 16'hFFFF && Cout === 1'b0, "giu nguyen sau 3 chu ky");
        $display("  A=AAAA B=5555 -> Y=%h Cout=%b (on dinh)", Y, Cout);

        $display("=== 5. Do dai 1 phep ===");
        @(negedge clk);
        A = 16'h0007; B = 16'h0009; Sub = 1'b0;
        @(posedge clk); #1;
        chk(Y === 16'h0010, "ket qua dung o chu ky thu 1");
        @(posedge clk); #1;
        chk(Y === 16'h0010, "ket qua giu o chu ky thu 2");

        if (errors == 0)
            $display("[FINISH] PASS (%0d checks)", checks);
        else
            $display("[FINISH] FAIL (%0d/%0d checks)", errors, checks);
        $finish;
    end

endmodule
