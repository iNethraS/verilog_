module tff (t,clk,rst,q,qb);
input t,clk,rst;
output q,qb;
reg q,qb;
always @(posedge clk) begin
    if(rst==1'b1)
    begin
    q<=1'b0;
    qb<=1'b1;
    end
    else if(t==1'b1)
    begin
        q=~q;qb=~qb;
    end
    else 
    begin
        q=q;
        qb=qb;
    end

end

endmodule //tff