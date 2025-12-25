module sync_bcd_c_tb();
reg clk=0,rst;
wire [3:0] q;
sync_bcd_c uut(.clk(clk),.rst(rst),.q(q));
always #5 clk=~clk;
initial begin
    $monitor("q=%b",q);
    rst=1'b1;#10;
    rst=1'b0;#10;
    #100;
    $finish;
end
endmodule