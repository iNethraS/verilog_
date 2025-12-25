module decoder_tb();
reg [0:1] A;
wire [3:0] Y;
decoder uut(.A(A),.Y(Y));
initial begin
    A=2'b00;
    #20;
    $display("OUT=%b",Y);
    A=2'B01;
    #20;
    $display("OUT=%b",Y);
    A=2'B10;
    #20;
    $display("OUT=%b",Y);
    A=2'B11;
    #20;
    $display("OUT=%b",Y);
end
endmodule