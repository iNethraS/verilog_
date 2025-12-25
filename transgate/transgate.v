module transgate (
    input wire A,       // Input signal
    input wire EN,      // Enable (control signal)
    output wire Y       // Output signal
);
wire EN_bar;
assign EN_bar = ~EN;
// Using CMOS-style transmission gate (NMOS + PMOS)
supply1 Vdd;
supply0 Gnd;

nmos (Y, A, EN);        // NMOS passes logic 0 well when EN = 1
pmos (Y, A, EN_bar);    // PMOS passes logic 1 well when EN_bar = 1

endmodule
