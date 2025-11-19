`timescale 1ns / 1ps
module decoder2to4_struct(
    input A1, A0,
    output D0, D1, D2, D3
);

    wire A1n, A0n;

    not n1(A1n, A1);
    not n2(A0n, A0);

    and g0(D0, A1n, A0n);
    and g1(D1, A1n, A0 );
    and g2(D2, A1 , A0n);
    and g3(D3, A1 , A0 );

endmodule

