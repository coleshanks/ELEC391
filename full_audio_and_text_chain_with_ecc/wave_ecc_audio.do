onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /audio_w_ecc_tb/clk_tb
add wave -noupdate /audio_w_ecc_tb/reset
add wave -noupdate -divider Compression
add wave -noupdate -format Analog-Step -height 74 -max 8000000.0000000009 -min -8000000.0 -radix decimal /audio_w_ecc_tb/comp_in
add wave -noupdate -radix hexadecimal /audio_w_ecc_tb/comp_out
add wave -noupdate -divider Encoding
add wave -noupdate -radix hexadecimal /audio_w_ecc_tb/in_encode
add wave -noupdate /audio_w_ecc_tb/en_encode
add wave -noupdate -radix decimal /audio_w_ecc_tb/out_encode
add wave -noupdate /audio_w_ecc_tb/out_present_encode
add wave -noupdate /audio_w_ecc_tb/encode/U1/en
add wave -noupdate /audio_w_ecc_tb/encode/U1/clk
add wave -noupdate /audio_w_ecc_tb/encode/U1/ready_flag
add wave -noupdate /audio_w_ecc_tb/encode/U1/in_data
add wave -noupdate /audio_w_ecc_tb/encode/U1/out_data
add wave -noupdate -radix decimal /audio_w_ecc_tb/encode/U1/count
add wave -noupdate /audio_w_ecc_tb/encode/U1/out_fifo
add wave -noupdate -divider Serializing
add wave -noupdate -radix decimal /audio_w_ecc_tb/data_in_tx_srl
add wave -noupdate /audio_w_ecc_tb/data_in_present_tx_srl
add wave -noupdate /audio_w_ecc_tb/data_out_present_tx_srl
add wave -noupdate /audio_w_ecc_tb/data_out_tx_srl
add wave -noupdate -divider Modulation
add wave -noupdate /audio_w_ecc_tb/in_mod
add wave -noupdate -radix decimal /audio_w_ecc_tb/out_mod
add wave -noupdate -divider Transmitter
add wave -noupdate /audio_w_ecc_tb/en_tx
add wave -noupdate /audio_w_ecc_tb/data_in_tx
add wave -noupdate -format Analog-Step -height 74 -max 8379039.9999999991 -min -8379040.0 /audio_w_ecc_tb/data_out_tx
add wave -noupdate -divider Channel
add wave -noupdate /audio_w_ecc_tb/en_chan
add wave -noupdate /audio_w_ecc_tb/data_in_chan
add wave -noupdate /audio_w_ecc_tb/data_out_chan
add wave -noupdate -divider Reciever
add wave -noupdate /audio_w_ecc_tb/en_rx
add wave -noupdate /audio_w_ecc_tb/data_in_rx
add wave -noupdate /audio_w_ecc_tb/data_out_rx
add wave -noupdate -divider Demodulation
add wave -noupdate /audio_w_ecc_tb/in_demod
add wave -noupdate /audio_w_ecc_tb/out_demod
add wave -noupdate -divider De-serialization
add wave -noupdate /audio_w_ecc_tb/en_rx_desrl
add wave -noupdate /audio_w_ecc_tb/data_in_rx_desrl
add wave -noupdate -radix decimal /audio_w_ecc_tb/data_out_rx_desrl
add wave -noupdate /audio_w_ecc_tb/data_out_present_rx_desrl
add wave -noupdate -divider Decoding
add wave -noupdate /audio_w_ecc_tb/en_decode
add wave -noupdate /audio_w_ecc_tb/en_2_decode
add wave -noupdate -radix decimal /audio_w_ecc_tb/in_decode
add wave -noupdate -radix hexadecimal /audio_w_ecc_tb/out_decode
add wave -noupdate -divider Decompression
add wave -noupdate -format Analog-Step -height 74 -max 7995390.0000000009 -min -7995390.0 /audio_w_ecc_tb/decomp_out
add wave -noupdate -divider {Decoding buffer}
add wave -noupdate /audio_w_ecc_tb/decode/U1/en
add wave -noupdate /audio_w_ecc_tb/decode/U1/en_2
add wave -noupdate /audio_w_ecc_tb/decode/U1/clk
add wave -noupdate /audio_w_ecc_tb/decode/U1/in_data
add wave -noupdate -radix hexadecimal /audio_w_ecc_tb/decode/U1/out_data
add wave -noupdate -radix decimal /audio_w_ecc_tb/decode/U1/count
add wave -noupdate /audio_w_ecc_tb/decode/U1/out_fifo
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {3803741 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 224
configure wave -valuecolwidth 242
configure wave -justifyvalue left
configure wave -signalnamewidth 1
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ps
update
WaveRestoreZoom {0 ps} {18139136 ps}
