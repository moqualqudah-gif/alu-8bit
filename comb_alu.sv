// Moqu Alqudah

// TOTAL CELL AREA: 260.68um^2
// Critical path delay: 1.05ns

module alu(
   input signed [7:0] in0, in1,
   input [2:0] op,
   output logic signed [7:0] out);

   always_comb begin
      case(op)
         3'b000: out   = in0 + in1;
         3'b001: out   = in0 - in1;
         3'b010: out   = in0 & in1;
         3'b011: out   = in0 | in1;
         3'b100: out   = in0 ^ in1;
	 3'b101: out   = -in1;         
	 3'b110: out   = in0 * in1;
	 3'b111: out   = ~in0; // bitwise NOT of in0, flips all in0 bits
	 default: out  = 8'd0;
      endcase     
   end   
endmodule
