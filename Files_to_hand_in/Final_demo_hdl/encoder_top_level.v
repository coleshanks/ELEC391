module encoder_top_level(reset,clk,en, in, out, ready);

	parameter in_data_width = 8;
	parameter q_sig_width = 64;
	parameter out_data_width = 72;
	
	input en,reset;
	output ready;
	input clk;

	wire [q_sig_width-1:0] q_sig;
	input signed [in_data_width-1:0] in;
	output signed [out_data_width-1:0] out;
	
	encoder_buffer U1(.reset(reset),.clk(clk),.en(en), .in_data(in), .out_data(q_sig), .ready_flag(ready));
	encoder U2(.data(q_sig),.q(out));

endmodule