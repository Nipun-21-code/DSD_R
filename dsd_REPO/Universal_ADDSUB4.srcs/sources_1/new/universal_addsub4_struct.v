`timescale 1ns / 1ps
module universal_addsub4_struct(
    input [3:0] A, B,
    input M,
    output [3:0] S,
    output Cout,
    output Ov
);

wire b0,b1,b2,b3;
wire c0,c1,c2,c3;
wire c4;

xor(b0, B[0], M);
xor(b1, B[1], M);
xor(b2, B[2], M);
xor(b3, B[3], M);

full_adder_struct fa0(A[0], b0, M , S[0], c0);
full_adder_struct fa1(A[1], b1, c0, S[1], c1);
full_adder_struct fa2(A[2], b2, c1, S[2], c2);
full_adder_struct fa3(A[3], b3, c2, S[3], c3);

assign Cout = c3;
xor(Ov, c3, c2);

endmodule
