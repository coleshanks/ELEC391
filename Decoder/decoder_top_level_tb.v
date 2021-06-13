`timescale 1 ps / 1 ps
module decoder_top_level_tb();

	reg clk, en, en_2;
	reg [71:0] in;
	wire [7:0] out;
	//wire [2:0] count;
	wire ready;
	
	decoder_top_level DUT(.clk(clk), .en(en), .en_2(en_2), .in(in), .out(out), .ready(ready));
	
		initial begin 
		clk = 0;
    		forever begin 
    		#10 clk = ~clk;
    		end
		end
	
		initial begin
		repeat(4) begin
		#10;
		en = 1;
		in = 71'd1628943027582645237;
		#10;
		en = 0;
		#30;
		en_2 = 1;
		#10;
		en_2 = 0;
		#10;
		en_2 = 1;
		#10;
		en_2 = 0;
		#10;
		en_2 = 1;
		#10;
		en_2 = 0;
		#10;
		en_2 = 1;
		#10;
		en_2 = 0;
		#10;
		en_2 = 1;
		#10;
		en_2 = 0;
		#10;
		en_2 = 1;
		#10;
		en_2 = 0;
		#10;
		en_2 = 1;
		#10;
		en_2 = 0;
		#10;
		en_2 = 1;
		#10;
		en_2 = 0;
		#30;
		en = 1;
		in = 71'd4328549517589645627;
		#10;
		en = 0;
		#30;
		en_2 = 1;
		#10;
		en_2 = 0;
		#10;
		en_2 = 1;
		#10;
		en_2 = 0;
		#10;
		en_2 = 1;
		#10;
		en_2 = 0;
		#10;
		en_2 = 1;
		#10;
		en_2 = 0;
		#10;
		en_2 = 1;
		#10;
		en_2 = 0;
		#10;
		en_2 = 1;
		#10;
		en_2 = 0;
		#10;
		en_2 = 1;
		#10;
		en_2 = 0;
		#10;
		en_2 = 1;
		#10;
		en_2 = 0;
		#40;
		end
	end

endmodule