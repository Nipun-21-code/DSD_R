`timescale 1ns / 1ps
module full_adder_struct(
    input A, B, Cin,
    output S, Cout
);

wire s1, c1, c2;

xor x1(s1, A, B);
and a1(c1, A, B);
xor x2(S, s1, Cin);
and a2(c2, s1, Cin);
or  o1(Cout, c1, c2);

endmodule

