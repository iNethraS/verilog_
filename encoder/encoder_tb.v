module encoder_tb();
reg [7:0] I;
wire [2:0] Y;
integer i;
encoder uut(.I(I),.Y(Y));
initial begin
    for (i = 1;i<=128;i=i*2) begin
        I=i;#20;
        $display("I=%d Y=%b",I,Y);
    end
    $finish;
end
endmodule