Audio_ecc_top.qpf is quartus project file for the system that streams audio over the channel (multipath) with error encoding.
final_demo_txt.qpf is the quartus project file for the system that transmits text from one memory block to another.

We originally designed the 2 functions into one module but found that with this larger project quartus had problems accessing 
signal tap and the in-system memory viewer after programming. This made it impossible to verify that text was actaully transmitted. 

For audio, load the project file (all the required .v's should be in this folder, plus the .v's in the AWGN folder). Compile and upload. 
Push KEY0 to reset and start audio stream. Note that the audio source should be low pass filtered at 4 khz tp prevent ailising. 

For Text, load the project file (all the required .v's should be in this folder, plus the .v's in the AWGN folder). Compile and upload. 
Load in system memory viewer in quartus to verify that there is data in the "SRC" memory block.Push KEY0 to reset and start text transmission.
Check the moemory viewer to see that the data has arrived at "SINK" memory.



 
