`timescale 1ns / 1ps

// Kiem tra mach pipeline: datapath dung AU 2 tang + controller 101 chu ky.
// Dinh dang Z, Sin, Cos: Q3.13, goc tinh bang radian.

module tb_pipeline;

    reg         CLK = 0;
    always #5 CLK = ~CLK;

    reg         Start = 0;
    reg  [15:0] Z = 0;
    wire [15:0] Sin, Cos;
    wire        Done;
    wire [3:0]  Q, i;

    CORDIC_pipeline dut (.CLK(CLK), .Start(Start), .Z(Z),
                         .Sin(Sin), .Cos(Cos), .Done(Done), .Q(Q), .i(i));

    integer errors = 0, checks = 0;
    integer ncycle;
    reg [15:0] got_sin, got_cos;

    task chk(input cond, input [8*56-1:0] msg);
        begin
            checks = checks + 1;
            if (!cond) begin
                errors = errors + 1;
                $display("FAIL: %0s", msg);
            end
        end
    endtask

    task run_angle(input [15:0] z);
        begin
            @(negedge CLK); Z = z; Start = 1'b1;
            @(negedge CLK); Start = 1'b0;
            ncycle = 0;
            while (Done !== 1'b1 && ncycle < 400) begin
                @(posedge CLK); #1;
                ncycle = ncycle + 1;
            end
            got_sin = Sin; got_cos = Cos;
            @(negedge CLK); @(negedge CLK);
        end
    endtask

    function integer qval(input real a);
        qval = $rtoi(a * 8192.0 + (a >= 0 ? 0.5 : -0.5));
    endfunction

    real pi;
    integer exp_s, exp_c, err_s, err_c, max_s, max_c, k;
    reg [15:0] zz;

    initial begin
        pi = 3.14159265358979;
        max_s = 0; max_c = 0;

        $display("=== Mach pipeline (AU 2 tang) ===");
        $display("  goc    Z     Sin    Cos   | ky vong  | chu ky  loi");
        $display("  ----------------------------------------------------------");

        for (k = 0; k < 5; k = k + 1) begin
            case (k)
                0: zz = 0;
                1: zz = 16'd2145;
                2: zz = 16'd6434;
                3: zz = 16'd11141;
                4: zz = 16'd12868;
            endcase
            run_angle(zz);
            exp_s = qval($sin(zz / 8192.0));
            exp_c = qval($cos(zz / 8192.0));
            err_s = (got_sin > exp_s) ? got_sin - exp_s : exp_s - got_sin;
            err_c = (got_cos > exp_c) ? got_cos - exp_c : exp_c - got_cos;
            if (err_s > max_s) max_s = err_s;
            if (err_c > max_c) max_c = err_c;
            $display("  %5.1f %5d  %5d  %5d  | %5d %5d | %5d   %3d",
                     zz * 180.0 / 8192.0 / pi, zz, got_sin, got_cos, exp_s, exp_c, ncycle, err_s);
            chk(err_s <= 3 && err_c <= 3, "sai so <= 3 LSB");
            chk(ncycle >= 90 && ncycle <= 110, "so chu ky trong khoang 90..110");
        end

        $display("  ----------------------------------------------------------");
        $display("  sai so cuc dai: sin=%0d LSB, cos=%0d LSB", max_s, max_c);

        if (errors == 0) $display("[FINISH] PASS (%0d checks)", checks);
        else             $display("[FINISH] FAIL (%0d/%0d)", errors, checks);
        $finish;
    end

endmodule
