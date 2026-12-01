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
// CREATED		"Mon Nov 30 22:21:52 2026"

module shifter16(
	D,
	SH,
	Q
);


input wire	[15:0] D;
input wire	[3:0] SH;
output wire	[15:0] Q;

wire	[15:0] T0;
wire	[15:0] T1;
wire	[15:0] T2;





shift16_8	b2v_u_s0(
	.EN(SH[3]),
	.D(D),
	.Q(T0));


shift16_4	b2v_u_s1(
	.EN(SH[2]),
	.D(T0),
	.Q(T1));


shift16_2	b2v_u_s2(
	.EN(SH[1]),
	.D(T1),
	.Q(T2));


shift16_1	b2v_u_s3(
	.EN(SH[0]),
	.D(T2),
	.Q(Q));


endmodule
