`timescale 1ns / 1ps
module sr_latch_struct(
    input S, R,
    output Q, Qn
);

nor n1(Q, R, Qn);
nor n2(Qn, S, Q);

endmodule
