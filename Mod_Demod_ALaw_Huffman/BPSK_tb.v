module BPSK_tb();


	`define INVALID 4'bxxxx
	`define HIGH_IMPD 4'bzzzz


	reg  in;
	wire [3:0] out;
	wire out_demod;
	reg [31:0] in_demod;
	

	BPSK_Modulator DUT(.in(in), .out(out));
	

	initial
		begin
			in = 1'b0;
			repeat(10)
				begin
					in = ~in; #5;
				end
			in = 1'bx;#5;
			in = 1'bz; #5;
		end




	/*BPSK_Demodulator DUT(.in(in_demod), .out(out_demod));
	

	initial
		begin
			in_demod = {{28{1'bx}}, {4'b1000} };

			repeat(10)
				begin
					in_demod = ~in_demod; #5;
				end
			in_demod = `INVALID; #5;
			in_demod = `HIGH_IMPD; #5;
			

		end

*/

endmodule
