 module alu(A,B,op,Y);
 input [7:0]A;
 input [7:0]B;
 input [3:0]op;
 output [7:0]Y;
reg[7:0] Y;
always @(*)
begin
    case(op)
    4'b0000:Y=A+B;
    4'b0001:Y=A-B;
    4'b0010:Y=A&B;
    4'b0011:Y=A|B;
    4'b0100:Y=A^B;
    4'b0101:Y=~(A^B);
    4'b0110:Y=~(A&B);
    4'b0111:Y=~A;
    4'b1000:Y=~B;
    4'b1001:Y=A<<2;
    4'b1010:Y=B<<2;
    4'b1011:Y=A>>2;
    4'b1100:Y=B>>2;
    4'b1101:Y=A+1;
    4'b1110:Y=B+1;
    4'b1111:Y=A-1;
    endcase
end
 endmodule