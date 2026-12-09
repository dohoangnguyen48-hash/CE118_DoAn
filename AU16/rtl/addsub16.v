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
// CREATED		"Wed Dec 09 18:21:00 2026"

module addsub16(
	Sub,
	Cin,
	A,
	B,
	Cout,
	Y
);


input wire	Sub;
input wire	Cin;
input wire	[15:0] A;
input wire	[15:0] B;
output wire	Cout;
output wire	[15:0] Y;

wire	[15:0] BX;
wire	[15:1] C;
wire	[15:0] Y_ALTERA_SYNTHESIZED;





fa1	b2v_u_fa0(
	.A(A[0]),
	.B(BX[0]),
	.Cin(Cin),
	.S(Y_ALTERA_SYNTHESIZED[0]),
	.Cout(C[1]));


fa1	b2v_u_fa1(
	.A(A[1]),
	.B(BX[1]),
	.Cin(C[1]),
	.S(Y_ALTERA_SYNTHESIZED[1]),
	.Cout(C[2]));


fa1	b2v_u_fa10(
	.A(A[10]),
	.B(BX[10]),
	.Cin(C[10]),
	.S(Y_ALTERA_SYNTHESIZED[10]),
	.Cout(C[11]));


fa1	b2v_u_fa11(
	.A(A[11]),
	.B(BX[11]),
	.Cin(C[11]),
	.S(Y_ALTERA_SYNTHESIZED[11]),
	.Cout(C[12]));


fa1	b2v_u_fa12(
	.A(A[12]),
	.B(BX[12]),
	.Cin(C[12]),
	.S(Y_ALTERA_SYNTHESIZED[12]),
	.Cout(C[13]));


fa1	b2v_u_fa13(
	.A(A[13]),
	.B(BX[13]),
	.Cin(C[13]),
	.S(Y_ALTERA_SYNTHESIZED[13]),
	.Cout(C[14]));


fa1	b2v_u_fa14(
	.A(A[14]),
	.B(BX[14]),
	.Cin(C[14]),
	.S(Y_ALTERA_SYNTHESIZED[14]),
	.Cout(C[15]));


fa1	b2v_u_fa15(
	.A(A[15]),
	.B(BX[15]),
	.Cin(C[15]),
	.S(Y_ALTERA_SYNTHESIZED[15]),
	.Cout(Cout));


fa1	b2v_u_fa2(
	.A(A[2]),
	.B(BX[2]),
	.Cin(C[2]),
	.S(Y_ALTERA_SYNTHESIZED[2]),
	.Cout(C[3]));


fa1	b2v_u_fa3(
	.A(A[3]),
	.B(BX[3]),
	.Cin(C[3]),
	.S(Y_ALTERA_SYNTHESIZED[3]),
	.Cout(C[4]));


fa1	b2v_u_fa4(
	.A(A[4]),
	.B(BX[4]),
	.Cin(C[4]),
	.S(Y_ALTERA_SYNTHESIZED[4]),
	.Cout(C[5]));


fa1	b2v_u_fa5(
	.A(A[5]),
	.B(BX[5]),
	.Cin(C[5]),
	.S(Y_ALTERA_SYNTHESIZED[5]),
	.Cout(C[6]));


fa1	b2v_u_fa6(
	.A(A[6]),
	.B(BX[6]),
	.Cin(C[6]),
	.S(Y_ALTERA_SYNTHESIZED[6]),
	.Cout(C[7]));


fa1	b2v_u_fa7(
	.A(A[7]),
	.B(BX[7]),
	.Cin(C[7]),
	.S(Y_ALTERA_SYNTHESIZED[7]),
	.Cout(C[8]));


fa1	b2v_u_fa8(
	.A(A[8]),
	.B(BX[8]),
	.Cin(C[8]),
	.S(Y_ALTERA_SYNTHESIZED[8]),
	.Cout(C[9]));


fa1	b2v_u_fa9(
	.A(A[9]),
	.B(BX[9]),
	.Cin(C[9]),
	.S(Y_ALTERA_SYNTHESIZED[9]),
	.Cout(C[10]));

assign	BX[0] = B[0] ^ Sub;

assign	BX[1] = B[1] ^ Sub;

assign	BX[10] = B[10] ^ Sub;

assign	BX[11] = B[11] ^ Sub;

assign	BX[12] = B[12] ^ Sub;

assign	BX[13] = B[13] ^ Sub;

assign	BX[14] = B[14] ^ Sub;

assign	BX[15] = B[15] ^ Sub;

assign	BX[2] = B[2] ^ Sub;

assign	BX[3] = B[3] ^ Sub;

assign	BX[4] = B[4] ^ Sub;

assign	BX[5] = B[5] ^ Sub;

assign	BX[6] = B[6] ^ Sub;

assign	BX[7] = B[7] ^ Sub;

assign	BX[8] = B[8] ^ Sub;

assign	BX[9] = B[9] ^ Sub;

assign	Y = Y_ALTERA_SYNTHESIZED;

endmodule
