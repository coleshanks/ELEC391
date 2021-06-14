`timescale 1ps / 1ps
module tx_chan_rx_tb();

	reg reset_tb,clk_tb, data_in_present_tx_buffer_tb,wren_src_tb;
	wire[3:0] data_in_tx_tb,out_mod_tb;
	wire[31:0] data_out_tx_tb, data_out_chan_tb, data_in_chan_tb,data_in_rx_tb;
	reg [1:0] paths_tb;
	wire signed [31:0] data_out_rx_tb,in_demod_tb;
	wire [7:0] data_in_tx_buffer_tb;
	wire data_out_tx_buffer_tb, en_tx_tb,en_chan_tb,en_rx_tb, in_mod_tb,out_demod_tb,data_in_rx_buffer_tb,en_rx_buffer_tb, data_out_rx_buffer_present,wren_sink_tb ;
	wire [7:0] data_out_rx_buffer_tb;
	reg [11:0] src_address_tb,sink_address_tb;
	wire [7:0] src_data_tb, q_src_tb,sink_data_tb,q_sink_tb;
	integer i;
reg signed [7:0] test_mem [0:63];

rx dut_rx(.clk(clk_tb),.data_in(data_in_rx_tb),.sample_out(data_out_rx_tb),.en(en_rx_tb),.reset(reset_tb),.paths(paths_tb));
channel dut_chan(.clk(clk_tb),.reset(reset_tb),.en(en_chan_tb),.paths(paths_tb),.data_in(data_in_chan_tb),.data_out(data_out_chan_tb));
tx dut_tx (.CLOCK_50(clk_tb),.data_in(data_in_tx_tb),.data_out(data_out_tx_tb),.en(en_tx_tb),.reset(reset_tb));
tx_buffer dut_tx_buffer (.clk(clk_tb),.reset(reset_tb), .data_in(data_in_tx_buffer_tb), .data_out(data_out_tx_buffer_tb), .data_in_present(data_in_present_tx_buffer_tb), .data_out_present(data_out_present_tx_buffer_tb));

BPSK_Modulator dut_mod(.in(in_mod_tb), .out(out_mod_tb));
BPSK_Demodulator dut_demod(.in(in_demod_tb),.out(out_demod_tb));
rx_buffer dut_rx_buffer(.clk(clk_tb), .reset(reset_tb), .data_in(data_in_rx_buffer_tb), .data_out(data_out_rx_buffer_tb), .en(en_rx_buffer_tb), .data_out_present(data_out_rx_buffer_present));
	
source src(.address(src_address_tb),.clock(clk_tb), .data(src_data_tb),.wren(wren_src_tb),.q(q_src_tb));
sink sink(.address(sink_address_tb),.clock(clk_tb),.data(sink_data_tb),.wren(wren_sink_tb),.q(q_sink_tb));


	
assign wren_sink_tb=data_out_rx_buffer_present;
assign sink_data_tb=data_out_rx_buffer_tb;	
assign data_in_tx_buffer_tb=q_src_tb;
assign data_in_rx_buffer_tb=out_demod_tb;
assign in_demod_tb=data_out_rx_tb;	
assign in_mod_tb=data_out_tx_buffer_tb;	
assign data_in_tx_tb=out_mod_tb;
assign en_rx_buffer_tb=data_out_present_tx_buffer_tb;
assign en_rx_tb=data_out_present_tx_buffer_tb;	
assign en_chan_tb=data_out_present_tx_buffer_tb;	
assign en_tx_tb=data_out_present_tx_buffer_tb;	
//assign data_in_tx_tb=data_out_tx_buffer_tb;
assign data_in_chan_tb=data_out_tx_tb;
assign data_in_rx_tb=data_out_chan_tb;


	initial begin 
		clk_tb = 0;
    		forever begin 
    		#10 clk_tb = ~clk_tb;
    		end
		end


	initial begin
		#100;
		//$readmemh("8bitx64_test_data.mem",test_mem, 0, 59);
		$readmemh("mags.mem",dut_tx.mem.altsyncram_component.m_default.altsyncram_inst.mem_data, 0, 59);
		#100;
		reset_tb=0;
		
		paths_tb=1;
		#20;
		reset_tb=1;
		#20;
		reset_tb=0;

		#20;

		src_address_tb=0;
		data_in_present_tx_buffer_tb=1;	
		sink_address_tb=4095;
		#20;
		data_in_present_tx_buffer_tb=0;
		#124980;
	
		for(i=1; i<50;i=i+1) begin
		
			//$display("i %0d",i);
			src_address_tb=i;
			sink_address_tb=(i-1);
			data_in_present_tx_buffer_tb=1;	
			#20;
			data_in_present_tx_buffer_tb=0;                     
			#124980;

		end

		
		

		#124980;
		
		
		
		$stop;

	end

endmodule