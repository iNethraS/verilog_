module tb_dbi;
    parameter N = 8;
    reg  [N-1:0] data_in, prev_data;
    wire [N-1:0] enc_data, dec_data;
    wire invert_flag;
    dbi_encoder #(N) u_enc (
    .data_in(data_in),
    .prev_data(prev_data),
    .data_out(enc_data),
    .invert_flag(invert_flag)
    );
    dbi_decoder #(N) u_dec (
        .data_in(enc_data),
        .invert_flag(invert_flag),
        .data_out(dec_data)
    );
    initial begin 
        prev_data = 8'h00;
        data_in = 8'h0F; #10;
        $display("In:%b Prev:%b Enc:%b Flag:%b Dec:%b", 
        data_in, prev_data, enc_data, invert_flag, dec_data);
        prev_data = enc_data;
        data_in = 8'hF0; #10;
        $display("In:%b Prev:%b Enc:%b Flag:%b Dec:%b", 
        data_in, prev_data, enc_data, invert_flag, dec_data);
        prev_data = enc_data;
        data_in = 8'hAA; #10;
        $display("In:%b Prev:%b Enc:%b Flag:%b Dec:%b", 
        data_in, prev_data, enc_data, invert_flag, dec_data);
        $finish;
    end

    initial begin
    $dumpfile("dbi.vcd");
    $dumpvars(0, tb_dbi);
    end
    
endmodule
