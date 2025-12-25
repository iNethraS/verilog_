module gray_to_bin_tb();
reg [3:0] G;
wire [3:0] B;
gray_to_bin uut(.G(G),.B(B));

initial begin
    G=4'b0000;#10;
    $display("G=%b B=%b",G,B);
    G=4'B0001;#10;
    $display("G=%b B=%b",G,B);
    G=4'B0010;#10;
    $display("G=%b B=%b",G,B);
    G=4'B0011;#10;
    $display("G=%b B=%b",G,B);
    G=4'B0100;#10;
    $display("G=%b B=%b",G,B);
    G=4'B0101;#10;
    $display("G=%b B=%b",G,B);
    G=4'B0110;#10;
    $display("G=%b B=%b",G,B);
    G=4'B0111;#10;
    $display("G=%b B=%b",G,B);
    G=4'B1000;#10;
    $display("G=%b B=%b",G,B);
    G=4'B1001;#10;
    $display("G=%b B=%b",G,B);
    G=4'B1010;#10;
    $display("G=%b B=%b",G,B);
    G=4'B1011;#10;
    $display("G=%b B=%b",G,B);
    G=4'B1100;#10;
    $display("G=%b B=%b",G,B);
    G=4'B1101;#10;
    $display("G=%b B=%b",G,B);
    G=4'B1110;#10;
    $display("G=%b B=%b",G,B);
    G=4'B1111;#10;
    $display("G=%b B=%b",G,B);
end
endmodule