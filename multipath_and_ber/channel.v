module channel(clk,reset,en,paths,data_in,data_out);

	input clk,reset,en;
	input [1:0] paths;
	input signed [31:0] data_in;
	output reg signed [31:0] data_out;

	reg signed [31:0] FIFO [0:63];
	reg [5:0] fifo_addr, counter;
	reg[5:0] state;
	wire signed [15:0] noise_out;
	wire noise_valid_out;
	reg unsigned [63:0] noise_energy, signal_energy,signal_energy_one;
	reg [11:0] energy_count;
	
	reg  signed [31:0] mag2 = 33'b01001100110011001100110011001100;///0.6
	reg  signed [31:0] mag1 = 33'b01100110011001100110011001100110;///0.8
	reg signed [31:0] path_1=0;
	reg signed [31:0] path_2=0;
	reg  signed[63:0] product_1=0;
	reg  signed [63:0] product_2=0;
	reg signed [31:0] product_1_trim=0;
	reg signed [31:0] product_2_trim=0;
	

	reg [5:0] attenuation=12; ///left shift by 12 to devide by 4096, which is approximatly the attenuation at 100m at 900Mhz
	reg signed [31:0] two_path_data_out;

////declare AWGN Module



gng #(
   .INIT_Z1(64'd5030521883283424767),
   .INIT_Z2(64'd18445829279364155008),
   .INIT_Z3(64'd18436106298727503359)
)
u_gng (.clk(clk),
    .rstn(~reset),
    .ce(en),
    .valid_out(noise_valid_out),
    .data_out(noise_out));

///COMBINATIONAL	


	always @(*)begin
		
		product_1=data_in*mag1;
		product_2=FIFO[fifo_addr+1]*mag2;
		product_1_trim=(product_1[63:34]<<<3);
		product_2_trim=(product_2[63:34]<<<3);

		two_path_data_out=path_1+path_2;
		if(paths==1)begin
		
			data_out=(noise_out)+(data_in>>>attenuation);///attenuates the input signal and send to output
		end

		if(paths==2)begin
		
			data_out=(noise_out>>>1)+(two_path_data_out>>>attenuation); ///routes the two path signal tothe output if 2 path moe is selected.
		end

		
	end
////Sequential
	always@(posedge clk) begin////calculate noise noise and signal energy

		if (en==1)begin

			if(energy_count<599)begin
				energy_count<=energy_count+1;
				signal_energy_one= (data_in>>>attenuation);
				noise_energy<= noise_energy+((noise_out>>>2)*(noise_out>>>2));
			 	signal_energy= signal_energy+(signal_energy_one*signal_energy_one);
				
			end
			
			else begin
				energy_count<=0;	
				noise_energy<=0;
				signal_energy<=0;

			end

		end


	end




	always @(posedge clk)begin

		if(reset==1)begin
	
			fifo_addr<=0;
			counter<=0;
			state<=1;

		end

		else begin
		
		    if(en==1)begin
			if(counter<9)begin ///clocks/sample -1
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
							path_2<=product_2_trim;////FIFO[fifo_addr+1]>>>1;
							FIFO[fifo_addr+1]=data_in;
							path_1=product_1_trim;	
								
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
