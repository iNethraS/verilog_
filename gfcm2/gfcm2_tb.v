module gfcm2_tb();
reg clk1,clk2,s,rst;
wire clkout;

gfcm2 uut(.clk1(clk1),.clk2(clk2),.clkout(clkout),.rst(rst),.s(s));

initial begin
    clk1=0;
    forever #5 clk1=~clk1;
end

initial begin
    clk2=0;
    forever #5 clk2=~clk2;
end

initial begin
    #10;
    rst=1;s=0;
    #40;
    rst=0;
    #80;
    s=1;
    #100;
    s=0;
    #100;
    s=1;
    #100;
    $finish;
end
endmodule
