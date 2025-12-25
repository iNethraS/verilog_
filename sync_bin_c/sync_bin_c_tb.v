module sync_bin_c_tb();
reg clk=0,rst=0;
wire [3:0] q;
sync_bin_c uut(.clk(clk),.rst(rst),.q(q));
always #5 clk=~clk;
initial begin
    rst=1'b1;#20;
    rst=1'b0;#10000;
end
endmodule