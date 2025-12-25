module dff (d,clk,rst,q,q_bar);
input d,rst,clk;
output q,q_bar; 
reg q,q_bar;
always @(posedge clk) begin
    if(rst==1'b1)
    begin
        q=1'b0;q_bar=1'b1;
    end
    else 
    begin
    q=d;
    q_bar=~q;
    end
end

endmodule //dff