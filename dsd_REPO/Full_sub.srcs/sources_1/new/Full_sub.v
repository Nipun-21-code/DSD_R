`timescale 1ns / 1ps
module full_subtractor_struct(
    input A, B, Bin,
    output D, Bout
);

wire d1, b1, b2;

xor x1(d1, A, B);
xor x2(D, d1, Bin);

and a1(b1, ~A, B);
and a2(b2, ~d1, Bin);
or  o1(Bout, b1, b2);

endmodule
