`timescale 1ns/1ps

module jk_ff_tb;

reg J, K, CLK;
wire Q, Qn;

jk_ff_struct uut(
    .J(J), .K(K), .CLK(CLK),
    .Q(Q), .Qn(Qn)
);

initial begin
    CLK=0;
    forever #5 CLK=~CLK;
end

initial begin
    J=0; K=0; #20;
    J=1; K=0; #20;
    J=0; K=0; #20;
    J=0; K=1; #20;
    J=0; K=0; #20;
    J=1; K=1; #40;
    #50 $finish;
end

endmodule
