module dff_tb();
reg d,rst;
wire q,q_bar;
reg clk=0;
dff uut(.q(q),.q_bar(q_bar),.d(d),.clk(clk),.rst(rst));
always #5 clk=~clk;
initial begin
    $display("d=%b q=%b q_bar=%b",d,q,q_bar);
    rst=1'b1;
    #10;
    rst=1'b0;
    $display("d=%b q=%b q_bar=%b",d,q,q_bar);
    d=1;
    #10;
    $display("d=%b q=%b q_bar=%b",d,q,q_bar);
    d=0;
    #10;
    $display("d=%b q=%b q_bar=%b",d,q,q_bar);
    $finish;
end
endmodule