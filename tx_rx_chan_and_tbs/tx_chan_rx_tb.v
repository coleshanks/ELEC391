`timescale 1ps / 1ps
module tx_chan_rx_tb();

	reg en_tx_tb,en_chan_tb,en_rx_tb,reset_tb,clk_tb;
	reg[3:0] data_in_tx_tb;
	wire[31:0] data_out_tx_tb, data_out_chan_tb, data_in_chan_tb,data_in_rx_tb;
	reg [1:0] paths_tb;
	wire signed [63:0] data_out_rx_tb;


rx dut_rx(.clk(clk_tb),.data_in(data_in_rx_tb),.data_out(data_out_rx_tb),.en(en_rx_tb),.reset(reset_tb),.paths(paths_tb));
channel dut_chan(.clk(clk_tb),.reset(reset_tb),.en(en_chan_tb),.paths(paths_tb),.data_in(data_in_chan_tb),.data_out(data_out_chan_tb));
tx dut_tx (.CLOCK_50(clk_tb),.data_in(data_in_tx_tb),.data_out(data_out_tx_tb),.en(en_tx_tb),.reset(reset_tb));

assign data_in_chan_tb=data_out_tx_tb;
assign data_in_rx_tb=data_out_chan_tb;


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
		en_rx_tb=0;
		en_chan_tb=0;
		paths_tb=1;
		#20;
		reset_tb=1;
		#20;
		reset_tb=0;
		#20;
		data_in_tx_tb=1;
		en_tx_tb=1;
		en_rx_tb=1;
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