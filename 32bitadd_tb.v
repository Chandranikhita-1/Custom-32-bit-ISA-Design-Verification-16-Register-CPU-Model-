`timescale 1ns / 1ps

module fa_tb();
reg [31:0] a;
reg [31:0] b;
reg cin;
wire [31:0] sum;
wire cout;
wire Z;
wire V;
wire C;

fa ins(.a(a),.b(b), .cin(cin), .sum(sum), .cout(cout), .Z(Z), .V(V), .C(C));
initial begin
a=32'b0101010101010101111111111101111;
b=32'b10101110111101010111011101101101;
cin=0;
$display("sum =%b, cout=%b", sum, cout);
$display("zero flag =%b, overflow flag =%b,  carry flag=%b", Z,V,C);
#10
$stop;
end
endmodule
