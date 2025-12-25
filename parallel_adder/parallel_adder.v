module parallel_adder (a,b,cin,s,cout);
input cin;
input [3:0] a,b;
output [3:0]s;
output cout;
wire [3:1]c;
FA FA0(a[0],b[0],cin,s[0],c[1]);
FA FA1(a[1],b[1],c[1],s[1],c[2]);
FA FA2(a[2],b[2],c[2],s[2],c[3]);
FA FA3(a[3],b[3],c[3],s[3],cout);
endmodule //parallel_adder
module FA(a,b,cin,s,cout);
input a,b,cin;
output s,cout;
assign s=a^b^cin;
assign cout=(a&b)+(b&cin)+(a&cin);
endmodule