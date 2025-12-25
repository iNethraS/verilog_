module gfcm (clk1,clk2,rst,clkout,s);
input s,clk1,clk2,rst;
output clkout;

wire and11_out,clk_1,and21_out,clk_2;
wire s_not;
wire q11,qb11;
wire q12,qb12;
wire q21,qb21;
wire q22,qb22;
assign s_not=~s;

and and11 (and11_out,qb22,s);
dff_pos D11 (and11_out,clk1,rst,q11,qb11);
dff_neg D12 (q11,clk1,rst,q12,qb12);
and a12 (clk_1,q12,clk1);

and and21 (and21_out,qb12,s_not);
dff_pos D21 (and21_out,clk2,rst,q21,qb21);
dff_neg d22 (q21,clk2,rst,q22,qb22);
and and22 (clk_2,q22,clk2);

or (clkout,clk_1,clk_2);

endmodule //gfcm

module dff_pos (d,clk,rst,q,q_bar);
input d,clk,rst;
output q,q_bar; 
reg q,q_bar;
always @(posedge clk) begin
    if(rst)begin 
    q<=0;
    q_bar<=1;
    end
    else begin
    q<=d;
    q_bar<=~d;
    end
end
endmodule //dff

module dff_neg (d,clk,rst,q,q_bar);
input d,clk,rst;
output q,q_bar; 
reg q,q_bar;
always @(negedge clk) begin
    if(rst)begin 
    q<=0;
    q_bar<=1;
    end
    else begin
    q<=d;
    q_bar<=~d;
    end
end
endmodule