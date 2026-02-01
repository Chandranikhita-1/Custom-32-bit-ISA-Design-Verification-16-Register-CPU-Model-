`timescale 1ns / 1ps

module part_three_tb;

    // Clock signal
    reg clk;

    // Instantiate the DUT (Device Under Test)
    part_three uut (
        .clk(clk)
    );

    // Clock generation
    initial begin
        clk = 0;                  // Initialize clock to 0
        forever #1 clk = ~clk;     // Toggle clock every 5ns, period is 10ns (100 MHz)
    end

    initial begin
        // Monitor important signals (you can modify which signals to display)
        $monitor("Time: %0t | PC: %d | SP: %d | CC: %b | GPR[0]: %d | GPR[1]: %d | GPR[2]: %d | GPR[3]: %d | GPR[4]: %d | GPR[5]: %d | GPR[6]: %d | GPR[7]: %d | GPR[8]: %d | GPR[9]: %d | GPR[10]: %d | GPR[11]: %d | GPR[12]: %d | GPR[13]: %d | GPR[14]: %d | GPR[15]: %d | Instruction: %b", 
            $time, uut.pc, uut.sp, uut.cc, uut.gpr[0], uut.gpr[1], uut.gpr[2], uut.gpr[3], uut.gpr[4], uut.gpr[5], uut.gpr[6], uut.gpr[7], uut.gpr[8], uut.gpr[9], uut.gpr[10], uut.gpr[11], uut.gpr[12], uut.gpr[13], uut.gpr[14], uut.gpr[15], 
            uut.instruction);

        // Run simulation for 2000ns
        #200;
        $finish;
    end

endmodule
