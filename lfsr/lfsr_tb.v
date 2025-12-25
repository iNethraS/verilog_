module lfsr_tb();
reg clk=0;
wire [7:0] LFSR;

lfsr uut (.clk(clk),.LFSR(LFSR));
always #5 clk = ~clk;
initial begin
$monitor("LFSR=",LFSR);
#40;
$finish;
end
endmodule