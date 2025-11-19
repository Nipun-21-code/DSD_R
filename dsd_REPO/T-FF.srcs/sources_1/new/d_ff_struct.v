`timescale 1ns / 1ps
module d_ff_struct(
    input D, CLK,
    output Q, Qn
);

wire d_g, r_g;

and a1(d_g, D, CLK);
and a2(r_g, ~D, CLK);

nor n1(Q, r_g, Qn);
nor n2(Qn, d_g, Q);

endmodule
