`timescale 1ns / 1ps

//Multiplication Module

module multiplication(
    input  [31:0] mult_a,       // 32-bit signed multiplicand
    input  [31:0] mult_b,       // 32-bit signed multiplier
    output reg [31:0] mult_product,  // 32-bit signed product output
    output reg mult_overflow         // Overflow flag
);

reg [63:0] multiplicand;   // Extended multiplicand to 64 bits
reg [63:0] multiplier;     // Extended multiplier to 64 bits
reg [63:0] result;         // 64-bit result for accumulation
reg signed [31:0] a_abs, b_abs; // Absolute values of a and b
reg a_sign, b_sign;        // Sign bits of a and b
reg signed [63:0] signed_result; // Final signed result
integer i;                 // Loop index for shifting

always @(*) begin
    // Initialize variables
    a_sign = mult_a[31];  // Extract the sign bit of multiplicand
    b_sign = mult_b[31];  // Extract the sign bit of multiplier

    // Take the absolute values of a and b (convert from 2's complement to positive)
    a_abs = a_sign ? (~mult_a + 1) : mult_a;  // 2's complement negation if negative
    b_abs = b_sign ? (~mult_b + 1) : mult_b;  // 2's complement negation if negative

    multiplicand = {32'b0, a_abs};  // Extend multiplicand to 64 bits
    multiplier = {32'b0, b_abs};    // Extend multiplier to 64 bits
    result = 64'b0;                 // Clear result register
    mult_overflow = 1'b0;                // Initialize overflow flag

    // Shift-and-add multiplication algorithm (positive values)
    for (i = 0; i < 32; i = i + 1) begin
        if (multiplier[0] == 1'b1) begin
            result = result + multiplicand; // Add multiplicand if LSB of multiplier is 1
        end

        multiplicand = multiplicand << 1;  // Shift multiplicand left by 1
        multiplier = multiplier >> 1;      // Shift multiplier right by 1
    end
    
    // If the signs of a and b are different, negate the result
    signed_result = (a_sign ^ b_sign) ? (~result + 1) : result;  // 2's complement negation

    // Assign the lower 32 bits of the signed result to the product
    mult_product = signed_result[31:0];

    // Overflow detection: Check if the upper 32 bits contain valid sign extension
    if (signed_result[63:32] != {32{signed_result[31]}}) begin
        mult_overflow = 1'b1;  // Set overflow flag if the upper 32 bits are not sign-extended
    end
end
    
endmodule
