module encoderp (I,D);
input [7:0] I;
output [2:0] D;
reg [2:0] D;
always @(I) begin
    if(I[7]==1'B1) D=3'B111;
    else if(I[6]==1'B1) D=3'B110;
    else if(I[5]==1'B1) D=3'b101;
    else if(I[4]==1'B1) D=3'b100;
    else if(I[3]==1'B1) D=3'b011;
    else if(I[2]==1'B1) D=3'b010;
    else if(I[1]==1'B1) D=3'b001;
    else if(I[0]==1'B1) D=3'B000;
    else D=3'bzzz;
end

endmodule //encoderp