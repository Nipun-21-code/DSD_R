`timescale 1ns / 1ps
module t_ff_struct(
    input T, CLK,
    output Q, Qn
);

wire d;

xor(d, Q, T);

wire d_g, r_g;

and a1(d_g, d, CLK);
and a2(r_g, ~d, CLK);

nor n1(Q, r_g, Qn);
nor n2(Qn, d_g, Q);

endmodule

