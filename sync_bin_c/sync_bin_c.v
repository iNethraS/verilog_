module sync_bin_c (clk,rst,q);
input clk,rst;
output [3:0] q;
reg [3:0] q;
initial q=4'b0000;
reg clkdiv;
reg [3:0] div;
initial div=4'b0000;
always @(posedge clk) begin
div<=div+1'b1;
clkdiv<=div[3];
end
always @(posedge clkdiv) begin
    if(rst==1'b1)
    q<=4'b0000;
    else
    q<=q+1;
end
endmodule //sync_bin_c