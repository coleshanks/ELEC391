module transmitter (clk, reset, BPSK_out, BPSK_ready, transmitter_out, transmitter_ready);

	input clk, reset, BPSK_ready;
	input signed [3:0] BPSK_out;  // 1 / -1
	//input BPSK_ready;
	
	output reg signed [31:0] transmitter_out;
	output reg 		transmitter_ready;
	
	reg  signed 	[7:0]  addr = 0;
	reg 		[31:0] din;
	reg 		       wren;
	wire signed 	[31:0] gg;

	reg		[5:0]  counter;

	// a command is needed when transmitter starts to work

mem_tx mem(
	.address(addr),
	.clock(clk),
	.data(din),
	.wren(wren),
	.q(gg));

	
	always@(posedge clk) begin
	
		if (reset) begin
		transmitter_out = 17'b0;
		transmitter_ready = 1'b0;
		wren = 1'b0;
		addr = 8'b0; end

		else begin
		if(BPSK_ready) begin
			
			if(counter < 5'd11)begin
			counter <= counter +5'd1; end
			
			else begin
			transmitter_out = gg * BPSK_out;
			transmitter_ready = 1'b1;
		
			counter <= 5'b0;
			addr <= addr+1'b1;


			if(addr>58)begin
			addr<=0;end
			end
		

		end
		
	end
	
	end
	
endmodule 

	
	