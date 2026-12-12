module MUX_tb;

reg I0,I1,I2,I3,S0,S1;
wire Y;

mux4to1 M1(I0,I1,I2,I3,S0,S1,Y);

initial begin

    $monitor("Time=%0t | S1=%b S0=%b | Y=%b",
             $time, S1, S0, Y);

    I0=1; I1=0; I2=1; I3=0;

    S1=0; S0=0;
    #10;

    S1=0; S0=1;
    #10;

    S1=1; S0=0;
    #10;

    S1=1; S0=1;
    #10;

    $finish;
end

endmodule
