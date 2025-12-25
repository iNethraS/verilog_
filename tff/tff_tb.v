module tff_tb ();
reg t,rst;
reg clk=0;
wire q,qb;
tff uut(.q(q),.qb(qb),.t(t),.clk(clk),.rst(rst));
always #5 clk=~clk;
initial begin
    $monitor("t=%b q=%b qb=%b",t,q,qb);
    rst=1'b1;
    #10;
    rst=1'b0;
    t=1;
    #20;
    t=0;
    #10;
    $finish;
    
end

endmodule //tff_tb