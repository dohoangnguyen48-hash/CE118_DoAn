// Copyright (C) 1991-2013 Altera Corporation
// Your use of Altera Corporation's design tools, logic functions 
// and other software and tools, and its AMPP partner logic 
// functions, and any output files from any of the foregoing 
// (including device programming or simulation files), and any 
// associated documentation or information are expressly subject 
// to the terms and conditions of the Altera Program License 
// Subscription Agreement, Altera MegaCore Function License 
// Agreement, or other applicable license agreement, including, 
// without limitation, that your use is for the sole purpose of 
// programming logic devices manufactured by Altera and sold by 
// Altera or its authorized distributors.  Please refer to the 
// applicable agreement for further details.

// PROGRAM		"Quartus II 64-Bit"
// VERSION		"Version 13.0.1 Build 232 06/12/2013 Service Pack 1 SJ Web Edition"
// CREATED		"Wed Dec 09 18:21:06 2026"

module shift16_8(
	EN,
	D,
	Q
);


input wire	EN;
input wire	[15:0] D;
output wire	[15:0] Q;

wire	[15:0] Q_ALTERA_SYNTHESIZED;





mux2_1	b2v_u_m0(
	.D0(D[0]),
	.D1(D[8]),
	.Sel(EN),
	.Y(Q_ALTERA_SYNTHESIZED[0]));


mux2_1	b2v_u_m1(
	.D0(D[1]),
	.D1(D[9]),
	.Sel(EN),
	.Y(Q_ALTERA_SYNTHESIZED[1]));


mux2_1	b2v_u_m10(
	.D0(D[10]),
	.D1(D[15]),
	.Sel(EN),
	.Y(Q_ALTERA_SYNTHESIZED[10]));


mux2_1	b2v_u_m11(
	.D0(D[11]),
	.D1(D[15]),
	.Sel(EN),
	.Y(Q_ALTERA_SYNTHESIZED[11]));


mux2_1	b2v_u_m12(
	.D0(D[12]),
	.D1(D[15]),
	.Sel(EN),
	.Y(Q_ALTERA_SYNTHESIZED[12]));


mux2_1	b2v_u_m13(
	.D0(D[13]),
	.D1(D[15]),
	.Sel(EN),
	.Y(Q_ALTERA_SYNTHESIZED[13]));


mux2_1	b2v_u_m14(
	.D0(D[14]),
	.D1(D[15]),
	.Sel(EN),
	.Y(Q_ALTERA_SYNTHESIZED[14]));


mux2_1	b2v_u_m15(
	.D0(D[15]),
	.D1(D[15]),
	.Sel(EN),
	.Y(Q_ALTERA_SYNTHESIZED[15]));


mux2_1	b2v_u_m2(
	.D0(D[2]),
	.D1(D[10]),
	.Sel(EN),
	.Y(Q_ALTERA_SYNTHESIZED[2]));


mux2_1	b2v_u_m3(
	.D0(D[3]),
	.D1(D[11]),
	.Sel(EN),
	.Y(Q_ALTERA_SYNTHESIZED[3]));


mux2_1	b2v_u_m4(
	.D0(D[4]),
	.D1(D[12]),
	.Sel(EN),
	.Y(Q_ALTERA_SYNTHESIZED[4]));


mux2_1	b2v_u_m5(
	.D0(D[5]),
	.D1(D[13]),
	.Sel(EN),
	.Y(Q_ALTERA_SYNTHESIZED[5]));


mux2_1	b2v_u_m6(
	.D0(D[6]),
	.D1(D[14]),
	.Sel(EN),
	.Y(Q_ALTERA_SYNTHESIZED[6]));


mux2_1	b2v_u_m7(
	.D0(D[7]),
	.D1(D[15]),
	.Sel(EN),
	.Y(Q_ALTERA_SYNTHESIZED[7]));


mux2_1	b2v_u_m8(
	.D0(D[8]),
	.D1(D[15]),
	.Sel(EN),
	.Y(Q_ALTERA_SYNTHESIZED[8]));


mux2_1	b2v_u_m9(
	.D0(D[9]),
	.D1(D[15]),
	.Sel(EN),
	.Y(Q_ALTERA_SYNTHESIZED[9]));

assign	Q = Q_ALTERA_SYNTHESIZED;

endmodule
