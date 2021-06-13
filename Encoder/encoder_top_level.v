module encoder_top_level(en, in, q_sig, out);

	parameter n = 8;
	parameter in_data_width = 8;
	parameter q_sig_width = 64;
	parameter out_data_width = 72;
	
	input en;
	
	input signed [in_data_width-1:0] in;
	output signed [q_sig_width-1:0] q_sig;
	output signed [out_data_width-1:0] out;
	
	
	reg signed [in_data_width-1:0] fifo [0:n-1];
	reg signed [out_data_width-1:0] out_fifo = 0;
	
	encoder_buffer U1(.en(en), .in_data(in), .out_data(q_sig));
	encoder U2(.data(q_sig),.q(out));

endmodule