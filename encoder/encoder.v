module encoder(I,Y);
input [7:0] I;
output [2:0] Y;
reg [2:0] Y;
 always @(I) begin
    case (I)
        8'd1:Y=3'b000;
        8'd2:Y=3'b001;
        8'd4:Y=3'b010;
        8'd8:Y=3'b011;
        8'd16:Y=3'b100;
        8'd32:Y=3'b101;
        8'd64:Y=3'b110;
        8'd128:Y=3'b111;
    endcase
 end
endmodule