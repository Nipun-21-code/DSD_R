`timescale 1ns/1ps

module tb_mux8x1_from4x1();

reg [7:0] D;
reg [2:0] sel;
wire Y;

mux8x1_from4x1 uut(D, sel, Y);

initial begin
    D = 8'b10101101;

    sel = 3'b000; #10;
    sel = 3'b001; #10;
    sel = 3'b010; #10;
    sel = 3'b011; #10;
    sel = 3'b100; #10;
    sel = 3'b101; #10;
    sel = 3'b110; #10;
    sel = 3'b111; #10;

    $stop;
end

endmodule
