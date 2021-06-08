`timescale 1ps / 1ps
module tx_and_channel_tb();

	reg en_tx_tb,en_chan_tb,reset_tb,clk_tb;
	reg[3:0] data_in_tx_tb;
	wire[31:0] data_out_tx_tb, data_out_chan_tb, data_in_chan_tb;
	reg [1:0] paths_tb;

channel chan(.clk(clk_tb),.reset(reset_tb),.en(en_chan_tb),.paths(paths_tb),.data_in(data_in_chan_tb),.data_out(data_out_chan_tb));
tx dut (.CLOCK_50(clk_tb),.data_in(data_in_tx_tb),.data_out(data_out_tx_tb),.en(en_tx_tb),.reset(reset_tb));

assign data_in_chan_tb=data_out_tx_tb;


	initial begin 
		clk_tb = 0;
    		forever begin 
    		#10 clk_tb = ~clk_tb;
    		end
		end


	initial begin
		#200
		reset_tb=0;
		data_in_tx_tb=0;
		en_tx_tb=0;
		en_chan_tb=0;
		paths_tb=2;
		#20;
		reset_tb=1;
		#20;
		reset_tb=0;
		#20;
		data_in_tx_tb=1;
		en_tx_tb=1;
		en_chan_tb=1;
		#14400;
		data_in_tx_tb=-1;
		#14400;
		data_in_tx_tb=1;
		#14400;
		data_in_tx_tb=-1;
		#14400;
		data_in_tx_tb=1;
		#14400;
		data_in_tx_tb=-1;
		#14400;
		data_in_tx_tb=1;
		#14400;
		data_in_tx_tb=1;
		#14400;
		data_in_tx_tb=-1;
		#14400;
		data_in_tx_tb=-1;
		#14400;
		data_in_tx_tb=1;
		#14400;
		data_in_tx_tb=1;

	end

endmodule
