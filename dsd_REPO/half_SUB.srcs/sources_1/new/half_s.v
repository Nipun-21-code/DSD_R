`timescale 1ns / 1ps
module half_subtractor_struct(
    input A, B,
    output D, Borr
);

xor x1(D, A, B);
and a1(Borr, ~A, B);

endmodule
