module encoderp_tb();
reg [7:0] I;
wire [2:0] D;
encoderp uut(.I(I),.D(D));
initial begin
    I=8'b00000011;#20;
    $display("I=%b D=%b",I,D);
    I=8'b00001000;#20;
    $display("I=%b D=%b",I,D);
    I=8'b11000000;#20;
    $display("I=%b D=%b",I,D);
    I=8'b01100000;#20;
    $display("I=%b D=%b",I,D);
end
endmodule