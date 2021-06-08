module BPSK_Modulator(clk, in, out);
	
	input in, clk;
	output reg signed [31:0] out;

	always@(posedge clk)
		begin
			if (in)
				begin
					out <= {1'b0, {31{1'b1}}};

				end

			else
				begin
					out <= {1'b1, 31'b0};
				end
		end
	
	


endmodule

module BPSK_Demodulator(clk, in, out);
	
	input clk;
	input signed [31:0] in;
	output reg out;

	always@(posedge clk)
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
