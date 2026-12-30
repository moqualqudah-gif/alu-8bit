// Moqu Alqudah

module test();

   // For ALU's input signals. The testbench will put values on
   // these signals.
   logic signed [7:0] testInput0, testInput1;
   logic [2:0]          opInput;

   // For ALU's output signal. The testbench will observe values
   // on this signal.
   logic signed [7:0] testOutput;

   // Instantiate the device under test.
   alu alu_inst(.in0(testInput0), .in1(testInput1), .out(testOutput), .op(opInput));

   // Now, use an initial block to tell testbench what to do.
   initial begin

      // Tell simulator to print a message everytime a signal changes values.
      // Note for the input and output we are printing the value as a decimal
      // and then in hex form e.g. 12 (0c)
      
      $monitor($time,,"in0 = %d (8'h%x), in1 = %d (8'h%x), op = 3'b%b, out = %d (8'h%x)", testInput0, testInput0, testInput1, testInput1, opInput, testOutput, testOutput);
   
      testInput0 = 1; 
      testInput1 = 0;
      opInput    = 0; // 1 + 0 = 1

      #1;
      testInput0 = 13;
      testInput1 = -4;
      opInput    = 0; // 13 + -4 = 9

      #1;
      testInput0 = 13;
      testInput1 = 4;
      opInput    = 0; // 13 + 4 = 17

      #1;
      testInput0 = 13;
      testInput1 = -7;
      opInput    = 1; // 13 - (-7) = 20

      #1;
      testInput0 = 8'b01110101;  
      testInput1 = 8'b11110000;
      opInput    = 2; // 01110101 & 11110000 = 01110000 (8'h70) 

      #1;
      opInput    = 3; // 01110101 | 11110000 = 11110101 (8'hf5) 

      #1;
      opInput    = 4; // 01110101 ^ 11110000 = 10000101 (8'h85) 

      #1;
      opInput    = 5; // -(-16) = 16 

      // ------ op0 ------- //
      #1;
      testInput0 = 127;
      testInput1 = 1;
      opInput    = 0; //127 + 1 = -128 (OVERFLOW)

      #1;
      testInput0 = -128;
      testInput1 = -1;
      opInput    = 0; //-128 +(-1) = 127 (OVERFLOW)

      #1;
      testInput0 = 5;
      testInput1 = -5;
      opInput    = 0; // 5 + (-5) = 0

// ------ op1 ------ //
      #1;
      testInput0 = 127;	
      testInput1 = -1;
      opInput    = 1; // 127 - (-1) = -128 (OVERFLOW)

      #1;
      testInput0 = 42;
      testInput1 = 42;
      opInput = 1; // 42 - 42 = 0

//------ op2 ------ //
      #1;
      testInput0 = -1 ;
      testInput1 = -1;
      opInput    = 2; // 11111111 & 11111111 = 11111111 (-1)

      #1;
      testInput0 = 8'b10101010;
      testInput1 = 8'b01010101;
      opInput    = 2; // 10101010 & 01010101 = 00000000 (0)

//------ op3 ------ //
      #1;
      testInput0 = 8'b10101010;
      testInput1 = 8'b01010101;
      opInput    = 3; // 10101010 | 01010101 = 11111111	(-1) 

      #1;
      testInput0 = 0;
      testInput1 = 0;
      opInput    = 3; // 00000000 | 00000000 = 00000000 (0)

// ------ op4 ------ //
      #1;
      testInput0 = 85;
      testInput1 = 85;
      opInput    = 4; // 01010101 ^ 01010101 = 00000000 (0)

      #1;
      testInput0 = 8'b10101010;
      testInput1 = 8'b01010101;
      opInput    = 4; // 10101010 ^ 01010101 = 11111111 (-1)

// ------ op5 ------ //

      #1;
      testInput0 = 0;
      testInput1 = 110;
      opInput    = 5; // -(110) = -110 (01101110 -> 10010010)

      #1;
      testInput0 = 0;
      testInput1 = -128;
      opInput    = 5; // -(-128) = -128 (OVERFLOW)

// ------ op6 ------ //

      #1;
      testInput0 = 87;
      testInput1 = -21;
      opInput    = 6; // 87 * -21 = -1827, low 8 bits = 11011101 = -35 (8'hdd)

      #1;
      testInput0 = 16;
      testInput1 = 16;
      opInput    = 6; // 16 * 16 = 256 low 8 bits = 00000000 = 0

      #1;
      testInput0 = 5;
      testInput1 = 5;
      opInput    = 6; // 5 * 5 = 25

// ------ op7 ------ //

      #1;
      testInput0 = 0;
      testInput1 = 0;
      opInput    = 7; // ~00000000 = 11111111 (-1)

      #1;
      testInput0 = 8'b00001111;
      testInput1 = 0;
      opInput    = 7; // ~00001111 = 11110000 (-16)

      #1;
      testInput0 = -1;
      testInput1 = 0;
      opInput    = 7; // ~11111111 = 00000000 (0)




      #1;
      $finish; // End simulation
   end

endmodule
