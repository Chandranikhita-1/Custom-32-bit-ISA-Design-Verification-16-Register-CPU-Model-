module logic_tb();
reg [31:0] a;
reg [31:0] b;
wire [31:0] and_out;
wire [31:0] or_out;
wire [31:0] xor_out;
wire [31:0] not_outa;
wire [31:0]not_outb;

logic ins(.a(a), .b(b), .and_out(and_out), .or_out(or_out), .xor_out(xor_out), .not_outa(not_outa), .not_outb(not_outb));
initial begin
#10
a=32'b101;
b=32'b110;
$display("The output of and gate is %b", and_out);
$display("The output of or gate is %b", or_out);
$display("The output of xor gate is %b", xor_out);
#10
a=32'b111;
b=32'b100;
$display("The complement of a is %0b", not_outa);
$display("The complement of b is %0b", not_outb);
#10
$stop;
end
endmodule
