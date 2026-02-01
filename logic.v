`timescale 1ns / 1ps



module logic(
  input wire [31:0] a,
  input wire [31:0] b,
  output wire [31:0] and_out,
  output wire [31:0] or_out,
  output wire [31:0] xor_out,
  output wire [31:0] not_outa,
  output wire [31:0] not_outb
  );

  assign and_out = a & b;
  assign or_out = a | b;
  assign xor_out = a ^ b;
  assign not_outa = ~a;
  assign not_outb = ~b;

endmodule

