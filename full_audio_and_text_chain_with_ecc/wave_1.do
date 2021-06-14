onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -divider -height 30 {Master Clock}
add wave -noupdate /tx_chan_rx_tb/dut_rx/clk
add wave -noupdate -divider -height 30 SOURCE
add wave -noupdate -radix decimal /tx_chan_rx_tb/src/address
add wave -noupdate -radix ascii /tx_chan_rx_tb/src/q
add wave -noupdate -divider -height 30 {TRANSMIT BUFFER}
add wave -noupdate /tx_chan_rx_tb/dut_tx_buffer/data_in_present
add wave -noupdate -radix ascii /tx_chan_rx_tb/dut_tx_buffer/data_in
add wave -noupdate /tx_chan_rx_tb/dut_tx_buffer/data_out
add wave -noupdate -divider MODULATOR
add wave -noupdate /tx_chan_rx_tb/dut_mod/out
add wave -noupdate -divider TRANSMITTER
add wave -noupdate /tx_chan_rx_tb/dut_tx/addr
add wave -noupdate -format Analog-Step -height 74 -max 8379039.9999999991 -min -8379040.0 -radix decimal /tx_chan_rx_tb/dut_tx/data_out
add wave -noupdate -divider -height 30 CHANNEL
add wave -noupdate -format Analog-Step -height 74 -max 6703230.0 -min -6703230.0 /tx_chan_rx_tb/dut_chan/path_1
add wave -noupdate -format Analog-Step -height 74 -max 5027420.0 -min -5027420.0 /tx_chan_rx_tb/dut_chan/path_2
add wave -noupdate -format Analog-Step -height 74 -max 11730600.0 -min -11730600.0 /tx_chan_rx_tb/dut_chan/two_path_data_out
add wave -noupdate -format Analog-Step -height 74 -max 18750.000000000004 -min -9614.0 /tx_chan_rx_tb/dut_chan/noise_out
add wave -noupdate -format Analog-Step -height 74 -max 7492.9999999999982 -min -5243.0 /tx_chan_rx_tb/dut_chan/data_out
add wave -noupdate -divider RECIEVER
add wave -noupdate -format Analog-Step -height 74 -max 84385375.0 -min -87106569.0 /tx_chan_rx_tb/dut_rx/data_out
add wave -noupdate -format Analog-Step -height 74 -max 84034027.000000015 -min -87106569.0 /tx_chan_rx_tb/dut_rx/sample_out
add wave -noupdate -divider DEMODULATION
add wave -noupdate /tx_chan_rx_tb/dut_demod/out
add wave -noupdate -divider {RECIEVING BUFFER}
add wave -noupdate -radix ascii /tx_chan_rx_tb/dut_rx_buffer/data_out
add wave -noupdate /tx_chan_rx_tb/dut_rx_buffer/data_out_present
add wave -noupdate -divider SINK
add wave -noupdate -radix ascii /tx_chan_rx_tb/sink/data
add wave -noupdate /tx_chan_rx_tb/sink/wren
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {3884584 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 232
configure wave -valuecolwidth 84
configure wave -justifyvalue left
configure wave -signalnamewidth 0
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
WaveRestoreZoom {3836653 ps} {4299235 ps}
