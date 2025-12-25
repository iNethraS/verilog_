module bin_to_gray_tb();
reg [3:0] B;
wire [3:0] G;
bin_to_gray uut(.B(B),.G(G));
initial begin
    B=4'b0000;#10;
    $display("B=%b G=%b",B,G);
    B=4'B0001;#10;
    $display("B=%b G=%b",B,G);
    B=4'B0010;#10;
    $display("B=%b G=%b",B,G);
    B=4'B0011;#10;
    $display("B=%b G=%b",B,G);
    B=4'B0100;#10;
    $display("B=%b G=%b",B,G);
    B=4'B0101;#10;
    $display("B=%b G=%b",B,G);
    B=4'B0110;#10;
    $display("B=%b G=%b",B,G);
    B=4'B0111;#10;
    $display("B=%b G=%b",B,G);
    B=4'B1000;#10;
    $display("B=%b G=%b",B,G);
    B=4'B1001;#10;
    $display("B=%b G=%b",B,G);
    B=4'B1010;#10;
    $display("B=%b G=%b",B,G);
    B=4'B1011;#10;
    $display("B=%b G=%b",B,G);
    B=4'B1100;#10;
    $display("B=%b G=%b",B,G);
    B=4'B1101;#10;
    $display("B=%b G=%b",B,G);
    B=4'B1110;#10;
    $display("B=%b G=%b",B,G);
    B=4'B1111;#10;
    $display("B=%b G=%b",B,G);
end

endmodule