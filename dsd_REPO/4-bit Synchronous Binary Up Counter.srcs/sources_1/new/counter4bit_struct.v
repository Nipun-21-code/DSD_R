`timescale 1ns / 1ps
module counter4bit_struct(
    input CLK,
    output Q0, Q1, Q2, Q3
);

wire t0, t1, t2, t3;
assign t0 = 1'b1;
assign t1 = Q0;
and a1(t2, Q0, Q1);
and a2(t3, Q0, Q1, Q2);

t_ff_struct ff0(t0, CLK, Q0, );
t_ff_struct ff1(t1, CLK, Q1, );
t_ff_struct ff2(t2, CLK, Q2, );
t_ff_struct ff3(t3, CLK, Q3, );

endmodule

