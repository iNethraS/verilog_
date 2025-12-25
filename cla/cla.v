module cla (a,b,cin,s,cout);
input  [3:0] a,b;
input cin;
output [3:0] s;
output cout;
wire [3:0] C;
wire [3:0] P,G;

assign P[0]=a[0]^b[0];
assign G[0]=a[0]&b[0];
assign P[1]=a[1]^b[1];
assign G[1]=a[1]&b[1];
assign P[2]=a[2]^b[2];
assign G[2]=a[2]&b[2];
assign P[3]=a[3]^b[3];
assign G[3]=a[3]&b[3];

assign C[0]=cin;
assign C[1]=G[0]|(P[0]&cin);
assign C[2]=G[1]|(P[1]&G[0])|(P[1]&P[0]&cin);
assign C[3]=G[2]|(P[2]&G[1])|(P[2]&P[1]&G[0])|(P[2]&P[1]&P[0]&cin);

assign s=a^b^C;
assign cout=G[3]|(P[3]&G[2])|(P[3]&P[2]&G[1])|(P[3]&P[2]&P[1]&G[0])|(P[3]&P[2]&P[1]&P[0]&cin);

endmodule //cla