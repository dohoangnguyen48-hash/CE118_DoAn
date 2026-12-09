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

module addsub16_pipe2(
	Sub,
	Cin,
	CLK,
	A,
	B,
	Cout,
	Y
);


input wire	Sub;
input wire	Cin;
input wire	CLK;
input wire	[15:0] A;
input wire	[15:0] B;
output wire	Cout;
output wire	[15:0] Y;

reg	AH0;
reg	AH1;
reg	AH2;
reg	AH3;
reg	AH4;
reg	AH5;
reg	AH6;
reg	AH7;
reg	BH0;
reg	BH1;
reg	BH2;
reg	BH3;
reg	BH4;
reg	BH5;
reg	BH6;
reg	BH7;
reg	C8Q;
reg	CINQ;
wire	CR0;
wire	CR1;
wire	CR2;
wire	CR3;
wire	CR4;
wire	CR5;
wire	CR6;
wire	CR7;
wire	CRH0;
wire	CRH1;
wire	CRH2;
wire	CRH3;
wire	CRH4;
wire	CRH5;
wire	CRH6;
wire	SL0;
wire	SL1;
wire	SL2;
wire	SL3;
wire	SL4;
wire	SL5;
wire	SL6;
wire	SL7;
reg	SUBQ;
wire	VN;
wire	XB0;
wire	XB1;
wire	XB2;
wire	XB3;
wire	XB4;
wire	XB5;
wire	XB6;
wire	XB7;
wire	XBH0;
wire	XBH1;
wire	XBH2;
wire	XBH3;
wire	XBH4;
wire	XBH5;
wire	XBH6;
wire	XBH7;
wire	[15:0] Y_ALTERA_SYNTHESIZED;
wire	YH0;
wire	YH1;
wire	YH2;
wire	YH3;
wire	YH4;
wire	YH5;
wire	YH6;
wire	YH7;
reg	YL0;
reg	YL1;
reg	YL2;
reg	YL3;
reg	YL4;
reg	YL5;
reg	YL6;
reg	YL7;





fa1	b2v_u_a0(
	.A(A[0]),
	.B(XB0),
	.Cin(Cin),
	.S(SL0),
	.Cout(CR0));


fa1	b2v_u_a1(
	.A(A[1]),
	.B(XB1),
	.Cin(CR0),
	.S(SL1),
	.Cout(CR1));


fa1	b2v_u_a2(
	.A(A[2]),
	.B(XB2),
	.Cin(CR1),
	.S(SL2),
	.Cout(CR2));


fa1	b2v_u_a3(
	.A(A[3]),
	.B(XB3),
	.Cin(CR2),
	.S(SL3),
	.Cout(CR3));


fa1	b2v_u_a4(
	.A(A[4]),
	.B(XB4),
	.Cin(CR3),
	.S(SL4),
	.Cout(CR4));


fa1	b2v_u_a5(
	.A(A[5]),
	.B(XB5),
	.Cin(CR4),
	.S(SL5),
	.Cout(CR5));


fa1	b2v_u_a6(
	.A(A[6]),
	.B(XB6),
	.Cin(CR5),
	.S(SL6),
	.Cout(CR6));


fa1	b2v_u_a7(
	.A(A[7]),
	.B(XB7),
	.Cin(CR6),
	.S(SL7),
	.Cout(CR7));


fa1	b2v_u_b0(
	.A(AH0),
	.B(XBH0),
	.Cin(C8Q),
	.S(YH0),
	.Cout(CRH0));


fa1	b2v_u_b1(
	.A(AH1),
	.B(XBH1),
	.Cin(CRH0),
	.S(YH1),
	.Cout(CRH1));


fa1	b2v_u_b2(
	.A(AH2),
	.B(XBH2),
	.Cin(CRH1),
	.S(YH2),
	.Cout(CRH2));


fa1	b2v_u_b3(
	.A(AH3),
	.B(XBH3),
	.Cin(CRH2),
	.S(YH3),
	.Cout(CRH3));


fa1	b2v_u_b4(
	.A(AH4),
	.B(XBH4),
	.Cin(CRH3),
	.S(YH4),
	.Cout(CRH4));


fa1	b2v_u_b5(
	.A(AH5),
	.B(XBH5),
	.Cin(CRH4),
	.S(YH5),
	.Cout(CRH5));


fa1	b2v_u_b6(
	.A(AH6),
	.B(XBH6),
	.Cin(CRH5),
	.S(YH6),
	.Cout(CRH6));


fa1	b2v_u_b7(
	.A(AH7),
	.B(XBH7),
	.Cin(CRH6),
	.S(YH7),
	.Cout(Cout));


mux2_1	b2v_u_bo0(
	.D0(YL0),
	.D1(YL0),
	.Sel(VN),
	.Y(Y_ALTERA_SYNTHESIZED[0]));


mux2_1	b2v_u_bo1(
	.D0(YL1),
	.D1(YL1),
	.Sel(VN),
	.Y(Y_ALTERA_SYNTHESIZED[1]));


mux2_1	b2v_u_bo10(
	.D0(YH2),
	.D1(YH2),
	.Sel(VN),
	.Y(Y_ALTERA_SYNTHESIZED[10]));


mux2_1	b2v_u_bo11(
	.D0(YH3),
	.D1(YH3),
	.Sel(VN),
	.Y(Y_ALTERA_SYNTHESIZED[11]));


mux2_1	b2v_u_bo12(
	.D0(YH4),
	.D1(YH4),
	.Sel(VN),
	.Y(Y_ALTERA_SYNTHESIZED[12]));


mux2_1	b2v_u_bo13(
	.D0(YH5),
	.D1(YH5),
	.Sel(VN),
	.Y(Y_ALTERA_SYNTHESIZED[13]));


mux2_1	b2v_u_bo14(
	.D0(YH6),
	.D1(YH6),
	.Sel(VN),
	.Y(Y_ALTERA_SYNTHESIZED[14]));


mux2_1	b2v_u_bo15(
	.D0(YH7),
	.D1(YH7),
	.Sel(VN),
	.Y(Y_ALTERA_SYNTHESIZED[15]));


mux2_1	b2v_u_bo2(
	.D0(YL2),
	.D1(YL2),
	.Sel(VN),
	.Y(Y_ALTERA_SYNTHESIZED[2]));


mux2_1	b2v_u_bo3(
	.D0(YL3),
	.D1(YL3),
	.Sel(VN),
	.Y(Y_ALTERA_SYNTHESIZED[3]));


mux2_1	b2v_u_bo4(
	.D0(YL4),
	.D1(YL4),
	.Sel(VN),
	.Y(Y_ALTERA_SYNTHESIZED[4]));


mux2_1	b2v_u_bo5(
	.D0(YL5),
	.D1(YL5),
	.Sel(VN),
	.Y(Y_ALTERA_SYNTHESIZED[5]));


mux2_1	b2v_u_bo6(
	.D0(YL6),
	.D1(YL6),
	.Sel(VN),
	.Y(Y_ALTERA_SYNTHESIZED[6]));


mux2_1	b2v_u_bo7(
	.D0(YL7),
	.D1(YL7),
	.Sel(VN),
	.Y(Y_ALTERA_SYNTHESIZED[7]));


mux2_1	b2v_u_bo8(
	.D0(YH0),
	.D1(YH0),
	.Sel(VN),
	.Y(Y_ALTERA_SYNTHESIZED[8]));


mux2_1	b2v_u_bo9(
	.D0(YH1),
	.D1(YH1),
	.Sel(VN),
	.Y(Y_ALTERA_SYNTHESIZED[9]));


always@(posedge CLK or negedge VN or negedge VN)
begin
if (!VN)
	begin
	AH0 <= 0;
	end
else
if (!VN)
	begin
	AH0 <= 1;
	end
else
if (VN)
	begin
	AH0 <= A[8];
	end
end


always@(posedge CLK or negedge VN or negedge VN)
begin
if (!VN)
	begin
	AH1 <= 0;
	end
else
if (!VN)
	begin
	AH1 <= 1;
	end
else
if (VN)
	begin
	AH1 <= A[9];
	end
end


always@(posedge CLK or negedge VN or negedge VN)
begin
if (!VN)
	begin
	AH2 <= 0;
	end
else
if (!VN)
	begin
	AH2 <= 1;
	end
else
if (VN)
	begin
	AH2 <= A[10];
	end
end


always@(posedge CLK or negedge VN or negedge VN)
begin
if (!VN)
	begin
	AH3 <= 0;
	end
else
if (!VN)
	begin
	AH3 <= 1;
	end
else
if (VN)
	begin
	AH3 <= A[11];
	end
end


always@(posedge CLK or negedge VN or negedge VN)
begin
if (!VN)
	begin
	AH4 <= 0;
	end
else
if (!VN)
	begin
	AH4 <= 1;
	end
else
if (VN)
	begin
	AH4 <= A[12];
	end
end


always@(posedge CLK or negedge VN or negedge VN)
begin
if (!VN)
	begin
	AH5 <= 0;
	end
else
if (!VN)
	begin
	AH5 <= 1;
	end
else
if (VN)
	begin
	AH5 <= A[13];
	end
end


always@(posedge CLK or negedge VN or negedge VN)
begin
if (!VN)
	begin
	AH6 <= 0;
	end
else
if (!VN)
	begin
	AH6 <= 1;
	end
else
if (VN)
	begin
	AH6 <= A[14];
	end
end


always@(posedge CLK or negedge VN or negedge VN)
begin
if (!VN)
	begin
	AH7 <= 0;
	end
else
if (!VN)
	begin
	AH7 <= 1;
	end
else
if (VN)
	begin
	AH7 <= A[15];
	end
end


always@(posedge CLK or negedge VN or negedge VN)
begin
if (!VN)
	begin
	BH0 <= 0;
	end
else
if (!VN)
	begin
	BH0 <= 1;
	end
else
if (VN)
	begin
	BH0 <= B[8];
	end
end


always@(posedge CLK or negedge VN or negedge VN)
begin
if (!VN)
	begin
	BH1 <= 0;
	end
else
if (!VN)
	begin
	BH1 <= 1;
	end
else
if (VN)
	begin
	BH1 <= B[9];
	end
end


always@(posedge CLK or negedge VN or negedge VN)
begin
if (!VN)
	begin
	BH2 <= 0;
	end
else
if (!VN)
	begin
	BH2 <= 1;
	end
else
if (VN)
	begin
	BH2 <= B[10];
	end
end


always@(posedge CLK or negedge VN or negedge VN)
begin
if (!VN)
	begin
	BH3 <= 0;
	end
else
if (!VN)
	begin
	BH3 <= 1;
	end
else
if (VN)
	begin
	BH3 <= B[11];
	end
end


always@(posedge CLK or negedge VN or negedge VN)
begin
if (!VN)
	begin
	BH4 <= 0;
	end
else
if (!VN)
	begin
	BH4 <= 1;
	end
else
if (VN)
	begin
	BH4 <= B[12];
	end
end


always@(posedge CLK or negedge VN or negedge VN)
begin
if (!VN)
	begin
	BH5 <= 0;
	end
else
if (!VN)
	begin
	BH5 <= 1;
	end
else
if (VN)
	begin
	BH5 <= B[13];
	end
end


always@(posedge CLK or negedge VN or negedge VN)
begin
if (!VN)
	begin
	BH6 <= 0;
	end
else
if (!VN)
	begin
	BH6 <= 1;
	end
else
if (VN)
	begin
	BH6 <= B[14];
	end
end


always@(posedge CLK or negedge VN or negedge VN)
begin
if (!VN)
	begin
	BH7 <= 0;
	end
else
if (!VN)
	begin
	BH7 <= 1;
	end
else
if (VN)
	begin
	BH7 <= B[15];
	end
end


always@(posedge CLK or negedge VN or negedge VN)
begin
if (!VN)
	begin
	C8Q <= 0;
	end
else
if (!VN)
	begin
	C8Q <= 1;
	end
else
if (VN)
	begin
	C8Q <= CR7;
	end
end



always@(posedge CLK or negedge VN or negedge VN)
begin
if (!VN)
	begin
	SUBQ <= 0;
	end
else
if (!VN)
	begin
	SUBQ <= 1;
	end
else
if (VN)
	begin
	SUBQ <= Sub;
	end
end


always@(posedge CLK or negedge VN or negedge VN)
begin
if (!VN)
	begin
	YL0 <= 0;
	end
else
if (!VN)
	begin
	YL0 <= 1;
	end
else
if (VN)
	begin
	YL0 <= SL0;
	end
end


always@(posedge CLK or negedge VN or negedge VN)
begin
if (!VN)
	begin
	YL1 <= 0;
	end
else
if (!VN)
	begin
	YL1 <= 1;
	end
else
if (VN)
	begin
	YL1 <= SL1;
	end
end


always@(posedge CLK or negedge VN or negedge VN)
begin
if (!VN)
	begin
	YL2 <= 0;
	end
else
if (!VN)
	begin
	YL2 <= 1;
	end
else
if (VN)
	begin
	YL2 <= SL2;
	end
end


always@(posedge CLK or negedge VN or negedge VN)
begin
if (!VN)
	begin
	YL3 <= 0;
	end
else
if (!VN)
	begin
	YL3 <= 1;
	end
else
if (VN)
	begin
	YL3 <= SL3;
	end
end


always@(posedge CLK or negedge VN or negedge VN)
begin
if (!VN)
	begin
	YL4 <= 0;
	end
else
if (!VN)
	begin
	YL4 <= 1;
	end
else
if (VN)
	begin
	YL4 <= SL4;
	end
end


always@(posedge CLK or negedge VN or negedge VN)
begin
if (!VN)
	begin
	YL5 <= 0;
	end
else
if (!VN)
	begin
	YL5 <= 1;
	end
else
if (VN)
	begin
	YL5 <= SL5;
	end
end


always@(posedge CLK or negedge VN or negedge VN)
begin
if (!VN)
	begin
	YL6 <= 0;
	end
else
if (!VN)
	begin
	YL6 <= 1;
	end
else
if (VN)
	begin
	YL6 <= SL6;
	end
end


always@(posedge CLK or negedge VN or negedge VN)
begin
if (!VN)
	begin
	YL7 <= 0;
	end
else
if (!VN)
	begin
	YL7 <= 1;
	end
else
if (VN)
	begin
	YL7 <= SL7;
	end
end


assign	XB0 = B[0] ^ Sub;

assign	XB1 = B[1] ^ Sub;

assign	XB2 = B[2] ^ Sub;

assign	XB3 = B[3] ^ Sub;

assign	XB4 = B[4] ^ Sub;

assign	XB5 = B[5] ^ Sub;

assign	XB6 = B[6] ^ Sub;

assign	XB7 = B[7] ^ Sub;

assign	XBH0 = BH0 ^ SUBQ;

assign	XBH1 = BH1 ^ SUBQ;

assign	XBH2 = BH2 ^ SUBQ;

assign	XBH3 = BH3 ^ SUBQ;

assign	XBH4 = BH4 ^ SUBQ;

assign	XBH5 = BH5 ^ SUBQ;

assign	XBH6 = BH6 ^ SUBQ;

assign	XBH7 = BH7 ^ SUBQ;

assign	Y = Y_ALTERA_SYNTHESIZED;
assign	VN = 1;

endmodule
