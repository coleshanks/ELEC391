module audio_top (CLOCK_50, CLOCK2_50, KEY, FPGA_I2C_SCLK, FPGA_I2C_SDAT, AUD_XCK, 
		        AUD_DACLRCK, AUD_ADCLRCK, AUD_BCLK, AUD_ADCDAT, AUD_DACDAT,SW,LEDR, flag, count, state, comp_in, read, write, read_ready, write_ready);

	input CLOCK_50, CLOCK2_50;
	input [0:0] KEY;
	// I2C Audio/Video config interface
	output FPGA_I2C_SCLK;
	inout FPGA_I2C_SDAT;
	// Audio CODEC
	output AUD_XCK;
	input AUD_DACLRCK, AUD_ADCLRCK, AUD_BCLK;
	input AUD_ADCDAT;
	output AUD_DACDAT;
	
	output [2:0] LEDR;
	input [4:0] SW;
	
	///signal tap signals
	
	output reg flag;
	output reg [7:0] count;
	output reg [2:0] state;
	output wire read,write,read_ready,write_ready;
	output reg signed [23:0] comp_in;
	
	
	// Local wires.
	wire signed[23:0] readdata_left, readdata_right;
	wire signed [23:0] writedata_left, writedata_right;
	

	/////////////////////////////////
	// Your code goes here 
	/////////////////////////////////

	reg data_in_present_tx_buffer;
	wire[3:0] data_in_tx,out_mod;
	wire[31:0] data_out_tx, data_out_chan, data_in_chan,data_in_rx;
	wire [1:0] paths;
	wire signed [31:0] data_out_rx,in_demod;
	wire [7:0] data_in_tx_buffer,comp_out;
	wire data_out_tx_buffer, en_tx,en_chan,en_rx, in_mod,out_demod,data_in_rx_buffer,en_rx_buffer, data_out_rx_buffer_present,wren_sink, reset,clk ;
	wire [7:0] data_out_rx_buffer;
	

	

rx rx(.clk(clk),.data_in(data_in_rx),.sample_out(data_out_rx),.en(en_rx),.reset(reset),.paths(paths));
channel chan(.clk(clk),.reset(reset),.en(en_chan),.paths(paths),.data_in(data_in_chan),.data_out(data_out_chan));
tx tx (.clk(clk),.data_in(data_in_tx),.data_out(data_out_tx),.en(en_tx),.reset(reset));
tx_buffer tx_buffer (.clk(clk),.reset(reset), .data_in(data_in_tx_buffer), .data_out(data_out_tx_buffer), .data_in_present(flag), .data_out_present(data_out_present_tx_buffer));

BPSK_Modulator mod(.in(in_mod), .out(out_mod));
BPSK_Demodulator demod(.in(in_demod),.out(out_demod));
rx_buffer rx_buffer(.clk(clk), .reset(reset), .data_in(data_in_rx_buffer), .data_out(data_out_rx_buffer), .en(en_rx_buffer), .data_out_present(data_out_rx_buffer_present));
	
//source src(.address(src_address),.clock(clk), .data(src_data),.wren(wren_src),.q(q_src));
//sink sink(.address(sink_address),.clock(clk),.data(sink_data),.wren(wren_sink),.q(q_sink));


a_law_compression comp(.in(comp_in), .out(comp_out));
	
	
a_law_decompression decomp(.in(data_out_rx_buffer), .out(writedata_left));
	

assign reset=~KEY[0];
assign clk=CLOCK_50;
assign paths=1;
	
//assign write=data_out_rx_buffer_present;
	
assign data_in_tx_buffer=comp_out;
assign data_in_rx_buffer=out_demod;
assign in_demod=data_out_rx;	
assign in_mod=data_out_tx_buffer;	
assign data_in_tx=out_mod;
assign en_rx_buffer=data_out_present_tx_buffer;
assign en_rx=data_out_present_tx_buffer;	
assign en_chan=data_out_present_tx_buffer;	
assign en_tx=data_out_present_tx_buffer;	
//assign data_in_tx_tb=data_out_tx_buffer_tb;
assign data_in_chan=data_out_tx;
assign data_in_rx=data_out_chan;

////change these
assign read = read_ready;
assign write = write_ready;

always @(posedge clk) begin
	
	
			if(reset==1)begin
			
				comp_in<=0;
				count<=0;
				state<=1;
				flag<=0;
			
			end
			
			
			
			else begin
			
					case(state)
					
						1: begin
						
								if(read==1)begin
								
										
										if(count<19)begin
											count=count+1;
										end
				
										else begin
				
												count<=0;
												comp_in<=readdata_left;
												flag<=1;
												state<=2;
							
										end
								
								
								
								
								end
						
						
						
						end
						
						2: begin
							flag<=0;
							state<=1;
						
						end
						
						3: begin
						
						end
					
					
					
					endcase
			
			
			
			
			
			
			end
			
				
	
	end

////////





	
	
	
	
	

	
	
/////////////////////////////////////////////////////////////////////////////////
// Audio CODEC interface. 
//
// The interface consists of the following wires:
// read_ready, write_ready - CODEC ready for read/write operation 
// readdata_left, readdata_right - left and right channel data from the CODEC
// read - send data from the CODEC (both channels)
// writedata_left, writedata_right - left and right channel data to the CODEC
// write - send data to the CODEC (both channels)
// AUD_* - should connect to top-level entity I/O of the same name.
//         These signals go directly to the Audio CODEC
// I2C_* - should connect to top-level entity I/O of the same name.
//         These signals go directly to the Audio/Video Config module
/////////////////////////////////////////////////////////////////////////////////
	clock_generator my_clock_gen(
		// inputs
		CLOCK2_50,
		reset,

		// outputs
		AUD_XCK
	);

	audio_and_video_config cfg(
		// Inputs
		CLOCK_50,
		reset,

		// Bidirectionals
		FPGA_I2C_SDAT,
		FPGA_I2C_SCLK
	);

	audio_codec codec(
		// Inputs
		CLOCK_50,
		reset,

		read,	write,
		writedata_left, writedata_right,

		AUD_ADCDAT,

		// Bidirectionals
		AUD_BCLK,
		AUD_ADCLRCK,
		AUD_DACLRCK,

		// Outputs
		read_ready, write_ready,
		readdata_left, readdata_right,
		AUD_DACDAT
	);

endmodule


