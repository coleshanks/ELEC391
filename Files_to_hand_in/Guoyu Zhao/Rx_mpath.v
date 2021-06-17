module Rx_mpath (clk, en, reset, data_in, gg_out, data_out );

	input clk, en, reset;
	input signed [31:0] data_in;
	input signed [31:0] gg_out;

	output reg signed [31:0] data_out ;

	reg flag;//
	reg signed [7:0] fifo_addr = 0;//
	reg  [5:0] counter, state;//
	reg [31:0] din; ///not actually used
	reg [31:0] mid_value;   // top of curve
	reg wren; ///not actually used
	wire signed [31:0] gg_out;

	reg signed [31:0] FIFO [0:60];

	
	mem_tx mem(
	.address(addr),
	.clock(clk),
	.data(din),
	.wren(wren),
	.q(gg_out));

always@(posedge clk) begin

	
	
	 if(flag) begin 
		if( data_in > 0) begin 
		data_out <= gg_out; end

 		else begin
		data_out <= (-1) * gg_out; end
 
	  end else begin
		data_out = 0;

		end
end

parameter wait_max 5'b00000
parameter output_max 5'b00001

always @(posedge clk)begin

		if(reset==1)begin
	
			fifo_addr<=0;
			counter<=0;
			state<=1;

		end

		else begin
		
		    if(en==1)begin
			if(counter<10)begin
				counter<=counter+1;
				end	

		else begin
					case(state)

						wait_max: begin
							if(en) begin
							if(counter_1 < 350) begin
								FIFO[fifo_addr]<=gg_out ;
								fifo_addr<=fifo_addr+1;
								state <= wait_max;end
							else begin
								state <= output_max; end
								end
						output_max: begin
								FIFO[fifo_addr+1]=gg_out;
										
								if(fifo_addr>58)begin
									fifo_addr=0;
								end
								else begin
									fifo_addr=fifo_addr+1;
								end

							end
							
					endcase

endmodule




/*always@(posedge clk) begin

		if(en)

						1: begin ///load 60 samples into the fifo
							FIFO[fifo_addr]<=gg_out ;
							fifo_addr<=fifo_addr+1;
								if(fifo_addr>59)begin
									flag <= 1;
									fifo_addr<=0;
									
									state<=2;
								end

 							end

						2: begin
							FIFO[fifo_addr+1]=gg_out;
										
							if(fifo_addr>58)begin
									fifo_addr=0;
								end
								else begin
									fifo_addr=fifo_addr+1;
								end

							end

		
						endcase
						
				end end
		end
	end


endmodule
*/

/*
module FIFO_SB (clk, en, reset, data_in, read_addr, data_out);
	input clk, en, reset;
	input signed [31:0] data_in;
	input [5:0]  read_addr;

	output reg signed [31:0] data_out;

	reg [31:0] FIFO [0:60];
	reg [3:0] state;
	assign data_out = FIFO[read_addr]; 

	parameter init = 4'b0000;
	parameter store = 4'b0001;
	parameter read = 4'b0010;


always@(posedge clk) begin

	if(!en) begin
	state <= init; end 
	else begin
	
	case(state)
	
		init: begin
			if(en) begin
			state <= store; end
			else begin 
			state <= init; end
			end

		store: begin
 			FIFO[counter] =  data_in;*/

module FIFObuffer( Clk, dataIn, RD, WR, dataOut, Rst);  

	input  Clk, RD, WR, Rst;
	input signed [31:0]   dataIn;
	output reg signed [31:0] dataOut; // internal registers 

	reg [3:0]  Count = 0; 

	reg signed [31:0] FIFO [0:60]; 

	reg [3:0]  readCounter = 0, writeCounter = 0; 


always @ (posedge Clk) begin
  	if (Rst) begin 

   	readCounter = 0; 
 
   	writeCounter = 0; 

 	 end 

 	 else if (RD ==1'b1 && Count!=0) begin 

  	 dataOut  = FIFO[readCounter]; 

   	readCounter = readCounter + 1; 

  	end 

 	 else if (WR == 1'b1 && Count < 16) begin
  	 FIFO[writeCounter]  = dataIn; 

   	writeCounter  = writeCounter + 1; 

  	end 
 

 if (writeCounter == 16) 
  writeCounter = 0; 

 else if (readCounter == 16) 
  readCounter = 0; 


	end 
endmodule

		

				












