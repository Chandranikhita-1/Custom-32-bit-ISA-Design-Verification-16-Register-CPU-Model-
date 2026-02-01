`timescale 1ns / 1ps

/*
* Module to put it all together for ALU
*/


module alu(
  input [4:0] alu_fun,
  input [31:0] alu_a, alu_b,
  output reg [31:0] alu_result,
  output alu_Z,
  output alu_V,
  output alu_C,
  output alu_U,
  //output alu_cc, //For Comparisons
  //output alu_cout,
  output alu_over_under_flow
);

wire [31:0] add_result;
wire [31:0] sub_result;
wire [31:0] mult_result;

//Initialize All hardware in ALU
fa fa( //32bitadd for addition
  .a(alu_a),
  .b(alu_b),
  .cin(0),
  .sum(add_result),
  .cout(alu_cout),
  .Z(alu_Z), //Sorry little confused what is purpose of Z, V, and C register
  .V(alu_V),
  .C(alu_C),
  .add_overflow(alu_over_under_flow)
);

sub sub( //Subtraction module
  .a(alu_a),
  .b(alu_b),
  .cin(0),
  .diff(sub_result),
  .Z(alu_Z),
  .U(alu_over_under_flow)
);

multiplication mult( //Multiplication module add to it and test it all together
  .mult_a(alu_a),
  .mult_b(alu_b),
  .mult_product(mult_result),
  .mult_overflow(alu_over_under_flow)
);

//Will have to change the numbers later
always@(*) begin
  case(alu_fun) //Chooses the output that we want
    5'b00000: alu_result = add_result; //ADD
    5'b00001: alu_result = sub_result; //SUB
    5'b00010: alu_result = mult_result; //MULT

    default: begin
      alu_result = 0;
    end
  endcase
end


endmodule
