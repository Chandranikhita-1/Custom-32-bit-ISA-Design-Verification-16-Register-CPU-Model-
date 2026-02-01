`timescale 1ns / 1ps

module fa(
  input [31:0] a,
  input [31:0] b,
  input cin,
  output [31:0] sum,
  output reg cout,
  input clock,
  input reset,
  output reg Z,
  output reg V,
  output reg C,
  output add_overflow
);


reg [31:0] sum_temp;
reg [31:0]temp;
integer i;

always@(*)begin
  temp=cin;

  for(i=0;i<32;i=i+1)begin
    sum_temp[i]=a[i]^b[i]^temp;
    temp=((a[i]&b[i])|temp&(a[i]^b[i]));
  end

  cout=temp;
  end

assign sum=sum_temp;
assign add_overflow = ((~a[31]&~b[31]&sum[31])|(a[31]& b[31]&~sum[31]))?1'b1:1'b0;

always@(*)begin
  if(reset)begin
    Z=1'b0;
    V=1'b0;
    C=1'b0;
  end else begin
    Z= (sum==0)?1'b1:1'b0;
    V= add_overflow;
    C= (cout==0)?1'b0:1'b1;
  end
end
endmodule
