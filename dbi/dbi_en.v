module dbi_encoder #(parameter N = 8) (
    input  wire [N-1:0] data_in,       
    input  wire [N-1:0] prev_data,     
    output reg  [N-1:0] data_out,      
    output reg  invert_flag    
);
    integer i;
    integer count_diff;

    always @(*) begin
        count_diff = 0;
        for (i = 0; i < N; i = i + 1) begin
            if (data_in[i] != prev_data[i])
                count_diff = count_diff + 1;
        end //can do using xor also 

        if (count_diff > (N/2)) begin
            data_out   = ~data_in;
            invert_flag = 1'b1;
        end
        else begin
            data_out   = data_in;
            invert_flag = 1'b0;
        end
    end
endmodule