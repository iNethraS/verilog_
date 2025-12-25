module jkff_tb();
reg [1:0] jk;
reg clk=0;
wire q,qb;
jkff uut(.jk(jk),.clk(clk),.q(q),.qb(qb));
always #5 clk=~clk;
initial begin
    $monitor("jk=%b q=%b qb=%b",jk,q,qb);
    jk=2'b01;#20;
    jk=2'b10;#20;
    jk=2'b00;#20;
    jk=2'b11;#20;
    #30;
    $finish;
end
endmodule