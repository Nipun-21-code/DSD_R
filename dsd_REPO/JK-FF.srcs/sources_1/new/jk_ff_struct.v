`timescale 1ns / 1ps
module jk_ff_struct(
    input J, K, CLK,
    output Q, Qn
);

wire j_g, k_g, s_g, r_g;

and a1(j_g, J, Qn);
and a2(k_g, K, Q);

and a3(s_g, j_g, CLK);
and a4(r_g, k_g, CLK);

nor n1(Q, r_g, Qn);
nor n2(Qn, s_g, Q);

endmodule
