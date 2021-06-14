`timescale 1ps / 1ps
module buffer_tb();

	reg reset_tb,clk_tb,data_in_present;
	wire data_out,data_out_present;
	reg [7:0] data_in;


reg signed [7:0] test_mem [0:63];
	
tx_buffer buff(.clk(clk_tb),.reset(reset_tb), .data_in(data_in), .data_out(data_out), .data_in_present(data_in_present), .data_out_present(data_out_present));
	
	
	



	initial begin 
		clk_tb = 0;
    		forever begin 
    		#10 clk_tb = ~clk_tb;
    		end
		end


	initial begin
		#20;
		data_in_present=0;
		data_in=0;	
		reset_tb=0;
		#100;
		$readmemh("8bitx64_test_data.mem",test_mem, 0, 59);
		#100;
		
		#20;
		reset_tb=1;
		#20;
		
		reset_tb=0;
		#20;	
		data_in=test_mem[0];
		#20;
		data_in_present=1;	
		#20;
		data_in_present=0;
		#124980;
		data_in=test_mem[1];
		data_in_present=1;	
		#20;
		data_in_present=0;
		#124980;
		data_in=test_mem[2];
		data_in_present=1;	
		#20;
		data_in_present=0;
		#124980;
		data_in=test_mem[3];
		data_in_present=1;	
		#20;
		data_in_present=0;
		#124980;
		data_in=test_mem[4];
		data_in_present=1;	
		#20;
		data_in_present=0;
		#124980;
		data_in=test_mem[5];
		data_in_present=1;	
		#20;
		data_in_present=0;
		#124980;
		data_in=test_mem[6];
		data_in_present=1;	
		#20;
		data_in_present=0;
		#124980;
		data_in=test_mem[7];
		data_in_present=1;	
		#20;
		data_in_present=0;
		#124980;
		data_in=test_mem[8];
		data_in_present=1;	
		#20;
		data_in_present=0;
		#124980;
		data_in=test_mem[9];
		data_in_present=1;	
		#20;
		data_in_present=0;
		#124980;
		data_in=test_mem[10];
		data_in_present=1;	
		#20;
		data_in_present=0;
		#124980;
		data_in=test_mem[11];
		data_in_present=1;	
		#20;
		data_in_present=0;
		#124980;
		data_in=test_mem[12];
		data_in_present=1;	
		#20;
		data_in_present=0;
		#124980;
		data_in=test_mem[13];
		data_in_present=1;	
		#20;
		data_in_present=0;
		#124980;
		data_in=test_mem[14];
		data_in_present=1;	
		#20;
		data_in_present=0;
		#124980;
		data_in=test_mem[15];
		data_in_present=1;	
		#20;
		data_in_present=0;
		#124980;


		
		$stop;

	end

endmodule
