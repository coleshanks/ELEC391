module final_demo_txt (CLOCK_50,  KEY,SW,LEDR, flag, count, state);

	input CLOCK_50;
	input [1:0] KEY;
	output reg [2:0] LEDR;
	input [4:0] SW;
	
	///signal tap signals
	
	output reg flag;
	output reg [15:0] count=0;
	output reg [2:0] state;
	
	
	
	// Local wires.

	

	/////////////////////////////////
	// Your code goes here 
	/////////////////////////////////

	
	reg en_encode, en_2_decode, en_chan, en_rx, en_rx_desrl;
	wire[3:0] data_in_tx,out_mod;
	wire[31:0] data_out_tx, data_out_chan, data_in_chan,data_in_rx;
	wire [1:0] paths;
	wire signed [31:0] data_out_rx,in_demod;
	
	wire  en_tx, in_mod,out_demod,data_in_rx_buffer
		,clk,data_in_present_tx_srl,data_out_tx_srl,data_out_present_tx_srl,out_present_encode,en_decode,ready_decode,data_in_rx_desrl, data_out_present_rx_desrl,reset;
	wire [7:0]   out_decode;
	
	wire [71:0] out_encode, data_in_tx_srl,in_decode,data_out_rx_desrl;
	integer state2,count2;
	reg [11:0] src_address;
	reg [11:0] sink_address;
	reg [7:0] src_data,sink_data;
	reg [7:0] in_encode;
	reg wren_src,wren_sink;
	wire [7:0] q_src, q_sink;
	

	//reg signed [23:0] audio_test_mem [0:63];////24-bit "audio samples" used to test compression and ECC

encoder_top_level #(.in_data_width(8),.q_sig_width(64),.out_data_width(72)) encode (.reset(reset),.clk(clk),.en(flag), .in(in_encode), .out(out_encode),.ready(out_present_encode));


decoder_top_level #(.in_data_width(72),.out_data_width(8)) decode (.reset(reset),.clk(clk), .en(en_decode), .en_2(flag), .in(in_decode), .out(out_decode), .ready(ready_decode));

	


b72_to_serial tx_srl(.clk(clk),.reset(reset), .data_in(data_in_tx_srl), .data_out(data_out_tx_srl), .data_in_present(data_in_present_tx_srl), .data_out_present(data_out_present_tx_srl));
	
serial_to_72b rx_desrl(.clk(clk), .reset(reset), .data_in(data_in_rx_desrl), .data_out(data_out_rx_desrl), .en(en_rx_desrl), .data_out_present(data_out_present_rx_desrl));
		
		
	


rx rx(.clk(clk),.data_in(data_in_rx),.sample_out(data_out_rx),.en(en_rx),.reset(reset),.paths(paths));
channel chan(.clk(clk),.reset(reset),.en(en_chan),.paths(paths),.data_in(data_in_chan),.data_out(data_out_chan));
tx tx (.clk(clk),.data_in(data_in_tx),.data_out(data_out_tx),.en(en_tx),.reset(reset));



BPSK_Modulator mod(.in(in_mod), .out(out_mod));
BPSK_Demodulator demod(.in(in_demod),.out(out_demod));



source src(.address(src_address),.clock(clk),.data(src_data),.wren(wren_src),.q(q_src));
sink sink(.address(sink_address),.clock(clk),.data(sink_data),.wren(wren_sink),.q(q_sink));
	

assign reset=~KEY[0];
assign clk=CLOCK_50;
assign paths=2;


	

assign in_decode=data_out_rx_desrl;
assign en_decode=data_out_present_rx_desrl;


assign 	data_in_present_tx_srl=out_present_encode;
//assign in_encode=comp_out;
assign data_in_tx_srl=out_encode;
assign data_in_rx_desrl=out_demod;
assign in_demod=data_out_rx;	
assign in_mod=data_out_tx_srl;	
assign data_in_tx=out_mod;
//assign en_rx_desrl=data_out_present_tx_srl;
//assign en_rx=data_out_present_tx_srl;	
//assign en_chan=data_out_present_tx_srl;	
assign en_tx=data_out_present_tx_srl;	

assign data_in_chan=data_out_tx;
assign data_in_rx=data_out_chan;



always @(posedge clk)begin ////syncronize tx/cha/rx enables
	
	if(reset==1)begin
		state2<=1;
		en_chan<=0;
		en_rx<=0;
		en_rx_desrl<=0;
		count2<=0;
		end
	
	else begin	

		case(state2)



		1:begin
			if(data_out_present_tx_srl)begin
				en_chan<=1;
				en_rx<=1;///
				state2<=2;
				
			end
		end
		
		2: begin

			if(count2<599)begin
				count2<= count2+1;
			end

			else begin
				count2<=0;
				///
				en_rx_desrl<=1;
				state2<=3;
			end

		end

		3: begin
			if(count2<43199)begin
				count2<= count2+1;
			end

			else begin
				count2<=0;
				en_chan<=0;
				en_rx<=0;
				en_rx_desrl<=0;
				state2<=1;
			end
			
			
			end

		4: begin

			if (count2<599) begin
				count2<= count2+1;
			end

			else begin
				count2<=0;
				en_rx<=0;
				en_rx_desrl<=0;
				state2<=1;
			end

			end

		
		endcase


		end
	end




always@(*)begin

	
 ////text
		//LEDR[0]=1;
		in_encode=q_src;
		sink_data=out_decode;
	
	

end




always @(posedge clk) begin
	
	
			if(reset==1)begin
			
				count<=0;
				state<=1;
				flag<=0;
				src_address=0;
				sink_address=-16;	
				wren_src<=0;
				wren_sink<=0;
			
			end
			
			
			
			else begin

			
					case(state)
					
						1: begin
							
							
							
							
								if(KEY[1]==1)begin	
								//	LEDR[1]=1;
									flag<=1;
									wren_sink<=1;
									state<=2;	
								end						
							
						end

							
						
						2: begin

							
							 ////text
									flag<=0;
									wren_sink<=0;
									src_address<=src_address+1;	
									sink_address<=sink_address+1;
									state<=3;	
								

						
						end
						
						3: begin
							if(src_address<4095)begin

								if(count<6250)begin
								 count<=count+1;
								end

								else begin
									flag<=1;
									wren_sink<=1;
									state<=2;
									count<=0;
								end
							end
						end
					
					
					
					endcase
			
			
			
			
			
			
			end
			
				
	
	end

////////





	
	
	
	
	

	
	

endmodule


