`timescale 1ps / 1ps
module audio_top_tb();

	reg data_in_present_tx_buffer,wren_src,clk_tb,reset;
	wire[3:0] data_in_tx,out_mod;
	wire[31:0] data_out_tx, data_out_chan, data_in_chan,data_in_rx;
	wire [1:0] paths;
	wire signed [31:0] data_out_rx,in_demod;
	wire [7:0] data_in_tx_buffer,comp_out;
	wire data_out_tx_buffer, en_tx,en_chan,en_rx, in_mod,out_demod,data_in_rx_buffer,en_rx_buffer, data_out_rx_buffer_present,wren_sink ,clk ;
	wire [7:0] data_out_rx_buffer;
	reg [11:0] src_address,sink_address;
	wire [7:0] src_data, q_src,sink_data,q_sink;
	integer clk_count,state;
	reg signed [23:0] audio_test_mem [0:63];
	reg [7:0] count=0;
	reg signed [23:0] comp_in ;
	wire signed [23:0] decomp_out;

rx rx(.clk(clk),.data_in(data_in_rx),.sample_out(data_out_rx),.en(en_rx),.reset(reset),.paths(paths));
channel chan(.clk(clk),.reset(reset),.en(en_chan),.paths(paths),.data_in(data_in_chan),.data_out(data_out_chan));
tx tx (.clk(clk),.data_in(data_in_tx),.data_out(data_out_tx),.en(en_tx),.reset(reset));
tx_buffer tx_buffer (.clk(clk),.reset(reset), .data_in(data_in_tx_buffer), .data_out(data_out_tx_buffer), .data_in_present(data_in_present_tx_buffer), .data_out_present(data_out_present_tx_buffer));

BPSK_Modulator mod(.in(in_mod), .out(out_mod));
BPSK_Demodulator demod(.in(in_demod),.out(out_demod));
rx_buffer rx_buffer(.clk(clk), .reset(reset), .data_in(data_in_rx_buffer), .data_out(data_out_rx_buffer), .en(en_rx_buffer), .data_out_present(data_out_rx_buffer_present));
	
//source src(.address(src_address),.clock(clk), .data(src_data),.wren(wren_src),.q(q_src));
//sink sink(.address(sink_address),.clock(clk),.data(sink_data),.wren(wren_sink),.q(q_sink));


a_law_compression comp(.in(comp_in), .out(comp_out));
	
	
a_law_decompression decomp(.in(data_out_rx_buffer), .out(decomp_out));
	


assign clk=clk_tb;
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







	initial begin 
		clk_tb = 0;
    		forever begin 
    		#10 clk_tb = ~clk_tb;
    		end
		end

initial begin
	
	#100;
	
	reset=0;
	#100;
	reset=1;
	#100;
	$readmemh("audio_test_mem.mem",audio_test_mem, 0, 59);
	$readmemh("mags.mem",tx.mem.altsyncram_component.m_default.altsyncram_inst.mem_data, 0, 59);
	reset=0;


	#20;
	comp_in= audio_test_mem[0];
	data_in_present_tx_buffer=1;
	#20;
	data_in_present_tx_buffer=0;
	#124980;

	comp_in= audio_test_mem[1];
	data_in_present_tx_buffer=1;
	#20;
	data_in_present_tx_buffer=0;
	#124980;
	
	comp_in= audio_test_mem[2];
	data_in_present_tx_buffer=1;
	#20;
	data_in_present_tx_buffer=0;
	#124980;

	comp_in= audio_test_mem[3];
	data_in_present_tx_buffer=1;
	#20;
	data_in_present_tx_buffer=0;
	#124980;
	
	comp_in= audio_test_mem[4];
	data_in_present_tx_buffer=1;
	#20;
	data_in_present_tx_buffer=0;
	#124980;

	$stop;


end




endmodule 