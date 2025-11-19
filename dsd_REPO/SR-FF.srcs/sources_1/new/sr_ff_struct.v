`timescale 1ns / 1ps
module sr_ff_struct(
    input S, R, CLK,
    output Q, Qn
);

wire s_g, r_g;

and a1(s_g, S, CLK);
and a2(r_g, R, CLK);

nor n1(Q, r_g, Qn);
nor n2(Qn, s_g, Q);

endmodule

