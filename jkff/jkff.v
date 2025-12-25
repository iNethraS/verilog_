module jkff (jk,clk,q,qb);
input  [1:0] jk;
input clk;
output q,qb;
reg q,qb;

always @(posedge clk) begin
    case (jk)
        2'b00:q<=q;
        2'b01:q<=1'b0;
        2'b10:q<=1'b1;
        2'b11:q<=~q;
        default :q<=1'bz;
    endcase
    qb=~q;
end
endmodule //jkff