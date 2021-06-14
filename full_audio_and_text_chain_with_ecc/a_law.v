/*A-law Compression, Linear Approximation Prototype*/
module a_law_compression(in, out);
	
	input signed [23:0] in;
	output reg [7:0] out;

	//Get the Absolute Value of the input signal.
	wire [23:0] absolute_in = (in < 0) ? -in : in;

	//Values Normalized on Paper.
	always@(*)
		begin
			out[7] = in[23];
			//24'd83886 corresponds to a 0.01.
			if (absolute_in < 24'd83886)
				begin	

					out[6:4] = 3'd0;
					if (absolute_in >= 0 && absolute_in < 5242)
						begin
							out[3:0] = 4'd0;
						end
					else if (absolute_in >= 5242 && absolute_in < 10484)
						begin
							
							out[3:0] = 4'd1;
						end
					else if (absolute_in >= 10484 && absolute_in < 15726)
						begin
							
							out[3:0] = 4'd2;
						end
					else if (absolute_in >= 15726 && absolute_in < 20968)
						begin
							
							out[3:0] = 4'd3;
						end
					else if (absolute_in >= 20968 && absolute_in < 26210)
						begin
							
							out[3:0] = 4'd4;
						end
					else if (absolute_in >= 26210 && absolute_in < 31452)
						begin
							
							out[3:0] = 4'd5;
						end
					else if (absolute_in >= 31452 && absolute_in < 36694)
						begin
							
							out[3:0] = 4'd6;
						end
					else if (absolute_in >= 36694 && absolute_in < 41936)
						begin
							
							out[3:0] = 4'd7;
						end
					else if (absolute_in >= 41936 && absolute_in < 47178)
						begin
							
							out[3:0] = 4'd8;
						end
					else if (absolute_in >= 47178 && absolute_in < 52420)
						begin
							
							out[3:0] = 4'd9;
						end
					else if (absolute_in >= 52420 && absolute_in < 57662)
						begin
							
							out[3:0] = 4'd10;
						end
					else if (absolute_in >= 57662 && absolute_in < 62904)
						begin
							
							out[3:0] = 4'd11;
						end
					else if (absolute_in >= 62904 && absolute_in < 68146)
						begin
							
							out[3:0] = 4'd12;
						end
					else if (absolute_in >= 68146 && absolute_in < 73388)
						begin
							
							out[3:0] = 4'd13;
						end		

					else if (absolute_in >= 73388 && absolute_in < 78630)
						begin
							
							out[3:0] = 4'd14;
						end	

					else if (absolute_in >= 78630 && absolute_in < 83872)
						begin
							
							out[3:0] = 4'd15;
						end
					else
						begin
							out[3:0] = 4'bxxxx;
						end	
				end			
	

			else if (absolute_in >= 24'd83886 && absolute_in < 2097152)
				begin	
					out[6:4] = 3'd1;

					if (absolute_in >= 83886 && absolute_in < 209715)
						begin
							out[3:0] = 4'd0;
						end
					else if (absolute_in >= 209715 && absolute_in < 335544)
						begin
							
							out[3:0] = 4'd1;
						end
					else if (absolute_in >= 335544 && absolute_in < 461373)
						begin
							
							out[3:0] = 4'd2;
						end
					else if (absolute_in >= 461373 && absolute_in < 587202)
						begin
							
							out[3:0] = 4'd3;
						end
					else if (absolute_in >= 587202 && absolute_in < 713031)
						begin
							
							out[3:0] = 4'd4;
						end
					else if (absolute_in >= 713031 && absolute_in < 838860)
						begin
							
							out[3:0] = 4'd5;
						end
					else if (absolute_in >= 838860 && absolute_in < 964689)
						begin
							
							out[3:0] = 4'd6;
						end
					else if (absolute_in >= 964689 && absolute_in < 1090518)
						begin
							
							out[3:0] = 4'd7;
						end
					else if (absolute_in >= 1090518 && absolute_in < 1216347)
						begin
							
							out[3:0] = 4'd8;
						end
					else if (absolute_in >= 1216347 && absolute_in < 1342176)
						begin
							
							out[3:0] = 4'd9;
						end
					else if (absolute_in >= 1342176 && absolute_in < 1468005)
						begin
							
							out[3:0] = 4'd10;
						end
					else if (absolute_in >= 1468005 && absolute_in < 1593834)
						begin
							
							out[3:0] = 4'd11;
						end
					else if (absolute_in >= 1593834 && absolute_in < 1719663)
						begin
							
							out[3:0] = 4'd12;
						end
					else if (absolute_in >= 1719663 && absolute_in < 1845492)
						begin
							
							out[3:0] = 4'd13;
						end		

					else if (absolute_in >= 1845492 && absolute_in < 1971321)
						begin
							
							out[3:0] = 4'd14;
						end	

					else if (absolute_in >= 1971321 && absolute_in < 2097150)
						begin
							
							out[3:0] = 4'd15;
						end	
					else
						begin
							out[3:0] = 4'bxxxx;
						end	
				end


			else if (absolute_in >= 24'd2097152 && absolute_in < 4194304)
				begin	
					out[6:4] = 3'd2;

					if (absolute_in >= 2097152 && absolute_in < 2228224)
						begin
							out[3:0] = 4'd0;
						end
					else if (absolute_in >= 2228224 && absolute_in < 2359296)
						begin
							
							out[3:0] = 4'd1;
						end
					else if (absolute_in >= 2359296 && absolute_in < 2490368)
						begin
							
							out[3:0] = 4'd2;
						end
					else if (absolute_in >= 2490368 && absolute_in < 2621440)
						begin
							
							out[3:0] = 4'd3;
						end
					else if (absolute_in >= 2621440 && absolute_in < 2752512)
						begin
							
							out[3:0] = 4'd4;
						end
					else if (absolute_in >= 2752512 && absolute_in < 2883584)
						begin
							
							out[3:0] = 4'd5;
						end
					else if (absolute_in >= 2883584 && absolute_in < 3014656)
						begin
							
							out[3:0] = 4'd6;
						end
					else if (absolute_in >= 3014656 && absolute_in < 3145728)
						begin
							
							out[3:0] = 4'd7;
						end
					else if (absolute_in >= 3145728 && absolute_in < 3276800)
						begin
							
							out[3:0] = 4'd8;
						end
					else if (absolute_in >= 3276800 && absolute_in < 3407872)
						begin
							
							out[3:0] = 4'd9;
						end
					else if (absolute_in >= 3407872 && absolute_in < 3538944)
						begin
							
							out[3:0] = 4'd10;
						end
					else if (absolute_in >= 3538944 && absolute_in < 3670016)
						begin
							
							out[3:0] = 4'd11;
						end
					else if (absolute_in >= 3670016 && absolute_in < 3801088)
						begin
							
							out[3:0] = 4'd12;
						end
					else if (absolute_in >= 3801088 && absolute_in < 3932160)
						begin
							
							out[3:0] = 4'd13;
						end		

					else if (absolute_in >= 3932160 && absolute_in < 4063232)
						begin
							
							out[3:0] = 4'd14;
						end	

					else if (absolute_in >= 4063232 && absolute_in < 4194304)
						begin
							
							out[3:0] = 4'd15;
						end	
					else
						begin
							out[3:0] = 4'bxxxx;
						end	
				end	


			else if (absolute_in >= 24'd4194304 && absolute_in < 6291456)
				begin	
					out[6:4] = 3'd3;

					if (absolute_in >= 4194304  && absolute_in < 4325376)
						begin
							out[3:0] = 4'd0;
						end
					else if (absolute_in >= 4325376 && absolute_in < 4456448)
						begin
							
							out[3:0] = 4'd1;
						end
					else if (absolute_in >= 4456448 && absolute_in < 4587520)
						begin
							
							out[3:0] = 4'd2;
						end
					else if (absolute_in >= 4587520 && absolute_in < 4718592)
						begin
							
							out[3:0] = 4'd3;
						end
					else if (absolute_in >= 4718592 && absolute_in < 4849664)
						begin
							
							out[3:0] = 4'd4;
						end
					else if (absolute_in >= 4849664 && absolute_in < 4980736)
						begin
							
							out[3:0] = 4'd5;
						end
					else if (absolute_in >= 4980736 && absolute_in < 5111808)
						begin
							
							out[3:0] = 4'd6;
						end
					else if (absolute_in >= 5111808 && absolute_in < 5242880)
						begin
							
							out[3:0] = 4'd7;
						end
					else if (absolute_in >= 5242880 && absolute_in < 5373952)
						begin
							
							out[3:0] = 4'd8;
						end
					else if (absolute_in >= 5373952 && absolute_in < 5505024)
						begin
							
							out[3:0] = 4'd9;
						end
					else if (absolute_in >= 5505024 && absolute_in < 5636096)
						begin
							
							out[3:0] = 4'd10;
						end
					else if (absolute_in >= 5636096 && absolute_in < 5767168)
						begin
							
							out[3:0] = 4'd11;
						end
					else if (absolute_in >= 5767168 && absolute_in < 5898240)
						begin
							
							out[3:0] = 4'd12;
						end
					else if (absolute_in >= 5898240 && absolute_in < 6029312)
						begin
							
							out[3:0] = 4'd13;
						end		

					else if (absolute_in >= 6029312 && absolute_in < 6160384)
						begin
							
							out[3:0] = 4'd14;
						end	

					else if (absolute_in >= 6160384 && absolute_in < 6291456)
						begin
							
							out[3:0] = 4'd15;
						end	
					else
						begin
							out[3:0] = 4'bxxxx;
						end	
				end


	
			else if (absolute_in >= 24'd6291456 && absolute_in < 8388608)
				begin	
					out[6:4] = 3'd4;

					if (absolute_in >= 6291456  && absolute_in < 6422528)
						begin
							out[3:0] = 4'd0;
						end
					else if (absolute_in >= 6422528 && absolute_in < 6553600)
						begin
							
							out[3:0] = 4'd1;
						end
					else if (absolute_in >= 6553600 && absolute_in < 6684672)
						begin
							
							out[3:0] = 4'd2;
						end
					else if (absolute_in >= 6684672 && absolute_in < 6815744)
						begin
							
							out[3:0] = 4'd3;
						end
					else if (absolute_in >= 6815744 && absolute_in < 6946816)
						begin
							
							out[3:0] = 4'd4;
						end
					else if (absolute_in >= 6946816 && absolute_in < 7077888)
						begin
							
							out[3:0] = 4'd5;
						end
					else if (absolute_in >= 7077888 && absolute_in < 7208960)
						begin
							
							out[3:0] = 4'd6;
						end
					else if (absolute_in >= 7208960 && absolute_in < 7340032)
						begin
							
							out[3:0] = 4'd7;
						end
					else if (absolute_in >= 7340032 && absolute_in < 7471104)
						begin
							
							out[3:0] = 4'd8;
						end
					else if (absolute_in >= 7471104 && absolute_in < 7602176)
						begin
							
							out[3:0] = 4'd9;
						end
					else if (absolute_in >= 7602176 && absolute_in < 7733248)
						begin
							
							out[3:0] = 4'd10;
						end
					else if (absolute_in >= 7733248 && absolute_in < 7864320)
						begin
							
							out[3:0] = 4'd11;
						end
					else if (absolute_in >= 7864320 && absolute_in < 7995392)
						begin
							
							out[3:0] = 4'd12;
						end
					else if (absolute_in >= 7995392 && absolute_in < 8126464)
						begin
							
							out[3:0] = 4'd13;
						end		

					else if (absolute_in >= 8126464 && absolute_in < 8257536)
						begin
							
							out[3:0] = 4'd14;
						end	

					else if (absolute_in >= 8257536 && absolute_in < 8388608)
						begin
							
							out[3:0] = 4'd15;
						end	
					else
						begin
							out[3:0] = 4'bxxxx;
						end	
				end
			else
				begin
					out[6:0] = 7'bxxxxxxx;
				end


		end


endmodule

module a_law_decompression(in, out);
	input [7:0] in;
	output reg signed[23:0] out;


	always@(*)
		begin
			//Positive
			if(~in[7])
				begin
					if(in[6:4] == 3'd0)
						begin
							case(in[3:0])
								4'd0: out = 24'd0;
								4'd1: out = 24'd5242;
								4'd2: out = 24'd10484;
								4'd3: out = 24'd15726;
								4'd4: out = 24'd20968;
								4'd5: out = 24'd26201;
								4'd6: out = 24'd31452;
								4'd7: out = 24'd36694;
								4'd8: out = 24'd41936;
								4'd9: out = 24'd47178;
								4'd10: out = 24'd52420;
								4'd11: out = 24'd57662;
								4'd12: out = 24'd62904;
								4'd13: out = 24'd68146;
								4'd14: out = 24'd73388;
								4'd15: out = 24'd78630;
								default: out = 24'dx;
							endcase

						end
					else if (in[6:4] == 3'd1)
						begin

							case(in[3:0])
								4'd0: out = 24'd83886;
								4'd1: out = 24'd209715;
								4'd2: out = 24'd335544;
								4'd3: out = 24'd461373;
								4'd4: out = 24'd587202;
								4'd5: out = 24'd713031;
								4'd6: out = 24'd838860;
								4'd7: out = 24'd964689;
								4'd8: out = 24'd1090518;
								4'd9: out = 24'd1216347;
								4'd10: out = 24'd1342176;
								4'd11: out = 24'd1468005;
								4'd12: out = 24'd1593834;
								4'd13: out = 24'd1719663;
								4'd14: out = 24'd1845492;
								4'd15: out = 24'd1971321;
								default: out = 24'dx;
							endcase


						end
					else if (in[6:4] == 3'd2)
						begin

							case(in[3:0])
								4'd0: out = 24'd2097150;
								4'd1: out = 24'd2228224;
								4'd2: out = 24'd2359296;
								4'd3: out = 24'd2490368;
								4'd4: out = 24'd2621440;
								4'd5: out = 24'd2752512;
								4'd6: out = 24'd2883584;
								4'd7: out = 24'd3014656;
								4'd8: out = 24'd3145728;
								4'd9: out = 24'd3276800;
								4'd10: out = 24'd3407872;
								4'd11: out = 24'd3538944;
								4'd12: out = 24'd3670016;
								4'd13: out = 24'd3801088;
								4'd14: out = 24'd3932160;
								4'd15: out = 24'd4063232;
								default: out = 24'dx;
							endcase


						end
					else if (in[6:4] == 3'd3)
						begin

							case(in[3:0])
								4'd0: out = 24'd4194304;
								4'd1: out = 24'd4325376;
								4'd2: out = 24'd4456448;
								4'd3: out = 24'd4587520;
								4'd4: out = 24'd4718592;
								4'd5: out = 24'd4849664;
								4'd6: out = 24'd4980736;
								4'd7: out = 24'd5111808;
								4'd8: out = 24'd5242880;
								4'd9: out = 24'd5373952;
								4'd10: out = 24'd5505024;
								4'd11: out = 24'd5636096;
								4'd12: out = 24'd5767168;
								4'd13: out = 24'd5898240;
								4'd14: out = 24'd6029312;
								4'd15: out = 24'd6160384;
								default: out = 24'dx;
							endcase




						end
					else if (in[6:4] == 3'd4)	
						begin

							case(in[3:0])
								4'd0: out = 24'd6291456;
								4'd1: out = 24'd6422528;
								4'd2: out = 24'd6553600;
								4'd3: out = 24'd6684672;
								4'd4: out = 24'd6815744;
								4'd5: out = 24'd6946816;
								4'd6: out = 24'd7077888;
								4'd7: out = 24'd7208960;
								4'd8: out = 24'd7340032;
								4'd9: out = 24'd7471104;
								4'd10: out = 24'd7602176;
								4'd11: out = 24'd7733248;
								4'd12: out = 24'd7864320;
								4'd13: out = 24'd7995392;
								4'd14: out = 24'd8126464;
								4'd15: out = 24'd8257536;
								default: out = 24'dx;
							endcase
						end
					else
						begin
							out = 24'dx;
						end

				end
			else
			//Negative
				begin
					if(in[6:4] == 3'd0)
						begin
							case(in[3:0])
								4'd0: out = -24'd0;
								4'd1: out = -24'd5242;
								4'd2: out = -24'd10484;
								4'd3: out = -24'd15726;
								4'd4: out = -24'd20968;
								4'd5: out = -24'd26201;
								4'd6: out = -24'd31452;
								4'd7: out = -24'd36694;
								4'd8: out = -24'd41936;
								4'd9: out = -24'd47178;
								4'd10: out = -24'd52420;
								4'd11: out = -24'd57662;
								4'd12: out = -24'd62904;
								4'd13: out = -24'd68146;
								4'd14: out = -24'd73388;
								4'd15: out = -24'd78630;
								default: out = 24'dx;
							endcase

						end
					else if (in[6:4] == 3'd1)
						begin

							case(in[3:0])
								4'd0: out = -24'd83886;
								4'd1: out = -24'd209715;
								4'd2: out = -24'd335544;
								4'd3: out = -24'd461373;
								4'd4: out = -24'd587202;
								4'd5: out = -24'd713031;
								4'd6: out = -24'd838860;
								4'd7: out = -24'd964689;
								4'd8: out = -24'd1090518;
								4'd9: out = -24'd1216347;
								4'd10: out = -24'd1342176;
								4'd11: out = -24'd1468005;
								4'd12: out = -24'd1593834;
								4'd13: out = -24'd1719663;
								4'd14: out = -24'd1845492;
								4'd15: out = -24'd1971321;
								default: out = 24'dx;
							endcase


						end
					else if (in[6:4] == 3'd2)
						begin

							case(in[3:0])
								4'd0: out = -24'd2097150;
								4'd1: out = -24'd2228224;
								4'd2: out = -24'd2359296;
								4'd3: out = -24'd2490368;
								4'd4: out = -24'd2621440;
								4'd5: out = -24'd2752512;
								4'd6: out = -24'd2883584;
								4'd7: out = -24'd3014656;
								4'd8: out = -24'd3145728;
								4'd9: out = -24'd3276800;
								4'd10: out = -24'd3407872;
								4'd11: out = -24'd3538944;
								4'd12: out = -24'd3670016;
								4'd13: out = -24'd3801088;
								4'd14: out = -24'd3932160;
								4'd15: out = -24'd4063232;
								default: out = 24'dx;
							endcase


						end
					else if (in[6:4] == 3'd3)
						begin

							case(in[3:0])
								4'd0: out = -24'd4194304;
								4'd1: out = -24'd4325376;
								4'd2: out = -24'd4456448;
								4'd3: out = -24'd4587520;
								4'd4: out = -24'd4718592;
								4'd5: out = -24'd4849664;
								4'd6: out = -24'd4980736;
								4'd7: out = -24'd5111808;
								4'd8: out = -24'd5242880;
								4'd9: out = -24'd5373952;
								4'd10: out = -24'd5505024;
								4'd11: out = -24'd5636096;
								4'd12: out = -24'd5767168;
								4'd13: out = -24'd5898240;
								4'd14: out = -24'd6029312;
								4'd15: out = -24'd6160384;
								default: out = 24'dx;
							endcase




						end
					else if (in[6:4] == 3'd4)	
						begin

							case(in[3:0])
								4'd0: out = -24'd6291456;
								4'd1: out = -24'd6422528;
								4'd2: out = -24'd6553600;
								4'd3: out = -24'd6684672;
								4'd4: out = -24'd6815744;
								4'd5: out = -24'd6946816;
								4'd6: out = -24'd7077888;
								4'd7: out = -24'd7208960;
								4'd8: out = -24'd7340032;
								4'd9: out = -24'd7471104;
								4'd10: out = -24'd7602176;
								4'd11: out = -24'd7733248;
								4'd12: out = -24'd7864320;
								4'd13: out = -24'd7995392;
								4'd14: out = -24'd8126464;
								4'd15: out = -24'd8257536;
								default: out = 24'dx;
							endcase
						end

					else
						begin
							out = 24'dx;
						end
				end


		end


endmodule
