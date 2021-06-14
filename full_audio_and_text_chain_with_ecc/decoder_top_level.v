module decoder_top_level(reset,clk, en, en_2, in, out, ready);

	parameter in_data_width = 72;
	parameter out_data_width = 8;
	
	input clk, en, en_2,reset;
	output ready;
	
	input signed [in_data_width-1:0] in;
	output signed [out_data_width-1:0] out;
	
	wire   	err_corrected_sig;
	wire   	err_detected_sig;
	wire   	err_fatal_sig;
	wire 	[63:0]  q_sig;

	decoder	U2(.data(in),.err_corrected(err_corrected_sig),.err_detected(err_detected_sig),.err_fatal(err_fatal_sig),.q(q_sig));
	decoder_buffer U1(.reset(reset),.clk(clk), .en(en), .en_2(en_2), .in_data(q_sig), .out_data(out));
	
endmodule