`timescale 1ns / 1ps

module mux2x1(a, b, s, y);
input a, b, s;
output y;
assign y = s ? b : a;
endmodule

module mux8x1_from4x1(D, sel, Y);
input [7:0] D;
input [2:0] sel;
output Y;

wire y0, y1;

mux4x1 m0(D[3:0], sel[1:0], y0);
mux4x1 m1(D[7:4], sel[1:0], y1);

mux2x1 m2(y0, y1, sel[2], Y);

endmodule
