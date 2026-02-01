`timescale 1ns/1ps


module alu_tb;
    reg [4:0] alu_fun;
    reg [31:0] alu_a;
    reg [31:0] alu_b;
    //reg alu_cin;
    wire [31:0] alu_result;
    wire alu_Z;
    wire alu_V;
    wire alu_C;
    wire alu_U;
    //wire alu_cc; //For Comparisons
    //wire alu_cout;
    wire alu_over_under_flow;

    alu alu(
        .alu_fun(alu_fun),
        .alu_a(alu_a),
        .alu_b(alu_b),
        //.alu_cin(alu_cin),
        .alu_result(alu_result),
        .alu_Z(alu_Z),
        .alu_V(alu_V),
        .alu_C(alu_C),
        .alu_U(alu_U),
        //.alu_cc(alu_cc), //For Comparisons
        //.alu_cout(alu_cout),
        .alu_over_under_flow(alu_over_under_flow)
        );

    initial begin
        /*
        Max Values: -xxxxx and xxxxx
        */

        //Initialize inputs
        alu_a = 0;
        alu_b = 0;
        alu_fun = 0;

        // Apply test cases
        #10;
        alu_fun = 0;
        alu_a = 32'h00000001; alu_b = 32'h00000001; // 1 + 1 = 2
        #10;

        alu_fun = 0;
        alu_a = 100; alu_b = 60; //
        #10;

        alu_fun = 4;
        alu_a = 32'h000000aa; alu_b = 32'h00000034; // aa ^ 34 = 9e
        #10;

        alu_fun = 4;
        alu_a = 32'h00111111; alu_b = 32'h00000111; //111000
        #10;

        alu_fun = 6;
        alu_a = 32'h00000011; alu_b = 32'h00000000; // = 11
        #10;

        alu_fun = 6;
        alu_a = 32'h00000000; alu_b = 32'h00000000; // = 0
        #10;

        alu_fun = 7;
        alu_a = 32'h00000011; alu_b = 32'h00000000; // = 0
        #10;

        alu_fun = 7;
        alu_a = 32'h00000011; alu_b = 32'h00000011; // = 1
        #10;

        alu_fun = 8;
        alu_a = 32'h00000007; alu_b = 32'h00000003; // 7 - 3 = 4
        #10;

        alu_fun = 8;
        alu_a = 32'h00000003; alu_b = 32'h00000007; // 3 - 7 = -4
        #10;

        alu_fun = 10;
        alu_a = 32'h00000011; alu_b = 32'h00000022; // = 242
        #10;

        alu_fun = 10;
        alu_a = 32'h000000aa; alu_b = 32'hFFFFFFFC; // = 
        #10;
        
        $stop;
        
   end


endmodule
