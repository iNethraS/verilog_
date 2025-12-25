module gfcm2 (clk1,clk2,clkout,rst,s);
input s,clk1,clk2,rst;
output clkout;

wire s_not;
wire and1_out,and2_out,and3_out,and4_out;
wire q1,qb1;
wire q2,qb2;
assign s_not=~s;

and and1(and1_out,s,qb2);
dff_neg dff1(and1_out,clk1,rst,q1,qb1);
and and2(and2_out,q1,clk1);

and and3(and3_out,s_not,qb1);
dff_neg dff2(and3_out,clk2,rst,q2,qb2);
and and4(and4_out,q2,clk2);

or out(clkout,and2_out,and4_out);

endmodule //gfcm2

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