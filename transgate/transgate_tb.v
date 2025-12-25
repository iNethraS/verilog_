module transgate_tb;
reg A, EN;
wire Y;
transgate uut (.A(A),.EN(EN),.Y(Y));

initial begin
    $display("A EN | Y");
    $monitor("%b  %b  | %b", A, EN, Y);
    A = 0; EN = 0; #10;
    A = 1; EN = 0; #10;
    A = 0; EN = 1; #10;
    A = 1; EN = 1; #10;

    $finish;
end

endmodule
