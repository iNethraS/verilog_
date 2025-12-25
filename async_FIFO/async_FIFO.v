module async_FIFO (clk_wr,clk_rd,RST,dataIn,EN,RD,WR,dataOut,empty,full);
input clk_wr,clk_rd,RST;
input [31:0] dataIn;
input EN,RD,WR;
output reg [31:0] dataOut;
output reg empty,full;
reg [31:0] mem [31:0];
reg [4:0]f=5'd0;
reg [4:0]r=5'd0;

//writing data clock 
always @(posedge clk_wr) begin
    if (RST) begin
        r<=0;//both the pointers are at 0 index 
        full<=0;
        empty<=1;
    end
    if (EN) begin
        if (WR && !full) begin
            mem[r]<=dataIn;//fill the data at the rear
            r<=r+1;//increment the rear 
	        empty<=0;
                if (r==31) begin //check the rear
                    full<=1;//set the status that memory is full 
                end
        end
    end
end
//uh reading now  
always @(posedge clk_rd) begin
    if (RST) begin
        f<=0;
        empty<=1;
    end
    if(EN)begin
        if (RD && !empty) begin
                dataOut<=mem[f];//read the data 
                f<=f+1;//increment the front 
                if (f==31) begin //check the front
                    empty<=1;//set the status that memory is empty 
                end
        end
    end
end
endmodule 