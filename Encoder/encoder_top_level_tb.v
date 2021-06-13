`timescale 1 ps / 1 ps
module encoder_top_level_tb();

	reg clk, en;
	reg [7:0] in;
	//wire [63:0] q_sig;
	wire [71:0] out;
	//wire [2:0] count;
	wire ready;
	
	encoder_top_level DUT(.clk(clk), .en(en), .in(in), .out(out), .ready(ready));
	
		initial begin
		repeat(4) begin
		#10;
		in = 5;
		#100;
		en = 1;
		#10;
		en = 0;
		#100;
		in = 31;
		#100;
		en = 1;
		#10;
		en = 0;
		#100;
		in = 41;
		#100;
		en = 1;
		#10;
		en = 0;
		#100;
		in = 65;
		#100;
		en = 1;
		#10;
		en = 0;
		#100;
		in = 87;
		#100;
		en = 1;
		#10;
		en = 0;
		#100;
		in = 81;
		#100;
		en = 1;
		#10;
		en = 0;
		#100;
		in = 14;
		#100;
		en = 1;
		#10;
		en = 0;
		#100;
		in = 16;
		#100;
		en = 1;
		#10;
		en = 65;
		#100;
		#40;
		end
	end

endmodule