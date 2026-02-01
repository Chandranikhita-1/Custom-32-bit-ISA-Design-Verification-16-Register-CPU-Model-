module sub_tb();
reg [31:0] a;
reg [31:0] b;
reg cin;
wire [31:0] diff;
wire Z;
wire U;

//instantiation
sub ins2(.a(a), .b(b), .cin(cin), .diff(diff), .Z(Z), .U(U));

initial begin
a = 32'b0; // -1
b = 32'b0; // -2
cin=0;
$display("difference =%b" ,diff);
$display("zero flag =%b,  underflow flag=%b", Z,U);
#10
a = 32'b111; // 
b = 32'b110; //
cin=0;
$display("difference =%d", diff);
$display("zero flag =%b,  underflow flag=%b", Z,U);
#10
a=32'd10;
b=32'd12;
cin=0;
$display("difference =%d", diff);
$display("zero flag =%b, underflow flag=%b", Z,U);
#10
a = 32'd10;  // 10
b = 32'd5; // -5 (represented in two's complement)
cin = 0;
#10; 
$display("difference =%d", diff);
$display("zero flag =%b, underflow flag=%b", Z,U);
#10
$finish;
end
endmodule
