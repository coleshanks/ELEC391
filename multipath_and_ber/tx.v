module tx (clk,data_in,data_out,en,reset);

	input clk,reset,en;
	input signed [3:0] data_in;
	output reg [31:0] data_out;
	
	reg signed [7:0] addr = 0;
	reg  [5:0] counter = 0;
	reg [31:0] din; ///not actually used
	reg wren; ///not actually used
	wire signed [31:0] dout;

mem_tx mem(
	.address(addr),
	.clock(clk),
	.data(din),
	.wren(wren),
	.q(dout));


always@( posedge clk)begin


	if(reset==1)begin
		data_out<=0;
		din<=0;
		wren<=0;
		addr<=0;
		
	end

	else begin
	    if(en==1) begin
		
		data_out<=data_in*dout;
		if(counter <9)begin////clockcycles/samples - 1
			counter<=counter+1;
		end
	
		else begin
			//data_out<= data_in*dout;
			counter<=0;
			addr<=addr+1'b1;

		if(addr>58)begin
			addr<=0;
		end

		end
	    end
	end
end





endmodule
