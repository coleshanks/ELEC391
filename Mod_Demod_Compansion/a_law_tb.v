module a_law_tb();

	reg [23:0] in;
	wire [23:0] out;

	ELEC391_FPGA_top DUT(.in(in), .out_alaw(out));
	

	initial
		begin
			in = 24'd0; #5;

			repeat(100)
				begin
					in = in + 100000; #5;
				end
		end



endmodule
