///////////////////////////////////////////////////////////////////////////////
//
// 31-tap FIR filter, 8-bit signed data, 10-bit signed coefficients.
// ready is asserted whenever there is a new sample on the X input,
// the Y output should also be sampled at the same time.  Assumes at
// least 32 clocks between ready assertions.  Note that since the
// coefficients have been scaled by 2**10, so has the output (it's
// expanded from 8 bits to 18 bits).  To get an 8-bit result from the
// filter just divide by 2**10, ie, use Y[17:10].
//
///////////////////////////////////////////////////////////////////////////////

module fir31(
  input wire clock,reset,ready,
  input wire signed [7:0] x,
  input wire signed [9:0] coeff,
  output reg [4:0] index,
  output reg signed [17:0] y
);
      
   reg [4:0] offset;
   reg signed [7:0] sample [31:0];

   
   // for now just pass data through
   always @(posedge clock) begin
      //if (ready) y <= {x,10'd0};
      if (reset) begin
         y <= 17'd0;
         index <= 5'd0;
         offset <= 5'h1F;
         sample[0] <= 8'd0;
         sample[1] <= 8'd0;
         sample[2] <= 8'd0;
         sample[3] <= 8'd0;
         sample[4] <= 8'd0;
         sample[5] <= 8'd0;
         sample[6] <= 8'd0;
         sample[7] <= 8'd0;
         sample[8] <= 8'd0;
         sample[9] <= 8'd0;
         sample[10] <= 8'd0;
         sample[11] <= 8'd0;
         sample[12] <= 8'd0;
         sample[13] <= 8'd0;
         sample[14] <= 8'd0;
         sample[15] <= 8'd0;
         sample[16] <= 8'd0;
         sample[17] <= 8'd0;
         sample[18] <= 8'd0;
         sample[19] <= 8'd0;
         sample[20] <= 8'd0;
         sample[21] <= 8'd0;
         sample[22] <= 8'd0;
         sample[23] <= 8'd0;
         sample[24] <= 8'd0;
         sample[25] <= 8'd0;
         sample[26] <= 8'd0;
         sample[27] <= 8'd0;
         sample[28] <= 8'd0;
         sample[29] <= 8'd0;
         sample[30] <= 8'd0;
         sample[31] <= 8'd0;
      end else if (ready) begin
         y <= 17'd0;
         index <= 5'd0;
         offset <= offset + 1;
         sample[(offset + 1) & 5'h1F] <= x;
      end else if (index != 5'd31) begin
         y <= y + (sample[(offset-index) & 5'h1F] * coeff);
         index <= index + 1;
      end
   end
endmodule




///////////////////////////////////////////////////////////////////////////////
//
// Coefficients for a 31-tap low-pass FIR filter with 4.2kHz for a
// 8.4kHz sample rate. Scaled.
//
///////////////////////////////////////////////////////////////////////////////

module coeffskHz(
  input wire [4:0] index,
  output reg signed [9:0] coeff
);
  // tools will turn this into a 31x10 ROM
  always @(index)
    case (index)
      5'd0:  coeff = -10'sd2;
      5'd1:  coeff = 10'sd0;
      5'd2:  coeff = -10'sd3;
      5'd3:  coeff = 10'sd0;
      5'd4:  coeff = -10'sd7;
      5'd5:  coeff = 10'sd0;
      5'd6:  coeff = 10'sd14;
      5'd7:  coeff = 10'sd0;
      5'd8:  coeff = -10'sd27;
      5'd9:  coeff = 10'sd0;
      5'd10: coeff = 10'sd50;
      5'd11: coeff = 10'sd0;
      5'd12: coeff = -10'sd99;
      5'd13: coeff = 10'sd0;
      5'd14: coeff = 10'sd323;
      5'd15: coeff = 10'sd513;
      5'd16: coeff = 10'sd323;
      5'd17: coeff = 10'sd0;
      5'd18: coeff = -10'sd99;
      5'd19: coeff = 10'sd0;
      5'd20: coeff = 10'sd50;
      5'd21: coeff = 10'sd0;
      5'd22: coeff = -10'sd27;
      5'd23: coeff = 10'sd0;
      5'd24: coeff = 10'sd14;
      5'd25: coeff = 10'sd0;
      5'd26: coeff = -10'sd7;
      5'd27: coeff = 10'sd0;
      5'd28: coeff = 10'sd3;
      5'd29: coeff = 10'sd0;
      5'd30: coeff = -10'sd2;
      default: coeff = 10'hXXX;
    endcase
endmodule
