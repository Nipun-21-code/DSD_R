`timescale 1ns/1ps

module sr_ff_tb;

reg S, R, CLK;
wire Q, Qn;

sr_ff_struct uut(
    .S(S), .R(R), .CLK(CLK),
    .Q(Q), .Qn(Qn)
);

initial begin
    CLK=0;
    forever #5 CLK=~CLK;
end

initial begin
    S=0; R=0; #20;
    S=1; R=0; #20;
    S=0; R=0; #20;
    S=0; R=1; #20;
    S=0; R=0; #20;
    S=1; R=1; #20;
    #50 $finish;
end

endmodule
