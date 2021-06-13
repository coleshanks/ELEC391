module encoder_buffer(clk, en, in_data, out_data, ready_flag);

	parameter n = 8;
	parameter in_data_width = 8;
	parameter out_data_width = 64;
	
	input clk, en;
	output reg ready_flag;
	
	input signed [in_data_width-1:0] in_data;
	output signed [out_data_width-1:0] out_data;
	
	reg [n-1:0] count = 0;
	
	reg signed [in_data_width-1:0] fifo [0:n-1];
	reg signed [out_data_width-1:0] out_fifo = 0;

	always@(posedge clk) begin
		if (en) begin
		
			fifo[count] = in_data;
			count = count + 1;
			ready_flag = 0;
			
				if (count == n) begin
				out_fifo = {fifo[7], fifo[6], fifo[5], fifo[4], fifo[3], fifo[2], fifo[1], fifo[0]};
				count = 0;
				ready_flag = 1;
				end
		end
	end
	
	assign out_data = out_fifo;
	
endmodule