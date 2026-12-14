// DE2 7-segment, LEDG8 & LEDR17 display wrapper for 2-stage Datapath CORDIC
module DE2_HexDisplay_2Stage (
    input  logic [15:0] Cos,
    input  logic [15:0] Sin,
    input  logic [3:0]  i1,
    input  logic [3:0]  i2,
    input  logic        Done,
    input  logic        Sel_SinCos,
    output logic [6:0]  HEX0,
    output logic [6:0]  HEX1,
    output logic [6:0]  HEX2,
    output logic [6:0]  HEX3,
    output logic [6:0]  HEX4,
    output logic [6:0]  HEX5,
    output logic [6:0]  HEX6,
    output logic [6:0]  HEX7,
    output logic        LEDG8,
    output logic        LEDR17
);
    localparam logic [6:0] SEG_BLANK = 7'b1111111;
    localparam logic [6:0] SEG_MINUS = 7'b0111111;

    logic [15:0] selected_val;
    logic        sign_bit;
    logic [3:0]  d4, d3, d2, d1, d0;
    logic [3:0]  i1_tens, i1_ones, i2_tens, i2_ones;
    logic [6:0]  seg_d4, seg_d3, seg_d2, seg_d1, seg_d0;
    logic [6:0]  seg_i1_tens, seg_i1_ones, seg_i2_tens, seg_i2_ones;

    assign selected_val = Sel_SinCos ? Sin : Cos;
    assign LEDG8        = Done;
    assign LEDR17       = (i1 == 4'd6);

    FixedQ213_to_BCD20 u_bcd (
        .val_in   (selected_val),
        .sign_out (sign_bit),
        .d4       (d4),
        .d3       (d3),
        .d2       (d2),
        .d1       (d1),
        .d0       (d0)
    );

    Iter4_to_2Digits u_i1 (.iter(i1), .tens(i1_tens), .ones(i1_ones));
    Iter4_to_2Digits u_i2 (.iter(i2), .tens(i2_tens), .ones(i2_ones));

    Bin4_to_7Seg u_s4  (.bcd(d4),      .seg(seg_d4));
    Bin4_to_7Seg u_s3  (.bcd(d3),      .seg(seg_d3));
    Bin4_to_7Seg u_s2  (.bcd(d2),      .seg(seg_d2));
    Bin4_to_7Seg u_s1  (.bcd(d1),      .seg(seg_d1));
    Bin4_to_7Seg u_s0  (.bcd(d0),      .seg(seg_d0));
    Bin4_to_7Seg u_1t  (.bcd(i1_tens), .seg(seg_i1_tens));
    Bin4_to_7Seg u_1o  (.bcd(i1_ones), .seg(seg_i1_ones));
    Bin4_to_7Seg u_2t  (.bcd(i2_tens), .seg(seg_i2_tens));
    Bin4_to_7Seg u_2o  (.bcd(i2_ones), .seg(seg_i2_ones));

    always_comb begin
        if (Done) begin
            HEX7 = SEG_BLANK;
            HEX6 = SEG_BLANK;
            HEX5 = sign_bit ? SEG_MINUS : SEG_BLANK;
            HEX4 = seg_d4;
            HEX3 = seg_d3;
            HEX2 = seg_d2;
            HEX1 = seg_d1;
            HEX0 = seg_d0;
        end else begin
            HEX7 = seg_i1_tens;
            HEX6 = seg_i1_ones;
            HEX5 = SEG_BLANK;
            HEX4 = SEG_BLANK;
            HEX3 = seg_i2_tens;
            HEX2 = seg_i2_ones;
            HEX1 = SEG_BLANK;
            HEX0 = SEG_BLANK;
        end
    end
endmodule
