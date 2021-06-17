////Initialize memory in quartus with mags. mem $readmemh("mags.mem",dut_tx.mem.altsyncram_component.m_default.altsyncram_inst.mem_data, 0, 59);
`timescale 1ps / 1ps
module text_top(CLOCK_50,KEY,SW,LEDR);

	input CLOCK_50;
	output [2:0] LEDR;
	input [1:0] KEY;
	input [4:0] SW;

	reg data_in_present_tx_buffer,wren_src;
	wire[3:0] data_in_tx,out_mod;
	wire[31:0] data_out_tx, data_out_chan, data_in_chan,data_in_rx;
	wire [1:0] paths;
	wire signed [31:0] data_out_rx,in_demod;
	wire [7:0] data_in_tx_buffer;
	wire data_out_tx_buffer, en_tx,en_chan,en_rx, in_mod,out_demod,data_in_rx_buffer,en_rx_buffer, data_out_rx_buffer_present,wren_sink, reset,clk ;
	wire [7:0] data_out_rx_buffer;
	reg [11:0] src_address,sink_address;
	wire [7:0] src_data, q_src,sink_data,q_sink;
	integer clk_count,state;
	reg signed [7:0] test_mem [0:63];

rx rx(.clk(clk),.data_in(data_in_rx),.sample_out(data_out_rx),.en(en_rx),.reset(reset),.paths(paths));
channel chan(.clk(clk),.reset(reset),.en(en_chan),.paths(paths),.data_in(data_in_chan),.data_out(data_out_chan));
tx tx (.clk(clk),.data_in(data_in_tx),.data_out(data_out_tx),.en(en_tx),.reset(reset));
tx_buffer tx_buffer (.clk(clk),.reset(reset), .data_in(data_in_tx_buffer), .data_out(data_out_tx_buffer), .data_in_present(data_in_present_tx_buffer), .data_out_present(data_out_present_tx_buffer));

BPSK_Modulator mod(.in(in_mod), .out(out_mod));
BPSK_Demodulator demod(.in(in_demod),.out(out_demod));
rx_buffer rx_buffer(.clk(clk), .reset(reset), .data_in(data_in_rx_buffer), .data_out(data_out_rx_buffer), .en(en_rx_buffer), .data_out_present(data_out_rx_buffer_present));
	
source src(.address(src_address),.clock(clk), .data(src_data),.wren(wren_src),.q(q_src));
sink sink(.address(sink_address),.clock(clk),.data(sink_data),.wren(wren_sink),.q(q_sink));

assign reset=~KEY[0];
assign clk=CLOCK_50;
assign paths=1;
	
assign wren_sink=data_out_rx_buffer_present;
assign sink_data=data_out_rx_buffer;	
assign data_in_tx_buffer=q_src;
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


	
always@(posedge clk)begin


	if(reset==1)begin
		src_address<=0;
		state<=1;
		///reset values
	end

	else begin////state machine

		case(state) 

			1: begin

				data_in_present_tx_buffer=1;	
				sink_address=4095;
				state<=2;
			end

			2: begin
				data_in_present_tx_buffer=0;
				state<=3;
				clk_count<=0;
				sink_address<=1;
			end

			3: begin
			
				if(clk_count<6249)begin
					clk_count=clk_count+1;
				end

				else begin
					clk_count<=0;
					src_address<=src_address+1;
					sink_address<=sink_address+1;
					data_in_present_tx_buffer<=1;
					state<=4;
				end
			end

			4: begin
				data_in_present_tx_buffer<=0;

				if(src_address>4093)begin///once all memory is read, exit to state 5
					state<=5;
				end
				
				else begin
					state<=3;
				end
				
			end

			5: begin
				state<=5;
			end


		endcase

	end



end







endmodule
