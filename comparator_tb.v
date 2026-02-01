module cmp_tb();
reg [31:0] a;
reg [31:0] b;
reg clock;
reg reset;
wire [2:0] cc;
//
cmp ins2(.a(a), .b(b), .clock(clock), .reset(reset), .cc(cc));
initial begin
#10
a=32'b111;
b=32'b101;
$display("eq=%b, le=%b, leq=%b", cc[0],cc[1],cc[2]);
#10
a=32'b0000;
b=32'b0000;
$display("eq=%b, le=%b, leq=%b", cc[0],cc[1],cc[2]);
#10
a=32'b0100;
b=32'b1000;
$display("eq=%b, le=%b, leq=%b", cc[0],cc[1],cc[2]);
#10
a=32'b0101;
b=32'b1000;
$display("eq=%b, le=%b, leq=%b", cc[0],cc[1],cc[2]);
$stop;
end
endmodule

