`timescale 1ns/1ps

module sr_latch_tb;

reg S, R;
wire Q, Qn;

sr_latch_struct uut(
    .S(S),
    .R(R),
    .Q(Q),
    .Qn(Qn)
);

initial begin
    S=0; R=0; #10;
    S=1; R=0; #10;
    S=0; R=0; #10;
    S=0; R=1; #10;
    S=0; R=0; #10;
    S=1; R=1; #10;
    $finish;
end

endmodule
