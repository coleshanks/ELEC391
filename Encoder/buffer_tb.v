`timescale 1 ps / 1 ps
module buffer_tb();

	reg en;
	//reg en_2;
	//reg clk;
	reg [7:0] in;
	wire [63:0] out;
	//wire [7:0] count;
	
	//buffer DUT(.en(en), .in_data(in), .out_data(out));
	encoder_buffer DUT(.en(en), .in_data(in), .out_data(out));
	//decoder_buffer DUT(.en(en), .en_2(en_2), .in_data(in), .out_data(out));
	
	/*initial begin 
		en = 0;
    		forever begin 
    		#10 en = ~en;
    		end
		end*/
	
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