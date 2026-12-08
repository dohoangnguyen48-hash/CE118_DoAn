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
// CREATED		"Tue Dec 08 09:29:58 2026"

module addsub16(
	Sub,
	A,
	B,
	Cout,
	Y
);


input wire	Sub;
input wire	[15:0] A;
input wire	[15:0] B;
output wire	Cout;
output wire	[15:0] Y;

wire	BX0;
wire	BX1;
wire	BX10;
wire	BX11;
wire	BX12;
wire	BX13;
wire	BX14;
wire	BX15;
wire	BX2;
wire	BX3;
wire	BX4;
wire	BX5;
wire	BX6;
wire	BX7;
wire	BX8;
wire	BX9;
wire	C1;
wire	C10;
wire	C11;
wire	C12;
wire	C13;
wire	C14;
wire	C15;
wire	C2;
wire	C3;
wire	C4;
wire	C5;
wire	C6;
wire	C7;
wire	C8;
wire	C9;
wire	[15:0] Y_ALTERA_SYNTHESIZED;





fa1	b2v_u_fa0(
	.A(A[0]),
	.B(BX0),
	.Cin(Sub),
	.S(Y_ALTERA_SYNTHESIZED[0]),
	.Cout(C1));


fa1	b2v_u_fa1(
	.A(A[1]),
	.B(BX1),
	.Cin(C1),
	.S(Y_ALTERA_SYNTHESIZED[1]),
	.Cout(C2));


fa1	b2v_u_fa10(
	.A(A[10]),
	.B(BX10),
	.Cin(C10),
	.S(Y_ALTERA_SYNTHESIZED[10]),
	.Cout(C11));


fa1	b2v_u_fa11(
	.A(A[11]),
	.B(BX11),
	.Cin(C11),
	.S(Y_ALTERA_SYNTHESIZED[11]),
	.Cout(C12));


fa1	b2v_u_fa12(
	.A(A[12]),
	.B(BX12),
	.Cin(C12),
	.S(Y_ALTERA_SYNTHESIZED[12]),
	.Cout(C13));


fa1	b2v_u_fa13(
	.A(A[13]),
	.B(BX13),
	.Cin(C13),
	.S(Y_ALTERA_SYNTHESIZED[13]),
	.Cout(C14));


fa1	b2v_u_fa14(
	.A(A[14]),
	.B(BX14),
	.Cin(C14),
	.S(Y_ALTERA_SYNTHESIZED[14]),
	.Cout(C15));


fa1	b2v_u_fa15(
	.A(A[15]),
	.B(BX15),
	.Cin(C15),
	.S(Y_ALTERA_SYNTHESIZED[15]),
	.Cout(Cout));


fa1	b2v_u_fa2(
	.A(A[2]),
	.B(BX2),
	.Cin(C2),
	.S(Y_ALTERA_SYNTHESIZED[2]),
	.Cout(C3));


fa1	b2v_u_fa3(
	.A(A[3]),
	.B(BX3),
	.Cin(C3),
	.S(Y_ALTERA_SYNTHESIZED[3]),
	.Cout(C4));


fa1	b2v_u_fa4(
	.A(A[4]),
	.B(BX4),
	.Cin(C4),
	.S(Y_ALTERA_SYNTHESIZED[4]),
	.Cout(C5));


fa1	b2v_u_fa5(
	.A(A[5]),
	.B(BX5),
	.Cin(C5),
	.S(Y_ALTERA_SYNTHESIZED[5]),
	.Cout(C6));


fa1	b2v_u_fa6(
	.A(A[6]),
	.B(BX6),
	.Cin(C6),
	.S(Y_ALTERA_SYNTHESIZED[6]),
	.Cout(C7));


fa1	b2v_u_fa7(
	.A(A[7]),
	.B(BX7),
	.Cin(C7),
	.S(Y_ALTERA_SYNTHESIZED[7]),
	.Cout(C8));


fa1	b2v_u_fa8(
	.A(A[8]),
	.B(BX8),
	.Cin(C8),
	.S(Y_ALTERA_SYNTHESIZED[8]),
	.Cout(C9));


fa1	b2v_u_fa9(
	.A(A[9]),
	.B(BX9),
	.Cin(C9),
	.S(Y_ALTERA_SYNTHESIZED[9]),
	.Cout(C10));

assign	BX0 = B[0] ^ Sub;

assign	BX1 = B[1] ^ Sub;

assign	BX10 = B[10] ^ Sub;

assign	BX11 = B[11] ^ Sub;

assign	BX12 = B[12] ^ Sub;

assign	BX13 = B[13] ^ Sub;

assign	BX14 = B[14] ^ Sub;

assign	BX15 = B[15] ^ Sub;

assign	BX2 = B[2] ^ Sub;

assign	BX3 = B[3] ^ Sub;

assign	BX4 = B[4] ^ Sub;

assign	BX5 = B[5] ^ Sub;

assign	BX6 = B[6] ^ Sub;

assign	BX7 = B[7] ^ Sub;

assign	BX8 = B[8] ^ Sub;

assign	BX9 = B[9] ^ Sub;

assign	Y = Y_ALTERA_SYNTHESIZED;

endmodule
