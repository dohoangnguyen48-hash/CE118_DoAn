`timescale 1ns / 1ps
module tb_pipe2;
    reg clk = 0; always #5 clk = ~clk;
    reg [15:0] A, B; reg Sub, Cin;
    wire [15:0] Y; wire Cout;
    addsub16_pipe2 dut(.A(A), .B(B), .Sub(Sub), .Cin(Cin), .CLK(clk), .Y(Y), .Cout(Cout));
    integer errors = 0, checks = 0, t;
    task chk(input cond, input [8*50-1:0] msg);
        begin checks = checks + 1; if (!cond) begin errors = errors + 1; $display("FAIL: %0s", msg); end end
    endtask
    function [16:0] au17(input [15:0] a, input [15:0] b, input s, input c);
        reg [15:0] bb; begin bb = s ? ~b : b; au17 = {1'b0,a} + {1'b0,bb} + c; end
    endfunction
    task drive(input [15:0] a, input [15:0] b, input s, input c);
        begin
            @(negedge clk); A = a; B = b; Sub = s; Cin = c;
            @(posedge clk); #1;
            chk({Cout,Y} === au17(a,b,s,c), "ket qua phep vua nap");
            if ({Cout,Y} !== au17(a,b,s,c))
                $display("      A=%h B=%h Sub=%b Cin=%b -> %h, mong doi %h", a,b,s,c,{Cout,Y},au17(a,b,s,c));
        end
    endtask
    initial begin
        A=0; B=0; Sub=0; Cin=0;
        @(negedge clk); A=16'h00FF; B=16'h0001; Sub=0; Cin=0;
        @(posedge clk); #1; chk(Y===16'h0100 && Cout===1'b0, "nap lan dau");
        $display("  A=00FF B=0001 -> Y=%h Cout=%b", Y, Cout);
        drive(16'hFFFF,16'h0001,1'b0,1'b0);
        drive(16'h0003,16'h0005,1'b1,1'b1);
        drive(16'h0005,16'h0003,1'b1,1'b0);
        drive(16'h0F0F,16'hF0F0,1'b0,1'b0);
        drive(16'h8000,16'h8000,1'b1,1'b1);
        drive(16'h0000,16'h0001,1'b1,1'b1);
        drive(16'h1234,16'h5678,1'b0,1'b0);
        drive(16'h1234,16'h5678,1'b1,1'b1);
        for (t=0;t<16;t=t+1) drive(16'h0100*t+16'h0007, 16'h00F0+t, t[0], ~t[0]);
        @(negedge clk); A=16'hAAAA; B=16'h5555; Sub=1'b0; Cin=1'b1;
        @(posedge clk); #1; chk(Y===16'h0000 && Cout===1'b1, "AAAA+5555+1");
        @(posedge clk); #1; chk(Y===16'h0000 && Cout===1'b1, "giu nguyen");
        @(negedge clk); A=16'h0007; B=16'h0009; Sub=1'b0; Cin=1'b0;
        @(posedge clk); #1; chk(Y===16'h0010, "do tre 1 chu ky");
        @(posedge clk); #1; chk(Y===16'h0010, "giu o chu ky thu 2");
        if (errors==0) $display("[FINISH] PASS (%0d checks)", checks);
        else $display("[FINISH] FAIL (%0d/%0d)", errors, checks);
        $finish;
    end
endmodule
