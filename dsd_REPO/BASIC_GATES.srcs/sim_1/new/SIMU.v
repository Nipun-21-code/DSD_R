`timescale 1ns / 1ps

module logic_gates_tb();

reg A, B;
wire AND_out, OR_out, NOT_out;

logic_gates uut (
    .A(A),
    .B(B),
    .AND_out(AND_out),
    .OR_out(OR_out),
    .NOT_out(NOT_out)
);

initial begin
    $display("A B | AND OR NOT");

    A = 0; B = 0;
    #10 $display("%b %b | %b %b %b", A, B, AND_out, OR_out, NOT_out);

    A = 0; B = 1;
    #10 $display("%b %b | %b %b %b", A, B, AND_out, OR_out, NOT_out);

    A = 1; B = 0;
    #10 $display("%b %b | %b %b %b", A, B, AND_out, OR_out, NOT_out);

    A = 1; B = 1;
    #10 $display("%b %b | %b %b %b", A, B, AND_out, OR_out, NOT_out);

    #10 $finish;
end

endmodule

