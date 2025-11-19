`timescale 1ns/1ps

module universal_addsub4_tb;

reg [3:0] A, B;
reg M;
wire [3:0] S;
wire Cout, Ov;

universal_addsub4_struct uut(
    .A(A),
    .B(B),
    .M(M),
    .S(S),
    .Cout(Cout),
    .Ov(Ov)
);

initial begin
    A=4'b0011; B=4'b0001; M=0; #10;
    A=4'b0101; B=4'b0011; M=0; #10;
    A=4'b0111; B=4'b0001; M=0; #10;
    A=4'b0100; B=4'b0010; M=1; #10;
    A=4'b0011; B=4'b0100; M=1; #10;
    A=4'b0111; B=4'b1000; M=1; #10;
    $finish;
end

endmodule
