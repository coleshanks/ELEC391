module rx(clk,data_in,data_out,en,reset,paths);

	input clk,reset,en;
	input [1:0] paths; 
	input signed [31:0] data_in;
	output  signed [63:0] data_out;
	
	reg[5:0] counter;
	
	reg signed [31:0] sample_2, sample_3, sample_4, sample_5, sample_6, sample_7, sample_8, sample_9, sample_10, 
		sample_11,sample_12, sample_13, sample_14, sample_15, sample_16, sample_17, sample_18, sample_19, sample_20,
		sample_21,sample_22, sample_23, sample_24, sample_25, sample_26, sample_27, sample_28, sample_29, sample_30,
		sample_31,sample_32, sample_33, sample_34, sample_35, sample_36, sample_37, sample_38, sample_39, sample_40,
		sample_41,sample_42, sample_43, sample_44, sample_45, sample_46, sample_47, sample_48, sample_49, sample_50,
		sample_51,sample_52, sample_53, sample_54, sample_55, sample_56, sample_57, sample_58, sample_59, sample_60;

always @(posedge clk)begin
	
			if(reset==1)begin
				counter<=0;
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
					
					if(counter<11)begin
						counter=counter+1;
					end
					
					else begin
							
							sample_2<=(data_in*4096);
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
	
	


	
	
	
	assign data_out = ((data_in*32'sh679F)+(sample_2*32'sh97EB)+(sample_3*32'shDBD0)+(sample_4*32'sh139E5)+(sample_5*32'sh1BA63)+(sample_6*32'sh26753)+(sample_7*32'sh34CB0)+(sample_8*32'sh47865)+(sample_9*32'sh5FA2C)+(sample_10*32'sh7E343)
			+(sample_11*32'shA45DB)+(sample_12*32'shD3451)+(sample_13*32'sh10C027)+(sample_14*32'sh14F8B6)+(sample_15*32'sh19E9B6)+(sample_16*32'sh1F99A7)+(sample_17*32'sh260837)+(sample_18*32'sh2D2CC6)+(sample_19*32'sh34F53C)+(sample_20*32'sh3D4545)
			+(sample_21*32'sh45F62B)+(sample_22*32'sh4ED765)+(sample_23*32'sh57AFE5)+(sample_24*32'sh60402F)+(sample_25*32'sh68451A)+(sample_26*32'sh6F7B27)+(sample_27*32'sh75A21B)+(sample_28*32'sh7A80B2)+(sample_29*32'sh7DE813)+(sample_30*32'sh7FB6BA)
			+(sample_31*32'sh7FDA9B)+(sample_32*32'sh7E524E)+(sample_33*32'sh7B2D25)+(sample_34*32'sh768A31)+(sample_35*32'sh709641)+(sample_36*32'sh698917)+(sample_37*32'sh61A205)+(sample_38*32'sh592441)+(sample_39*32'sh50533F)+(sample_40*32'sh476F4F)
			+(sample_41*32'sh3EB2BA)+(sample_42*32'sh364F94)+(sample_43*32'sh2E6E42)+(sample_44*32'sh272CD7)+(sample_45*32'sh209F17)+(sample_46*32'sh1ACF22)+(sample_47*32'sh15BE95)+(sample_48*32'sh1167F6)+(sample_49*32'shDC050)+(sample_50*32'shAB8C9)
			+(sample_51*32'sh84023)+(sample_52*32'sh64411)+(sample_53*32'sh4B24A)+(sample_54*32'sh3795F)+(sample_55*32'sh2894D)+(sample_56*32'sh1D3D6)+(sample_57*32'sh14CAE)+(sample_58*32'shE97B)+(sample_59*32'shA1B8)+(sample_60*32'sh6E8C));
	




endmodule 