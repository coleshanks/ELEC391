`timescale 1ps / 1ps
module final_demo_txt_tb ();

	reg clk_tb;
	reg [1:0] KEY_tb;
	reg [4:0] SW_tb;
	

final_demo_txt dut_txt(.CLOCK_50(clk_tb),  .KEY(KEY_tb),.SW(SW_tb));

	
	

	initial begin 
		clk_tb = 0;
    		forever begin 
    		#10 clk_tb = ~clk_tb;
    		end
		end


	initial begin
	#100;
	$readmemh("mags.mem",dut_txt.tx.mem.altsyncram_component.m_default.altsyncram_inst.mem_data, 0, 59);

	#1000;
	KEY_tb[0]=1;
	SW_tb[1]=0;
	#20;
	KEY_tb[0]=0;
	#20;
	KEY_tb[0]=1;
	#20;
	KEY_tb[1]=1;
	#5000000;
	$stop;
	




	end



endmodule
