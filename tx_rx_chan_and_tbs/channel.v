module channel(clk,reset,en,paths,data_in,data_out);

	input clk,reset,en;
	input [1:0] paths;
	input signed [31:0] data_in;
	output reg signed [31:0] data_out;

	reg signed [31:0] FIFO [0:63];
	reg [5:0] fifo_addr, counter;
	reg[5:0] state;
		


	

	reg [5:0] attenuation=12; ///left shift by 12 to devide by 4096, which is approximatly the attenuation at 100m at 900Mhz
	reg signed [31:0] two_path_data_out,path_1, path_2;

///COMBINATIONAL	


	always @(*)begin
		
		two_path_data_out=path_1+path_2;
		if(paths==1)begin
		
			data_out=(data_in>>>attenuation);///attenuates the input signal and send to output
		end

		if(paths==2)begin
		
			data_out=(two_path_data_out>>>attenuation); ///routes the two path signal tothe output if 2 path moe is selected.
		end

		
	end
////Sequential
	always @(posedge clk)begin

		if(reset==1)begin
	
			fifo_addr<=0;
			counter<=0;
			state<=1;

		end

		else begin
		
		    if(en==1)begin
			if(counter<11)begin
				counter<=counter+1;
				end	

				else begin
					counter<=0;
					case(state)

						1: begin ///load 60 samples into the fifo
							FIFO[fifo_addr]<=data_in;
							fifo_addr<=fifo_addr+1;
								if(fifo_addr>59)begin
									fifo_addr<=0;
									state<=2;
									end
				
							end

						2: begin
							path_2<=0.6*FIFO[fifo_addr+1];
							FIFO[fifo_addr+1]=data_in;
							path_1=0.8*data_in;	
								
								if(fifo_addr>58)begin
									fifo_addr=0;
								end
								else begin
									fifo_addr=fifo_addr+1;
								end

							end

		
						endcase
						//path1= 0.8*data_in;
						//FIFO[fifo_addr]=0.6*data_in;
				end

		    end
		end
	end


endmodule
