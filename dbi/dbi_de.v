module dbi_decoder #(parameter N = 8) (
    input  wire [N-1:0] data_in,      
    input  wire invert_flag,  
    output reg  [N-1:0] data_out      
);
    always @(*) begin
        if (invert_flag)
            data_out = ~data_in;
        else
            data_out = data_in;
    end
endmodule
