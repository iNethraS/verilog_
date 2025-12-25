module decoder (
    input  [0:1] A,
    output reg [0:3] Y 
);
always @(A) begin
    case (A)
        2'B00:Y<=4'b1000;
        2'B01:Y<=4'b0100;
        2'B10:Y<=4'b0010;
        2'B11:Y<=4'b0001;
    endcase
end

endmodule //decoder