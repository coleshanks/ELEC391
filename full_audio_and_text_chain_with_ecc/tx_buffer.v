module tx_buffer(clk,reset, data_in, data_out, data_in_present, data_out_present);
	
	input clk, data_in_present,reset;
	input [7:0] data_in;
	output reg data_out,data_out_present;
	
	

	reg [5:0] r_addr,w_addr,state,section,byte_count_1,byte_count_2,bit_count;
	reg [11:0] clk_count;
	wire [7:0] dout;
	
	

mem_2 buff(
	.clock(clk),
	.data(data_in),
	.rdaddress(r_addr),
	.wraddress(w_addr),
	.wren(data_in_present),
	.q(dout));

always@(posedge clk)begin


	if(reset==1)begin
		r_addr<=0;
		w_addr<=0;
		state<=2;
		byte_count_1<=0;
		byte_count_2<=0;
		bit_count<=0;
		data_out<=0;
		data_out_present<=0;
		clk_count<=0;

	end
	
	else begin

		case(state)
		
		1:begin
			if(data_in_present)begin
				byte_count_1<=1;

				
					
					r_addr<=0;
					data_out<=dout[bit_count];
					bit_count<=bit_count+1;
					data_out_present=1;
					state<=2;
				

			end

		

		end


		2:begin
			/////write data section
			if(data_in_present==1)begin
				byte_count_1<=1;
					
					state<=10;
					//data_out_present=1; 
					
				
			end

			////read data section
			if((clk_count<(659)) && (byte_count_1==1) )begin  ///11 clk cycle delay before next bit is outputted
						clk_count<=clk_count+1;
						data_out_present=1; 
						data_out<=dout[bit_count];
						//w_addr<=1;
					end

					else begin
				
						if((bit_count<7) )begin ///change output to next bit
							if((byte_count_1==1))begin
								bit_count<=bit_count+1; 
								clk_count<=0;

							end
						end

						else begin ///when all bits in a byte have been sent
							clk_count=0;
							bit_count=0;
							byte_count_1<=0;
							//r_addr<=1;
							
							state<=3;						end
				
					end
			
			

		end

		

		3:begin///wait one clock to turn off output signal present 
			data_out_present=0;
			state<=2;
			

		end	

		4: begin

			end

		10:begin ////delay for stored byte to come out of memory output
			state<=2;

			end
	
		endcase

		
	end
end

	

endmodule
