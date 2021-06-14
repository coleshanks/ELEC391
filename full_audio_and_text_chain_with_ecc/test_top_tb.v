`timescale 1ps / 1ps
module text_top_tb();

	reg clk_tb;
	wire[2:0] LEDR_tb=0;
	reg [1:0] KEY_tb=0;
	reg [4:0] SW_tb=0;



	text_top dut(.CLOCK_50(clk_tb),.KEY(KEY_tb),.SW(SW_tb),.LEDR(LEDR_tb));

	

	



	initial begin 
		clk_tb = 0;
    		forever begin 
    		#10 clk_tb = ~clk_tb;
    		end
		end


	initial begin
		#100;
		$readmemh("mags.mem",dut.tx.mem.altsyncram_component.m_default.altsyncram_inst.mem_data, 0, 59);
		#100;
		KEY_tb[0]=1;

		#100;
		KEY_tb[0]=0;
		#100;
		KEY_tb[0]=1;
		


		#(124980*20);
		
		
		
		$stop;

	end

endmodule
