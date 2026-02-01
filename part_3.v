`timescale 1ns / 1ps

module part_three(
    input wire clk
);
    // Define general-purpose registers (gpr), memory, PC, SP, and condition codes
    reg [31:0] gpr[15:0];        // General purpose registers
    reg [31:0] mem[0:1023];      // Memory
    reg [31:0] pc;               // Program counter
    reg [31:0] sp;               // Stack pointer
    wire [2:0] cc;                // Condition codes (e.g., for branching)

    // Instruction decoding fields
    reg [31:0] instruction;      // Current instruction
    reg [5:0] opcode;            // Opcode
    reg [3:0] s1, s2, dt;        // Source and destination registers
    reg [4:0] func;              // Function field for ALU operations
    reg [13:0] offset;           // Offset or immediate value

    integer i;
    integer instruction_file;     // File handle
    reg [255:0] line;            // Buffer for each line of the file
    integer r;                   // Return value for read functions
    reg [31:0] val; //Value for reading the txt file
    
    // FSM States
    localparam FETCH = 3'b000,
               DECODE = 3'b001,
               EXECUTE = 3'b010,
               MEMORY_ACCESS = 3'b011,
               WRITEBACK = 3'b100;

    reg [2:0] state;             // Current state of the FSM
    
    //ALU values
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
   
    
    alu alu(//Initialize ALU
        .alu_fun(func),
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
        
        //Comparator Values
        reg [31:0] cmp_a;
        reg [31:0] cmp_b;
        
        cmp cmp(//Initialize Comparator
            .a(cmp_a),
            .b(cmp_b),
            .cc(cc)
            );
    

    // Initialize the program
    initial begin
        // Initialize PC and SP
        pc = 0;               // Program Counter
        sp = 1023;            // Stack Pointer

        // Initialize registers and memory with zero values
        for (i = 0; i < 16; i = i + 1)
            gpr[i] = 0;       // Initialize general-purpose registers
    
        for (i = 0; i < 1024; i = i + 1)
            mem[i] = 0;       // Initialize memory
            
            

        // Open the instruction file in read mode
        instruction_file = $fopen("C:\\Users\\jhutc\\Downloads\\instructions.txt", "r");
        if (instruction_file == 0) begin
            $display("Error: Could not open instructions.txt");
            $finish;
        end else begin
            $display("Reading instructions from 'instructions.txt'...");
        end

        // Read each line from the file and store it in memory
        i = 0;
        while (!$feof(instruction_file)) begin
            // Read a line from the file (each line represents a binary instruction)
            r = $fgets(line, instruction_file);
            if (r > 0) begin
                // Convert the line (binary string) into a 32-bit instruction and store it in memory
                r = $sscanf(line, "%b", mem[i]);
                $display("Instruction %0d: %b", i, mem[i]);
                i = i + 1;
            end
        end

        // Close the file after reading
        $fclose(instruction_file);
        $display("Finished reading instructions.");
        
        
        state = FETCH;
    end
    
    
    always @ (*) begin //Simple 2 input mux
        if (opcode == 6'b000001) begin
            alu_b = gpr[s2];
        end
        else if (opcode == 6'b001000) begin
            alu_b = offset;
        end
    end

    // Fetch, Decode, Execute, Memory Access, Writeback state machine
    always @(posedge clk) begin
        case (state)
            FETCH: begin
                if (pc < 1024) begin
                    fetch();         // Call fetch task
                    state <= DECODE; // Transition to DECODE stage
                end else begin
                    $display("Program Counter out of bounds.");
                end
            end

            DECODE: begin
                decode();        // Call decode task
                state <= EXECUTE; // Transition to EXECUTE stage
            end

            EXECUTE: begin
                execute();       // Call execute task
                state <= MEMORY_ACCESS; // Transition to MEMORY_ACCESS stage
            end

            MEMORY_ACCESS: begin
                memory_access(); // Call memory_access task
                state <= WRITEBACK; // Transition to WRITEBACK stage
            end

            WRITEBACK: begin
                writeback();      // Call writeback task
                state <= FETCH;   // Go back to FETCH stage for next instruction
            end

            default: state <= FETCH; // Default to FETCH state
        endcase
    end

    // Fetch stage: Fetch the instruction from memory at the current PC
    task fetch();
        begin
            instruction = mem[pc];  // Fetch instruction from memory at PC
            pc = pc + 2;            // Increment PC for the next instruction
        end
    endtask

    // Decode stage: Decode the fetched instruction into its components
    task decode();
        begin
            opcode = instruction[5:0];       // Opcode
            s1 = instruction[9:6];           // Source register 1
            s2 = instruction[13:10];         // Source register 2
            dt = instruction[17:14];         // Destination register
            func = instruction[22:18];       // Function (for ALU)
            offset = instruction[31:23];     // Offset or immediate value
            alu_a = gpr[s1];                // Get input for alu_a
            cmp_a = gpr[s1];                // Get input for cmp_a
            cmp_b = gpr[s2];                // Get input for cmp_b
        end
    endtask

    // Execute stage: Perform the operation based on the opcode and function
    task execute();
        begin
        
            case (opcode)
                6'b000001: // ALU Operations (ADD, SUB, etc.)
                    case (func)
                        5'b00000: gpr[dt] = alu_result;         // ADD
                        5'b00001: gpr[dt] = alu_result;         // SUB
                        5'b00010: gpr[dt] = alu_result;         // MUL
                        5'b00011: gpr[dt] = gpr[s1] & gpr[s2];  // AND
                        5'b00100: gpr[dt] = gpr[s1] | gpr[s2];  // OR
                        5'b00101: gpr[dt] = ~gpr[s1];           // NOT
                        default: gpr[dt] = 32'b0;               // Default (NOP)
                    endcase

                6'b000100: // JUMP
                    pc = gpr[s1];  // Jump to pc address in register s1

                6'b000101: // Conditional Jump
                    case (func) //Branch compares values in both registers if true jumps to desitnation register value else continues
                        5'b00000: begin
                            if (cc[0]) //If this statement true then do the jump branch else continue on
                                pc = gpr[dt];       //Equalto
                        end
                        
                        5'b00001: begin
                            if (cc[1])
                                pc = gpr[dt];        // Lessthan
                        end
                        
                        5'b00010: begin
                            if (cc[2])
                                pc = gpr[dt];         // LessthanEqualto
                        end
                        
                        default: gpr[dt] = 32'b0;               // Default (NOP)
                    endcase
                        
                6'b001000: //ALU with immediates
                    case(func)    //ALU
                        5'b00000: gpr[dt] = alu_result;         // ADD
                        5'b00001: gpr[dt] = alu_result;         // SUB
                        5'b00010: gpr[dt] = alu_result;         // MUL
                        5'b00011: gpr[dt] = gpr[s1] & offset;
                        5'b00100: gpr[dt] = gpr[s1] | offset;
                        5'b00101: gpr[dt] = ~gpr[s1];
                        default: gpr[dt] = 32'b0;
                    endcase

                default: ; // Default case for unsupported opcodes
            endcase
        end
    endtask

    // Memory stage: Perform memory access for LOAD and STORE instructions
    task memory_access();
        begin
            case (opcode)
                6'b000010: // LOAD
                    gpr[dt] = mem[gpr[s1] + offset];  // Load from memory into register

                6'b000011: // STORE
                    mem[gpr[s1] + offset] = gpr[s2];  // Store register value into memory

                default: ; // Other operations don't involve memory
            endcase
        end
    endtask

    // Writeback stage: Results are written back to registers in execute/memory phase
    task writeback();
        begin
            // Since all results (register or memory) are written directly in the
            // execute or memory stage, there is no explicit writeback task needed.
        end
    endtask
endmodule
