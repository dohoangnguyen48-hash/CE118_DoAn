// Shared combinational display helpers for Altera DE2 (EP2C35F672C6)
// Fixed-point 16-bit signed (13 fractional bits) -> Sign + 5-digit BCD (Double Dabble) -> 7-seg (active-low)

module FixedQ213_to_BCD20 (
    input  logic [15:0] val_in,
    output logic        sign_out,
    output logic [3:0]  d4,
    output logic [3:0]  d3,
    output logic [3:0]  d2,
    output logic [3:0]  d1,
    output logic [3:0]  d0
);
    logic [15:0] abs_val;
    logic [31:0] scaled_full;
    logic [15:0] bin_val;
    logic [19:0] bcd;
    integer k;

    always_comb begin
        sign_out    = val_in[15];
        abs_val     = sign_out ? (~val_in + 16'd1) : val_in;
        scaled_full = ({16'd0, abs_val} * 32'd10000) >> 13;
        bin_val     = scaled_full[15:0];

        // Combinational Double Dabble: 16-bit binary -> 20-bit BCD (5 digits)
        bcd = 20'd0;
        for (k = 15; k >= 0; k = k - 1) begin
            if (bcd[3:0]   >= 4'd5) bcd[3:0]   = bcd[3:0]   + 4'd3;
            if (bcd[7:4]   >= 4'd5) bcd[7:4]   = bcd[7:4]   + 4'd3;
            if (bcd[11:8]  >= 4'd5) bcd[11:8]  = bcd[11:8]  + 4'd3;
            if (bcd[15:12] >= 4'd5) bcd[15:12] = bcd[15:12] + 4'd3;
            if (bcd[19:16] >= 4'd5) bcd[19:16] = bcd[19:16] + 4'd3;
            bcd = {bcd[18:0], bin_val[k]};
        end

        d4 = bcd[19:16];
        d3 = bcd[15:12];
        d2 = bcd[11:8];
        d1 = bcd[7:4];
        d0 = bcd[3:0];
    end
endmodule

module Iter4_to_2Digits (
    input  logic [3:0] iter,
    output logic [3:0] tens,
    output logic [3:0] ones
);
    always_comb begin
        if (iter >= 4'd10) begin
            tens = 4'd1;
            ones = iter - 4'd10;
        end else begin
            tens = 4'd0;
            ones = iter;
        end
    end
endmodule

module Bin4_to_7Seg (
    input  logic [3:0] bcd,
    output logic [6:0] seg
);
    // Active-low 7-segment encoding for DE2: seg[6:0] = {g, f, e, d, c, b, a}
    always_comb begin
        case (bcd)
            4'd0: seg = 7'b1000000;
            4'd1: seg = 7'b1111001;
            4'd2: seg = 7'b0100100;
            4'd3: seg = 7'b0110000;
            4'd4: seg = 7'b0011001;
            4'd5: seg = 7'b0010010;
            4'd6: seg = 7'b0000010;
            4'd7: seg = 7'b1111000;
            4'd8: seg = 7'b0000000;
            4'd9: seg = 7'b0010000;
            default: seg = 7'b1111111;
        endcase
    end
endmodule
