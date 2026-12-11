`timescale 1ns / 1ps

// ============================================================================
//  control_pipeline_AU — FSM cho datapath dung AU 2 tang.
//
//  Khac ban co ban o cho: ket qua AU co sau 1 chu ky, nen moi phep toan
//  phai "phat" o trang thai truoc va "nap" o trang thai sau.
//
//  Chuoi 7 chu ky moi vong lap:
//    S2 : TriShift, TriR1, LoadR4          (dich y)
//    S3 : TriShift, TriR2, LoadR5          (dich x)
//    S4 : TriR1, TriR5, Sel_AU             (phat phep 1: x - y>>i)
//    S5 : TriAU, LoadR1, TriR2, TriR4      (nap kq 1, phat phep 2: y + x>>i)
//    S6 : TriAU, LoadR2, TriROM, TriR3, Sel_AU (nap kq 2, phat phep 3: z - A[i])
//    S12: TriAU, LoadR3                    (nap kq 3)
//    S10: En_Cnt                           (tang i)
//
//  Nhanh z < 0 dung S7, S8, S9 thay S4, S5, S6 (dao Sel_AU).
//  Tong: 1 + 1 + 14*7 + 1 = 101 chu ky.
// ============================================================================

module control_pipeline_AU (
    input  wire CLK,
    input  wire Start,
    input  wire z_MSB,
    input  wire Eq13,
    output reg  LoadR1, LoadR2, LoadR3, LoadR4, LoadR5,
    output reg  TriR1, TriR2, TriR3, TriR4, TriR5,
    output reg  Sel_AU, TriAU, TriROM, TriShift,
    output reg  En_Cnt, Set_Cnt, RST_Cnt,
    output reg  TriR2_Out, TriInZ, TriZero, TriKconst, TriX, TriY,
    output wire [3:0] Q
);

    localparam S0  = 4'd0,  S1  = 4'd1,  S2  = 4'd2,  S3  = 4'd3,
               S4  = 4'd4,  S5  = 4'd5,  S6  = 4'd6,  S7  = 4'd7,
               S8  = 4'd8,  S9  = 4'd9,  S10 = 4'd10, S11 = 4'd11,
               S12 = 4'd12;

    reg [3:0] state, next;

    assign Q = state;

    // ---- chuyen trang thai ----
    always @(*) begin
        case (state)
            S0 : next = Start ? S1 : S0;
            S1 : next = S2;
            S2 : next = S3;
            S3 : next = z_MSB ? S7 : S4;
            S4 : next = S5;
            S5 : next = S6;
            S6 : next = S12;
            S7 : next = S8;
            S8 : next = S9;
            S9 : next = S12;
            S12: next = S10;
            S10: next = Eq13 ? S11 : S2;
            S11: next = S0;
            default: next = S0;
        endcase
    end

    always @(posedge CLK) state <= next;

    // ---- ngõ ra theo trang thai ----
    always @(*) begin
        {LoadR1, LoadR2, LoadR3, LoadR4, LoadR5} = 5'b0;
        {TriR1, TriR2, TriR3, TriR4, TriR5}     = 5'b0;
        {Sel_AU, TriAU, TriROM, TriShift}       = 4'b0;
        {En_Cnt, Set_Cnt, RST_Cnt}              = 3'b0;
        {TriR2_Out, TriInZ, TriZero, TriKconst, TriX, TriY} = 6'b0;

        case (state)
            S1 : begin
                TriInZ = 1; TriZero = 1; TriKconst = 1; RST_Cnt = 1;
                LoadR1 = 1; LoadR2 = 1; LoadR3 = 1;
            end
            S2 : begin TriShift = 1; TriR1 = 1; LoadR4 = 1; end
            S3 : begin TriShift = 1; TriR2 = 1; LoadR5 = 1; end
            // nhanh z >= 0
            S4 : begin TriR1 = 1; TriR5 = 1; Sel_AU = 1; end
            S5 : begin TriAU = 1; LoadR1 = 1; TriR2 = 1; TriR4 = 1; end
            S6 : begin TriAU = 1; LoadR2 = 1; TriROM = 1; TriR3 = 1; Sel_AU = 1; end
            // nhanh z < 0
            S7 : begin TriR1 = 1; TriR5 = 1; end
            S8 : begin TriAU = 1; LoadR1 = 1; TriR2 = 1; TriR4 = 1; Sel_AU = 1; end
            S9 : begin TriAU = 1; LoadR2 = 1; TriROM = 1; TriR3 = 1; end
            // nap ket qua phep thu 3
            S12: begin TriAU = 1; LoadR3 = 1; end
            S10: begin En_Cnt = 1; end
            S11: begin TriR2_Out = 1; TriX = 1; TriY = 1; TriR1 = 1; end
            default: ;
        endcase
    end

endmodule
