module alu_tb;
reg [7:0]A,B;
reg [3:0]op;
wire [7:0]Y;
alu uut(.A(A),.B(B),.op(op),.Y(Y));

initial begin
    $monitor("Time=%0t A=%b B=%b Op=%b Result=%b", $time, A, B, op, Y);
	#10
    A=8'b00001111; 
    B=8'b11110000; 
    op=4'b1000;
    #10;
end
endmodule 