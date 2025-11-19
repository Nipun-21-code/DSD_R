`timescale 1ns/1ps

module t_ff_tb;

reg T, CLK;
wire Q, Qn;

t_ff_struct uut(
    .T(T),
    .CLK(CLK),
    .Q(Q),
    .Qn(Qn)
);

initial begin
    CLK=0;
    forever #5 CLK=~CLK;
end

initial begin
    T=0; #20;
    T=1; #40;
    T=0; #20;
    T=1; #40;
    #50 $finish;
end

endmodule

