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
    		#1 clk = ~clk;
    		end
		end
	
		initial begin
		repeat(4) begin
		#11;
		in = 71'd1628943027582645237;
		en = 1;
		#1;
		en = 0;
		#41;
		en_2 = 1;
		#1;
		en_2 = 0;
		#41;
		en_2 = 1;
		#1;
		en_2 = 0;
		#41;
		en_2 = 1;
		#1;
		en_2 = 0;
		#41;
		en_2 = 1;
		#1;
		en_2 = 0;
		#41;
		en_2 = 1;
		#1;
		en_2 = 0;
		#41;
		en_2 = 1;
		#1;
		en_2 = 0;
		#41;
		en_2 = 1;
		#1;
		en_2 = 0;
		#41;
		en_2 = 1;
		#1;
		en_2 = 0;
		#41;
		en_2 = 1;
		#1;
		en_2 = 0;
		#101;
		in = 71'd5314821895642831357;
		en = 1;
		#1;
		en = 0;
		#41;
		en_2 = 1;
		#1;
		en_2 = 0;
		#41;
		en_2 = 1;
		#1;
		en_2 = 0;
		#41;
		en_2 = 1;
		#1;
		en_2 = 0;
		#41;
		en_2 = 1;
		#1;
		en_2 = 0;
		#41;
		en_2 = 1;
		#1;
		en_2 = 0;
		#41;
		en_2 = 1;
		#1;
		en_2 = 0;
		#41;
		en_2 = 1;
		#1;
		en_2 = 0;
		#41;
		en_2 = 1;
		#1;
		en_2 = 0;
		#41;
		en_2 = 1;
		#1;
		en_2 = 0;
		#101;
		end
	end
endmodule