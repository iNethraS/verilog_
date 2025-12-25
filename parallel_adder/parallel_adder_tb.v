module parallel_adder_tb();
reg [3:0] a,b;
reg cin;
wire [3:0] s;
wire cout;
parallel_adder uut(.a(a),.b(b),.cin(cin),.s(s),.cout(cout));
initial begin
    a=4'b0000;b=4'b1111;cin=1'b1;#10;
    $display("S=%b C=%b",s,cout);
    a=4'b1110;b=4'b1010;cin=1'b0;#10;
    $display("S=%b C=%b",s,cout);
    a=4'b0000;b=4'b0010;cin=1'b0;#10;
    $display("S=%b C=%b",s,cout);
end
endmodule