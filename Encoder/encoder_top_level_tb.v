`timescale 1 ps / 1 ps
module encoder_top_level_tb();

	reg en;
	reg [7:0] in;
	//wire [63:0] q_sig;
	wire [71:0] out;
	//wire [2:0] count;
	wire ready;
	
	encoder_top_level DUT(.en(en), .in(in), .out(out), .ready(ready));
	
		initial begin
	repeat(4) begin
		#10;
		en = 1;
		in = 5;
		#10;
		en = 0;
		#10;
		en = 1;
		in = 11;
		#10;
		en = 0;
		#10;
		en = 1;
		in = 23;
		#10;
		en = 0;
		#10;
		en = 1;
		in = 34;
		#10;
		en = 0;
		#10;
		en = 1;
		in = 56;
		#10;
		en = 0;
		#10;
		en = 1;
		in = 41;
		#10;
		en = 0;
		#10;
		en = 1;
		in = 76;
		#10;
		en = 0;
		#10;
		en = 1;
		in = 48;
		#10;
		en = 0;
		in = 8'dx;
		#40;
		en = 1;
		in = 51;
		#10;
		en = 0;
		#10;
		en = 1;
		in = 18;
		#10;
		en = 0;
		#10;
		en = 1;
		in = 29;
		#10;
		en = 0;
		#10;
		en = 1;
		in = 37;
		#10;
		en = 0;
		#10;
		en = 1;
		in = 26;
		#10;
		en = 0;
		#10;
		en = 1;
		in = 91;
		#10;
		en = 0;
		#10;
		en = 1;
		in = 36;
		#10;
		en = 0;
		#10;
		en = 1;
		in = 52;
		#10;
		en = 0;
		in = 8'dx;
		#40;
		end
	end

endmodule