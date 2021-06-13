module decoder_buffer(en, en_2, in_data, out_data);

	parameter n = 8;
	parameter in_data_width = 64;
	parameter out_data_width = 8;
	
	input en, en_2;
	
	input signed [in_data_width-1:0] in_data;
	output signed [out_data_width-1:0] out_data;
	
	reg [n-1:0] count = 0;
	
	reg signed [out_data_width-1:0] fifo [0:n-1];
	reg signed [out_data_width-1:0] out_fifo = 0;

	always@(*) begin
		if (en) begin
		
		{fifo[7], fifo[6], fifo[5], fifo[4], fifo[3], fifo[2], fifo[1], fifo[0]} 
		= {in_data[63:56], in_data[55:48], in_data[47:40], in_data[39:32], 
		   in_data[31:24], in_data[23:16], in_data[15:8], in_data[7:0]};

		end
			
		if (en_2) begin
				out_fifo = fifo[count];
				count = count + 1;
					if (count == n + 1)
					count = 0;
			end
	end
	
	assign out_data = out_fifo;
	
endmodule