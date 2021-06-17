
module serial_to_72b(clk, reset, data_in, data_out, en, data_out_present);
	
	input clk, en,reset;
	input  data_in;
	output reg data_out_present;
	output reg signed [0:71] data_out;
	reg signed [7:0] state;
	reg [10:0] count_out,shift_count;
	reg sample_2 ,sample_3,sample_4, sample_5, sample_6 ,sample_7,sample_8,sample_9 ,sample_10,
	    sample_11, sample_12, sample_13 ,sample_14,sample_15,sample_16 ,sample_17,sample_18, sample_19, sample_20 ,
	    sample_21, sample_22, sample_23 ,sample_24,sample_25,sample_26 ,sample_27,sample_28, sample_29, sample_30 ,
	    sample_31, sample_32, sample_33 ,sample_34,sample_35,sample_36 ,sample_37,sample_38, sample_39, sample_40 ,
	    sample_41, sample_42, sample_43 ,sample_44,sample_45,sample_46 ,sample_47,sample_48, sample_49, sample_50 ,
	    sample_51, sample_52, sample_53 ,sample_54,sample_55,sample_56 ,sample_57,sample_58, sample_59, sample_60 ,
	    sample_61, sample_62, sample_63 ,sample_64,sample_65,sample_66 ,sample_67,sample_68, sample_69, sample_70 ,
	    sample_71, sample_72;
	
	always@(posedge clk)begin

		if(reset==1)begin
			data_out_present<=0;
			data_out<=0;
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
			sample_61<=0;
			sample_62<=0;
			sample_63<=0; 
			sample_64<=0;
			sample_65<=0; 
			sample_66<=0;
			sample_67<=0;
			sample_68<=0;
			sample_69<=0;
			sample_70<=0;
			sample_71<=0;
			sample_72<=0;
			state<=1;
			shift_count<=0;
			count_out<=0;
		end

		else begin
		
			
			case(state)


				1: begin///dealy by 660 clock cycles

					data_out_present<=0;

					
						
						if(en==1) begin
							state<=2;
						end

				end

				2: begin

					if((count_out<599))begin
							count_out=count_out+1;					
						end

					else begin
						if(shift_count<71) begin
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
							sample_61<=sample_60;
							sample_62<=sample_61;
							sample_63<=sample_62;
							sample_64<=sample_63;
							sample_65<=sample_64;
							sample_66<=sample_65;
							sample_67<=sample_66;
							sample_68<=sample_67;
							sample_69<=sample_68;
							sample_70<=sample_69;
							sample_71<=sample_70;
							sample_72<=sample_71;

							shift_count=shift_count+1;
							count_out<=0;
							end

							else begin
					
							data_out<= {data_in,sample_2 ,sample_3,sample_4, sample_5, sample_6 ,sample_7,sample_8,sample_9 ,sample_10,
	   								sample_11, sample_12, sample_13 ,sample_14,sample_15,sample_16 ,sample_17,sample_18, sample_19, sample_20 ,
								    sample_21, sample_22, sample_23 ,sample_24,sample_25,sample_26 ,sample_27,sample_28, sample_29, sample_30 ,
								    sample_31, sample_32, sample_33 ,sample_34,sample_35,sample_36 ,sample_37,sample_38, sample_39, sample_40 ,
								    sample_41, sample_42, sample_43 ,sample_44,sample_45,sample_46 ,sample_47,sample_48, sample_49, sample_50 ,
								    sample_51, sample_52, sample_53 ,sample_54,sample_55,sample_56 ,sample_57,sample_58, sample_59, sample_60 ,
								    sample_61, sample_62, sample_63 ,sample_64,sample_65,sample_66 ,sample_67,sample_68, sample_69, sample_70 ,
								    sample_71, sample_72};
							data_out_present<=1;
							shift_count=0;
							count_out<=0;
							state<=1;
							end
					end
				end


			endcase
			
	

			

		end






	end
	

	

endmodule

   
