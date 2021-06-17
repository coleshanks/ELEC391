module rx(clk,data_in,sample_out,en,reset,paths);

	input clk,reset,en;
	input [1:0] paths; 
	input signed [31:0] data_in;
	output reg signed [31:0] sample_out;
	
	reg[5:0] counter;
	wire signed [31:0]data_out;
	reg[10:0] count_out;
	reg signed [31:0] sample_delay=0;
	reg signed [31:0] sample_current=0;

	
	reg  signed [31:0] delay_scale =   33'b01000111101011100001010001111010;///0.56   0.32
	reg  signed [31:0] current_scale = 33'b01100011110101110000101000111101;///1.56   1.31
	reg signed [31:0] path_1=0;
	reg signed [31:0] path_2=0;

	reg  signed[63:0] product_delay=0;
	reg  signed [63:0] product_current=0;
	reg signed [31:0] product_delay_trim=0;
	reg signed [31:0] product_current_trim=0;
	

	
	reg signed [31:0] sample_2, sample_3, sample_4, sample_5, sample_6, sample_7, sample_8, sample_9, sample_10, 
		sample_11,sample_12, sample_13, sample_14, sample_15, sample_16, sample_17, sample_18, sample_19, sample_20,
		sample_21,sample_22, sample_23, sample_24, sample_25, sample_26, sample_27, sample_28, sample_29, sample_30,
		sample_31,sample_32, sample_33, sample_34, sample_35, sample_36, sample_37, sample_38, sample_39, sample_40,
		sample_41,sample_42, sample_43, sample_44, sample_45, sample_46, sample_47, sample_48, sample_49, sample_50,
		sample_51,sample_52, sample_53, sample_54, sample_55, sample_56, sample_57, sample_58, sample_59, sample_60;



always@(*) begin

	product_delay = (sample_delay*delay_scale)<<<1;///good
 	
	product_delay_trim= product_delay[63:32];////good

	product_current = (sample_current*current_scale)<<<2; ////this should scale the sum of scaled delayed signal and non scaled current signal
	product_current_trim= product_current[63:32]; ///this should trim the above

end






always @(posedge clk)begin
	
			if(reset==1)begin
				counter<=0;
				count_out<=0;
				sample_2<=0; 
				sample_3<=0; 
				sample_4<=0;
				sample_5<=0;
				sample_6<=0;
				sample_7<=0; 
				sample_8<=0;
				sample_9<=0; 
				sample_10<=0;
				sample_11<=0;
				sample_12<=0;
				sample_13<=0;
				sample_14<=0;
				sample_15<=0;
				sample_16<=0;
				sample_17<=0;
				sample_18<=0; 
				sample_19<=0; 
				sample_20<=0;
				sample_21<=0;
				sample_22<=0;
				sample_23<=0; 
				sample_24<=0;
				sample_25<=0; 
				sample_26<=0;
				sample_27<=0;
				sample_28<=0;
				sample_29<=0;
				sample_30<=0;
				sample_31<=0;
				sample_32<=0;
				sample_33<=0; 
				sample_34<=0;
				sample_35<=0;
				sample_36<=0;
				sample_37<=0; 
				sample_38<=0;
				sample_39<=0; 
				sample_40<=0;
				sample_41<=0;
				sample_42<=0;
				sample_43<=0;
				sample_44<=0;
				sample_45<=0;
				sample_46<=0;
				sample_47<=0;
				sample_48<=0; 
				sample_49<=0; 
				sample_50<=0;
				sample_51<=0;
				sample_52<=0;
				sample_53<=0; 
				sample_54<=0;
				sample_55<=0; 
				sample_56<=0;
				sample_57<=0;
				sample_58<=0;
				sample_59<=0;
				sample_60<=0;
										
			end
			
			
			else begin

			
					
					
				if(en==1)begin
					
						if(count_out<599)begin  ////clocks/sample*60 -1
							count_out=count_out+1;					
						end
						
						else begin
							sample_current<=data_out;
							sample_delay<=sample_current;
							sample_out= product_current_trim-product_delay_trim;
							count_out<=0;
						end

					
					if(counter<9)begin /// clocks/sample -1
						counter=counter+1;
					end
					
					else begin
							
							sample_2<=(data_in);////*4096
							sample_3<=sample_2;
							sample_4<=sample_3;
							sample_5<=sample_4;
							sample_6<=sample_5;
							sample_7<=sample_6;
							sample_8<=sample_7;
							sample_9<=sample_8;
							sample_10<=sample_9;
							sample_11<=sample_10;
							sample_12<=sample_11;
							sample_13<=sample_12;
							sample_14<=sample_13;
							sample_15<=sample_14;
							sample_16<=sample_15;
							sample_17<=sample_16;
							sample_18<=sample_17;
							sample_19<=sample_18;
							sample_20<=sample_19;
							sample_21<=sample_20;
							sample_22<=sample_21;
							sample_23<=sample_22;
							sample_24<=sample_23;
							sample_25<=sample_24;
							sample_26<=sample_25;
							sample_27<=sample_26;
							sample_28<=sample_27;
							sample_29<=sample_28;
							sample_30<=sample_29;
							sample_31<=sample_30;
							sample_32<=sample_31;
							sample_33<=sample_32;
							sample_34<=sample_33;
							sample_35<=sample_34;
							sample_36<=sample_35;
							sample_37<=sample_36;
							sample_38<=sample_37;
							sample_39<=sample_38;
							sample_40<=sample_39;
							sample_41<=sample_40;
							sample_42<=sample_41;
							sample_43<=sample_42;
							sample_44<=sample_43;
							sample_45<=sample_44;
							sample_46<=sample_45;
							sample_47<=sample_46;
							sample_48<=sample_47;
							sample_49<=sample_48;
							sample_50<=sample_49;
							sample_51<=sample_50;
							sample_52<=sample_51;
							sample_53<=sample_52;
							sample_54<=sample_53;
							sample_55<=sample_54;
							sample_56<=sample_55;
							sample_57<=sample_56;
							sample_58<=sample_57;
							sample_59<=sample_58;
							sample_60<=sample_59;
							counter<=0;
						end
					
					end
			
			end
	
	
	
	end
	
	


	
	
	
	assign data_out = ((data_in*32'sh6)+(sample_2*32'sh9)+(sample_3*32'shE)+(sample_4*32'sh14)+(sample_5*32'sh1C)+(sample_6*32'sh26)+(sample_7*32'sh35)+(sample_8*32'sh48)+(sample_9*32'sh60)+(sample_10*32'sh7E)
			+(sample_11*32'shA4)+(sample_12*32'shD3)+(sample_13*32'sh10C)+(sample_14*32'sh150)+(sample_15*32'sh19F)+(sample_16*32'sh1FA)+(sample_17*32'sh261)+(sample_18*32'sh2D3)+(sample_19*32'sh34F)+(sample_20*32'sh3D4)
			+(sample_21*32'sh45F)+(sample_22*32'sh4ED)+(sample_23*32'sh57B)+(sample_24*32'sh604)+(sample_25*32'sh684)+(sample_26*32'sh6F8)+(sample_27*32'sh75A)+(sample_28*32'sh7A8)+(sample_29*32'sh7DF)+(sample_30*32'sh7FB)
			+(sample_31*32'sh7FE)+(sample_32*32'sh7E5)+(sample_33*32'sh7B3)+(sample_34*32'sh769)+(sample_35*32'sh709)+(sample_36*32'sh699)+(sample_37*32'sh61A)+(sample_38*32'sh592)+(sample_39*32'sh505)+(sample_40*32'sh477)
			+(sample_41*32'sh3EB)+(sample_42*32'sh365)+(sample_43*32'sh2E7)+(sample_44*32'sh273)+(sample_45*32'sh20A)+(sample_46*32'sh1AD)+(sample_47*32'sh15C)+(sample_48*32'sh116)+(sample_49*32'shDC)+(sample_50*32'shAC)
			+(sample_51*32'sh84)+(sample_52*32'sh64)+(sample_53*32'sh4B)+(sample_54*32'sh38)+(sample_55*32'sh29)+(sample_56*32'sh1D)+(sample_57*32'sh15)+(sample_58*32'shF)+(sample_59*32'shA)+(sample_60*32'sh7));
	




endmodule 