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
// CREATED		"Wed Dec 09 17:02:00 2026"

module datapath_pipe(
	CLK,
	TriInZ,
	LoadR1,
	LoadR2,
	LoadR3,
	LoadR4,
	LoadR5,
	EnCount,
	SetCount,
	ResetCount,
	TriR1,
	TriR2,
	TriR3,
	TriR4,
	TriR5,
	TriROM,
	TriZero,
	TriKconst,
	TriShif,
	TriAU,
	TriX,
	TriY,
	TriR2_Out,
	Sel_AU,
	Z,
	Cos,
	i,
	Sin,
	Z_Val
);


input wire	CLK;
input wire	TriInZ;
input wire	LoadR1;
input wire	LoadR2;
input wire	LoadR3;
input wire	LoadR4;
input wire	LoadR5;
input wire	EnCount;
input wire	SetCount;
input wire	ResetCount;
input wire	TriR1;
input wire	TriR2;
input wire	TriR3;
input wire	TriR4;
input wire	TriR5;
input wire	TriROM;
input wire	TriZero;
input wire	TriKconst;
input wire	TriShif;
input wire	TriAU;
input wire	TriX;
input wire	TriY;
input wire	TriR2_Out;
input wire	Sel_AU;
input wire	[15:0] Z;
output wire	[15:0] Cos;
output wire	[3:0] i;
output wire	[15:0] Sin;
output wire	[15:0] Z_Val;

wire	[15:0] Bus1;
wire	[15:0] Bus2;
wire	[3:0] Bus3;
wire	EnC;
wire	[15:0] gdfx_temp0;
wire	LR1;
wire	LR2;
wire	LR3;
wire	LR4;
wire	LR5;
wire	RSetC;
wire	SelAU;
wire	SetC;
wire	TriKcount;
wire	[15:0] ZVal;
wire	[15:0] SYNTHESIZED_WIRE_0;
wire	[15:0] SYNTHESIZED_WIRE_1;
wire	[15:0] SYNTHESIZED_WIRE_16;
wire	[15:0] SYNTHESIZED_WIRE_3;
wire	[15:0] SYNTHESIZED_WIRE_17;
wire	[15:0] SYNTHESIZED_WIRE_7;
wire	[15:0] SYNTHESIZED_WIRE_8;
wire	[15:0] SYNTHESIZED_WIRE_9;
wire	[15:0] SYNTHESIZED_WIRE_18;
wire	[15:0] SYNTHESIZED_WIRE_19;
wire	[15:0] SYNTHESIZED_WIRE_14;





K_const	b2v_inst(
	.Y(SYNTHESIZED_WIRE_3));


Zero_const	b2v_inst1(
	.Y(SYNTHESIZED_WIRE_8));

assign	Bus2[15] = TriR4 ? SYNTHESIZED_WIRE_0[15] : 1'bz;
assign	Bus2[14] = TriR4 ? SYNTHESIZED_WIRE_0[14] : 1'bz;
assign	Bus2[13] = TriR4 ? SYNTHESIZED_WIRE_0[13] : 1'bz;
assign	Bus2[12] = TriR4 ? SYNTHESIZED_WIRE_0[12] : 1'bz;
assign	Bus2[11] = TriR4 ? SYNTHESIZED_WIRE_0[11] : 1'bz;
assign	Bus2[10] = TriR4 ? SYNTHESIZED_WIRE_0[10] : 1'bz;
assign	Bus2[9] = TriR4 ? SYNTHESIZED_WIRE_0[9] : 1'bz;
assign	Bus2[8] = TriR4 ? SYNTHESIZED_WIRE_0[8] : 1'bz;
assign	Bus2[7] = TriR4 ? SYNTHESIZED_WIRE_0[7] : 1'bz;
assign	Bus2[6] = TriR4 ? SYNTHESIZED_WIRE_0[6] : 1'bz;
assign	Bus2[5] = TriR4 ? SYNTHESIZED_WIRE_0[5] : 1'bz;
assign	Bus2[4] = TriR4 ? SYNTHESIZED_WIRE_0[4] : 1'bz;
assign	Bus2[3] = TriR4 ? SYNTHESIZED_WIRE_0[3] : 1'bz;
assign	Bus2[2] = TriR4 ? SYNTHESIZED_WIRE_0[2] : 1'bz;
assign	Bus2[1] = TriR4 ? SYNTHESIZED_WIRE_0[1] : 1'bz;
assign	Bus2[0] = TriR4 ? SYNTHESIZED_WIRE_0[0] : 1'bz;

assign	Bus2[15] = TriR5 ? SYNTHESIZED_WIRE_1[15] : 1'bz;
assign	Bus2[14] = TriR5 ? SYNTHESIZED_WIRE_1[14] : 1'bz;
assign	Bus2[13] = TriR5 ? SYNTHESIZED_WIRE_1[13] : 1'bz;
assign	Bus2[12] = TriR5 ? SYNTHESIZED_WIRE_1[12] : 1'bz;
assign	Bus2[11] = TriR5 ? SYNTHESIZED_WIRE_1[11] : 1'bz;
assign	Bus2[10] = TriR5 ? SYNTHESIZED_WIRE_1[10] : 1'bz;
assign	Bus2[9] = TriR5 ? SYNTHESIZED_WIRE_1[9] : 1'bz;
assign	Bus2[8] = TriR5 ? SYNTHESIZED_WIRE_1[8] : 1'bz;
assign	Bus2[7] = TriR5 ? SYNTHESIZED_WIRE_1[7] : 1'bz;
assign	Bus2[6] = TriR5 ? SYNTHESIZED_WIRE_1[6] : 1'bz;
assign	Bus2[5] = TriR5 ? SYNTHESIZED_WIRE_1[5] : 1'bz;
assign	Bus2[4] = TriR5 ? SYNTHESIZED_WIRE_1[4] : 1'bz;
assign	Bus2[3] = TriR5 ? SYNTHESIZED_WIRE_1[3] : 1'bz;
assign	Bus2[2] = TriR5 ? SYNTHESIZED_WIRE_1[2] : 1'bz;
assign	Bus2[1] = TriR5 ? SYNTHESIZED_WIRE_1[1] : 1'bz;
assign	Bus2[0] = TriR5 ? SYNTHESIZED_WIRE_1[0] : 1'bz;


Up_couter	b2v_inst12(
	.E(EnC),
	.Set(SetC),
	.Reset(RSetC),
	.CLK(CLK),
	
	.Q(Bus3));

assign	Bus2[15] = TriR2_Out ? SYNTHESIZED_WIRE_16[15] : 1'bz;
assign	Bus2[14] = TriR2_Out ? SYNTHESIZED_WIRE_16[14] : 1'bz;
assign	Bus2[13] = TriR2_Out ? SYNTHESIZED_WIRE_16[13] : 1'bz;
assign	Bus2[12] = TriR2_Out ? SYNTHESIZED_WIRE_16[12] : 1'bz;
assign	Bus2[11] = TriR2_Out ? SYNTHESIZED_WIRE_16[11] : 1'bz;
assign	Bus2[10] = TriR2_Out ? SYNTHESIZED_WIRE_16[10] : 1'bz;
assign	Bus2[9] = TriR2_Out ? SYNTHESIZED_WIRE_16[9] : 1'bz;
assign	Bus2[8] = TriR2_Out ? SYNTHESIZED_WIRE_16[8] : 1'bz;
assign	Bus2[7] = TriR2_Out ? SYNTHESIZED_WIRE_16[7] : 1'bz;
assign	Bus2[6] = TriR2_Out ? SYNTHESIZED_WIRE_16[6] : 1'bz;
assign	Bus2[5] = TriR2_Out ? SYNTHESIZED_WIRE_16[5] : 1'bz;
assign	Bus2[4] = TriR2_Out ? SYNTHESIZED_WIRE_16[4] : 1'bz;
assign	Bus2[3] = TriR2_Out ? SYNTHESIZED_WIRE_16[3] : 1'bz;
assign	Bus2[2] = TriR2_Out ? SYNTHESIZED_WIRE_16[2] : 1'bz;
assign	Bus2[1] = TriR2_Out ? SYNTHESIZED_WIRE_16[1] : 1'bz;
assign	Bus2[0] = TriR2_Out ? SYNTHESIZED_WIRE_16[0] : 1'bz;


addsub16_pipe2	b2v_inst14(
	.Sub(SelAU),
	.Cin(SelAU),
	.A(Bus1),
	.B(Bus2),
	
	.CLK(CLK),
	.Y(SYNTHESIZED_WIRE_17));


rom16_16_verilog	b2v_inst155(
	.addr(Bus3),
	.data(SYNTHESIZED_WIRE_7));


shifter16	b2v_inst16(
	.D(Bus1),
	.SH(Bus3),
	.Q(SYNTHESIZED_WIRE_9));

assign	Cos[15] = TriX ? Bus1[15] : 1'bz;
assign	Cos[14] = TriX ? Bus1[14] : 1'bz;
assign	Cos[13] = TriX ? Bus1[13] : 1'bz;
assign	Cos[12] = TriX ? Bus1[12] : 1'bz;
assign	Cos[11] = TriX ? Bus1[11] : 1'bz;
assign	Cos[10] = TriX ? Bus1[10] : 1'bz;
assign	Cos[9] = TriX ? Bus1[9] : 1'bz;
assign	Cos[8] = TriX ? Bus1[8] : 1'bz;
assign	Cos[7] = TriX ? Bus1[7] : 1'bz;
assign	Cos[6] = TriX ? Bus1[6] : 1'bz;
assign	Cos[5] = TriX ? Bus1[5] : 1'bz;
assign	Cos[4] = TriX ? Bus1[4] : 1'bz;
assign	Cos[3] = TriX ? Bus1[3] : 1'bz;
assign	Cos[2] = TriX ? Bus1[2] : 1'bz;
assign	Cos[1] = TriX ? Bus1[1] : 1'bz;
assign	Cos[0] = TriX ? Bus1[0] : 1'bz;

assign	Sin[15] = TriY ? Bus2[15] : 1'bz;
assign	Sin[14] = TriY ? Bus2[14] : 1'bz;
assign	Sin[13] = TriY ? Bus2[13] : 1'bz;
assign	Sin[12] = TriY ? Bus2[12] : 1'bz;
assign	Sin[11] = TriY ? Bus2[11] : 1'bz;
assign	Sin[10] = TriY ? Bus2[10] : 1'bz;
assign	Sin[9] = TriY ? Bus2[9] : 1'bz;
assign	Sin[8] = TriY ? Bus2[8] : 1'bz;
assign	Sin[7] = TriY ? Bus2[7] : 1'bz;
assign	Sin[6] = TriY ? Bus2[6] : 1'bz;
assign	Sin[5] = TriY ? Bus2[5] : 1'bz;
assign	Sin[4] = TriY ? Bus2[4] : 1'bz;
assign	Sin[3] = TriY ? Bus2[3] : 1'bz;
assign	Sin[2] = TriY ? Bus2[2] : 1'bz;
assign	Sin[1] = TriY ? Bus2[1] : 1'bz;
assign	Sin[0] = TriY ? Bus2[0] : 1'bz;

assign	gdfx_temp0[15] = TriKconst ? SYNTHESIZED_WIRE_3[15] : 1'bz;
assign	gdfx_temp0[14] = TriKconst ? SYNTHESIZED_WIRE_3[14] : 1'bz;
assign	gdfx_temp0[13] = TriKconst ? SYNTHESIZED_WIRE_3[13] : 1'bz;
assign	gdfx_temp0[12] = TriKconst ? SYNTHESIZED_WIRE_3[12] : 1'bz;
assign	gdfx_temp0[11] = TriKconst ? SYNTHESIZED_WIRE_3[11] : 1'bz;
assign	gdfx_temp0[10] = TriKconst ? SYNTHESIZED_WIRE_3[10] : 1'bz;
assign	gdfx_temp0[9] = TriKconst ? SYNTHESIZED_WIRE_3[9] : 1'bz;
assign	gdfx_temp0[8] = TriKconst ? SYNTHESIZED_WIRE_3[8] : 1'bz;
assign	gdfx_temp0[7] = TriKconst ? SYNTHESIZED_WIRE_3[7] : 1'bz;
assign	gdfx_temp0[6] = TriKconst ? SYNTHESIZED_WIRE_3[6] : 1'bz;
assign	gdfx_temp0[5] = TriKconst ? SYNTHESIZED_WIRE_3[5] : 1'bz;
assign	gdfx_temp0[4] = TriKconst ? SYNTHESIZED_WIRE_3[4] : 1'bz;
assign	gdfx_temp0[3] = TriKconst ? SYNTHESIZED_WIRE_3[3] : 1'bz;
assign	gdfx_temp0[2] = TriKconst ? SYNTHESIZED_WIRE_3[2] : 1'bz;
assign	gdfx_temp0[1] = TriKconst ? SYNTHESIZED_WIRE_3[1] : 1'bz;
assign	gdfx_temp0[0] = TriKconst ? SYNTHESIZED_WIRE_3[0] : 1'bz;


Register_16bit	b2v_inst2(
	.Load_EN(LR1),
	.CLK(CLK),
	.D(gdfx_temp0),
	.Q(SYNTHESIZED_WIRE_14));

assign	gdfx_temp0[15] = TriAU ? SYNTHESIZED_WIRE_17[15] : 1'bz;
assign	gdfx_temp0[14] = TriAU ? SYNTHESIZED_WIRE_17[14] : 1'bz;
assign	gdfx_temp0[13] = TriAU ? SYNTHESIZED_WIRE_17[13] : 1'bz;
assign	gdfx_temp0[12] = TriAU ? SYNTHESIZED_WIRE_17[12] : 1'bz;
assign	gdfx_temp0[11] = TriAU ? SYNTHESIZED_WIRE_17[11] : 1'bz;
assign	gdfx_temp0[10] = TriAU ? SYNTHESIZED_WIRE_17[10] : 1'bz;
assign	gdfx_temp0[9] = TriAU ? SYNTHESIZED_WIRE_17[9] : 1'bz;
assign	gdfx_temp0[8] = TriAU ? SYNTHESIZED_WIRE_17[8] : 1'bz;
assign	gdfx_temp0[7] = TriAU ? SYNTHESIZED_WIRE_17[7] : 1'bz;
assign	gdfx_temp0[6] = TriAU ? SYNTHESIZED_WIRE_17[6] : 1'bz;
assign	gdfx_temp0[5] = TriAU ? SYNTHESIZED_WIRE_17[5] : 1'bz;
assign	gdfx_temp0[4] = TriAU ? SYNTHESIZED_WIRE_17[4] : 1'bz;
assign	gdfx_temp0[3] = TriAU ? SYNTHESIZED_WIRE_17[3] : 1'bz;
assign	gdfx_temp0[2] = TriAU ? SYNTHESIZED_WIRE_17[2] : 1'bz;
assign	gdfx_temp0[1] = TriAU ? SYNTHESIZED_WIRE_17[1] : 1'bz;
assign	gdfx_temp0[0] = TriAU ? SYNTHESIZED_WIRE_17[0] : 1'bz;

assign	SYNTHESIZED_WIRE_18[15] = TriAU ? SYNTHESIZED_WIRE_17[15] : 1'bz;
assign	SYNTHESIZED_WIRE_18[14] = TriAU ? SYNTHESIZED_WIRE_17[14] : 1'bz;
assign	SYNTHESIZED_WIRE_18[13] = TriAU ? SYNTHESIZED_WIRE_17[13] : 1'bz;
assign	SYNTHESIZED_WIRE_18[12] = TriAU ? SYNTHESIZED_WIRE_17[12] : 1'bz;
assign	SYNTHESIZED_WIRE_18[11] = TriAU ? SYNTHESIZED_WIRE_17[11] : 1'bz;
assign	SYNTHESIZED_WIRE_18[10] = TriAU ? SYNTHESIZED_WIRE_17[10] : 1'bz;
assign	SYNTHESIZED_WIRE_18[9] = TriAU ? SYNTHESIZED_WIRE_17[9] : 1'bz;
assign	SYNTHESIZED_WIRE_18[8] = TriAU ? SYNTHESIZED_WIRE_17[8] : 1'bz;
assign	SYNTHESIZED_WIRE_18[7] = TriAU ? SYNTHESIZED_WIRE_17[7] : 1'bz;
assign	SYNTHESIZED_WIRE_18[6] = TriAU ? SYNTHESIZED_WIRE_17[6] : 1'bz;
assign	SYNTHESIZED_WIRE_18[5] = TriAU ? SYNTHESIZED_WIRE_17[5] : 1'bz;
assign	SYNTHESIZED_WIRE_18[4] = TriAU ? SYNTHESIZED_WIRE_17[4] : 1'bz;
assign	SYNTHESIZED_WIRE_18[3] = TriAU ? SYNTHESIZED_WIRE_17[3] : 1'bz;
assign	SYNTHESIZED_WIRE_18[2] = TriAU ? SYNTHESIZED_WIRE_17[2] : 1'bz;
assign	SYNTHESIZED_WIRE_18[1] = TriAU ? SYNTHESIZED_WIRE_17[1] : 1'bz;
assign	SYNTHESIZED_WIRE_18[0] = TriAU ? SYNTHESIZED_WIRE_17[0] : 1'bz;

assign	SYNTHESIZED_WIRE_19[15] = TriAU ? SYNTHESIZED_WIRE_17[15] : 1'bz;
assign	SYNTHESIZED_WIRE_19[14] = TriAU ? SYNTHESIZED_WIRE_17[14] : 1'bz;
assign	SYNTHESIZED_WIRE_19[13] = TriAU ? SYNTHESIZED_WIRE_17[13] : 1'bz;
assign	SYNTHESIZED_WIRE_19[12] = TriAU ? SYNTHESIZED_WIRE_17[12] : 1'bz;
assign	SYNTHESIZED_WIRE_19[11] = TriAU ? SYNTHESIZED_WIRE_17[11] : 1'bz;
assign	SYNTHESIZED_WIRE_19[10] = TriAU ? SYNTHESIZED_WIRE_17[10] : 1'bz;
assign	SYNTHESIZED_WIRE_19[9] = TriAU ? SYNTHESIZED_WIRE_17[9] : 1'bz;
assign	SYNTHESIZED_WIRE_19[8] = TriAU ? SYNTHESIZED_WIRE_17[8] : 1'bz;
assign	SYNTHESIZED_WIRE_19[7] = TriAU ? SYNTHESIZED_WIRE_17[7] : 1'bz;
assign	SYNTHESIZED_WIRE_19[6] = TriAU ? SYNTHESIZED_WIRE_17[6] : 1'bz;
assign	SYNTHESIZED_WIRE_19[5] = TriAU ? SYNTHESIZED_WIRE_17[5] : 1'bz;
assign	SYNTHESIZED_WIRE_19[4] = TriAU ? SYNTHESIZED_WIRE_17[4] : 1'bz;
assign	SYNTHESIZED_WIRE_19[3] = TriAU ? SYNTHESIZED_WIRE_17[3] : 1'bz;
assign	SYNTHESIZED_WIRE_19[2] = TriAU ? SYNTHESIZED_WIRE_17[2] : 1'bz;
assign	SYNTHESIZED_WIRE_19[1] = TriAU ? SYNTHESIZED_WIRE_17[1] : 1'bz;
assign	SYNTHESIZED_WIRE_19[0] = TriAU ? SYNTHESIZED_WIRE_17[0] : 1'bz;

assign	Bus2[15] = TriROM ? SYNTHESIZED_WIRE_7[15] : 1'bz;
assign	Bus2[14] = TriROM ? SYNTHESIZED_WIRE_7[14] : 1'bz;
assign	Bus2[13] = TriROM ? SYNTHESIZED_WIRE_7[13] : 1'bz;
assign	Bus2[12] = TriROM ? SYNTHESIZED_WIRE_7[12] : 1'bz;
assign	Bus2[11] = TriROM ? SYNTHESIZED_WIRE_7[11] : 1'bz;
assign	Bus2[10] = TriROM ? SYNTHESIZED_WIRE_7[10] : 1'bz;
assign	Bus2[9] = TriROM ? SYNTHESIZED_WIRE_7[9] : 1'bz;
assign	Bus2[8] = TriROM ? SYNTHESIZED_WIRE_7[8] : 1'bz;
assign	Bus2[7] = TriROM ? SYNTHESIZED_WIRE_7[7] : 1'bz;
assign	Bus2[6] = TriROM ? SYNTHESIZED_WIRE_7[6] : 1'bz;
assign	Bus2[5] = TriROM ? SYNTHESIZED_WIRE_7[5] : 1'bz;
assign	Bus2[4] = TriROM ? SYNTHESIZED_WIRE_7[4] : 1'bz;
assign	Bus2[3] = TriROM ? SYNTHESIZED_WIRE_7[3] : 1'bz;
assign	Bus2[2] = TriROM ? SYNTHESIZED_WIRE_7[2] : 1'bz;
assign	Bus2[1] = TriROM ? SYNTHESIZED_WIRE_7[1] : 1'bz;
assign	Bus2[0] = TriROM ? SYNTHESIZED_WIRE_7[0] : 1'bz;

assign	SYNTHESIZED_WIRE_18[15] = TriZero ? SYNTHESIZED_WIRE_8[15] : 1'bz;
assign	SYNTHESIZED_WIRE_18[14] = TriZero ? SYNTHESIZED_WIRE_8[14] : 1'bz;
assign	SYNTHESIZED_WIRE_18[13] = TriZero ? SYNTHESIZED_WIRE_8[13] : 1'bz;
assign	SYNTHESIZED_WIRE_18[12] = TriZero ? SYNTHESIZED_WIRE_8[12] : 1'bz;
assign	SYNTHESIZED_WIRE_18[11] = TriZero ? SYNTHESIZED_WIRE_8[11] : 1'bz;
assign	SYNTHESIZED_WIRE_18[10] = TriZero ? SYNTHESIZED_WIRE_8[10] : 1'bz;
assign	SYNTHESIZED_WIRE_18[9] = TriZero ? SYNTHESIZED_WIRE_8[9] : 1'bz;
assign	SYNTHESIZED_WIRE_18[8] = TriZero ? SYNTHESIZED_WIRE_8[8] : 1'bz;
assign	SYNTHESIZED_WIRE_18[7] = TriZero ? SYNTHESIZED_WIRE_8[7] : 1'bz;
assign	SYNTHESIZED_WIRE_18[6] = TriZero ? SYNTHESIZED_WIRE_8[6] : 1'bz;
assign	SYNTHESIZED_WIRE_18[5] = TriZero ? SYNTHESIZED_WIRE_8[5] : 1'bz;
assign	SYNTHESIZED_WIRE_18[4] = TriZero ? SYNTHESIZED_WIRE_8[4] : 1'bz;
assign	SYNTHESIZED_WIRE_18[3] = TriZero ? SYNTHESIZED_WIRE_8[3] : 1'bz;
assign	SYNTHESIZED_WIRE_18[2] = TriZero ? SYNTHESIZED_WIRE_8[2] : 1'bz;
assign	SYNTHESIZED_WIRE_18[1] = TriZero ? SYNTHESIZED_WIRE_8[1] : 1'bz;
assign	SYNTHESIZED_WIRE_18[0] = TriZero ? SYNTHESIZED_WIRE_8[0] : 1'bz;

assign	gdfx_temp0[15] = TriShif ? SYNTHESIZED_WIRE_9[15] : 1'bz;
assign	gdfx_temp0[14] = TriShif ? SYNTHESIZED_WIRE_9[14] : 1'bz;
assign	gdfx_temp0[13] = TriShif ? SYNTHESIZED_WIRE_9[13] : 1'bz;
assign	gdfx_temp0[12] = TriShif ? SYNTHESIZED_WIRE_9[12] : 1'bz;
assign	gdfx_temp0[11] = TriShif ? SYNTHESIZED_WIRE_9[11] : 1'bz;
assign	gdfx_temp0[10] = TriShif ? SYNTHESIZED_WIRE_9[10] : 1'bz;
assign	gdfx_temp0[9] = TriShif ? SYNTHESIZED_WIRE_9[9] : 1'bz;
assign	gdfx_temp0[8] = TriShif ? SYNTHESIZED_WIRE_9[8] : 1'bz;
assign	gdfx_temp0[7] = TriShif ? SYNTHESIZED_WIRE_9[7] : 1'bz;
assign	gdfx_temp0[6] = TriShif ? SYNTHESIZED_WIRE_9[6] : 1'bz;
assign	gdfx_temp0[5] = TriShif ? SYNTHESIZED_WIRE_9[5] : 1'bz;
assign	gdfx_temp0[4] = TriShif ? SYNTHESIZED_WIRE_9[4] : 1'bz;
assign	gdfx_temp0[3] = TriShif ? SYNTHESIZED_WIRE_9[3] : 1'bz;
assign	gdfx_temp0[2] = TriShif ? SYNTHESIZED_WIRE_9[2] : 1'bz;
assign	gdfx_temp0[1] = TriShif ? SYNTHESIZED_WIRE_9[1] : 1'bz;
assign	gdfx_temp0[0] = TriShif ? SYNTHESIZED_WIRE_9[0] : 1'bz;

assign	SYNTHESIZED_WIRE_19[15] = TriInZ ? Z[15] : 1'bz;
assign	SYNTHESIZED_WIRE_19[14] = TriInZ ? Z[14] : 1'bz;
assign	SYNTHESIZED_WIRE_19[13] = TriInZ ? Z[13] : 1'bz;
assign	SYNTHESIZED_WIRE_19[12] = TriInZ ? Z[12] : 1'bz;
assign	SYNTHESIZED_WIRE_19[11] = TriInZ ? Z[11] : 1'bz;
assign	SYNTHESIZED_WIRE_19[10] = TriInZ ? Z[10] : 1'bz;
assign	SYNTHESIZED_WIRE_19[9] = TriInZ ? Z[9] : 1'bz;
assign	SYNTHESIZED_WIRE_19[8] = TriInZ ? Z[8] : 1'bz;
assign	SYNTHESIZED_WIRE_19[7] = TriInZ ? Z[7] : 1'bz;
assign	SYNTHESIZED_WIRE_19[6] = TriInZ ? Z[6] : 1'bz;
assign	SYNTHESIZED_WIRE_19[5] = TriInZ ? Z[5] : 1'bz;
assign	SYNTHESIZED_WIRE_19[4] = TriInZ ? Z[4] : 1'bz;
assign	SYNTHESIZED_WIRE_19[3] = TriInZ ? Z[3] : 1'bz;
assign	SYNTHESIZED_WIRE_19[2] = TriInZ ? Z[2] : 1'bz;
assign	SYNTHESIZED_WIRE_19[1] = TriInZ ? Z[1] : 1'bz;
assign	SYNTHESIZED_WIRE_19[0] = TriInZ ? Z[0] : 1'bz;


Register_16bit	b2v_inst3(
	.Load_EN(LR2),
	.CLK(CLK),
	.D(SYNTHESIZED_WIRE_18),
	.Q(SYNTHESIZED_WIRE_16));


Register_16bit	b2v_inst4(
	.Load_EN(LR3),
	.CLK(CLK),
	.D(SYNTHESIZED_WIRE_19),
	.Q(ZVal));


Register_16bit	b2v_inst5(
	.Load_EN(LR4),
	.CLK(CLK),
	.D(gdfx_temp0),
	.Q(SYNTHESIZED_WIRE_0));


Register_16bit	b2v_inst6(
	.Load_EN(LR5),
	.CLK(CLK),
	.D(gdfx_temp0),
	.Q(SYNTHESIZED_WIRE_1));

assign	Bus1[15] = TriR1 ? SYNTHESIZED_WIRE_14[15] : 1'bz;
assign	Bus1[14] = TriR1 ? SYNTHESIZED_WIRE_14[14] : 1'bz;
assign	Bus1[13] = TriR1 ? SYNTHESIZED_WIRE_14[13] : 1'bz;
assign	Bus1[12] = TriR1 ? SYNTHESIZED_WIRE_14[12] : 1'bz;
assign	Bus1[11] = TriR1 ? SYNTHESIZED_WIRE_14[11] : 1'bz;
assign	Bus1[10] = TriR1 ? SYNTHESIZED_WIRE_14[10] : 1'bz;
assign	Bus1[9] = TriR1 ? SYNTHESIZED_WIRE_14[9] : 1'bz;
assign	Bus1[8] = TriR1 ? SYNTHESIZED_WIRE_14[8] : 1'bz;
assign	Bus1[7] = TriR1 ? SYNTHESIZED_WIRE_14[7] : 1'bz;
assign	Bus1[6] = TriR1 ? SYNTHESIZED_WIRE_14[6] : 1'bz;
assign	Bus1[5] = TriR1 ? SYNTHESIZED_WIRE_14[5] : 1'bz;
assign	Bus1[4] = TriR1 ? SYNTHESIZED_WIRE_14[4] : 1'bz;
assign	Bus1[3] = TriR1 ? SYNTHESIZED_WIRE_14[3] : 1'bz;
assign	Bus1[2] = TriR1 ? SYNTHESIZED_WIRE_14[2] : 1'bz;
assign	Bus1[1] = TriR1 ? SYNTHESIZED_WIRE_14[1] : 1'bz;
assign	Bus1[0] = TriR1 ? SYNTHESIZED_WIRE_14[0] : 1'bz;

assign	Bus1[15] = TriR2 ? SYNTHESIZED_WIRE_16[15] : 1'bz;
assign	Bus1[14] = TriR2 ? SYNTHESIZED_WIRE_16[14] : 1'bz;
assign	Bus1[13] = TriR2 ? SYNTHESIZED_WIRE_16[13] : 1'bz;
assign	Bus1[12] = TriR2 ? SYNTHESIZED_WIRE_16[12] : 1'bz;
assign	Bus1[11] = TriR2 ? SYNTHESIZED_WIRE_16[11] : 1'bz;
assign	Bus1[10] = TriR2 ? SYNTHESIZED_WIRE_16[10] : 1'bz;
assign	Bus1[9] = TriR2 ? SYNTHESIZED_WIRE_16[9] : 1'bz;
assign	Bus1[8] = TriR2 ? SYNTHESIZED_WIRE_16[8] : 1'bz;
assign	Bus1[7] = TriR2 ? SYNTHESIZED_WIRE_16[7] : 1'bz;
assign	Bus1[6] = TriR2 ? SYNTHESIZED_WIRE_16[6] : 1'bz;
assign	Bus1[5] = TriR2 ? SYNTHESIZED_WIRE_16[5] : 1'bz;
assign	Bus1[4] = TriR2 ? SYNTHESIZED_WIRE_16[4] : 1'bz;
assign	Bus1[3] = TriR2 ? SYNTHESIZED_WIRE_16[3] : 1'bz;
assign	Bus1[2] = TriR2 ? SYNTHESIZED_WIRE_16[2] : 1'bz;
assign	Bus1[1] = TriR2 ? SYNTHESIZED_WIRE_16[1] : 1'bz;
assign	Bus1[0] = TriR2 ? SYNTHESIZED_WIRE_16[0] : 1'bz;

assign	Bus1[15] = TriR3 ? ZVal[15] : 1'bz;
assign	Bus1[14] = TriR3 ? ZVal[14] : 1'bz;
assign	Bus1[13] = TriR3 ? ZVal[13] : 1'bz;
assign	Bus1[12] = TriR3 ? ZVal[12] : 1'bz;
assign	Bus1[11] = TriR3 ? ZVal[11] : 1'bz;
assign	Bus1[10] = TriR3 ? ZVal[10] : 1'bz;
assign	Bus1[9] = TriR3 ? ZVal[9] : 1'bz;
assign	Bus1[8] = TriR3 ? ZVal[8] : 1'bz;
assign	Bus1[7] = TriR3 ? ZVal[7] : 1'bz;
assign	Bus1[6] = TriR3 ? ZVal[6] : 1'bz;
assign	Bus1[5] = TriR3 ? ZVal[5] : 1'bz;
assign	Bus1[4] = TriR3 ? ZVal[4] : 1'bz;
assign	Bus1[3] = TriR3 ? ZVal[3] : 1'bz;
assign	Bus1[2] = TriR3 ? ZVal[2] : 1'bz;
assign	Bus1[1] = TriR3 ? ZVal[1] : 1'bz;
assign	Bus1[0] = TriR3 ? ZVal[0] : 1'bz;

assign	LR1 = LoadR1;
assign	EnC = EnCount;
assign	SetC = SetCount;
assign	RSetC = ResetCount;
assign	SelAU = Sel_AU;
assign	LR4 = LoadR4;
assign	LR2 = LoadR2;
assign	LR5 = LoadR5;
assign	LR3 = LoadR3;
assign	i = Bus3;
assign	Z_Val = ZVal;

endmodule
