module BPSK_Modulator(in, out);
	
	input in;
	output reg signed [3:0] out;

	always@(*) begin
			if (in==1)
				begin
					out <= 1;

				end

			else
				begin
					out <= -1;
				end
		end
	
	


endmodule

module BPSK_Demodulator(in, out);
	
	
	input signed [31:0] in;
	output reg out;

	always@(*)
		begin
			if (in > 0)
				begin
					out <= 1'b1;

				end

			else
				begin
					out <= 1'b0;
				end
		end
	
	


endmodule
