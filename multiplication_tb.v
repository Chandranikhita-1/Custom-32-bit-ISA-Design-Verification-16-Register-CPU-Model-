


module multiplication_tb;

    // Inputs
    reg [31:0] a;
    reg [31:0] b;

    // Outputs
    wire [31:0] product;
    wire overflow;

    // Instantiate the multiplier module
    multiplication mult (
        .mult_a(a),
        .mult_b(b),
        .mult_product(product),
        .mult_overflow(overflow)
    );

    // Test cases
    initial begin
        // Initialize Inputs
        a = 32'b0;
        b = 32'b0;

        // Monitor output changes
        $monitor("Time: %0d, a = %d, b = %d, product = %d, overflow = %b", $time, a, b, product, overflow);
        
        // Test 1: Positive * Positive (No overflow expected)
        #10 a = 32'd10; b = 32'd15; // 10 * 15 = 150
        #10;

        // Test 2: Negative * Positive (No overflow expected)
        #10 a = -32'd6; b = 32'd3;  // -6 * 3 = -18
        #10;

        // Test 3: Positive * Negative (No overflow expected)
        #10 a = 32'd7; b = -32'd4;  // 7 * -4 = -28
        #10;

        // Test 4: Negative * Negative (No overflow expected)
        #10 a = -32'd8; b = -32'd5; // -8 * -5 = 40
        #10;

        // Test 5: Large Positive * Large Positive (Overflow expected)
        #10 a = 32'd200000; b = 32'd200000; // Overflow: product exceeds 32-bit signed range
        #10;

        // Test 6: Small Negative * Large Negative (No overflow expected)
        #10 a = -32'd1; b = -32'd200000;  // -1 * -200000 = 200000
        #10;

        // Test 7: Large Negative * Large Positive (Overflow expected)
        #10 a = -32'd1000000; b = 32'd1000000; // Overflow: product exceeds 32-bit signed range
        #10;

        // Test 8: Multiply by 0 (No overflow expected)
        #10 a = 32'd0; b = 32'd123456;   // 0 * 123456 = 0
        #10;

        // Test 9: Max Positive * Max Positive (Overflow expected)
        #10 a = 32'h7FFFFFFF; b = 32'h7FFFFFFF; // Overflow: max positive 32-bit numbers
        #10;

        // Test 10: Max Negative * 1 (No overflow expected)
        #10 a = 32'h80000000; b = 32'd1;  // Min 32-bit signed * 1
        #10;

        // Stop the simulation
        $stop;
    end

endmodule
