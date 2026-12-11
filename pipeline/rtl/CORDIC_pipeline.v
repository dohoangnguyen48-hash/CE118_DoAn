`timescale 1ns / 1ps

// Top mach pipeline: datapath dung AU 2 tang + controller 101 chu ky.

module CORDIC_pipeline (
    input  wire        CLK,
    input  wire        Start,
    input  wire [15:0] Z,
    output wire [15:0] Sin,
    output wire [15:0] Cos,
    output wire        Done,
    output wire [3:0]  Q,
    output wire [3:0]  i
);

    wire LoadR1, LoadR2, LoadR3, LoadR4, LoadR5;
    wire TriR1, TriR2, TriR3, TriR4, TriR5;
    wire Sel_AU, TriAU, TriROM, TriShift;
    wire En_Cnt, Set_Cnt, RST_Cnt;
    wire TriR2_Out, TriInZ, TriZero, TriKconst, TriX, TriY;
    wire [15:0] Z_Val;
    wire [3:0]  cnt;

    assign i = cnt;
    assign Done = (Q == 4'd11);

    control_pipeline_AU u_ctrl (
        .CLK(CLK), .Start(Start), .z_MSB(Z_Val[15]), .Eq13(cnt == 4'd13),
        .LoadR1(LoadR1), .LoadR2(LoadR2), .LoadR3(LoadR3),
        .LoadR4(LoadR4), .LoadR5(LoadR5),
        .TriR1(TriR1), .TriR2(TriR2), .TriR3(TriR3),
        .TriR4(TriR4), .TriR5(TriR5),
        .Sel_AU(Sel_AU), .TriAU(TriAU), .TriROM(TriROM), .TriShift(TriShift),
        .En_Cnt(En_Cnt), .Set_Cnt(Set_Cnt), .RST_Cnt(RST_Cnt),
        .TriR2_Out(TriR2_Out), .TriInZ(TriInZ), .TriZero(TriZero),
        .TriKconst(TriKconst), .TriX(TriX), .TriY(TriY),
        .Q(Q)
    );

    datapath_pipe u_dp (
        .Z(Z), .CLK(CLK), .TriInZ(TriInZ),
        .LoadR1(LoadR1), .LoadR2(LoadR2), .LoadR3(LoadR3),
        .LoadR4(LoadR4), .LoadR5(LoadR5),
        .EnCount(En_Cnt), .SetCount(Set_Cnt), .ResetCount(RST_Cnt),
        .TriR1(TriR1), .TriR2(TriR2), .TriR3(TriR3),
        .TriR4(TriR4), .TriR5(TriR5),
        .TriROM(TriROM), .TriZero(TriZero), .TriKconst(TriKconst),
        .TriShif(TriShift), .TriAU(TriAU), .TriX(TriX), .TriY(TriY),
        .TriR2_Out(TriR2_Out), .Sel_AU(Sel_AU),
        .Cos(Cos), .Sin(Sin), .Z_Val(Z_Val), .i(cnt)
    );

endmodule
