`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
module logic_gates(
    input A,
    input B,
    output AND_out,
    output OR_out,
    output NOT_out
);

assign AND_out = A & B;
assign OR_out  = A | B;
assign NOT_out = ~A;

endmodule
