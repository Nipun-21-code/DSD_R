`timescale 1ns/1ps

module d_ff_tb;

reg D, CLK;
wire Q, Qn;

d_ff_struct uut(
    .D(D),
    .CLK(CLK),
    .Q(Q),
    .Qn(Qn)
);

initial begin
    CLK=0;
    forever #5 CLK = ~CLK;
end

initial begin
    D=0; #12;
    D=1; #12;
    D=0; #12;
    D=1; #12;
    #50 $finish;
end

endmodule
