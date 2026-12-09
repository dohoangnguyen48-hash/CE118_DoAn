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
// CREATED		"Wed Dec 09 18:21:01 2026"

module au16(
	Sub,
	Cin,
	A,
	B,
	SH,
	Cout,
	Q,
	Y
);


input wire	Sub;
input wire	Cin;
input wire	[15:0] A;
input wire	[15:0] B;
input wire	[3:0] SH;
output wire	Cout;
output wire	[15:0] Q;
output wire	[15:0] Y;






addsub16	b2v_u_au(
	.Sub(Sub),
	.Cin(Cin),
	.A(A),
	.B(B),
	.Cout(Cout),
	.Y(Y));


shifter16	b2v_u_shf(
	.D(A),
	.SH(SH),
	.Q(Q));


endmodule
