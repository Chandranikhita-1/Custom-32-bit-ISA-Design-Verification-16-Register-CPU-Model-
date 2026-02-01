`timescale 1ns / 1ps

module sub(
  input wire [31:0] a,
  input wire [31:0] b,
  input cin,
  wire [31:0] diff,
  input clock,
  input reset,
  output reg Z,
  output reg U,
  output sub_underflow
  );

  wire [31:0] b_com;
  reg [31:0] diff_temp;
  integer i, temp;
  assign b_com = ~b+1;

  always @ (*)begin
    temp=cin;
  for(i=0;i<32;i=i+1)begin
  diff_temp[i]=a[i]^b_com[i]^temp;
  temp=((a[i]&b_com[i])|temp&(a[i]^b_com[i]));
  end

end
  assign diff=diff_temp;

  assign sub_underflow = ((~a[31]&b_com[31]&diff[31])|(a[31]&~b_com[31]&~diff[31]))?1'b1:1'b0;
  always@(*)begin
    if(reset)begin
      Z=1'b0;
      U=1'b0;
    end else begin
    Z= (diff==0)?1'b1:1'b0;
    U= sub_underflow;
    end

  end
endmodule
