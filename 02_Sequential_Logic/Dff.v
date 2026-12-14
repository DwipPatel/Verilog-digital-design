// sync reset
module Dff(
input D,clk,reset,
output reg Y
    );
always@(posedge clk) begin
if (reset) Y <= 1'b0;
else Y<=D;
end 
endmodule

// async reset
/*
module Dff(
input D,clk,reset,
output reg Y
    );
always@(posedge clk,posedge reset) begin
if (reset) Y <= 1'b0;
else Y<=D;
end 
endmodule
*/