module Dff_tb;
reg clk,D,reset;
wire Y;
Dff uut(D,clk,reset,Y);
initial begin
clk = 0;
forever #5 clk = ~clk;
end
initial begin
$monitor("time = %0t | D= %b | clk=%b | reset =%b | Y=%b" ,
        $time,D,clk,reset,Y);
        reset = 1 ; D = 0;
        #10 reset = 0;
        #10 D = 1;
        #10 D = 0;
        #10 D = 1;
        #10 D = 1;
        #10 D = 0;
        #10 $finish;
        end     

endmodule
