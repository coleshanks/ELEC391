module BPSK_Modulator(in, out);

	input in;
	output reg signed [3:0] out;

	always@(*)
		begin

			if (in === 1'bx || in === 1'bz)
				begin
					out = {4{in}};
				end

			else if (in)
				begin
					out = {1'b0, {3{1'b1}}};

				end

			else
				begin
					out = {1'b1, 3'b0};
				end
		end
	
	


endmodule

module BPSK_Demodulator(in, out);
	
	`define INVALID 4'bxxxx
	`define HIGH_IMPD 4'bzzzz

	input signed [31:0] in;
	output reg out;
	
	wire signed [3:0] signal = in[3:0];

	always@(*)
		begin
			if ( signal === `INVALID ||  signal === `HIGH_IMPD)
				begin
					out  =  in[0];
				end
			else if ( signal > 0)
				begin
					out  =  1'b1;

				end

			else
				begin
					out  =  1'b0;
				end
		end
	
	


endmodule
