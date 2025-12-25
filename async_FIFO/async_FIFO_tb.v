module async_FIFO_tb ();
reg EN,RD,WR;
reg clk_wr,clk_rd,RST;
reg [31:0] dataIn;
wire [31:0] dataOut;
wire empty,full;

async_FIFO uut(.clk_wr(clk_wr),.clk_rd(clk_rd),.RST(RST),.EN(EN),.RD(RD),.WR(WR),.empty(empty),.full(full),.dataIn(dataIn),.dataOut(dataOut)); 
initial begin
    clk_wr=0;
    forever #5 clk_wr=~clk_wr; 
end

initial begin
    clk_rd = 0;
    forever #10 clk_rd=~clk_rd; 
end  

initial begin
    $monitor("Time=%0t clk_wr=%b clk_rd=%b EN=%b WR=%b RD=%b dataIn=%d dataOut=%d\n",$time, clk_wr,clk_rd,EN, WR, RD, dataIn, dataOut);
    RST=1;
    WR=0;
    RD=0;
    #10;
    RST=0; EN=1;
    @(posedge clk_wr);
    WR=1;
    dataIn = 32'd11;
    @(posedge clk_wr);
    WR=0;
    #30;

    @(posedge clk_rd);
    RD=1;
    @(posedge clk_rd);
    RD=0;
    #10
    $finish;
end
endmodule 