module ELEC391_FPGA_top(in, out_alaw);

	input [23:0] in;
	wire [7:0] out;
	output [23:0] out_alaw;


	a_law_compression compress(.in(in), .out(out));
	a_law_decompression decompress(.in(out), .out(out_alaw));


endmodule
