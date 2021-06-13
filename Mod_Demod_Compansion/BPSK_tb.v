module BPSK_tb();

	reg clk, in;
	wire [31:0] out;
	wire out_demod;
	wire [31:0] in_demod;
	
/*
	BPSK_Modulator DUT(.clk(clk), .in(in), .out(out));
	

	initial
		begin
			in = 1'b0;

			repeat(10)
				begin
					clk = 1; #5;
					clk = 0; #5;
					in = ~in;
				end
		end
*/


	BPSK_Demodulator DUT(.clk(clk), .in(in), .out(out));
	

	initial
		begin
			in = {31{1'b1}};

			repeat(10)
				begin
					clk = 1; #5;
					clk = 0; #5;
					in = ~in;
				end
		end



endmodule
