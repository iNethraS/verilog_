module alu2_tb();
reg [3:0] a,b;
reg [2:0] code;
wire [7:0] aluout;

alu2 uut(.a(a),.b(b),.code(code),.aluout(aluout));

initial begin
    a=4'b1100;b=4'b1011;
    code=3'd0;#10;
    $display("a=%b b=%b out=%b",a,b,aluout);
    code=3'd1;#10;
    $display("a=%b b=%b out=%b",a,b,aluout);
    code=3'd2;#10;
    $display("a=%b b=%b out=%b",a,b,aluout);
    code=3'd3;#10;
    $display("a=%b b=%b out=%b",a,b,aluout);
    code=3'd4;#10;
    $display("a=%b b=%b out=%b",a,b,aluout);
    code=3'd5;#10;
    $display("a=%b b=%b out=%b",a,b,aluout);
    code=3'd6;#10;
    $display("a=%b b=%b out=%b",a,b,aluout);
    code=3'd7;#10;
    $display("a=%b b=%b out=%b",a,b,aluout);
end
endmodule