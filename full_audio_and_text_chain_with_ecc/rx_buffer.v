module rx_buffer(clk, reset, data_in, data_out, en, data_out_present);
	
	input clk, en,reset;
	input  data_in;
	output reg data_out_present;
	output reg signed [0:7] data_out;
	reg signed [7:0] state;
	reg [10:0] count_out,shift_count;
	reg sample_2 ,sample_3,sample_4, sample_5, sample_6 ,sample_7,sample_8;
	
	always@(posedge clk)begin

		if(reset==1)begin
			data_out_present<=0;
			data_out<=0;
			sample_2<=0; 
			sample_3<=0; 
			sample_4<=0;
			sample_5<=0;
			sample_6<=0;
			sample_7<=0; 
			sample_8<=0;
			state<=1;
			shift_count<=0;
			count_out<=0;
		end

		else begin
		
			
			case(state)


				1: begin///dealy by 660 clock cycles

					data_out_present<=0;

					
						
						if(en==1) begin
							state<=2;
						end

				end

				2: begin

					if((count_out<659))begin
							count_out=count_out+1;					
						end

					else begin
						if(shift_count<7) begin
							sample_2<=(data_in);////*4096
							sample_3<=sample_2;
							sample_4<=sample_3;
							sample_5<=sample_4;
							sample_6<=sample_5;
							sample_7<=sample_6;
							sample_8<=sample_7;
							shift_count=shift_count+1;
							count_out<=0;
							end

							else begin
					
							data_out<= {data_in,sample_2 ,sample_3,sample_4, sample_5, sample_6 ,sample_7,sample_8};
							data_out_present<=1;
							shift_count=0;
							count_out<=0;
							state<=1;
							end
					end
				end


			endcase
			
	

			

		end






	end
	

	

endmodule
