module ber_2(clk,reset,en,source,sink);

	input wire source,sink,reset,clk,en;
	reg [11:0] count=0;
	reg [3:0] state;
	reg signed [31:0] bits_counted,bits_wrong;
	reg src_delay1,src_delay2;
	wire src,snk;

	assign src=source;
	assign snk=sink;

always@(posedge clk)begin



	if(reset==1) begin

		state<=1;
		count<=0;
		bits_counted<=0;
		bits_wrong<=-1;

	end


	else begin

		if(en==1) begin
		case(state)

			1:begin

				if(count<599)begin
					count<=count+1;
				end

				else begin
					src_delay1<=src;
					src_delay2<=src_delay1;
					count<=0;
					state<=2;

				end
		

				end


			2: begin

				if(count<599)begin
					count<=count+1;
				end

				else begin
					src_delay1<=src;
					src_delay2<=src_delay1;
					count<=0;
					state<=3;

				end

				end


			3: begin

				if(count<599)begin
					count<=count+1;
				end

				else begin
					src_delay1<=src;
					src_delay2<=src_delay1;
					count<=0;
					state<=3;
					

						if(snk==src_delay2)begin
							bits_counted=bits_counted+1;
							end

						else begin

							bits_wrong<=bits_wrong+1;
							bits_counted=bits_counted+1;
							end
				
						
				end

			

				end

		endcase
		end
		

	end

	


end

	


endmodule
