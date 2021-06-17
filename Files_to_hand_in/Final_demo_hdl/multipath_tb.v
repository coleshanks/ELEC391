
`timescale 1ps / 1ps
module multipath_tb();

	reg reset_tb,clk_tb,en_send,in_mod_tb,en_chan_tb,en_rx_tb;
	wire[3:0] data_in_tx_tb,out_mod_tb;
	wire[31:0] data_out_tx_tb, data_out_chan_tb, data_in_chan_tb,data_in_rx_tb;
	reg [1:0] paths_tb;
	wire signed [31:0] data_out_rx_tb,in_demod_tb;
	wire  en_tx_tb,out_demod_tb,en_ber;
	integer i,j,k;
	reg signed [7:0] test_mem [0:63];
	reg signed [7:0] temp;

rx dut_rx(.clk(clk_tb),.data_in(data_in_rx_tb),.sample_out(data_out_rx_tb),.en(en_rx_tb),.reset(reset_tb),.paths(paths_tb));
channel dut_chan(.clk(clk_tb),.reset(reset_tb),.en(en_chan_tb),.paths(paths_tb),.data_in(data_in_chan_tb),.data_out(data_out_chan_tb));
tx dut_tx (.clk(clk_tb),.data_in(data_in_tx_tb),.data_out(data_out_tx_tb),.en(en_tx_tb),.reset(reset_tb));

BPSK_Modulator dut_mod(.in(in_mod_tb), .out(out_mod_tb));
BPSK_Demodulator dut_demod(.in(in_demod_tb),.out(out_demod_tb));


ber_2 ber(.clk(clk_tb),.reset(reset_tb),.en(en_ber),.source(in_mod_tb),.sink(out_demod_tb));




assign in_demod_tb=data_out_rx_tb;	
	
assign data_in_tx_tb=out_mod_tb;
assign en_ber=en_send;
//assign en_rx_tb=en_send;	
//assign en_chan_tb=en_send;	
assign en_tx_tb=en_send;	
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
		$readmemh("8bitx64_test_data.mem",test_mem, 0, 59);
		$readmemh("mags.mem",dut_tx.mem.altsyncram_component.m_default.altsyncram_inst.mem_data, 0, 59);
		#100;
		reset_tb=0;
		en_send=0;
		en_chan_tb=0;
		en_rx_tb=0;
		i=0;
		j=0;
		temp=0;
		paths_tb=2;
		#20;
		reset_tb=1;
		#20;
		reset_tb=0;
		#20;

		#124980;
		
		for(k=0; k<1;k=k+1) begin

			for(i=0; i<8;i=i+1) begin ///stream of bits from a file to be transmitted.
			
				//$display("i %0d",i);
				temp=test_mem[i];

				for(j=0; j<8;j=j+1)begin
					en_send=1;	
					en_chan_tb=1;
					in_mod_tb=temp[j] ; 
					#600;
					en_rx_tb=1;                  
					#(600*19);
				end
	
			en_send=0;	
			#600;
			en_chan_tb=0;
			#600;
			en_rx_tb=0;


			end
			
		
		end
		
		
		$stop;

	end

endmodule