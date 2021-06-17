`timescale 1ps / 1ps
module audio_w_ecc_tb();

	reg wren_src,clk_tb,reset,en_encode,en_2_decode,en_chan,en_rx,en_rx_desrl;
	wire[3:0] data_in_tx,out_mod;
	wire[31:0] data_out_tx, data_out_chan, data_in_chan,data_in_rx;
	wire [1:0] paths;
	wire signed [31:0] data_out_rx,in_demod;
	wire [7:0] comp_out;
	wire  en_tx, in_mod,out_demod,data_in_rx_buffer
		,clk,data_in_present_tx_srl,data_out_tx_srl,data_out_present_tx_srl,out_present_encode,en_decode,ready_decode,data_in_rx_desrl, data_out_present_rx_desrl;
	wire [7:0] data_out_rx_buffer, in_encode, out_decode;
	integer clk_count,state;
	
	reg [15:0] count=0;
	reg signed [23:0] comp_in ;
	wire signed [23:0] decomp_out;
	wire [71:0] out_encode, data_in_tx_srl,in_decode,data_out_rx_desrl;


	reg signed [23:0] audio_test_mem [0:63];////24-bit "audio samples" used to test compression and ECCf

encoder_top_level #(.in_data_width(8),.q_sig_width(64),.out_data_width(72)) encode (.reset(reset),.clk(clk),.en(en_encode), .in(in_encode), .out(out_encode),.ready(out_present_encode));


decoder_top_level #(.in_data_width(72),.out_data_width(8)) decode (.reset(reset),.clk(clk), .en(en_decode), .en_2(en_2_decode), .in(in_decode), .out(out_decode), .ready(ready_decode));

	


b72_to_serial tx_srl(.clk(clk),.reset(reset), .data_in(data_in_tx_srl), .data_out(data_out_tx_srl), .data_in_present(data_in_present_tx_srl), .data_out_present(data_out_present_tx_srl));
	
serial_to_72b rx_desrl(.clk(clk), .reset(reset), .data_in(data_in_rx_desrl), .data_out(data_out_rx_desrl), .en(en_rx_desrl), .data_out_present(data_out_present_rx_desrl));
		
		
	


rx rx(.clk(clk),.data_in(data_in_rx),.sample_out(data_out_rx),.en(en_rx),.reset(reset),.paths(paths));
channel chan(.clk(clk),.reset(reset),.en(en_chan),.paths(paths),.data_in(data_in_chan),.data_out(data_out_chan));
tx tx (.clk(clk),.data_in(data_in_tx),.data_out(data_out_tx),.en(en_tx),.reset(reset));



BPSK_Modulator mod(.in(in_mod), .out(out_mod));
BPSK_Demodulator demod(.in(in_demod),.out(out_demod));

	



a_law_compression comp(.in(comp_in), .out(comp_out));
	
	
a_law_decompression decomp(.in(out_decode), .out(decomp_out));
	


assign clk=clk_tb;
assign paths=2;
	

assign in_decode=data_out_rx_desrl;
assign en_decode=data_out_present_rx_desrl;


assign 	data_in_present_tx_srl=out_present_encode;
assign in_encode=comp_out;
assign data_in_tx_srl=out_encode;
assign data_in_rx_desrl=out_demod;
assign in_demod=data_out_rx;	
assign in_mod=data_out_tx_srl;	
assign data_in_tx=out_mod;
//assign en_rx_desrl=data_out_present_tx_srl;
//assign en_rx=data_out_present_tx_srl;	
//assign en_chan=data_out_present_tx_srl;	
assign en_tx=data_out_present_tx_srl;	
//assign data_in_tx_tb=data_out_tx_buffer_tb;
assign data_in_chan=data_out_tx;
assign data_in_rx=data_out_chan;


always @(posedge clk)begin ////syncronize tx/cha/rx enables
	
	if(reset==1)begin
		state<=1;
		en_chan<=0;
		en_rx<=0;
		en_rx_desrl<=0;
		count<=0;
		end
	
	else begin	

		case(state)



		1:begin
			if(data_out_present_tx_srl)begin
				en_chan<=1;
				en_rx<=1;///
				state<=2;
				
			end
		end
		
		2: begin

			if(count<599)begin
				count<= count+1;
			end

			else begin
				count<=0;
				///
				en_rx_desrl<=1;
				state<=3;
			end

		end

		3: begin
			if(count<43199)begin
				count<= count+1;
			end

			else begin
				count<=0;
				en_chan<=0;
				en_rx<=0;
				en_rx_desrl<=0;
				state<=1;
			end
			
			
			end

		4: begin

			if (count<599) begin
				count<= count+1;
			end

			else begin
				count<=0;
				en_rx<=0;
				en_rx_desrl<=0;
				state<=1;
			end

			end

		
		endcase


		end
	end






	initial begin 
		clk_tb = 0;
    		forever begin 
    		#10 clk_tb = ~clk_tb;
    		end
		end

initial begin
	
	#100;
	en_chan=0;
	en_rx=0;
	reset=0;
	#100;
	reset=1;
	#100;
	$readmemh("audio_test_mem.mem",audio_test_mem, 0, 59);
	$readmemh("mags.mem",tx.mem.altsyncram_component.m_default.altsyncram_inst.mem_data, 0, 59);
	reset=0;


	#20;
	comp_in= audio_test_mem[0];
	#20;
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	//#11980;
	//en_chan=1;
	//#12000;
//	en_rx=1;
	#147390

	comp_in= audio_test_mem[1];
	#20;
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;
	
	comp_in= audio_test_mem[2];
	#20;
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;

	comp_in= audio_test_mem[3];
	#20;
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;
	
	comp_in= audio_test_mem[4];
	#20;
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;

	comp_in= audio_test_mem[5];
	#20;
	#20;
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;

	comp_in= audio_test_mem[6];
	#20;
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;
	
	comp_in= audio_test_mem[7];
	#20;
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;

	//$stop;

	comp_in= audio_test_mem[8];
	#20;
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;

	
	
	comp_in= audio_test_mem[9];
	#20;
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;

	//$stop;

	comp_in= audio_test_mem[10];
	#20;
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;

	comp_in= audio_test_mem[11];
	#20;
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;
	
	comp_in= audio_test_mem[12];
	#20;
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;

	comp_in= audio_test_mem[13];
	#20;
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;
	
	comp_in= audio_test_mem[14];
	#20;
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;

	comp_in= audio_test_mem[15];
	#20;
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;

	comp_in= audio_test_mem[16];
	#20;
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;
	
	comp_in= audio_test_mem[0];
	#20;
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;

	comp_in= audio_test_mem[1];
	#20;
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;
	
	comp_in= audio_test_mem[2];
	#20;
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;

	comp_in= audio_test_mem[3];
	#20;
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;

	comp_in= audio_test_mem[4];
	#20;
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;
	
	comp_in= audio_test_mem[5];
	#20;
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;

	comp_in= audio_test_mem[6];
	#20;
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;
	
	comp_in= audio_test_mem[7];
	#20;
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;

	comp_in= audio_test_mem[8];
	#20;
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;

	comp_in= audio_test_mem[9];
	#20;
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;
	
	comp_in= audio_test_mem[10];
	#20;
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;

	comp_in= audio_test_mem[11];
	#20;
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;
	
	comp_in= audio_test_mem[12];
	#20;
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;

	comp_in= audio_test_mem[13];
	#20;
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;

	comp_in= audio_test_mem[14];
	#20;
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;
	
	comp_in= audio_test_mem[15];
	#20;
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;

	comp_in= audio_test_mem[16];
	#20;
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;
	
	comp_in= audio_test_mem[0];
	#20;
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;

	comp_in= audio_test_mem[1];
	#20;
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;
	
	comp_in= audio_test_mem[2];
	#20;
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;

	comp_in= audio_test_mem[3];
	#20;
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;

	comp_in= audio_test_mem[4];
	#20;
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;
	
	comp_in= audio_test_mem[5];
	#20;
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;

	comp_in= audio_test_mem[6];
	#20;
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;
	
	comp_in= audio_test_mem[7];
	#20;
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;

	comp_in= audio_test_mem[8];
	#20;
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;

	comp_in= audio_test_mem[9];
	#20;
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;
	
	comp_in= audio_test_mem[10];
	#20;
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;

$stop;

	comp_in= audio_test_mem[11];
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;
	
	comp_in= audio_test_mem[12];
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;

	comp_in= audio_test_mem[13];
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;

	comp_in= audio_test_mem[14];
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;
	
	comp_in= audio_test_mem[15];
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;

	comp_in= audio_test_mem[16];
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;

	comp_in= audio_test_mem[0];
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;

	comp_in= audio_test_mem[1];
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;
	
	comp_in= audio_test_mem[2];
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;

	comp_in= audio_test_mem[3];
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;

	comp_in= audio_test_mem[4];
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;
	
	comp_in= audio_test_mem[5];
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;

	comp_in= audio_test_mem[6];
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;
	
	comp_in= audio_test_mem[7];
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;

	comp_in= audio_test_mem[8];
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;

	comp_in= audio_test_mem[9];
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;
	
	comp_in= audio_test_mem[10];
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;

	comp_in= audio_test_mem[11];
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;
	
	comp_in= audio_test_mem[12];
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;

	comp_in= audio_test_mem[13];
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;

	comp_in= audio_test_mem[14];
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;
	
	comp_in= audio_test_mem[15];
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;

	comp_in= audio_test_mem[16];
	en_encode=1;
	en_2_decode=1;
	#20;
	en_2_decode=0;
	en_encode=0;
	#147390;
	
	
	$stop;


end




endmodule 
