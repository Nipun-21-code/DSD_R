`timescale 1ns/1ps

module priority_encoder8_tb;

reg D7,D6,D5,D4,D3,D2,D1,D0;
wire Y2,Y1,Y0;
wire V;

priority_encoder8_struct uut(
    D7,D6,D5,D4,D3,D2,D1,D0,
    Y2,Y1,Y0,
    V
);

initial begin
    D7=0;D6=0;D5=0;D4=0;D3=0;D2=0;D1=0;D0=0;
    #10;

    D0=1; #10;
    D0=0; D1=1; #10;
    D1=0; D2=1; #10;
    D2=0; D3=1; #10;
    D3=0; D4=1; #10;
    D4=0; D5=1; #10;
    D5=0; D6=1; #10;
    D6=0; D7=1; #10;

    D7=0; D5=1; D3=1; #10;
    D5=0; D6=1; D4=1; #10;

    #10 $finish;
end

endmodule

