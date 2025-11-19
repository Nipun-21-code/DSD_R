
`timescale 1ns/1ps

module half_subtractor_tb;

reg A, B;
wire D, Borr;

half_subtractor_struct uut(
    .A(A),
    .B(B),
    .D(D),
    .Borr(Borr)
);

initial begin
    A=0; B=0; #10;
    A=0; B=1; #10;
    A=1; B=0; #10;
    A=1; B=1; #10;
    $finish;
end

endmodule

