`timescale 1ps / 1ps
module tx_tb2();

	reg en_tb,reset_tb,clk_tb;
	reg[3:0] data_in_tb;
	wire[31:0] data_out_tb;

tx dut (.CLOCK_50(clk_tb),.data_in(data_in_tb),.data_out(data_out_tb),.en(en_tb),.reset(reset_tb));


	initial begin 
		clk_tb = 0;
    		forever begin 
    		#10 clk_tb = ~clk_tb;
    		end
		end


	initial begin
		#200
		reset_tb=0;
		data_in_tb=0;
		en_tb=0;
		#20;
		reset_tb=1;
		#20;
		reset_tb=0;
		#20;
		data_in_tb=1;
		en_tb=1;
		#14400;
		data_in_tb=-1;
		#14400;
		data_in_tb=1;
		#14400;
		data_in_tb=-1;
		#14400;
		data_in_tb=1;
		#14400;
		data_in_tb=-1;
		#14400;
		data_in_tb=1;
		#14400;
		data_in_tb=1;
		#14400;
		data_in_tb=-1;
		#14400;
		data_in_tb=-1;
		#14400;
		data_in_tb=1;
		#14400;
		data_in_tb=1;

	end

endmodule
